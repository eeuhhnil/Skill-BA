# [Mobile] Tích hợp Green Express

> Viết theo đúng khung các trang "[Mobile] Tích hợp {ĐVVC}" trên Confluence (so sánh trực tiếp với `[Mobile] Tích hợp Ahamove`, pageId 60564412 — đối tác gần giống Green Express nhất: cũng đơn nhanh nội thành, cũng không có "In vận đơn" truyền thống). Nguồn nghiệp vụ: `docs/green-express/srs/spec.md` và `docs/green-express/flow-mau/flow.md` (web, đã xác nhận trực tiếp với GreenSM).
>
> **Chưa có Figma Mobile cho Green Express.** Tài liệu này viết đầy đủ tới mức nghiệp vụ (US, FR, bảng field đầy đủ tên/loại control/bắt buộc/mô tả, luồng chính/rẽ nhánh/lỗi) — phần duy nhất còn thiếu là **bố cục màn hình vật lý** (màn nào gộp với màn nào, thứ tự STT theo khung hình cụ thể) vì chưa có thiết kế. Control type suy ra từ đúng loại field tương ứng đã dùng cho GHN/Ahamove/VNPost mobile (radio cho lựa chọn nhị phân, textbox cho tự do, dropdown cho danh mục cố định) — không suy đoán bố cục.

## 1. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích |
|---|---|---|---|
| US-01 | Nhân viên bán hàng | Chọn Green Express và xem phí ngay khi tạo đơn giao hàng trên điện thoại | So sánh phí với các đơn vị vận chuyển khác |
| US-02 | Nhân viên bán hàng | Khai báo COD, loại hàng hóa, người trả phí và tạo đơn Green Express lúc thanh toán, không phải tự chọn loại xe | So sánh phí với các đơn vị vận chuyển khác |
| US-03 | Nhân viên bán hàng / Chủ cửa hàng | Xem trạng thái, tài xế, chi tiết và lịch sử giao hàng của vận đơn Green Express | Theo dõi giao hàng tập trung trong EasyPOS, không tra cứu chéo trên app Green Express |
| US-04 | Nhân viên bán hàng | Hủy đơn hàng kèm vận đơn Green Express khi tài xế chưa lấy hàng | Không còn đơn đã hủy ở EasyPOS mà vận đơn vẫn chạy ở Green Express |

*(Không có US "kết nối tài khoản" — Green Express dùng 1 Application dùng chung toàn EasyPOS, không có màn kết nối cấp shop, khác mọi ĐVVC khác đã làm trên mobile. Không có US riêng "xem vị trí tài xế theo thời gian thực" — gộp vào US-03, dùng trực tiếp link "Xem hành trình" (`transport_license`) giống `shared_link` của Ahamove, không cần tự dựng bản đồ riêng (FR-04). Không có US "đối soát COD" — Green Express không giữ tiền COD/phí ship, hợp đồng Affiliate, EasyPOS chỉ theo dõi doanh thu phí ship để đối chiếu hoa hồng, không phải nghiệp vụ người dùng thao tác.)*

## 2. Danh sách các chức năng

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng | US | Độ ưu tiên |
|---|---|---|---|---|---|---|
| FR-02 | Nhân viên bán hàng | Bán hàng (Giao hàng); Danh sách đơn vị vận chuyển; Đơn vị vận chuyển (Green Express); Xác nhận thanh toán | Tạo đơn Green Express từ đơn bán hàng | Xem phí Green Express, khai báo COD/loại hàng hóa/người trả phí, tạo đơn khi Thanh toán | US-01, US-02 | P1 |
| FR-03 | Nhân viên bán hàng, Chủ cửa hàng | Chi tiết vận đơn; Lịch sử giao hàng | Xem chi tiết vận đơn, lịch sử giao hàng | Hiển thị thông tin, khối Tài xế, timeline trạng thái Green Express | US-03 | P1 |
| FR-04 | Nhân viên bán hàng, Chủ cửa hàng | Chi tiết vận đơn; Danh sách vận đơn; Chi tiết hóa đơn | Theo dõi hành trình vận đơn (thay cho "In vận đơn") | Mở link webview hành trình/trạng thái vận đơn do Green Express host | US-03 | P2 |
| FR-05 | Nhân viên bán hàng | Danh sách đơn hàng (menu "⋮"); Chi tiết vận đơn | Hủy đơn hàng có vận đơn Green Express | Hủy đơn hàng kèm vận đơn khi tài xế chưa lấy hàng | US-04 | P1 |

**Trạng thái hiển thị**

| Trạng thái EasyPOS | Nhóm | Trạng thái Green Express |
|---|---|---|
| C01 Chờ lấy hàng | Giao đi | `WAITING_FOR_PAYMENT`/`SCHEDULING`/`FINDING`/`ASSIGNED` |
| C03 Đang giao | Giao đi | `IN PROCESS` |
| C04 Giao thành công | Kết thúc | `COMPLETED` (không thuộc nhánh hoàn hàng) |
| C06 Đang hoàn | Hoàn trả | `COMPLETED` kèm `sub_status = RETURNING` |
| C07 Đã hoàn | Hoàn trả | `COMPLETED` kèm `sub_status = RETURNED` |
| C09 Đã hủy | Hủy | `CANCELLED` |

> Giống Ahamove: Green Express dùng chung 1 trạng thái `COMPLETED` cho cả giao thành công lẫn đã hoàn hàng — phải kiểm tra `sub_status` trước khi xếp nhóm (tương đương BR-ahamove-009). Trạng thái không có trong bảng thì hiển thị nguyên văn, không tự xếp nhóm.

## 3. Chi tiết các chức năng

### 3.1 FR-02 – Tạo đơn Green Express từ đơn bán hàng

#### 3.1.1. Màn hình chức năng

Dùng chung khuôn màn Bán hàng (Kiểu giao đơn "Giao hàng"), popup "Chọn địa chỉ giao hàng", popup "Nhập khối lượng đơn hàng", màn "Danh sách đơn vị vận chuyển", màn "Xác nhận thanh toán" — y hệt GHN/Ahamove mobile FR-02. Bảng dưới chỉ nêu khối field riêng của Green Express (màn "Đơn vị vận chuyển" — Green Express); bố cục STT cụ thể trong khung đó chờ Figma.

| # | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
|---|---|---|---|---|---|
| 1 | Dịch vụ Green Express | Dropdown (ẩn nếu chỉ có 1 lựa chọn) | Dịch vụ duy nhất nếu chỉ có 1 | Có | Lấy từ danh sách dịch vụ khả dụng theo tọa độ điểm lấy/giao |
| 2 | Cân nặng kiện hàng | Textbox số (kg) | Rỗng | Có | Theo giới hạn cân nặng tối đa của dịch vụ đã chọn |
| 3 | Kích cỡ kiện hàng | Dropdown | Rỗng | Có | Danh mục theo phương tiện dịch vụ: xe máy SMALL/MEDIUM/LARGE; xe tải VAN_SMALL/VAN_MEDIUM/VAN_LARGE. Không tự chọn như Ahamove — Green Express yêu cầu người dùng chọn tay |
| 4 | Loại hàng hóa | Multi-select | Rỗng | Có | Danh mục theo dịch vụ đã chọn (vd đồ điện tử, nội thất, thực phẩm, khác) |
| 5 | Thu hộ (COD) | Radio "Thu hộ (COD)" / "Không COD" + ô số tiền | "Không COD" | Không | Ô số tiền chỉ hiện khi chọn "Thu hộ (COD)" và dịch vụ hỗ trợ addon COD. Dùng addon id 11 ("COD collection" — tài xế không ứng tiền trước) |
| 6 | Door-to-door | Switch | Tắt | Không | Chỉ hiện khi dịch vụ hỗ trợ VÀ đơn chỉ có 1 điểm giao |
| 7 | Người trả phí vận chuyển | Radio "Người gửi (shop)" / "Người nhận" | Theo cấu hình chung | Không | Chỉ có tác dụng khi phương thức thanh toán là tiền mặt |
| 8 | Ghi chú cho tài xế (lấy hàng) | Textbox, tối đa 512 ký tự | Rỗng | Không | Gắn vào điểm lấy hàng |
| 9 | Ghi chú cho tài xế (giao hàng) | Textbox, tối đa 512 ký tự | Rỗng | Không | Gắn vào điểm giao hàng — tách riêng với ghi chú lấy hàng |
| 10 | Giá trị khai báo hàng hóa | Textbox số (VNĐ) | Rỗng | Không | Không ảnh hưởng phí, chỉ gửi khi tạo đơn, dùng làm căn cứ bồi thường nếu mất/hỏng hàng |
| — | Chân màn | "Phí vận chuyển" + số phí | — | — | Phí Green Express dự kiến; cập nhật lại khi đổi COD/Door-to-door/loại hàng |
| — | Chân màn | Nút "Xác nhận" | — | — | Khóa tới khi có phí hợp lệ |

#### 3.1.2. Luồng xử lý

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Nhân viên bán hàng tạo đơn Green Express ngay trong luồng bán hàng trên điện thoại, so sánh phí trước khi chọn |
| Tác nhân | Nhân viên bán hàng |
| Điều kiện tiên quyết | Đơn hàng chưa hủy và chưa có vận đơn Green Express đang giao; có tọa độ (hoặc ánh xạ được tọa độ) cho điểm lấy và điểm giao hàng |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
|---|---|---|
| 1 | Tại Bán hàng, chọn Kiểu giao đơn "Giao hàng" | Hiện các khối địa chỉ, người nhận, khối lượng |
| 2 | Chọn địa chỉ, nhập người nhận, nhập khối lượng và kích cỡ | Địa chỉ chưa có tọa độ → hệ thống tự ánh xạ; không ánh xạ được → ẩn Green Express khỏi danh sách đơn vị ở bước sau |
| 3 | Bấm dòng "Phí vận chuyển" | Mở danh sách đơn vị vận chuyển; hệ thống tự tính phí Green Express, hiện dòng "Green Express" kèm phí nếu có dịch vụ khả dụng |
| 4 | Chọn "Green Express" | Mở khối field riêng (bảng 3.1.1) |
| 5 | Chọn dịch vụ, nhập cân nặng/kích cỡ/loại hàng hóa, chọn COD/Door-to-door/người trả phí, nhập ghi chú/giá trị khai báo (nếu có) | Mỗi lần đổi COD/Door-to-door/loại hàng thì tính lại phí, cập nhật chân màn |
| 6 | Bấm "Xác nhận" | Về Bán hàng, hiện phí Green Express |
| 7 | Bấm "Thanh toán" ở Bán hàng, rồi "Thanh toán" ở màn xác nhận | Hệ thống gửi yêu cầu tạo đơn Green Express kèm mã đơn nội bộ, cùng lúc hoàn tất thanh toán đơn bán |
| 8 | — | Green Express xác nhận → toast "Tạo đơn Green Express thành công. Mã đơn: {mã đơn}."; lưu mã đơn và phí; vận đơn chuyển "Đang tìm tài xế" |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
|---|---|---|
| 2a | Địa chỉ không ánh xạ được tọa độ | Ẩn Green Express khỏi danh sách đơn vị vận chuyển cho đơn đó, không báo lỗi riêng |
| 4a | Bấm chọn lại đơn vị khác sau khi đã mở khối Green Express | Về danh sách đơn vị, giữ dữ liệu người nhận/kiện hàng |
| 5a | Đổi cân nặng/kích cỡ làm dịch vụ không còn hỗ trợ COD/Door-to-door đã chọn | Tự ẩn field không còn hỗ trợ, báo lại nếu dữ liệu đã nhập bị ảnh hưởng |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
|---|---|---|---|
| 3a | Green Express không phục vụ địa chỉ/dịch vụ lỗi | "Không khả dụng" kèm lý do | Không cho chọn Green Express |
| 5b | Vượt cân nặng/kích cỡ tối đa của dịch vụ | Báo lỗi tại trường tương ứng | Giữ dữ liệu, khóa "Xác nhận" |
| 5c | Phí không tính được | Báo lỗi tại phần phí | Khóa "Xác nhận" tới khi có phí hợp lệ |
| 8a | Green Express báo dữ liệu chưa hợp lệ | "Thông tin chưa hợp lệ: {thông điệp lỗi}." | Giữ dữ liệu để sửa |
| 8b | Mã báo giá hết hạn hoặc không khớp bước tính phí | "Báo giá đã hết hiệu lực hoặc thay đổi, vui lòng thử lại." | Quay lại bước 3 tính phí lại |
| 8c | Lỗi xác thực ở tầng hệ thống | "Không thể kết nối Green Express lúc này. Vui lòng thử lại sau." | Hệ thống tự làm mới token, thử lại — không phải lỗi hiển thị cho shop |
| 8d | Mất mạng/quá thời gian chờ | "Đang xác minh kết quả với Green Express, vui lòng đợi trong giây lát." | Giữ "Đang xác minh", đối chiếu bằng mã đơn nội bộ trước khi cho thử lại, tránh tạo đơn trùng |

#### 3.1.3. Quy tắc nghiệp vụ

Dùng lại nguyên quy tắc FR-02 web.

| Mã BR | Mô tả |
|---|---|
| BR-green-004 | `order_time` phải giống hệt nhau giữa bước Tính phí và Tạo đơn — lệch thì mã báo giá bị từ chối. Bỏ trống/0 = ngay bây giờ. |
| BR-green-005 | `package_size` là enum cố định theo phương tiện dịch vụ. Hàng cồng kềnh (31–50kg, chỉ xe máy) gửi `LARGE` kèm addon Bulky item (id 9). |
| BR-green-006 | Bộ addon ID ở bước Tạo đơn phải khớp bước Tính phí; số tiền COD phải bằng nhau tuyệt đối giữa 2 bước. |
| BR-green-007 | Mã báo giá có hạn dùng (`expires_at`) — hết hạn phải tính phí lại. |
| BR-green-008 | Sau lỗi/timeout ở bước Tạo đơn, hệ thống kiểm tra qua API (tra theo mã đơn nội bộ) xem đơn đã được tạo chưa trước khi gọi lại — tránh tạo trùng. |

### 3.2 FR-03 – Xem chi tiết vận đơn, lịch sử giao hàng

#### 3.2.1. Màn hình chức năng

Dùng lại màn "Chi tiết vận đơn" và "Lịch sử giao hàng" đã có cho GHN/Ahamove/VNPost mobile.

**A. Màn "Chi tiết vận đơn"**

| # | Tên trường | Loại control | Mô tả |
|---|---|---|---|
| 1 | Logo + "Green Express" + "Mã đơn: {mã}" | Thẻ | Mã đơn Green Express cấp khi tạo thành công |
| 2 | Trạng thái hiện tại | Dòng "›" | Theo bảng trạng thái Mục 2; bấm → màn "Lịch sử giao hàng" |
| 3 | "Cập nhật gần nhất: {HH:mm DD/MM/YYYY}" | Text | Thời điểm cập nhật cuối nhận được từ Green Express |
| 4 | Dịch vụ | Text | Tên dịch vụ Green Express đã chọn khi tạo đơn |
| 5 | Tài xế: tên, SĐT, đánh giá, trạng thái thiết bị | Nhóm thông tin | **Field riêng Green Express** (GHN/VNPost/Ahamove mobile không có) — chỉ hiện khi đơn đã ở trạng thái "Đã gán tài xế" trở lên; trước đó "—" |
| 6 | Mốc thời gian: tạo đơn, giao dự kiến, gán tài xế, hết hạn | Nhóm thông tin | Mốc nào chưa có thì "—" |
| 7 | Người gửi / Người nhận: tên, SĐT, địa chỉ | Thẻ | Người gửi theo địa chỉ lấy hàng mặc định; người nhận theo FR-02 |
| 8 | Danh sách sản phẩm | Danh sách | Theo đơn bán gốc |
| 9 | Kiện hàng: cân nặng, kích thước | Nhóm thông tin | Theo FR-02 |
| 10 | Chi phí: tổng phí, phí dịch vụ, phí COD (nếu có), phí hoàn (nếu có) | Nhóm thông tin | Theo dữ liệu Green Express trả về |
| 11 | COD thu hộ | Text | Theo lựa chọn ở FR-02 |
| 12 | Chân màn — Nút "Xem hành trình" | Button Primary | Đứng ở vị trí nút "In vận đơn" của GHN mobile. Điều kiện hiện và luồng xử lý: FR-04 |
| 13 | Chân màn — Nút "Hủy vận đơn" | Button Secondary | Chỉ bấm được khi điểm lấy hàng chưa "Hoàn tất" (BR-green-010); ngoài điều kiện thì mờ. Bấm → FR-05 |
| 14 | Cuối màn — Nút "Xem đơn hàng" | Button | Điều hướng tới màn Đơn hàng, lọc sẵn đơn gắn với vận đơn |

**B. Màn "Lịch sử giao hàng"**: timeline các lần Green Express cập nhật trạng thái, mới nhất ở trên, kèm thời điểm. Chân màn giữ "Xem hành trình", "Hủy vận đơn".

#### 3.2.2. Luồng xử lý

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Theo dõi trạng thái và tài xế Green Express tập trung trong EasyPOS, hủy khi còn được hủy, xem lại đơn hàng gốc |
| Tác nhân | Hệ thống (nhận webhook từ Green Express); Nhân viên bán hàng/chủ shop (xem) |
| Điều kiện tiên quyết | Đơn đã có vận đơn Green Express (FR-02) |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
|---|---|---|
| 1 | Mở "Chi tiết vận đơn" từ Danh sách vận đơn/Danh sách đơn hàng | Hệ thống gọi lại API chi tiết đơn (kèm tài xế, lộ trình) để làm mới dữ liệu, rồi hiển thị |
| 2 | Bấm dòng trạng thái | Mở "Lịch sử giao hàng" |
| 3 | — (chạy ngầm) | Green Express gửi sự kiện mỗi khi trạng thái đơn/điểm đổi; hệ thống tự cập nhật (khử trùng lặp theo mã sự kiện) |
| 4 | Bấm "Xem đơn hàng" | Mở màn Đơn hàng, lọc sẵn đơn gốc |

**Exception flow – Luồng lỗi (cập nhật trạng thái từ Green Express)**

| Tình huống | Hành động hệ thống |
|---|---|
| Cập nhật trùng lặp | Không tạo dòng lịch sử trùng |
| Cập nhật không khớp đơn nào | Không cập nhật nhầm; ghi nhận riêng để kiểm tra |
| Cập nhật đến sai thứ tự hoặc cũ hơn trạng thái hiện tại | Không làm lùi trạng thái đang hiển thị; vẫn lưu lịch sử theo thời điểm nhận |
| Cập nhật không đến hoặc đến trễ | Giữ trạng thái gần nhất, hiện thời điểm cập nhật cuối; không tự đoán. Lần mở màn sau tự đồng bộ lại qua API |
| Trạng thái chưa có trong bảng | Hiển thị nguyên văn, không tự xếp nhóm |
| Mở màn mà lấy lại chi tiết bị lỗi | Hiện dữ liệu đã lưu lần gần nhất, kèm "Chưa lấy được dữ liệu mới nhất." |

#### 3.2.3. Quy tắc nghiệp vụ

Dùng lại nguyên quy tắc FR-03 web.

| Mã BR | Mô tả |
|---|---|
| BR-green-009 | Trạng thái đơn gom theo 4 nhóm dùng chung các ĐVVC khác: Chờ thanh toán/Đã lên lịch/Đang tìm tài xế/Đã gán tài xế/Đang giao → **Giao đi**; Hoàn tất → **Kết thúc**; Đã hủy → **Hủy**. Green Express không có nhóm "Ngoại lệ" ở cấp đơn — thất bại phản ánh ở cấp điểm (FR-06 web). |

### 3.3 FR-04 – Theo dõi hành trình vận đơn (thay cho "In vận đơn")

#### 3.3.1. Màn hình chức năng

*Chưa có Figma mobile. Theo web FR-04 — giống Ahamove: 3 điểm vào, chỉ hiện khi đơn đang "Giao đi". Khác GHN: không có API in nhãn/label/waybill riêng, link webview thay thế hoàn toàn nghiệp vụ "in vận đơn". Khác Ahamove: chỉ có 1 nguồn link duy nhất (`transport_license`) dùng chung cho cả xem vận đơn và xem hành trình, nên gộp vào đúng 1 nút — Ahamove phải tách 2 nút vì 2 nguồn dữ liệu khác nhau.*

**3 điểm vào** (thao tác 1 chạm, không có bảng field nhập liệu):

| # | Điểm vào | Thành phần | Loại control | Mô tả |
|---|---|---|---|---|
| 1 | Chi tiết vận đơn — chân màn | Nút "Xem hành trình" | Button Primary | Đứng ở vị trí nút "Xem vận đơn" trước đây (mục 3.2.1, dòng 12). Điều kiện hiện: 3.3.3 |
| 2 | Danh sách vận đơn | Icon "Xem hành trình" ở dòng vận đơn | Icon button | Như trên |
| 3 | Chi tiết hóa đơn sau Thanh toán | Nút "Xem hành trình" | Button | Như trên, và chỉ hiện khi chính lần Thanh toán đó vừa tạo đơn Green Express thành công |

#### 3.3.2. Luồng xử lý

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Xem thông tin/hành trình vận đơn Green Express ngay từ app, không cần mở app Green Express |
| Điều kiện tiên quyết | Vận đơn Green Express đã tạo thành công (FR-02), đang ở nhóm "Giao đi" (3.3.3) |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
|---|---|---|
| 1 | Bấm "Xem hành trình" tại 1 trong 3 điểm vào | Gọi API chi tiết đơn, lấy `transport_license` |
| 2 | — | Mở link bằng trình duyệt ngoài của điện thoại, giữ nguyên màn nguồn trên app |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
|---|---|---|---|
| 1a | Đơn không tồn tại/không có quyền xem, hoặc chi tiết đơn không có link | "Không lấy được link theo dõi hành trình." | Không mở link |
| 1b | Lỗi hệ thống/quá thời gian chờ | "Vui lòng thử lại." | Cho thử lại |

#### 3.3.3. Quy tắc nghiệp vụ

Dùng lại nguyên quy tắc FR-04 web.

| Mã BR | Mô tả |
|---|---|
| BR-green-015 | Nút "Xem hành trình" chỉ hiện khi vận đơn đang ở nhóm "Giao đi" (BR-green-009) — ẩn khi đơn chuyển "Kết thúc" hoặc "Hủy". |
| BR-green-016 | Link lấy từ `transport_license`, gọi lại API chi tiết đơn mỗi lần bấm (không cache link cũ). |

> **Chốt (2026-12-02):** Ẩn nút theo đúng BR-green-015 khi đơn "Kết thúc"/"Hủy", không chờ GreenSM xác nhận hạn dùng link.

### 3.4 FR-05 – Hủy đơn hàng có vận đơn Green Express

#### 3.4.1. Màn hình chức năng

Dùng lại luồng hủy đơn hàng sẵn có của app (Lịch sử đơn hàng → "⋮" → sheet "Đơn hàng {mã}" → "Hủy" → hộp xác nhận → thông báo → danh sách), thêm điều kiện hiện nút và cách xử lý kết quả theo FR-05 web.

**2 điểm vào** (chỉ hiện khi vận đơn Green Express ở điều kiện cho phép hủy — điểm lấy hàng chưa "Hoàn tất"):

| # | Thành phần | Tên trường | Loại control | Mô tả |
|---|---|---|---|---|
| 1 | Lịch sử đơn hàng — thẻ đơn | Nút "⋮" → mục "Hủy" ở sheet "Đơn hàng {mã}" | Menu item | Chỉ hiện khi vận đơn Green Express ở trạng thái cho phép hủy; trạng thái khác thì ẩn |
| 2 | Popup "Chi tiết vận đơn" | Nút "Hủy vận đơn" | Button Secondary | Cùng điều kiện; ngoài điều kiện thì mờ (3.2.1, dòng 13) |
| 3 | Popup xác nhận hủy | Textbox "Nhập lý do hủy đơn" + nút "Hủy bỏ"/"Xác nhận hủy" | Dialog | Có ô nhập lý do tự do (khác Ahamove không có ô lý do) — theo đúng field web FR-05. "Xác nhận hủy" khóa ngay khi bấm |

#### 3.4.2. Luồng xử lý

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Hủy đơn hàng đã tạo vận đơn Green Express ngay trên app, trước khi tài xế lấy hàng |
| Tác nhân | Nhân viên bán hàng |
| Điều kiện tiên quyết | Đơn có vận đơn Green Express; điểm lấy hàng chưa ở trạng thái "Hoàn tất" |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
|---|---|---|
| 1 | Chọn "Hủy"/"Hủy vận đơn" | Hiện popup xác nhận, yêu cầu nhập lý do |
| 2 | Nhập lý do, bấm "Xác nhận hủy" | Khóa nút; gửi yêu cầu hủy sang Green Express với lý do đã nhập (mã lý do cố định phía hệ thống — BR-green-011) |
| 3 | — | Green Express xác nhận đã ghi nhận yêu cầu → đơn chuyển "Đã hủy"; toast "Hủy đơn hàng thành công."; chờ webhook xác nhận trạng thái cuối cùng (FR-06 web) |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
|---|---|---|
| 1a | Bấm "Hủy bỏ"/đóng popup trước khi xác nhận | Đóng popup, giữ nguyên đơn hàng và vận đơn, không gọi Green Express |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
|---|---|---|---|
| 2a | Tài xế vừa lấy hàng/trạng thái không còn cho hủy | "Đơn có thể đã đổi trạng thái (tài xế đã lấy hàng). Vui lòng tải lại để kiểm tra." | Không hủy; tự làm mới trạng thái, ẩn lại nút nếu không còn đủ điều kiện |
| 2b | Lỗi hệ thống/mất mạng/quá thời gian chờ | "Không thể hủy đơn lúc này do lỗi kết nối. Vui lòng thử lại sau." | Không hủy; giữ nguyên đơn hàng/vận đơn, cho thử lại |

#### 3.4.3. Quy tắc nghiệp vụ

Dùng lại nguyên quy tắc FR-05 web.

| Mã BR | Mô tả |
|---|---|
| BR-green-010 | Chỉ cho hủy khi điểm lấy hàng chưa "Hoàn tất" — EasyPOS tự chặn ở giao diện (ẩn nút "Hủy đơn"). |
| BR-green-011 | Mã lý do hủy gửi cố định; nội dung lý do là freetext tự do. |

## Open Questions

- [ ] Chưa có thiết kế Figma Mobile cho Green Express — cần UX/PM bổ sung trước khi chốt bố cục màn hình cụ thể (gộp màn nào với màn nào, thứ tự STT theo khung hình).
