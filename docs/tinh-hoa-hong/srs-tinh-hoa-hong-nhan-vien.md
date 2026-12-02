**LỊCH SỬ THAY ĐỔI TÀI LIỆU**

| Ngày thay đổi | Vị trí thay đổi | Người thực hiện | Mô tả thay đổi |
|---|---|---|---|
| 20/10/2026 | Toàn bộ | Nguyễn Thành Trung | Tạo mới tài liệu đặc tả chức năng |
| 02/12/2026 | 4.2.1, 4.2.2, 4.2.3, 4.6.2, 4.6.3, 4.7.1, 4.8.1 | | Bổ sung thiết lập "Cộng tiền thuế vào doanh thu tính hoa hồng" (mặc định Tắt): sửa BR-hoahong-002, BR-hoahong-028, thêm BR-hoahong-034 (cách lấy tiền thuế, giá đã gồm thuế, cửa hàng không kê thuế, trả hàng/hủy/hoàn), cập nhật ví dụ tính và cột Doanh thu báo cáo. Sửa tham chiếu BR sắp xếp ở FR-01 (002 → 001), sửa "3 cấu hình" → "2 cấu hình" |

# **TÀI LIỆU LIÊN QUAN**

| Tên tài liệu | Nguồn/link |
|---|---|
| Figma | https://www.figma.com/design/7yOQ1RJx3slIOkZeT2j7sY/EasyPos---KhanhBui---Design?node-id=11295-67375&t=teCzFUm3ypIPUIIU-0 |
| GPSB | https://app.xmind.com/vBsHdYGE |

# **1. Tổng quan**

## 1.1. Mục đích

Chức năng Tính hoa hồng nhân viên được xây dựng nhằm tự động tính hoa hồng cho nhân viên ngay khi bán dịch vụ, liệu trình và sản phẩm, theo bảng hoa hồng riêng của từng nhân viên và cách tính riêng của từng cửa hàng, giúp chủ tiệm / quản lý không phải tính tay, trả hoa hồng nhanh, đúng và công bằng, và đối chiếu được với doanh thu cửa hàng.

## 1.2. Đối tượng sử dụng

| Role | Mô tả |
|---|---|
| Quản lý cửa hàng | Thiết lập cấu hình và bảng hoa hồng, sửa hoa hồng khi cần, xem báo cáo hoa hồng |
| Thu ngân / nhân viên bán hàng | Chọn nhân viên thực hiện khi bán hàng |

## 1.3. Phạm vi áp dụng

**Loại hình kinh doanh áp dụng: **

_ 8:Nail & Spa

**Nền tảng:** Web/Mobile

## 2.1 Yêu cầu người dùng

| US-ID | Vai trò | Khó khăn hiện tại | Mong muốn | Mục đích |
|---|---|---|---|---|
| US-01 | Quản lý cửa hàng | Chỉ áp được một mức hoa hồng chung cho tất cả nhân viên, không phân biệt người mới và người lâu năm | Trả hoa hồng khác nhau cho từng nhân viên theo tay nghề | Mỗi người nhận đúng mức tương xứng, người giỏi không bị thiệt |
| US-02 | Quản lý cửa hàng | Mỗi tiệm có cách tính riêng (tính trước hay sau giảm giá, chia thợ thế nào) nhưng phần mềm không có, nên phải tính lại bên ngoài | Tính hoa hồng đúng theo cách tiệm vẫn làm | Không phải tính lại bằng tay bên ngoài phần mềm |
| US-04 | Quản lý cửa hàng | Cuối kỳ phải ngồi tính hoa hồng cho từng nhân viên bằng tay, tốn thời gian và dễ sai | Hoa hồng được tính sẵn, không phải tính tay | Đỡ tốn thời gian và không tính sai |
| US-05 | Quản lý cửa hàng | Có đơn gắn nhầm thợ hoặc cần tính khác thường, hiện phải làm lại đơn hoặc tính bù ngoài sổ | Xử lý được các trường hợp ngoại lệ trên chính đơn đó | Không phải làm lại đơn hay tính bù ngoài sổ |
| US-07 | Quản lý cửa hàng | Khó biết kỳ này phải trả cho từng nhân viên bao nhiêu, và khi nhân viên thắc mắc thì khó chỉ ra số đó từ đơn nào | Biết rõ số phải trả cho từng nhân viên và số đó đến từ những đơn nào | Trả đúng, và trả lời được ngay khi nhân viên thắc mắc về hoa hồng |

## 2.2 Luồng xử lý đề xuất

# **3. Danh sách chức năng**

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng | Độ ưu tiên |
|---|---|---|---|---|---|
| FR-01 | Quản lý cửa hàng | Danh sách bảng hoa hồng | Quản lý danh sách bảng hoa hồng | Xem, tìm kiếm, bật/tắt, xóa bảng hoa hồng của từng nhân viên | P1 |
| FR-02 | Quản lý cửa hàng | Thêm/sửa/xóa bảng hoa hồng | Thiết lập bảng hoa hồng cho nhân viên | Chọn nhân viên, thêm sản phẩm áp dụng, đặt mức hoa hồng | P1 |
| FR-03 | Quản lý cửa hàng | Cấu hình hoa hồng | Cấu hình cách tính hoa hồng của cửa hàng | Chọn cơ sở tính, cách chia khi nhiều người, thời điểm ghi nhận, cách xử lý khi đơn thay đổi | P1 |
| FR-04 | Thu ngân, Quản lý cửa hàng | Bán hàng | Chọn nhân viên thực hiện khi bán hàng | Chọn nhân viên cho từng dòng bán, hiển thị hoa hồng dự kiến | P1 |
| FR-05 | Quản lý cửa hàng | Chi tiết đơn hàng | Sửa hoa hồng của đơn | Sửa nhân viên thực hiện hoặc số tiền hoa hồng của dòng bán đã lưu | P2 |
| FR-06 | Quản lý cửa hàng | Báo cáo hoa hồng nhân viên | Báo cáo hoa hồng nhân viên | Xem hoa hồng từng nhân viên theo kỳ, mở chi tiết đến từng đơn | P1 |

# **4. Chi tiết các chức năng**

### 4.1.  Quản lý danh sách bảng hoa hồng

#### 4.1.1. Màn hình chức năng

![image-2026-10-27_10-40-50.png]

| Tên trường | Kiểu dữ liệu | Mô tả | Rule | Xử lý |
|---|---|---|---|---|
| Menu Thiết lập hoa hồng | Menu | Mục con của nhóm Nhân viên trên menu trái | Chỉ hiển thị với người có quyền truy cập chức năng hoa hồng (BR-hoahong-024) | Mở màn Bảng hoa hồng |
| Nút Thiết lập | Button | Nằm bên trái nút Thêm bảng hoa hồng, có biểu tượng bánh răng |  | Mở popup Thiết lập hoa hồng và thưởng |
| Nút Thêm bảng hoa hồng | Button | Tạo bảng hoa hồng mới |  | Mở màn Thêm bảng hoa hồng 42 |
| Ô tìm kiếm | Text Input | Tìm bảng hoa hồng theo tên bảng | Placeholder "Nhập tên bảng hoa hồng". Tìm theo dạng chứa từ khóa, không phân biệt hoa thường và dấu. Thực hiện khi nhấn Enter hoặc nút Tìm kiếm | Lọc lại danh sách theo từ khóa |
| Nút Tìm kiếm | Button | Thực hiện tìm kiếm |  | Lọc lại danh sách theo từ khóa và bộ lọc đang chọn |
| Danh sách bảng hoa hồng | Grid | Danh sách bảng hoa hồng của chi nhánh đang chọn | Sắp xếp theo thời gian tạo giảm dần (BR-hoahong-001) |  |
| ↳ STT | Text | Số thứ tự | Đánh số liên tục |  |
| ↳ Tên bảng hoa hồng | Text | Tên của bảng |  |  |
| ↳ Thao tác Sửa | Icon Button | Sửa bảng | Chỉ hiển thị với người có quyền thiết lập hoa hồng (BR-hoahong-024) | Mở màn Chi tiết bảng hoa hồng (FR-02) |
| ↳ Thao tác Xóa | Icon Button | Xóa bảng, khi rê chuột đổi sang màu đỏ | Chỉ hiển thị với người có quyền thiết lập hoa hồng (BR-hoahong-024) | Mở popup xác nhận xóa bảng hoa hồng (FR-03) |
| Tổng | Text | Tổng số bảng thỏa điều kiện tìm kiếm và lọc | Hiển thị số bản ghi tìm thấy, không phải toàn bộ |  |
| Chọn số bản ghi hiển thị | Select | Số bảng trên mỗi trang | Giá trị: 10, 20, 30, 40, 50 bản ghi. Mặc định: 50 | Tải lại danh sách, về trang 1 |
| Phân trang | Pagination | Chuyển trang, hiển thị tối đa 7 số trang | Có 1 trang thì khóa nút trước và sau. Ở trang đầu khóa nút trước, ở trang cuối khóa nút sau | Chuyển sang trang được chọn |

#### 4.1.2. Luồng xử lý

| Hạng mục | Mô tả |
|---|---|
| Mục đích UC | Quản lý xem, tìm kiếm và quản lý các bảng hoa hồng của cửa hàng |
| Điều kiện kích hoạt | Người dùng có quyền truy cập chức năng hoa hồng (BR-hoahong-024) và vào menu Nhân viên > Thiết lập hoa hồng |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
|---|---|---|
| 1 | Chọn menu Hoa hồng nhân viên | Hiển thị màn Bảng hoa hồng.<br>Trả danh sách bảng của chi nhánh đang chọn |
| 2 | Nhập từ khóa và nhấn Enter hoặc nút Tìm kiếm | Hiển thị danh sách đã lọc theo tên bảng |
| 3 | Nhấn nút Thêm bảng hoa hồng, biểu tượng Sửa hoặc biểu tượng Xóa | Mở màn Thêm bảng hoa hồng hoặc Chi tiết bảng hoa hồng (FR-02), hoặc popup xác nhận xóa bảng hoa hồng (FR-03) |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
|---|---|---|
| 1a | Chi nhánh chưa có bảng hoa hồng nào | Hiển thị "Chưa có bảng hoa hồng nào trong hệ thống" |
| 2a | Không có bảng nào khớp từ khóa hoặc bộ lọc | Hiển thị "Không có dữ liệu" |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
|---|---|---|---|
| 1b | Người dùng không có quyền | "Bạn không có quyền truy cập chức năng này" | Từ chối, không trả dữ liệu |

#### 4.1.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
|---|---|
| BR-hoahong-001 | Danh sách bảng hoa hồng mặc định sắp xếp theo thời gian tạo giảm dần (bảng mới nhất ở trên). |
| BR-hoahong-024 | Quyền hoa hồng gồm Thiết lập hoa hồng, Xem hoa hồng trên đơn, Sửa hoa hồng, Xem báo cáo hoa hồng. Mặc định chỉ vai trò Quản lý cửa hàng có đủ các quyền. |

### 4.2. FR-02 – Thiết lập cách ghi nhận doanh thu tính hoa hồng

#### 4.2.1. Màn hình chức năng

![image-2026-10-23_11-47-41.png]

Không có màn riêng và không có mục menu riêng: chức năng là **một nút "Thiết lập" trên màn Bảng hoa hồng (FR-01)**, mở popup nhỏ.

| Tên trường | Kiểu dữ liệu | Mô tả | Rule | Xử lý |
|---|---|---|---|---|
| Nút Thiết lập (màn FR-01) | Button | Mở popup thiết lập hoa hồng và thưởng | Nằm bên trái nút Thêm bảng hoa hồng ở đầu màn. Chỉ hiển thị với người có quyền thiết lập hoa hồng (BR-hoahong-024) | Mở popup Thiết lập hoa hồng và thưởng |

**Popup Thiết lập hoa hồng** — hiển thị khi nhấn nút Thiết lập.

| Tên trường | Kiểu dữ liệu | Mô tả | Rule | Xử lý |
|---|---|---|---|---|
| Cách ghi nhận doanh thu để tính hoa hồng và thưởng | Radio group | Cơ sở doanh thu dùng để tính hoa hồng % của dòng bán | Giá trị: Doanh thu trước giảm giá, Doanh thu sau giảm giá. Hiển thị lựa chọn đang áp dụng, mặc định Doanh thu sau giảm giá. Áp dụng chung cho cửa hàng | Đổi lựa chọn trong popup, chưa lưu |
| Cộng tiền thuế vào doanh thu tính hoa hồng | Toggle | Cộng tiền thuế GTGT của dòng (cửa hàng thu hộ Nhà nước) vào cơ sở doanh thu tính hoa hồng % | Nằm ngay dưới nhóm Cách ghi nhận doanh thu. Mặc định Tắt. Áp dụng chung cho cửa hàng, dùng được với cả hai cách ghi nhận doanh thu. Đổi thiết lập chỉ áp dụng cho đơn ghi nhận hoa hồng sau đó (BR-hoahong-002, BR-hoahong-034) | Đổi trạng thái trong popup, chưa lưu |
| Nút đóng | Icon Button | Đóng popup |  | Đóng popup, không lưu |
| Nút Hủy bỏ | Button | Đóng popup không lưu |  | Đóng popup, không lưu |
| Nút Lưu | Button | Lưu thiết lập |  | Xem luồng xử lý |

#### 4.2.2. Luồng xử lý

| Hạng mục | Mô tả |
|---|---|
| Mục đích UC | Quản lý chọn doanh thu nào làm cơ sở tính hoa hồng và có cộng tiền thuế hay không, phù hợp cách cửa hàng đang tính cho nhân viên |
| Điều kiện kích hoạt | Người dùng có quyền thiết lập hoa hồng (BR-hoahong-024) |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
|---|---|---|
| 1 | Nhấn nút Thiết lập ở màn Bảng hoa hồng (FR-01) | Mở popup Thiết lập hoa hồng và thưởng với lựa chọn đang áp dụng (mặc định Doanh thu sau giảm giá, Cộng tiền thuế: Tắt) |
| 2 | Chọn cách ghi nhận doanh thu khác và/hoặc bật/tắt Cộng tiền thuế, nhấn Lưu | Lưu thiết lập. FE: Đóng popup, hiển thị toast "Cập nhật thành công!" |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
|---|---|---|
| 2a | Nhấn Lưu khi chưa đổi lựa chọn nào | Đóng popup, không lưu, không hiển thị thông báo |
| 2b | Nhấn Hủy bỏ hoặc nút đóng | Đóng popup, không lưu |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
|---|---|---|---|
| 2c | Người dùng không có quyền | "Bạn không có quyền thiết lập hoa hồng" | Từ chối, không lưu |
| 2d | Lỗi hệ thống | "Không thể lưu thiết lập. Vui lòng thử lại" | Không lưu, giữ lựa chọn cũ |

#### 4.2.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
|---|---|
| BR-hoahong-002 | Cơ sở doanh thu để tính hoa hồng % của dòng bán theo thiết lập của cửa hàng, mặc định Doanh thu sau giảm giá:<br>(1) Doanh thu trước giảm giá: giá bán của dòng trên đơn, chưa trừ giảm giá và khuyến mại;<br>(2) Doanh thu sau giảm giá: giá bán của dòng sau khi trừ giảm giá và khuyến mại<br>Giá bán ở (1), (2) là giá chưa thuế. Nếu cửa hàng bật "Cộng tiền thuế vào doanh thu tính hoa hồng", cơ sở doanh thu được cộng thêm tiền thuế của dòng theo BR-hoahong-034; dòng không có thuế giữ nguyên cách tính.<br>Hoa hồng mức VNĐ không phụ thuộc các thiết lập này. Đổi thiết lập chỉ áp dụng cho đơn ghi nhận hoa hồng sau đó |
| BR-hoahong-034 | Tiền thuế của dòng dùng để tính hoa hồng:<br>(1) Lấy đúng số thuế GTGT đã tính trên đơn = thuế suất × giá trị dòng sau giảm giá. Hệ thống không tính lại thuế theo giá trước giảm giá, kể cả khi cửa hàng chọn Doanh thu trước giảm giá;<br>(2) Sản phẩm có giá đã gồm thuế: đơn giá chưa thuế = giá đã gồm thuế ÷ (1 + thuế suất), tiền thuế = giá đã gồm thuế − giá chưa thuế. Khi bật cộng thuế, cơ sở doanh thu bằng đúng giá đã gồm thuế, không cộng thuế lần nữa; khi tắt, cơ sở doanh thu là giá chưa thuế;<br>(3) Dòng không có tiền thuế trên đơn (sản phẩm không cài thuế hoặc cửa hàng không kê thuế trên đơn) thì tiền thuế = 0, bật hay tắt thiết lập đều cho cùng kết quả;<br>(4) Trả hàng, hủy, hoàn: hoa hồng điều chỉnh giảm theo tỷ lệ số lượng bị trả, tính trên cơ sở doanh thu đã chốt lúc bán (gồm thuế nếu lúc bán có cộng), không phụ thuộc thiết lập hiện tại. |

### 4.3. FR-03 – Thêm mới và sửa bảng hoa hồng

![image-2026-10-27_10-26-40.png]![image-2026-10-27_14-16-46.png]

![image-2026-11-13_13-55-33.png]

#### 4.3.1. Màn hình chức năng

| Tên trường | Kiểu dữ liệu | Mô tả | Rule | Xử lý |
|---|---|---|---|---|
| Nút quay lại | Icon Button | Quay về danh sách bảng hoa hồng | Nằm bên trái tiêu đề màn hình | Quay về FR-01, không lưu thay đổi đang nhập |
| Tiêu đề màn hình | Label | Tên màn hình | "Thêm bảng hoa hồng" khi thêm mới, "Chi tiết bảng hoa hồng" khi sửa |  |
| Khối Thông tin chung | Section | Nhóm thông tin định danh của bảng | Tiêu đề khối "Thông tin chung". Chỉ có một trường là Tên bảng hoa hồng |  |
| ↳ Tên bảng hoa hồng | Text Input | Tên định danh của bảng | Nhãn có dấu * (bắt buộc). Placeholder "Nhập tên bảng hoa hồng".<br>Tối đa 50 ký tự, hiển thị bộ đếm dạng n/50 ở cuối ô.<br>Không trùng với bảng khác trong cùng chi nhánh, không phân biệt hoa thường . <br>Khi sửa, hiển thị tên hiện có. Nút Lưu bị khóa khi tên trống | Cập nhật bộ đếm khi nhập |
| ↳ Nhân viên áp dụng | Multi Select | Các nhân viên áp dụng bảng này | Nằm dưới Tên bảng hoa hồng, rộng hết chiều ngang.<br>Nhân viên đã chọn hiện dạng thẻ có nút X.<br>Nếu chọn nhân viên đã có mặt ở bảng khác - Dòng cảnh báo màu đỏ dưới ô khi có nhân viên đang ở bảng khác. | Từng dòng hiển thị : <br>Tên - SĐT - Đang áp dụng: [Tên bảng hoa hồng hiện tại] |
| Ô tìm kiếm sản phẩm | Text Input | Tìm sản phẩm theo mã hoặc tên | Nằm đầu thanh công cụ, căn sát trái. Placeholder "Nhập mã, tên sản phẩm". Tìm theo dạng chứa từ khóa, không phân biệt hoa thường và dấu. Thực hiện khi nhấn Enter hoặc nút Tìm kiếm | Lọc lại danh sách sản phẩm |
| Nhóm sản phẩm | Select | Lọc theo nhóm sản phẩm | Giá trị: Tất cả nhóm sản phẩm và các nhóm sản phẩm của cửa hàng. Mặc định: Tất cả nhóm sản phẩm | Lọc lại danh sách |
| Nút Tìm kiếm | Button | Thực hiện tìm kiếm |  | Lọc theo từ khóa và nhóm đang chọn, về trang 1 |
| Thanh chọn hàng loạt | Section | Hiển thị số sản phẩm đang chọn và thao tác hàng loạt | Nằm cùng hàng với ô tìm kiếm, ngay sau nút Tìm kiếm. Chỉ hiển thị khi đang chọn ít nhất một sản phẩm. Gồm, từ trái sang phải: liên kết Bỏ chọn tất cả, khung "Đã chọn: n" kèm nút X, biểu tượng Chỉnh sửa hoa hồng |  |
| ↳ Liên kết Bỏ chọn tất cả | Link | Bỏ chọn mọi sản phẩm | Màu đỏ, gạch chân | Bỏ tích, gỡ các sản phẩm khỏi bảng |
| ↳ Số sản phẩm đã chọn | Label | Số sản phẩm đang chọn | Dạng "Đã chọn: n" kèm nút X bên cạnh | Nút X: như liên kết Bỏ chọn tất cả |
| ↳ Biểu tượng Chỉnh sửa hoa hồng | Icon Button | Mở popup Chỉnh sửa hoa hồng cho các sản phẩm đang chọn | Biểu tượng bút. Rê chuột hiện chú thích "Chỉnh sửa hoa hồng" | Mở popup Chỉnh sửa hoa hồng |
| Danh sách sản phẩm | Grid | Toàn bộ sản phẩm, dịch vụ, liệu trình, combo của cửa hàng | Hiển thị tất cả sản phẩm, không cần cuộn ngang. Cột theo thứ tự: ô chọn, Mã sản phẩm, Tên sản phẩm, Loại sản phẩm, Giá nhập, Giá bán, Hoa hồng. Khi sửa, các sản phẩm đã thuộc bảng được tích sẵn. Không có sản phẩm khớp bộ lọc thì hiển thị "Không có dữ liệu" |  |
| ↳ Ô chọn tất cả | Checkbox | Chọn hoặc bỏ chọn tất cả sản phẩm đang hiển thị theo bộ lọc | Nằm ở tiêu đề cột đầu tiên | Chọn tất cả các sản phẩm để thực hiện nhiều thao tác |
| ↳ Ô chọn từng dòng | Checkbox | Chọn sản phẩm áp dụng cho bảng |  | Chọn sản phẩm để thực hiện thao tác |
| ↳ Mã sản phẩm | Text | Mã sản phẩm | Màu nhấn |  |
| ↳ Tên sản phẩm | Text | Tên sản phẩm | Căn trái |  |
| ↳ Loại sản phẩm | Text | Loại của sản phẩm | Giá trị: Dịch vụ, Liệu trình, Combo, Sản phẩm |  |
| ↳ Giá nhập | Number | Giá nhập của sản phẩm | Định dạng chấm phân cách hàng nghìn, căn phải |  |
| ↳ Giá bán | Number | Giá bán niêm yết của sản phẩm | Định dạng chấm phân cách hàng nghìn, căn phải |  |
| ↳ Hoa hồng | Button dạng ô nhập | Mức hoa hồng của sản phẩm trong bảng | Căn phải, chữ màu đen. Hiển thị ở mọi dòng và luôn bấm được. Dòng chưa có giá trị hiển thị "0". Dòng đã giá trị hiển thị mức hiện có, dạng "5%" hoặc "50.000đ". Ô đang mở popover có viền nhấn | Mở popover Mức hoa hồng áp dụng của dòng đó. Nếu dòng chưa tích, lưu mức xong thì dòng được tích chọn |
| Popover Mức hoa hồng áp dụng | Popover | Đặt mức hoa hồng cho một sản phẩm | Mở ngay dưới ô Hoa hồng được bấm, canh phải theo ô, mở lên trên nếu không đủ chỗ phía dưới. Không có thanh tiêu đề riêng. Nhãn "Mức hoa hồng áp dụng", ô nhập và nút chọn %, VNĐ nằm chung một dòng. Đóng khi bấm Hủy, Lưu, Esc hoặc bấm ra ngoài |  |
| ↳ Mức hoa hồng áp dụng | Number | Mức hoa hồng của sản phẩm | Bắt buộc. <br> Kiểu %: từ 0 đến 100, tối đa 2 chữ số thập phân.<br>Kiểu VNĐ: số nguyên không âm và nhỏ hơn hoặc bằng Giá bán của sản phẩm trên dòng đó.<br>Mặc định: mức hiện tại của dòng, dòng chưa tích thì mở với 0 |  |
| ↳ Nút Hủy | Button | Đóng popover không đổi mức |  | Đóng popover, mức của sản phẩm không đổi |
| ↳ Nút Lưu | Button | Lưu mức hoa hồng | Màu nhấn | Kiểm tra giá trị, cập nhật mức của sản phẩm, đóng popover |
| Tổng | Text | Tổng số sản phẩm thỏa bộ lọc | Dạng "Tổng: n", nằm dưới bảng, bên trái |  |
| Chọn số bản ghi hiển thị | Select | Số sản phẩm mỗi trang | Giá trị: 10, 20, 30, 40, 50 bản ghi. Mặc định: 50 | Tải lại danh sách, về trang 1 |
| Phân trang | Pagination | Chuyển trang | Có 1 trang thì khóa nút trước và sau. Ở trang đầu khóa nút trước, ở trang cuối khóa nút sau | Chuyển sang trang được chọn |
| Thanh nút cuối màn hình | Section | Nhóm bộ đếm và các nút thao tác | Cố định ở cuối màn hình, luôn hiển thị khi cuộn |  |
| ↳ Nút Thoát | Button | Thoát không lưu | Thứ tự các nút từ trái sang phải: Thoát, Xóa bảng hoa hồng, Lưu | Quay về FR-01, không lưu thay đổi |
| ↳ Nút Xóa bảng hoa hồng | Button | Xóa bảng đang sửa | Chỉ hiển thị khi sửa bảng đã có. Màu đỏ. Chỉ hiển thị với người có quyền thiết lập hoa hồng | Mở popup xác nhận xóa bảng hoa hồng (FR-04) |
| ↳ Nút Lưu | Button | Lưu bảng | Màu nhấn. Khóa khi Tên bảng hoa hồng trống | Xem luồng xử lý |

**Thông báo lỗi và kiểm tra dữ liệu**

| Trường | Điều kiện lỗi | Thông báo hiển thị |
|---|---|---|
| Tên bảng hoa hồng | Trùng tên bảng khác trong cùng chi nhánh khi nhấn Lưu | "Tên bảng hoa hồng đã tồn tại" |
| Giá trị hoa hồng | Để trống | "Vui lòng nhập giá trị hoa hồng" |
| Giá trị hoa hồng | Kiểu % và giá trị lớn hơn 100 hoặc sai định dạng | "Phần trăm hoa hồng không được lớn hơn 100%" |
| Giá trị hoa hồng | Âm | "Giá trị hoa hồng không được âm" |
| Giá trị hoa hồng | Kiểu VNĐ và giá trị không hợp lệ | "Giá trị hoa hồng không hợp lệ" |
| Danh sách sản phẩm | Có sản phẩm đã tích với mức hoa hồng không hợp lệ khi nhấn Lưu | "Vui lòng nhập hoa hồng hợp lệ cho các sản phẩm đã chọn" (toast lỗi) |

Khi còn lỗi, nút Lưu không lưu dữ liệu. Lỗi giá trị hiển thị ngay dưới ô nhập trong popover.

#### 4.3.2. Luồng xử lý

| Hạng mục | Mô tả |
|---|---|
| Mục đích UC | Quản lý tạo hoặc sửa một bảng hoa hồng: tên và mức hoa hồng của các sản phẩm áp dụng. |
| Điều kiện kích hoạt | Người dùng có quyền thiết lập hoa hồng (BR-hoahong-024) và nhấn Thêm bảng hoa hồng hoặc biểu tượng Sửa ở FR-01 |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
|---|---|---|
| 1 | Nhấn nút Thêm bảng hoa hồng ở FR-01 | Mở màn Thêm bảng hoa hồng với tên trống, chưa có sản phẩm nào |
| 2 | Nhấn nút Thêm sản phẩm, chọn các sản phẩm trong popup (đổi mức hoa hồng của từng dòng nếu cần) rồi nhấn Lưu | Đóng popup, danh sách chỉ hiển thị các sản phẩm đã chọn với mức mặc định (BR-hoahong-006), cập nhật bộ đếm "Đã chọn n/N sản phẩm" |
| 3 | Bấm vào ô Hoa hồng của một sản phẩm | Mở popover Mức hoa hồng áp dụng tại dòng đó |
| 4 | Chọn loại hoa hồng, nhập giá trị, nhấn Lưu trên popover | Kiểm tra giá trị. FE: Cập nhật mức của sản phẩm, đóng popover |
| 5 | Nhấn nút Lưu | Kiểm tra mức hoa hồng, tạo bảng thuộc chi nhánh đang chọn . FE: Quay về FR-01, hiển thị toast "Thêm mới bảng hoa hồng thành công", bảng mới nằm trên cùng |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
|---|---|---|
| 1a | Nhấn biểu tượng Sửa ở một bảng trong FR-01 | Mở màn Chi tiết bảng hoa hồng với tên và danh sách các sản phẩm đã thuộc bảng cùng mức hoa hồng hiện có |
| 3a | Nhấn Xóa ở một dòng sản phẩm | Gỡ sản phẩm khỏi danh sách, giữ lại mức đã đặt trong lần chỉnh sửa này (BR-hoahong-006) |
| 3b | Trong popup Thêm sản phẩm, tích ô chọn tất cả | Chọn mọi sản phẩm đang hiển thị theo bộ lọc |
| 3c | Nhấn Thoát hoặc nút đóng popup Thêm sản phẩm | Đóng popup, không thêm sản phẩm nào |
| 5a | Tích ô chọn tất cả (hoặc chọn từng dòng), rồi nhấn biểu tượng Chỉnh sửa hoa hồng trên thanh chọn hàng loạt | Tích chọn chỉ hiển thị thanh chọn hàng loạt. Khi nhấn biểu tượng mới mở popup Chỉnh sửa hoa hồng cho các sản phẩm đang chọn |
| 5b | Chọn loại hoa hồng, nhập giá trị, nhấn Lưu trên popup Chỉnh sửa hoa hồng | Kiểm tra giá trị<br>Ghi đè mức cho mọi sản phẩm đang chọn , đóng popup, hiển thị toast "Đã cập nhật hoa hồng cho n sản phẩm" |
| 3d | Trong popup, bấm ô Hoa hồng của một dòng, đặt mức rồi nhấn Lưu trên popover | Dòng đó mang mức vừa đặt và được tích chọn |
| 2a | Đổi Hoa hồng mặc định khi danh sách đã có sản phẩm | Không đổi mức của các sản phẩm đã có, chỉ áp dụng cho sản phẩm thêm sau (BR-hoahong-006) |
| 5d | Nhấn nút đóng của popover, Esc hoặc bấm ra ngoài | Đóng popover, không đổi mức |
| 6a | Đang sửa bảng, nhấn Lưu | Cập nhật tên, sản phẩm và mức hoa hồng, giữ nguyên trạng thái. Thay đổi chỉ áp dụng cho đơn ghi nhận sau (BR-hoahong-009). Quay về FR-01, hiển thị toast "Cập nhật thành công!" |
| 6b | Nhấn nút Thoát hoặc nút quay lại | Quay về FR-01, không lưu |
| 6c | Đang sửa bảng, nhấn nút Xóa bảng hoa hồng | Mở popup xác nhận xóa (FR-04) |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
|---|---|---|---|
| 5c | Giá trị hoa hồng không hợp lệ | Theo bảng thông báo lỗi ở mục 4.3.1 | Không đóng popover |
| 6d | Tên trùng bảng khác trong cùng chi nhánh | "Tên bảng hoa hồng đã tồn tại" | Không lưu |
| 6e | Có sản phẩm đã thêm với mức hoa hồng không hợp lệ | "Vui lòng nhập hoa hồng hợp lệ cho các sản phẩm đã chọn" | Không lưu |
| 6f | Người dùng không có quyền | "Bạn không có quyền thiết lập hoa hồng" | BE: Từ chối, không lưu |
| 6g | Lỗi hệ thống | "Không thể lưu bảng hoa hồng. Vui lòng thử lại" | Không lưu |

#### 4.3.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
|---|---|
| BR-hoahong-007 | "Áp dụng cho tất cả sản phẩm" ghi đè loại và giá trị hoa hồng cho mọi sản phẩm đang được tích trong bảng, không phụ thuộc bộ lọc và phân trang đang hiển thị. Sản phẩm chưa tích không bị đổi. |

### 4.4. FR-04 – Xóa bảng hoa hồng

#### 4.4.1. Màn hình chức năng

![image-2026-10-27_11-22-21.png]

Hai đường vào: biểu tượng **Xóa** ở một dòng của FR-01, và nút **Xóa bảng hoa hồng** trên màn Chi tiết bảng hoa hồng (FR-03).

**Popup xác nhận xóa bảng hoa hồng.**

| Tên trường | Kiểu dữ liệu | Mô tả | Rule | Xử lý |
|---|---|---|---|---|
| Tiêu đề | Label | "Xác nhận xóa" |  |  |
| Nội dung | Label | Hỏi xác nhận xóa | "Các nhân viên trong bảng này sẽ không còn được áp dụng hoa hồng." |  |
| Nút X | Icon Button | Xác nhận xóa |  | Đóng popup, không xóa |
| Nút Hủy bỏ | Button | Hủy thao tác |  | Đóng popup, không xóa |
| Nút Xóa | Button | Xác nhận xóa | Màu đỏ | Xóa bảng, đóng popup, tải lại danh sách |

#### 4.4.2. Luồng xử lý

| Hạng mục | Mô tả |
|---|---|
| Mục đích UC | Quản lý xóa một bảng hoa hồng không còn dùng |
| Điều kiện kích hoạt | Người dùng có quyền thiết lập hoa hồng và nhấn Xóa ở FR-01 hoặc nút Xóa bảng hoa hồng ở FR-03 |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
|---|---|---|
| 1 | Nhấn biểu tượng Xóa ở một dòng hoặc nút Xóa bảng hoa hồng ở màn Chi tiết | Hiển thị popup xác nhận xóa với tên bảng |
| 2 | Nhấn nút Xóa trên popup | Kiểm tra quyền, xóa bảng, đưa các nhân viên của bảng về chưa áp dụng bảng nào, giữ nguyên hoa hồng đã chốt trên đơn |
| 3 |  | Đóng popup, quay về FR-01 nếu mở từ màn Chi tiết, hiển thị toast "Xóa bảng hoa hồng thành công" và tải lại danh sách |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
|---|---|---|
| 2a | Nhấn nút Hủy bỏ hoặc nút đóng của popup | Đóng popup, không xóa. Nếu mở từ màn Chi tiết thì ở lại màn đó, dữ liệu đang nhập giữ nguyên |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
|---|---|---|---|
| 2c | Người dùng không có quyền | "Bạn không có quyền xóa bảng hoa hồng" | Từ chối, không xóa |
| 2e | Lỗi hệ thống | "Không thể xóa bảng hoa hồng. Vui lòng thử lại" | Không xóa, giữ nguyên dữ liệu |

4.6. FR-06 – Chọn nhân viên thực hiện khi bán hàng

#### 4.6.1. Màn hình chức năng

![image-2026-10-27_8-3-41.png]

Chọn nhanh bằng cách : Chọn dropdown bên ngoài để gắn nhanh nhân viên

Muốn xem chi tiết hoặc chỉnh sửa : Dùng lại trường **Nhân viên phục vụ** đã có trong drawer **Chi tiết sản phẩm** của màn Bán hàng (mở khi nhấn vào dòng bán). Không thêm trường mới để chọn nhân viên. Tên nhân viên đã chọn hiện sẵn ngay dưới tên sản phẩm trên dòng bán. Bảng dưới chỉ nêu phần thêm hoặc đổi cho hoa hồng.

| Tên trường | Kiểu dữ liệu | Mô tả | Rule | Xử lý |
|---|---|---|---|---|
| Nhân viên phục vụ (drawer Chi tiết sản phẩm) | Select | Nhân viên làm sản phẩm, dịch vụ hoặc liệu trình của dòng bán, cũng là người được tính hoa hồng | Có sẵn. Chỉ chọn 1 nhân viên cho mỗi dòng. Chỉ liệt kê nhân viên đang hoạt động và thuộc chi nhánh đang bán (BR-hoahong-014). | Cập nhật Hoa hồng dự kiến |

#### 4.6.2. Luồng xử lý

| Hạng mục | Mô tả |
|---|---|
| Mục đích UC | Ghi nhận ai thực hiện từng dòng bán để tính hoa hồng |
| Điều kiện kích hoạt | Người dùng đang lập đơn trên màn Bán hàng có ít nhất một dòng bán |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
|---|---|---|
| 1 | Thêm sản phẩm, dịch vụ hoặc liệu trình vào đơn | Hiển thị dòng bán kèm tên nhân viên phục vụ như hiện nay |
| 2 | Nhấn vào dòng bán, chọn Nhân viên phục vụ trong drawer Chi tiết sản phẩm | Hiển thị khối hoa hồng với Kiểu hoa hồng và mức lấy từ bảng của nhân viên, kèm Hoa hồng nhân viên tính theo cấu hình ở FR-02 (cách ghi nhận doanh thu và Cộng tiền thuế) |
| 3 | Nhấn Lưu trong drawer | Đóng drawer, dòng bán hiển thị nhân viên đã chọn |
| 4 | Thanh toán đơn | Kiểm tra nhân viên hợp lệ, lưu nhân viên phục vụ của từng dòng và tính, chốt hoa hồng |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
|---|---|---|
| 2a | Để trống Nhân viên phục vụ | Dòng không có hoa hồng (BR-hoahong-014) |
| 2b | Chọn lại nhân viên khác trên cùng dòng | Nhân viên mới thay nhân viên cũ |
| 3a | Nhấn Hủy bỏ hoặc nút đóng drawer | Đóng drawer, giữ nhân viên cũ của dòng |
| 4a | Đổi thiết lập cơ sở doanh thu hoặc Cộng tiền thuế ở FR-02 khi đơn đang lập | Dùng thiết lập tại thời điểm thanh toán |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
|---|---|---|---|
| 4b | Nhân viên đã bị ngừng hoạt động hoặc đã bị gỡ khỏi chi nhánh trước khi thanh toán | "Nhân viên không còn hoạt động " | BE: Không lưu đơn |

#### 4.6.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
|---|---|
| BR-hoahong-014 | Mỗi dòng bán có tối đa một nhân viên thực hiện, là nhân viên đang hoạt động và thuộc chi nhánh đang bán. Dòng không có nhân viên thực hiện thì không phát sinh hoa hồng. |
| BR-hoahong-028 | Hoa hồng của dòng tính theo cấu hình cách ghi nhận doanh thu của cửa hàng ở FR-02.<br>Kiểu Theo phần trăm: hoa hồng = cơ sở doanh thu của dòng × % hoa hồng.<br> Kiểu Theo giá trị: hoa hồng = giá trị × số lượng, không phụ thuộc cấu hình.<br>Cơ sở doanh thu của dòng: (1) Doanh thu trước giảm giá = đơn giá chưa thuế × số lượng; (2) Doanh thu sau giảm giá = đơn giá chưa thuế × số lượng − giảm giá của dòng.<br>Nếu bật Cộng tiền thuế ở FR-02: cơ sở doanh thu = (1) hoặc (2) + tiền thuế của dòng (BR-hoahong-034). |
| BR-hoahong-029 | Người dùng được sửa Kiểu hoa hồng và mức hoa hồng của dòng ngay trong drawer Chi tiết sản phẩm. Mức đã sửa thay cho mức trong bảng và chỉ áp dụng cho dòng đó, không đổi bảng hoa hồng. Hoa hồng chốt theo mức đã sửa (FR-07). Quyền sửa mức và giới hạn mức tối đa cần chốt |

**Ví dụ tính theo 2 cấu hình (FR-02)**

Dòng bán: Sơn gel tay, đơn giá bán 150.000đ, giá bán 150.000đ, số lượng 1, giảm giá 30.000đ, nhân viên có bảng với mức 15%.

| Cấu hình ở FR-02 | Cơ sở doanh thu | Hoa hồng nhân viên |
|---|---|---|
| Doanh thu trước giảm giá | 150.000đ | 150.000 × 15% = 22.500đ |
| Doanh thu sau giảm giá (mặc định) | 150.000 − 30.000 = 120.000đ | 120.000 × 15% = 18.000đ |

Cùng dòng bán đó nhưng mức là Theo giá trị 30.000đ: hoa hồng là 30.000đ × 1 = 30.000đ ở cả 2 cấu hình và không phụ thuộc Cộng tiền thuế.

Ví dụ khi đơn giá bán khác giá bán: đơn giá bán 100.000đ, giá bán 150.000đ, số lượng 2, giảm giá 20.000đ, mức 10%: trước giảm giá = 200.000 × 10% = 20.000đ; sau giảm giá = 180.000 × 10% = 18.000đ;

**Ví dụ có thuế (Cộng tiền thuế ở FR-02)**

Dòng bán: Sơn gel tay, số lượng 1, giảm giá 30.000đ, thuế GTGT 8%, mức 15%. Tiền thuế trên đơn = (150.000 − 30.000) × 8% = 9.600đ (BR-hoahong-034).

| Giá nhập trên sản phẩm | Cách ghi nhận doanh thu | Tắt Cộng tiền thuế | Bật Cộng tiền thuế |
|---|---|---|---|
| 150.000đ chưa thuế | Sau giảm giá (mặc định) | 120.000 × 15% = 18.000đ | (120.000 + 9.600) × 15% = 19.440đ |
| 150.000đ chưa thuế | Trước giảm giá | 150.000 × 15% = 22.500đ | (150.000 + 9.600) × 15% = 23.940đ |
| 108.000đ đã gồm thuế 8%, không giảm giá | Sau giảm giá (mặc định) | 100.000 × 15% = 15.000đ | 108.000 × 15% = 16.200đ |
| 120.000đ, sản phẩm không cài thuế | Sau giảm giá (mặc định) | (120.000 − 30.000) × 15% = 13.500đ | 13.500đ (tiền thuế = 0) |

Trả hàng: dòng 2 sản phẩm đã chốt hoa hồng 38.880đ (đã gồm phần thuế), khách trả 1 → điều chỉnh −19.440đ, kể cả khi cửa hàng đã tắt Cộng tiền thuế sau đó.

### 4.7. FR-07 – Báo cáo hoa hồng nhân viên

#### 4.7.1. Màn hình chức năng

**Popup chọn đầu vào báo cáo**

![image-2026-10-23_14-32-45.png]![image-2026-10-23_14-33-55.png]![image-2026-10-23_14-35-37.png]

| Tên trường | Kiểu dữ liệu | Mô tả | Rule | Xử lý |
|---|---|---|---|---|
| Tiêu đề | Label | "Báo cáo hoa hồng nhân viên" | Nền xanh, có nút đóng | Nút đóng: như nút Thoát |
| Chọn chi nhánh | Select | Chi nhánh cần xem báo cáo | Giá trị: các chi nhánh người dùng được phép truy cập. Mặc định: chi nhánh đang chọn ở thanh trên cùng | Đổi chi nhánh thì đặt lại Chọn nhân viên về Tất cả nhân viên |
| Kỳ báo cáo | Date Range Picker | Khoảng ngày cần xem báo cáo | Một ô duy nhất, biểu tượng lịch ở đầu ô, hiển thị khoảng ngày dạng "dd/mm/yyyy - dd/mm/yyyy". Mặc định: Tháng này, tức từ ngày 01 của tháng hiện tại đến ngày hiện tại. Bấm vào ô mở bảng chọn gồm danh sách kỳ định sẵn và hai ô Từ ngày, Đến ngày (xem các dòng ↳ bên dưới) | Mở bảng chọn kỳ |
| ↳ Danh sách kỳ định sẵn | List | Kỳ cần xem | Giá trị như các báo cáo doanh thu hiện có: Hôm nay (hôm nay), Hôm qua, 7 ngày trước, 30 ngày trước<br>Theo tuần<br>Theo tháng<br>Theo quý<br>Theo năm<br>Tùy chỉnh | Chọn kỳ thì điền khoảng ngày vào ô Kỳ báo cáo và đóng bảng chọn |
| ↳ Từ ngày - Đến ngày | Date Input | Khoảng ngày tùy chọn | Hai ô ngày định dạng dd/mm/yyyy. Đến ngày không nhỏ hơn Từ ngày. Từ ngày không lớn hơn ngày hiện tại | Sửa ngày thì ô Kỳ báo cáo hiển thị khoảng ngày vừa nhập (kỳ Tùy chỉnh) |
| Chọn nhân viên | Popup | Lọc theo nhân viên | Sử dụng Popup giống các báo cáo khác để đồng bộ |  |
| Nút Thoát | Button | Đóng popup |  |  |
| Nút Xem báo cáo | Button | Tải báo cáo theo đầu vào |  | Kiểm tra khoảng ngày, đóng popup, hiển thị báo cáo |

**Màn báo cáo.**

![image-2026-10-27_8-36-2.png]

| Tên trường | Kiểu dữ liệu | Mô tả | Rule | Xử lý |
|---|---|---|---|---|
| Nhóm nút chức năng | Section | Các nút thao tác của báo cáo | Nằm trên đầu màn hình, canh phải, nền xanh, theo thứ tự từ trái sang phải: Chọn tham số, Làm mới dữ liệu, Kết xuất PDF, Kết xuất excel |  |
| ↳ Nút Chọn tham số | Button | Mở lại popup chọn đầu vào | Biểu tượng bộ lọc | Mở popup với các đầu vào đang áp dụng |
| ↳ Nút Làm mới dữ liệu | Button | Tải lại dữ liệu báo cáo theo đầu vào đang áp dụng | Biểu tượng làm mới | Tải lại danh sách, về trang 1, hiển thị toast "Đã làm mới dữ liệu" |
| ↳ Nút Kết xuất PDF | Button | Tải báo cáo dạng PDF | File PDF chứa đúng bảng dữ liệu đang hiển thị trên màn báo cáo (cùng cột, cùng dòng Tổng số, cùng kỳ báo cáo), không thêm cột hay thông tin khác | Tải file PDF |
| ↳ Nút Kết xuất excel | Button | Tải báo cáo dạng Excel | File Excel chứa đúng bảng dữ liệu đang hiển thị trên màn báo cáo (cùng cột, cùng dòng Tổng số, cùng kỳ báo cáo), không thêm cột hay thông tin khác | Tải file Excel |
| Tiêu đề báo cáo | Label | Tên báo cáo và kỳ báo cáo | Nằm trong khung báo cáo, căn giữa: dòng 1 "Báo cáo hoa hồng theo nhân viên" (chữ lớn, đậm), dòng 2 "Kỳ báo cáo : Từ ngày dd/mm/yyyy đến ngày dd/mm/yyyy" |  |
| Danh sách nhân viên | Grid | Hoa hồng của từng nhân viên trong kỳ | Sắp xếp theo hoa hồng thực nhận giảm dần. Tiêu đề cột căn giữa, cột Số đơn, Doanh thu, Hoa hồng thực nhận nằm dưới nhóm tiêu đề "Hoa hồng". Cột theo thứ tự: STT, Số điện thoại, Tên nhân viên, Bảng hoa hồng, Số đơn, Doanh thu, Hoa hồng thực nhận. <br> Phân trang, mặc định 50 bản ghi |  |
| ↳ STT | Text | Số thứ tự |  |  |
| ↳ Số điện thoại | Text | Số điện thoại của nhân viên |  |  |
| ↳ Tên nhân viên | Link | Tên nhân viên |  | Nhấn để mở chi tiết |
| ↳ Bảng hoa hồng | Text | Bảng hoa hồng đang áp dụng cho nhân viên tại chi nhánh đã chọn | Nằm sau cột Tên nhân viên. Hiển thị tên bảng, hoặc "--" nếu chưa áp dụng. Là bảng đang áp dụng tại thời điểm xem báo cáo, không phải bảng tại thời điểm từng đơn |  |
| ↳ Số sản phẩm | Number | Số sản phẩm có hoa hồng của nhân viên |  |  |
| ↳ Doanh thu | Number | Doanh thu của các dòng nhân viên thực hiện | Mỗi dòng chỉ có một nhân viên nên không bị đếm trùng. Tính theo đúng cơ sở doanh thu đã chốt trên từng dòng theo cấu hình ở FR-02 (trước giảm giá hoặc sau giảm giá, gồm tiền thuế nếu cửa hàng bật Cộng tiền thuế), để hoa hồng chia cho doanh thu ra đúng mức % |  |
| ↳ Hoa hồng thực nhận | Number | Tổng hoa hồng của nhân viên trong kỳ, đã gồm các khoản điều chỉnh do trả hàng, hủy, hoàn | Căn phải, in đậm. Các khoản điều chỉnh chỉ hiển thị dưới dạng lịch sử trong màn Chi tiết hoa hồng của nhân viên |  |
| Dòng Tổng số | Grid row | Tổng các cột số | Nằm ngay dưới tiêu đề cột, nền xanh, chữ trắng, in đậm, gộp bốn cột đầu (STT, Số điện thoại, Tên nhân viên, Bảng hoa hồng) |  |

**Màn chi tiết báo cáo của nhân viên**

![image-2026-10-23_14-43-51.png]

| Tên trường | Kiểu dữ liệu | Mô tả | Rule | Xử lý |
|---|---|---|---|---|
| Popup Chi tiết hoa hồng theo nhân viên | Popup | Từng khoản hoa hồng của nhân viên trong kỳ |  | Nút đóng: như nút Thoát |
| ↳ Thời gian | Datetime | Thời gian đơn hoặc thời gian điều chỉnh |  |  |
| ↳ Mã đơn hàng | Link | Mã đơn hàng | Màu nhấn | Nhấn để mở chi tiết đơn |
| ↳ Sản phẩm | Text | Tên sản phẩm, dịch vụ, liệu trình |  |  |
| ↳ Số lượng | Number | Số lượng của dòng |  |  |
| ↳ Mức hoa hồng | Text | Mức đã dùng, ví dụ "10%" hoặc "50.000đ" |  |  |
| ↳ Hoa hồng | Number | Số tiền hoa hồng của khoản |  |  |
| ↳ Dòng Tổng số | Grid row | Tổng cột Hoa hồng, đã gồm các khoản điều chỉnh | Nằm ngay dưới tiêu đề cột, nền xanh, chữ trắng, in đậm, bằng Hoa hồng thực nhận của nhân viên ở báo cáo |  |
| ↳ Tổng, Chọn số bản ghi hiển thị, Phân trang | Text, Select, Pagination | Tổng số khoản hoa hồng và chuyển trang | Nằm dưới bảng, cùng quy tắc với các bảng khác. Mặc định 50 bản ghi |  |
| ↳ Nút Thoát | Button | Đóng popup, quay lại báo cáo | Nằm góc phải dưới cùng | Đóng popup, giữ nguyên bộ lọc và trang báo cáo |

#### 4.7.2. Luồng xử lý

| Hạng mục | Mô tả |
|---|---|
| Mục đích UC | Quản lý biết kỳ này phải trả cho từng nhân viên bao nhiêu và truy được đến từng đơn |
| Điều kiện kích hoạt | Người dùng có quyền xem báo cáo hoa hồng (BR-hoahong-024) và vào mục Báo cáo hoa hồng nhân viên |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
|---|---|---|
| 1 | Vào mục Báo cáo hoa hồng nhân viên | Hiển thị popup chọn đầu vào với chi nhánh đang chọn, kỳ Tháng này, Tất cả nhân viên. Chưa hiển thị dữ liệu báo cáo |
| 2 | Chọn chi nhánh, kỳ báo cáo, nhân viên rồi nhấn Xem báo cáo | Kiểm tra quyền (BR-hoahong-024), tổng hợp hoa hồng theo nhân viên trong kỳ. FE: Hiển thị danh sách và dòng Tổng |
| 3 | Nhấn tên một nhân viên | Mở popup Chi tiết hoa hồng theo nhân viên ngay trên màn báo cáo theo đầu vào đang áp dụng |
| 4 | Nhấn nút Thoát hoặc nút đóng | Đóng popup, quay lại báo cáo giữ nguyên bộ lọc |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
|---|---|---|
| 2a | Không có dữ liệu trong kỳ | Hiển thị "Không có dữ liệu trong khoảng thời gian này" |
| 2b | Người dùng bấm ô Kỳ báo cáo và chọn một kỳ định sẵn | Điền khoảng ngày của kỳ vào ô Kỳ báo cáo, đóng bảng chọn |
| 2g | Người dùng sửa Từ ngày hoặc Đến ngày trong bảng chọn kỳ | Ô Kỳ báo cáo hiển thị khoảng ngày vừa nhập (kỳ Tùy chỉnh) |
| 2h | Nhấn Chọn tham số | Mở lại popup với đầu vào đang áp dụng; Xem báo cáo thì tải lại theo đầu vào mới |
| 2i | Nhấn Thoát hoặc nút đóng popup khi mới vào mục | Đóng popup, quay khỏi màn báo cáo |
| 2c | Người dùng nhấn Kết xuất excel hoặc Kết xuất PDF | Tạo file chứa đúng bảng dữ liệu đang hiển thị, theo đầu vào đang áp dụng, gồm tất cả các trang (không chỉ trang đang xem). FE: Tải file về |
| 2j | Người dùng nhấn Làm mới dữ liệu | Tổng hợp lại theo đầu vào đang áp dụng. FE: Hiển thị lại danh sách, toast "Đã làm mới dữ liệu" |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
|---|---|---|---|
| 2d | Người dùng không có quyền | "Bạn không có quyền xem báo cáo hoa hồng" | Từ chối, không trả dữ liệu |
| 2e | Từ ngày lớn hơn Đến ngày hoặc Từ ngày lớn hơn ngày hiện tại khi nhấn Xem báo cáo | "Khoảng thời gian không hợp lệ" (toast lỗi) | Không tải báo cáo, giữ popup |
| 2f | Lỗi hệ thống | "Không thể tải báo cáo. Vui lòng thử lại" | Không hiển thị dữ liệu |

#### 4.7.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
|---|---|
| BR-hoahong-023 | Hoa hồng thực nhận của nhân viên trong kỳ bằng tổng hoa hồng phát sinh cộng tổng hoa hồng điều chỉnh trong kỳ. Báo cáo chỉ hiển thị số thực nhận; từng khoản phát sinh và điều chỉnh được ghi lại dưới dạng lịch sử trong màn Chi tiết hoa hồng của nhân viên. |
| BR-hoahong-100 | Tên bảng hoa hồng áp dung, mức hoa hồng, giá trị hoa hồng được lưu theo dữ liệu đơn hàng không thay đổi khi dữ liệu của bảng được cập nhật. |

### 4.8. FR-8 – Gắn hoa hồng khi tạo sản phẩm+ sửa sản phẩm

Khi tạo sản phẩm mới hoặc sửa sản phẩm, quản lý có thể gắn luôn sản phẩm vào các bảng hoa hồng và nhập mức hoa hồng cho từng bảng, không phải vào lần lượt từng bảng hoa hồng (FR-03) để thêm sản phẩm. Chức năng là **tab thứ ba "Hoa hồng nhân viên"** của popup Thêm sản phẩm và popup Sửa sản phẩm có sẵn (cạnh hai tab Thông tin cơ bản và Thông tin bổ sung). Mức hoa hồng nhập ở đây có tác dụng như khi nhập ở FR-03: sản phẩm được thêm vào bảng với mức đã nhập. Hai tab có sẵn không thay đổi. Popup Sửa sản phẩm dùng đúng bố cục của popup Thêm sản phẩm, khác ở chỗ ô nhập hiển thị sẵn mức hoa hồng hiện tại của sản phẩm trong từng bảng.

![image-2026-10-27_9-40-56.png]

#### 4.8.1. Màn hình chức năng

| Tên trường | Kiểu dữ liệu | Mô tả | Rule | Xử lý |
|---|---|---|---|---|
| Tab Hoa hồng nhân viên | Tab | Tab thứ ba của popup Thêm sản phẩm | Nằm sau tab Thông tin bổ sung. Khi đã nhập hoa hồng cho ít nhất một bảng, cạnh tên tab hiện số tròn xanh là số bảng đã nhập; chưa nhập bảng nào thì không hiện số | Bấm tab để chuyển sang nội dung tab; thanh Thoát và Lưu của popup dùng chung cho cả ba tab |
| Dòng chú thích | Label | Cho biết kết quả gắn hoa hồng hiện tại | Nằm đầu tab, trên bảng, chữ xám nhỏ, không có khung. Chưa nhập bảng nào: "Bạn chưa nhập hoa hồng cho bảng nào. Nhân viên làm sản phẩm này sẽ nhận hoa hồng 0." Đã nhập n bảng: "Đã nhập hoa hồng cho n/{tổng số bảng} bảng. Bảng nào để trống thì nhân viên của bảng đó nhận hoa hồng 0 cho sản phẩm này." | Tự cập nhật mỗi khi người dùng nhập hoặc xóa mức hoa hồng |
| Bảng gắn hoa hồng | Grid | Danh sách bảng hoa hồng để nhập mức cho sản phẩm | Tiêu đề cột nền xanh nhạt, gồm 2 cột: Bảng hoa hồng, Hoa hồng. |  |
| ↳ Bảng hoa hồng | Text | Tên bảng hoa hồng | Chỉ đọc, căn trái |  |
| ↳ Ô nhập mức hoa hồng | Textbox | Mức hoa hồng của sản phẩm trong bảng này | Placeholder "Nhập hoa hồng". Mặc định để trống. Chỉ nhập số, được dùng dấu chấm hoặc phẩy thập phân khi kiểu là %. Kiểu %: từ 0 đến 100. Kiểu VNĐ: số nguyên dương, nhỏ hơn hoặc bằng Giá bán của sản phẩm đang tạo. Chữ nhập màu đen. Để trống nghĩa là hoa hồng của sản phẩm này là 0 | Nhập hoặc xóa: cập nhật số trên tab và dòng chú thích |
| ↳ Nút chọn kiểu % / VNĐ | Segment button | Kiểu hoa hồng của dòng | Nằm bên phải ô nhập, cùng một dòng. Mặc định chọn %. Nút đang chọn nền trắng, chữ xanh, đậm; nút còn lại chữ xám | Bấm để đổi kiểu. Giữ nguyên số đã nhập và kiểm tra lại theo kiểu mới |
| ↳ Thông báo lỗi dòng | Label | Lỗi của mức hoa hồng ở dòng | Chữ đỏ, nằm dưới ô nhập, ô nhập viền đỏ. Chỉ hiển thị sau khi nhấn Lưu lần đầu có lỗi | Xem bảng Validate & thông báo lỗi |
| Nút Thoát | Button | Đóng popup, không lưu | Nút viền xanh, chữ xanh | Đóng popup, bỏ sản phẩm đang nhập và mọi mức hoa hồng đã nhập |
| Nút Lưu | Button | Lưu sản phẩm cùng hoa hồng | Nút nền xanh, chữ trắng | Kiểm tra cả ba tab; hợp lệ thì lưu sản phẩm và gắn hoa hồng (BR-hoahong-032) |

**Validate & thông báo lỗi**

| Trường | Điều kiện lỗi | Thông báo |
|---|---|---|
| Ô nhập mức hoa hồng | Không phải số, hoặc kiểu VNĐ nhập số thập phân | "Giá trị hoa hồng không hợp lệ" |
| Ô nhập mức hoa hồng | Nhỏ hơn 0 | "Giá trị hoa hồng không được âm" |
| Ô nhập mức hoa hồng | Kiểu % và lớn hơn 100 | "Phần trăm hoa hồng không được lớn hơn 100%" |
| Ô nhập mức hoa hồng | Kiểu VNĐ và lớn hơn hoặc bằng Giá bán | "Giá trị hoa hồng phải nhỏ hơn hoặc bằng giá bán của sản phẩm" |

Hành vi nút Lưu khi còn lỗi: không lưu; hiện lỗi dưới từng ô sai; tự chuyển sang tab Hoa hồng nhân viên; hiện toast "Vui lòng nhập hoa hồng hợp lệ cho các bảng đã điền". Lỗi của hai tab còn lại giữ cách xử lý có sẵn của màn Thêm sản phẩm. Lỗi hệ thống lúc lưu: toast "Không thể lưu sản phẩm. Vui lòng thử lại", không lưu gì.

#### 4.8.2. Luồng xử lý

| Hạng mục | Mô tả |
|---|---|
| Mục đích UC | Quản lý gắn sản phẩm mới vào nhiều bảng hoa hồng ngay lúc tạo sản phẩm, tránh phải vào từng bảng để thêm |
| Điều kiện kích hoạt | Người dùng có quyền thiết lập hoa hồng (BR-hoahong-024) và đang mở popup Thêm sản phẩm. Người dùng không có quyền thì không thấy tab Hoa hồng nhân viên |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
|---|---|---|
| 1 | Mở popup Thêm sản phẩm, nhập thông tin ở hai tab có sẵn, bấm tab Hoa hồng nhân viên | Hiển thị bảng các bảng hoa hồng của chi nhánh, tất cả ô trống, kiểu %, dòng chú thích báo hoa hồng sẽ là 0 |
| 2 | Nhấn Lưu | Lưu sản phẩm; với mỗi bảng có nhập mức, thêm sản phẩm vào bảng với mức và kiểu đã nhập; bảng để trống không thêm. |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
|---|---|---|
| 2a | Không nhập bảng nào | Vẫn xử lý lưu bình thường và hoa hồng sẽ bằng 0 |
| 2b | Người dùng sửa ở tab Thông tin cơ bản sau khi đã nhập hoa hồng VNĐ | Chưa báo lỗi ngay; kiểm tra lại các dòng VNĐ khi nhấn Lưu theo |
| 3a | Nhấn Thoát | Đóng popup, không lưu sản phẩm và hoa hồng |
| 3b | Sửa sản phẩm đã có | Tab hiển thị mức hoa hồng hiện tại của sản phẩm ở từng bảng; sửa và lưu có tác dụng như sửa ở FR-03; sản phẩm đang có trong bảng, xóa trắng ô nhập thì gỡ sản phẩm khỏi bảng |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
|---|---|---|---|
| 3c | Có ô nhập sai | "Vui lòng nhập hoa hồng hợp lệ cho các bảng đã điền" | Không lưu, chuyển sang tab Hoa hồng nhân viên, hiện lỗi từng dòng |
| 3e | Lỗi hệ thống | "Không thể lưu sản phẩm. Vui lòng thử lại" | Không lưu sản phẩm và không gắn hoa hồng (một giao dịch) |

#### 4.8.3 Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
|---|---|
| BR-hoahong-032 | Khi lưu sản phẩm ở popup Thêm sản phẩm, sản phẩm chỉ được thêm vào các bảng hoa hồng có nhập mức ở tab Hoa hồng nhân viên, với đúng mức và kiểu đã nhập; bảng để trống thì không thêm. Lưu sản phẩm và gắn vào bảng là một giao dịch, lỗi một phần thì không lưu gì. Kết quả giống hệt việc thêm sản phẩm vào bảng ở FR-03. |
| BR-hoahong-033 | Kiểm tra mức hoa hồng VNĐ nhỏ hơn hoặc bằng Giá bán thực hiện theo Giá bán đang nhập ở tab Thông tin cơ bản tại thời điểm nhấn Lưu |

4.9 FR-09 - Chi tiết đơn hàng (Tất cả các trạng thái)

![image-2026-11-12_16-25-48.png]

Bổ sung giao diện

| Tên trường | Kiểu dữ liệu | Mô tả | Rule | Xử lý |
|---|---|---|---|---|
| Bảng dữ liệu - Mức hoa hồng | Text | Mức hoa hồng đã dùng để tính hoa hồng của dòng sản phẩm | _Kiểu phần trăm hiển thị dạng "10%" (tối đa 2 chữ số thập phân, bỏ số 0 thừa; viết liền số và dấu %)<br>_Kiểu số tiền cố định hiển thị dạng "10.000" (dấu chấm ngăn cách hàng nghìn)<br>_Mức bằng 0 hiển thị "0%" hoặc "0"<br>_Hiển thị rỗng khi dòng không có hoa hồng | Chỉ đọc, không bấm được |
| Bảng dữ liệu - Hoa hồng | Text | Số tiền hoa hồng của nhân viên thực hiện ở dòng sản phẩm | _Luôn là số tiền VNĐ, dấu chấm ngăn cách hàng nghìn, không kèm chữ đ (giống các cột Đơn giá, Thành tiền)<br>_Kiểu phần trăm: bằng cơ sở doanh thu của dòng × % (theo cấu hình cách ghi nhận doanh thu và Cộng tiền thuế, BR-hoahong-028);<br>kiểu số tiền cố định: bằng mức × số lượng<br>_Dòng không có hoa hồng hiển thị "0" | Chỉ đọc, không bấm được. |

| Nghiệp vụ | Trường hợp | Xử lý hoa hồng |
|---|---|---|
| **Thay thế đơn** | Thay thế về 0 | Thu hồi toàn bộ hoa hồng đã chốt của đơn gốc và thay thế bằng hoa hồng mới được khách hàng chọn. Không xóa bản ghi gốc. |
|  | Sản phẩm mới có mức hoa hồng khác sản phẩm cũ | Dùng mức của sản phẩm mới. |
|  | Sản phẩm mới không áp dụng hoa hồng của nhân viên | Hoa hồng dòng mới bằng 0. |
| **Gộp đơn** | Gộp đơn | Hoa hồng đi theo sản phẩm. Mỗi sản phẩm chuyển sang đơn gộp cùng nhân viên, mức và số tiền hoa hồng đã có, không tính lại theo đơn gộp. |
|  | Các đơn có nhân viên hoặc mức khác nhau | Không ảnh hưởng nhau, vì mỗi sản phẩm giữ nhân viên và mức riêng. |
| **Tách đơn** | Tách đơn | Hoa hồng đi theo sản phẩm. Sản phẩm tách sang đơn nào thì mang theo nhân viên, mức và số tiền hoa hồng đã có sang đơn đó, không tính lại. |
|  | Tách một sản phẩm theo số lượng | Hoa hồng chia theo số lượng tách. Kiểu VNĐ: mức × số lượng. Kiểu %: tính theo phần doanh thu của số lượng đó. Tổng các phần bằng hoa hồng ban đầu. |
|  | Đơn có nhiều nhân viên | Mỗi sản phẩm đi theo nhân viên của sản phẩm đó. |
| **Hủy đơn** | Đơn đã thanh toán, đã chốt hoa hồng | không phát sinh hoa hồng ở báo cáo. |
| **Xóa đơn** | Đơn đã thanh toán, đã chốt hoa hồng | không phát sinh hoa hồng ở báo cáo. |
| **Đơn chưa hoàn thành ** |  | Đơn chưa hoàn thành chưa được ghi nhận hoa hồng trong báo cáo |

4.10 FR-10 - Chi tiết phân quyền

| Quyền | Chức năng | Chủ cửa hàng/ Role quản lý cửa hàng | Nhân viên / role được cấp quyền | Không có quyền thì |
|---|---|---|---|---|
| **Xem bảng hoa hồng** | Menu Hoa hồng nhân viên, danh sách bảng hoa hồng (4.1) | Có (mặc định) | Có, khi được Chủ cửa hàng cấp | Ẩn menu. |
| **Sửa bảng hoa hồng** | Thiết lập hoa hồng<br>Sửa thông tin hoa hồng của sản phẩm trong mỗi bảng hoa hồng<br>Thêm bảng hoa hồng <br>Xóa bảng hoa hồng | Có (mặc định) | Có, khi được cấp | Ẩn các thao tác dễn đến chức năng<br>Ẩn Icon |
| **Xem báo cáo hoa hồng** | Báo cáo hoa hồng nhân viên: chọn chi nhánh, chọn nhân viên, danh sách, Chi tiết hoa hồng, kết xuất Excel và PDF (4.7) | Có. Chọn từng nhân viên hoặc "Tất cả nhân viên". Thấy mọi nhân viên, kể cả khoản điều chỉnh | Có, khi được cấp. **Chỉ xem của chính mình**: ô Chọn nhân viên cố định là mình, danh sách chỉ một dòng, chi tiết và file xuất chỉ của mình. Chi nhánh chỉ gồm các chi nhánh nhân viên đó truy cập | Ẩn mục báo cáo. BE từ chối: "Bạn không có quyền xem báo cáo hoa hồng" |
| **Không cần quyền hoa hồng** | Chọn nhân viên thực hiện khi bán hàng(Chỉ cần có quyền bán hàng) | Có | Có, theo quyền bán hàng sẵn có | Không áp dụng |
