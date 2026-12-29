

# Thu tiền QR cho khoản thu hộ, chi hộ không xuất hóa đơn

## Lịch sử thay đổi tài liệu

| Ngày thay đổi | Vị trí thay đổi | Người viết | Mô tả thay đổi |
| :---- | :---- | :---- | :---- |
| 29/12/2026 | Toàn bộ | BA | Tạo mới |

## 1. Tổng Quan

### 1.1 Mục đích

Chức năng Thu tiền QR cho khoản thu hộ, chi hộ được xây dựng nhằm tách các khoản cửa hàng thu giúp bên thứ ba ra khỏi hóa đơn và doanh thu, giúp chủ cửa hàng (trước hết là trường học, mầm non) vẫn thu các khoản này bằng QR như khoản thường, nhưng **không xuất hóa đơn** và **không tính vào doanh thu**, đồng thời ghi nhận đủ tiền thực thu vào sổ quỹ, công nợ và kết ca.

Khoản thu hộ, chi hộ là khoản cửa hàng thu rồi chuyển toàn bộ cho bên thứ ba cung cấp hàng hóa, dịch vụ, không giữ lại phần nào. Ví dụ ở trường học: tiền ăn trả đơn vị nấu ăn thuê ngoài, bảo hiểm y tế, sách giáo khoa, đồng phục, xe đưa đón. Khoản không phải thu hộ, chi hộ và khai báo thành sản phẩm thường: phí dịch vụ hoặc phần chênh lệch cửa hàng được hưởng; hàng hóa, dịch vụ mà nhà cung cấp xuất hóa đơn cho cửa hàng; dịch vụ cửa hàng tự thực hiện (tự nấu ăn, tự tổ chức xe đưa đón). Với cơ sở dạy học, các khoản này khai báo thuế suất "Không chịu thuế" như hiện tại.

### 1.2 Đối tượng sử dụng

| Role | Mô tả |
| :---- | :---- |
| Chủ cửa hàng / Quản lý | Khai báo sản phẩm thu hộ, chi hộ và bên nhận tiền; xem báo cáo, sổ quỹ, tờ khai |
| Thu ngân / Kế toán | Tạo đơn, thu tiền, thu nợ, hủy, trả, thay thế đơn có khoản thu hộ, chi hộ |
| Người mua (phụ huynh) | Quét QR thanh toán |

### 1.3 Phạm vi áp dụng

Áp dụng cho loại hình kinh doanh:
* Tất cả loại hình (nhu cầu phát sinh từ khách ngành giáo dục; chức năng không giới hạn theo loại hình)

Áp dụng cho nền tảng: Cả hai (Web và App)

Ngoài phạm vi: sổ theo dõi, đối soát thu hộ, chi hộ theo bên nhận tiền; phiếu chi trả tiền thu hộ cho bên nhận.

### 1.4 Tổng quan luồng nghiệp vụ (Business process)

```mermaid
flowchart LR
  A[Khai báo sản phẩm<br/>loại Thu hộ, chi hộ<br/>+ bên nhận tiền] --> B[Tạo đơn<br/>khoản thường và/hoặc<br/>khoản thu hộ, chi hộ]
  B --> C[Thu tiền<br/>QR, tiền mặt, thẻ...<br/>hoặc ghi nợ]
  C --> D[Đơn hoàn thành]
  D --> E{Đơn có<br/>khoản thường?}
  E -- Có --> F[Tạo hóa đơn<br/>chỉ gồm khoản thường]
  E -- Không --> G[Không xuất hóa đơn]
  D --> H[Phiếu thu tách<br/>Bán hàng / Thu hộ, chi hộ]
  F --> J[Doanh thu, tờ khai<br/>chỉ khoản thường]
  H --> K[Sổ quỹ, kết ca<br/>đủ tiền thực thu]
  D --> L[Thu nợ, hủy, trả,<br/>thay thế]
```

## 2. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích |
| :---- | :---- | :---- | :---- |
| US-01 | Chủ cửa hàng | khai báo một khoản thu là thu hộ, chi hộ và chọn bên nhận tiền | hệ thống tự biết khoản nào không xuất hóa đơn, có dấu vết khi cần giải trình |
| US-02 | Chủ cửa hàng | xem và lọc riêng các sản phẩm thu hộ, chi hộ | quản lý, kiểm tra nhanh các khoản thu hộ |
| US-03 | Thu ngân | thu khoản thu hộ, chi hộ bằng QR như khoản thường, kể cả gộp chung một đơn với khoản thường | người mua chỉ thanh toán một lần, thao tác không đổi |
| US-04 | Chủ cửa hàng | khoản thu hộ, chi hộ không bị xuất hóa đơn, không tính vào doanh thu và tờ khai, nhưng vẫn có phiếu thu | đúng quy định thuế, sổ quỹ và kết ca khớp tiền thực nhận |
| US-06 | Thu ngân | hủy, trả, thay thế, thu nợ đơn có khoản thu hộ, chi hộ mà không phát sinh hóa đơn sai | xử lý sai sót không phải làm thủ tục hóa đơn |

## 3. Danh sách các chức năng

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng |
| :---- | :---- | :---- | :---- | :---- |
| FR-01 | Chủ CH / Quản lý | Danh sách sản phẩm › Thêm sản phẩm thu hộ, chi hộ | Thêm/Sửa sản phẩm thu hộ, chi hộ | Loại sản phẩm mới, mở từ menu Thêm sản phẩm; chọn bên nhận tiền từ danh bạ; phạm vi sản phẩm được dùng |
| FR-02 | Người dùng | Các màn có bộ lọc / cột Loại sản phẩm | Hiển thị và lọc loại Thu hộ, chi hộ | Thêm giá trị "Thu hộ, chi hộ" vào bộ lọc và cột Loại sản phẩm |
| FR-03 | Thu ngân | Bán hàng, Đơn hàng, Thu nợ | Bán, thanh toán, thu nợ đơn có khoản thu hộ, chi hộ | Chặn giảm giá và thanh toán bằng điểm cho khoản thu hộ; phân bổ tiền thu cho khoản thu hộ trước |
| FR-04 | Hệ thống | Xử lý nền khi đơn hoàn thành | Tạo hóa đơn và phiếu thu cho đơn có khoản thu hộ, chi hộ | Hóa đơn chỉ gồm khoản thường; phiếu thu tách theo phân loại; bỏ qua kiểm tra hóa đơn với đơn chỉ có khoản thu hộ |
| FR-06 | Thu ngân | Đơn hàng | Hủy, thay thế, trả hàng, đổi hàng, gộp/tách đơn có khoản thu hộ, chi hộ | Quy tắc sau bán cho dòng/đơn thu hộ |
| FR-07 | Hệ thống | Báo cáo, tờ khai, sổ, kết ca, tích điểm, hoa hồng | Loại khoản thu hộ, chi hộ khỏi doanh thu | Doanh thu, tờ khai, sổ HKD, tích điểm, hoa hồng không tính khoản thu hộ; sổ quỹ, công nợ, tiền mặt kết ca giữ đủ |

## 4. Chi tiết các chức năng

Áp dụng cho cả Web và App: App dùng cùng trường, cùng quy tắc và cùng thông báo như Web; điểm vào trên App là danh sách loại khi thêm sản phẩm. Các quy tắc chặn áp dụng cả khi bán offline và được kiểm tra lại khi đồng bộ.

### 4.1. FR-01 – Thêm/Sửa sản phẩm thu hộ, chi hộ

#### 4.1.1. Màn hình chức năng

**Điểm vào — Danh sách sản phẩm**

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Đầu trang | Thêm sản phẩm ▾ | Dropdown button | — | — | Danh sách: Sản phẩm, Thành phẩm định mức, Sản xuất, Combo, **Thu hộ, chi hộ** (mục mới, cuối danh sách). Chọn "Thu hộ, chi hộ" mở cửa sổ "Thêm sản phẩm thu hộ, chi hộ". Hiện theo quyền thêm sản phẩm hiện có |

**Cửa sổ "Thêm sản phẩm thu hộ, chi hộ" / "Cập nhật sản phẩm thu hộ, chi hộ"** — một trang, không có tab "Thông tin bổ sung".

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Đầu form | Bán trực tiếp | Checkbox | Tích | Không | Đáp ứng như sản phẩm thường hiện tại |
| 2 | Thông tin | Tên sản phẩm | Textbox | Trống | Có | Đáp ứng như sản phẩm thường hiện tại |
| 3 | Thông tin | Mã sản phẩm | Textbox | Trống | Không | Đáp ứng như sản phẩm thường hiện tại |
| 4 | Thông tin | Mã vạch | Textbox | Trống | Không | Đáp ứng như sản phẩm thường hiện tại |
| 5 | Thông tin | Là nguyên vật liệu | Checkbox | Không tích | — | Khóa, không tích được (BR-thuho-003) |
| 6 | Thông tin | Loại sản phẩm | Textbox chỉ đọc | "Thu hộ, chi hộ" | — | Khóa, không đổi được cả khi thêm và sửa (BR-thuho-002) |
| 7 | Thông tin | Nhóm sản phẩm | Dropdown + nút "+" | Trống | Không | Đáp ứng như sản phẩm thường hiện tại |
| 8 | Thông tin | Giá bán | Textbox số | Trống | Có | Đáp ứng như sản phẩm thường hiện tại. Là số tiền chuyển đủ cho bên nhận tiền |
| 9 | Thông tin | Ảnh sản phẩm | Upload ảnh | Trống | Không | Đáp ứng như sản phẩm thường hiện tại |
| 10 | Thu hộ, chi hộ | Lưu ý | Text cảnh báo | — | — | Nội dung cố định: "Khoản thu hộ, chi hộ không xuất hóa đơn, không tính doanh thu." |
| 11 | Thu hộ, chi hộ | Bên nhận tiền | Combobox tìm kiếm | Trống | Có | Placeholder "Tìm nhà cung cấp theo tên, mã, SĐT, mã số thuế". Nguồn theo BR-thuho-004. Tìm theo tên, mã, số điện thoại, mã số thuế; không phân biệt hoa thường, có dấu/không dấu. Mỗi dòng hiện tên, mã · MST · SĐT. Không có kết quả: "Không tìm thấy nhà cung cấp. Bấm "+" để thêm tại Danh bạ." Đã chọn: hiện tên + mã · MST, nút ✕ để chọn lại |
| 12 | Thu hộ, chi hộ | + | Icon button | — | — | Mở màn Danh bạ › Khách hàng ở tab mới (BR-thuho-005) |
| 13 | Tồn kho | Theo dõi hàng tồn kho | Switch | Tắt | — | Khóa ở trạng thái tắt; dòng mô tả "Khoản thu hộ, chi hộ không theo dõi tồn kho." (BR-thuho-003) |
| 14 | Chân form | Thoát / Lưu | Button | — | — | Đáp ứng như sản phẩm thường hiện tại |

Form không có các trường: Giá nhập, Giá bán đã bao gồm thuế, Áp dụng thuế, Ngành nghề tính thuế, Sử dụng lô hàng, Quản lý Imei/Serial (BR-thuho-003).

#### 4.1.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Khai báo một khoản thu hộ, chi hộ để hệ thống không xuất hóa đơn và không tính doanh thu cho khoản này |
| Điều kiện kích hoạt | Người dùng có quyền thêm (hoặc sửa) sản phẩm; bấm "Thêm sản phẩm ▾" › "Thu hộ, chi hộ" ở Danh sách sản phẩm, hoặc bấm Sửa trên một sản phẩm loại "Thu hộ, chi hộ" |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm "Thêm sản phẩm ▾" › "Thu hộ, chi hộ" | Hiển thị cửa sổ "Thêm sản phẩm thu hộ, chi hộ", Loại sản phẩm = "Thu hộ, chi hộ" (BR-thuho-001, 002, 003) |
| 2 | Nhập thông tin sản phẩm | Kiểm tra từng trường theo bảng UI |
| 3 | Bấm vào ô Bên nhận tiền, gõ từ khóa | Hiển thị danh sách nhà cung cấp (BR-thuho-004), tô đậm phần khớp từ khóa |
| 4 | Chọn một nhà cung cấp | Hiển thị nhà cung cấp đã chọn |
| 5 | Bấm Lưu | Kiểm tra như sản phẩm thường hiện tại và BR-thuho-006; lưu sản phẩm loại "Thu hộ, chi hộ" kèm bên nhận tiền và các thuộc tính theo BR-thuho-003; ghi nhật ký (BR-thuho-007). Thông báo "Thêm sản phẩm thành công", đóng cửa sổ, tải lại danh sách |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Sửa sản phẩm loại "Thu hộ, chi hộ" | Mở cửa sổ "Cập nhật sản phẩm thu hộ, chi hộ" với dữ liệu đã lưu; Loại sản phẩm vẫn khóa. Lưu thành công thông báo "Cập nhật sản phẩm thành công" |
| 3a | Nhà cung cấp chưa có trong danh bạ, người dùng bấm "+" | Mở Danh bạ › Khách hàng ở tab mới, cửa sổ sản phẩm giữ nguyên dữ liệu đang nhập (BR-thuho-005) |
| 3b | Người dùng quay lại tab cũ, bấm vào ô Bên nhận tiền | Tải lại danh sách mới nhất, có nhà cung cấp vừa tạo; người dùng chọn như bước 4 |
| 4a | Người dùng bấm ✕ trên nhà cung cấp đã chọn | Bỏ chọn, ô trở về trạng thái tìm kiếm |
| 5a | Đổi Bên nhận tiền của sản phẩm đã có | Lưu, ghi nhật ký giá trị cũ/mới (BR-thuho-007). Đơn đã hoàn thành giữ bên nhận tiền cũ (BR-thuho-011) |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 5b | Chưa chọn Bên nhận tiền | "Vui lòng chọn bên nhận tiền." (dưới ô, viền đỏ) | Không lưu; con trỏ vào ô Bên nhận tiền |
| 5c | Nhà cung cấp đã chọn bị xóa khỏi danh bạ trong lúc đang nhập | "Không thể lưu do **bên nhận tiền đã bị xóa**. Vui lòng **chọn lại**." | Không lưu; bỏ chọn ô Bên nhận tiền |
| 5d | Các lỗi trường chung (tên trống, trùng mã, giá bán ≤ 0…) | Như sản phẩm thường hiện tại | Không lưu |

#### 4.1.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-thuho-001 | "Thu hộ, chi hộ" là một giá trị mới của Loại sản phẩm. Sản phẩm loại này chỉ tạo được từ mục "Thu hộ, chi hộ" của menu "Thêm sản phẩm" (Web) hoặc danh sách loại khi thêm sản phẩm (App). Không cần cấu hình cửa hàng. |
| BR-thuho-002 | Không đổi loại qua lại giữa sản phẩm loại "Thu hộ, chi hộ" và các loại khác. Form Sản phẩm của các loại khác không có giá trị "Thu hộ, chi hộ". Muốn chuyển một sản phẩm đang bán sang thu hộ: tạo sản phẩm thu hộ mới và ngừng kinh doanh sản phẩm cũ. |
| BR-thuho-003 | Sản phẩm loại "Thu hộ, chi hộ": không theo dõi tồn kho, không là nguyên vật liệu, không có giá nhập, không có thuế suất, thuế giảm trừ và ngành nghề tính thuế, không dùng lô hàng, không quản lý Imei/Serial, không tính tích điểm, không tính hoa hồng. |
| BR-thuho-004 | Bên nhận tiền chọn từ danh bạ khách hàng: loại Nhà cung cấp hoặc Khách hàng và Nhà cung cấp, đang hoạt động, trừ nhà cung cấp mặc định NCC01. Sản phẩm gắn với bên nhận tiền trong danh bạ; tên, MST hiển thị luôn lấy theo danh bạ. |
| BR-thuho-005 | Nút "+" cạnh ô Bên nhận tiền mở màn Danh bạ › Khách hàng ở tab mới; không đóng hay xóa dữ liệu cửa sổ sản phẩm. Danh sách bên nhận tiền tải lại mỗi lần người dùng bấm vào ô. Hệ thống không tự chọn nhà cung cấp vừa tạo. |
| BR-thuho-006 | Sản phẩm loại "Thu hộ, chi hộ" bắt buộc có bên nhận tiền hợp lệ theo BR-thuho-004 tại thời điểm lưu. |
| BR-thuho-007 | Ghi nhật ký với sản phẩm loại "Thu hộ, chi hộ" khi: tạo mới, đổi bên nhận tiền, ngừng kinh doanh / kích hoạt lại. Nội dung: người thực hiện, thời gian, giá trị cũ, giá trị mới. |
| BR-thuho-023 | Sản phẩm loại "Thu hộ, chi hộ" không xuất hiện trong danh sách chọn sản phẩm của: thành phần Combo, Thành phẩm định mức, Liệu trình, Sản xuất; sản phẩm bán kèm và nhóm bán kèm; bảng giá; chương trình khuyến mại (sản phẩm mua, sản phẩm được giảm, quà tặng); nhập kho, xuất kho, chuyển kho, kiểm kê; đăng bán và ghép cặp sản phẩm sàn TMĐT; đồng bộ thực đơn và ghép cặp món ShopeeFood, BeFood, GrabFood; thực đơn QR Order; chọn sản phẩm trong hội thoại Zalo OA, TikTok Shop; đồng bộ sản phẩm sang EasyBooks. |
| BR-thuho-027 | Nhà cung cấp đang là bên nhận tiền của ít nhất một sản phẩm thu hộ, chi hộ thì không xóa được, không đổi loại sang "Khách hàng", không ngừng hoạt động được (kể cả qua nhập Excel cập nhật danh bạ). |
| BR-thuho-029 | Cập nhật sản phẩm hàng loạt các trường thuế, thuế giảm trừ, ngành nghề tính thuế, tính chất, bán kèm, nguyên vật liệu bỏ qua sản phẩm thu hộ, chi hộ. Cập nhật Bán trực tiếp hàng loạt áp dụng cả loại "Thu hộ, chi hộ". |
| BR-thuho-030 | Nhập Excel sản phẩm (thêm mới và cập nhật) không áp dụng cho loại "Thu hộ, chi hộ": dòng có Loại sản phẩm "Thu hộ, chi hộ" hoặc mã của sản phẩm thu hộ, chi hộ là lỗi dòng "Không nhập Excel cho sản phẩm thu hộ, chi hộ". Xuất Excel sản phẩm đáp ứng như sản phẩm thường hiện tại, cột Loại sản phẩm hiện "Thu hộ, chi hộ". |

### 4.2. FR-02 – Hiển thị và lọc loại Thu hộ, chi hộ

#### 4.2.1. Màn hình chức năng

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Danh sách sản phẩm › Bảng | Loại sản phẩm | Cột | — | — | Sản phẩm thu hộ, chi hộ hiện "Thu hộ, chi hộ"; di chuột hiện "Bên nhận tiền: {tên nhà cung cấp}" |
| 2 | Danh sách sản phẩm › Bảng | Thuế sản phẩm | Cột | — | — | Sản phẩm thu hộ, chi hộ để trống |
| 3 | Danh sách sản phẩm › Bộ lọc | Loại sản phẩm | Dropdown | Tất cả | Không | Thêm giá trị "Thu hộ, chi hộ" (BR-thuho-008) |
| 4 | Các màn khác có bộ lọc / cột Loại sản phẩm | Loại sản phẩm | Dropdown / Cột | Theo màn | — | Thêm giá trị "Thu hộ, chi hộ" (BR-thuho-008) |

#### 4.2.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Xem và lọc riêng sản phẩm thu hộ, chi hộ |
| Điều kiện kích hoạt | Người dùng mở một màn có bộ lọc hoặc cột Loại sản phẩm |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Mở Bộ lọc, chọn Loại sản phẩm = "Thu hộ, chi hộ", bấm Lọc | Hiển thị các sản phẩm loại "Thu hộ, chi hộ" (BR-thuho-008) |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Không có sản phẩm thu hộ, chi hộ | Hiển thị "Không có dữ liệu" |

**Exception flow – Luồng lỗi**

Không có.

#### 4.2.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-thuho-008 | Mọi bộ lọc và cột "Loại sản phẩm" trên Web và App lấy chung một danh mục loại và có giá trị "Thu hộ, chi hộ", trên các màn mà sản phẩm thu hộ, chi hộ có thể xuất hiện: Danh sách sản phẩm, Tính hoa hồng nhân viên, các báo cáo theo sản phẩm. Các màn loại sản phẩm thu hộ, chi hộ khỏi danh sách theo BR-thuho-023 không thêm giá trị này. |

### 4.3. FR-03 – Bán, thanh toán, thu nợ đơn có khoản thu hộ, chi hộ

#### 4.3.1. Màn hình chức năng

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Bán hàng › Dòng sản phẩm thu hộ, chi hộ | Chiết khấu dòng | Textbox số | 0 | — | Khóa; di chuột hiện "Khoản thu hộ, chi hộ không áp dụng giảm giá." (BR-thuho-009) |
| 2 | Bán hàng › Dòng sản phẩm thu hộ, chi hộ | Hoa hồng (chi tiết dòng) | Textbox số | Trống | — | Khóa (BR-thuho-021) |
| 3 | Bán hàng › Thanh toán | QR thanh toán | QR | Số tiền còn phải trả | — | Đáp ứng như đơn hàng thường hiện tại |

#### 4.3.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Bán và thu tiền đơn có khoản thu hộ, chi hộ |
| Điều kiện kích hoạt | Thu ngân thêm sản phẩm loại "Thu hộ, chi hộ" vào đơn ở màn Bán hàng (Web/App), hoặc thu nợ đơn có khoản thu hộ, chi hộ |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Chọn khách hàng, thêm sản phẩm thu hộ, chi hộ (có thể kèm sản phẩm thường) | Thêm dòng, khóa chiết khấu và hoa hồng của dòng thu hộ, chi hộ (BR-thuho-009, 021) |
| 2 | Chọn thanh toán QR | Như đơn hàng thường hiện tại |
| 3 | Người mua quét QR, chuyển tiền | Gạch nợ tự động như đơn hàng thường hiện tại; phân bổ số tiền thu (BR-thuho-024); đơn hoàn thành, chuyển sang FR-04 |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Áp chiết khấu tổng đơn, voucher, chương trình khuyến mại | Chỉ áp và phân bổ vào các dòng thường; điều kiện giá trị đơn tối thiểu tính trên tổng các dòng thường (BR-thuho-009) |
| 2a | Thanh toán bằng nhiều hình thức (tiền mặt, chuyển khoản, thẻ khách hàng, điểm) | Như đơn hàng thường hiện tại, áp BR-thuho-024, 025 |
| 2b | Ghi nợ toàn bộ hoặc một phần | Như đơn hàng thường hiện tại; phần đã thu phân bổ theo BR-thuho-024; công nợ gồm cả khoản thu hộ, chi hộ |
| 3a | Thu nợ đơn có khoản thu hộ, chi hộ (một phần hoặc toàn bộ) | Như đơn hàng thường hiện tại; số tiền thu nợ phân bổ theo BR-thuho-024; sinh phiếu thu theo BR-thuho-013 |
| 3b | Nhập đơn hàng từ Excel có giảm giá ở dòng thu hộ, chi hộ | Lỗi dòng "Khoản thu hộ, chi hộ không áp dụng giảm giá" (BR-thuho-009) |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1b | Đơn chỉ có khoản thu hộ, chi hộ, người dùng áp chiết khấu tổng đơn, voucher | "Không thể áp dụng giảm giá cho **khoản thu hộ, chi hộ**." | Không áp dụng (BR-thuho-009) |
| 2c | Số tiền thanh toán bằng điểm vượt tổng tiền các dòng thường | "Không thể dùng điểm cho **khoản thu hộ, chi hộ**." | Không ghi nhận dòng thanh toán bằng điểm (BR-thuho-025) |

#### 4.3.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-thuho-009 | Dòng thu hộ, chi hộ không được giảm giá: chiết khấu dòng khóa ở 0; chiết khấu tổng đơn, voucher, chương trình khuyến mại (kể cả khuyến mại theo nhóm sản phẩm) chỉ áp và phân bổ vào các dòng thường; điều kiện giá trị đơn tối thiểu tính trên tổng các dòng thường. Đơn chỉ có khoản thu hộ, chi hộ không áp được giảm giá. Nhập đơn hàng từ Excel có giảm giá ở dòng thu hộ, chi hộ là lỗi dòng. |
| BR-thuho-024 | Mỗi lần thu tiền của đơn có khoản thu hộ, chi hộ (thanh toán khi bán, gạch nợ QR, thu nợ), số tiền thu được tính cho phần thu hộ, chi hộ trước; đủ phần thu hộ, chi hộ thì phần còn lại tính cho khoản thường. Thanh toán nhiều hình thức trong một lần thì tính theo thứ tự các hình thức đã nhập. Phân bổ này là căn cứ tách phiếu thu (BR-thuho-013) và tính doanh thu theo tiền thu (BR-thuho-019). |
| BR-thuho-025 | Không dùng điểm để trả khoản thu hộ, chi hộ: tổng tiền thanh toán bằng điểm của đơn không vượt tổng tiền các dòng thường. Thẻ khách hàng (số dư nạp trước) dùng được như hiện tại. |

### 4.4. FR-04 – Tạo hóa đơn và phiếu thu cho đơn có khoản thu hộ, chi hộ

#### 4.4.1. Màn hình chức năng

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Danh sách đơn hàng / Chi tiết đơn | Trạng thái hóa đơn | Nhãn | — | — | Đơn chỉ có khoản thu hộ, chi hộ hiện trạng thái sẵn có "Không xuất hóa đơn"; di chuột hiện "Đơn chỉ có khoản thu hộ, chi hộ"; không có nút xuất/phát hành hóa đơn (BR-thuho-012) |
| 2 | Bill in | Mã QR tra cứu, Mã tra cứu, Mã CQT | Ảnh QR / Text | — | — | Đơn chỉ có khoản thu hộ, chi hộ không in (BR-thuho-014) |
| 3 | Bill in | Dòng thu hộ, chi hộ | Text | — | — | In thêm "Thu hộ, chi hộ cho {tên bên nhận tiền}" dưới tên sản phẩm (BR-thuho-014) |
| 4 | Sổ quỹ / Phiếu thu, phiếu chi | Phân loại | Nhãn | — | — | Thêm phân loại hệ thống "Thu hộ, chi hộ" (thu) và "Chi hoàn tiền thu hộ, chi hộ" (chi) (BR-thuho-028) |

#### 4.4.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Sinh chứng từ đúng cho đơn có khoản thu hộ, chi hộ khi đơn hoàn thành |
| Điều kiện kích hoạt | Đơn có ít nhất một dòng sản phẩm loại "Thu hộ, chi hộ" chuyển sang Hoàn thành (thanh toán tại quầy, gạch nợ tự động, hoàn thành có ghi nợ) |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Lưu và hoàn thành đơn | Bỏ qua kiểm tra cấu hình, phát hành hóa đơn nếu đơn chỉ có khoản thu hộ, chi hộ (BR-thuho-015) |
| 2 | — | Lưu cờ thu hộ, chi hộ và bên nhận tiền vào từng dòng đơn (BR-thuho-011) |
| 3 | — | Tạo hóa đơn theo loại hình phát hành của cửa hàng, chỉ gồm các dòng thường; thuế của đơn chỉ tính trên các dòng thường (BR-thuho-012) |
| 4 | — | Sinh phiếu thu theo phân loại và bên nhận tiền (BR-thuho-013, 024) |
| 5 | — | Xuất kho, công nợ như đơn hàng thường hiện tại; dòng thu hộ, chi hộ không xuất kho, không tích điểm (BR-thuho-003, 026) |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 3a | Đơn chỉ có khoản thu hộ, chi hộ | Không tạo hóa đơn (kể cả hóa đơn nháp); trạng thái hóa đơn "Không xuất hóa đơn" (BR-thuho-012) |
| 3b | Cửa hàng không kết nối hóa đơn | Như đơn hàng thường hiện tại (không sinh hóa đơn); phiếu thu vẫn tách theo BR-thuho-013 |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 3c | Phát hành hóa đơn phần khoản thường lỗi | Như đơn hàng thường hiện tại | Như đơn hàng thường hiện tại |

#### 4.4.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-thuho-011 | Khi đơn hoàn thành, hệ thống lưu vào từng dòng đơn: cờ thu hộ, chi hộ và bên nhận tiền theo sản phẩm tại thời điểm đó. Mọi xử lý sau (hóa đơn, phiếu thu, báo cáo, thu nợ, hủy, trả, thay thế) dựa trên giá trị đã lưu này; sửa sản phẩm sau đó không làm đổi đơn đã hoàn thành. |
| BR-thuho-012 | Hóa đơn chỉ gồm các dòng không phải thu hộ, chi hộ, áp dụng cho cả 5 loại hình phát hành (Tự động HSM, Thủ công, Mới tạo lập HSM, Token, Tự động theo giờ), hóa đơn khởi tạo từ máy tính tiền và lượt tự phát hành lại hóa đơn lỗi cuối ngày. Tổng thuế, giảm trừ thuế của đơn chỉ tính trên các dòng thường. Đơn không còn dòng nào để lên hóa đơn thì không tạo hóa đơn, trạng thái hóa đơn là "Không xuất hóa đơn" và không có nút xuất/phát hành hóa đơn. Tổng tiền hóa đơn được phép khác tổng đơn (như trường hợp phụ thu không lên hóa đơn). |
| BR-thuho-013 | Phiếu thu tách theo phân loại: phần thu cho khoản thường phân loại "Bán hàng" như đơn hàng thường hiện tại; phần thu cho khoản thu hộ, chi hộ phân loại "Thu hộ, chi hộ", ghi bên nhận tiền. Mỗi hình thức thanh toán sinh phiếu riêng như đơn hàng thường hiện tại, nên một lần thu sinh số phiếu = số hình thức thanh toán × số phân loại có tiền; phần thu hộ, chi hộ của nhiều bên nhận tiền tách phiếu theo từng bên nhận. Chứng từ gốc của phiếu thu "Thu hộ, chi hộ" là đơn hàng, như phiếu thu bán hàng. Tổng các phiếu của một lần thu bằng số tiền thực thu. |
| BR-thuho-014 | Bill in của đơn chỉ có khoản thu hộ, chi hộ không in Mã QR tra cứu, Mã tra cứu, Mã CQT; chức năng xuất hóa đơn qua QR trên bill không áp dụng cho đơn này. Mọi bill có dòng thu hộ, chi hộ in thêm "Thu hộ, chi hộ cho {tên bên nhận tiền}" dưới tên sản phẩm. |
| BR-thuho-015 | Đơn chỉ có khoản thu hộ, chi hộ bỏ qua mọi kiểm tra liên quan hóa đơn khi lưu và hoàn thành: chặn bán khi cấu hình hóa đơn lỗi (thiếu tài khoản, mẫu số, mã CQT, hết số hóa đơn, chứng thư số lỗi, chưa khai mã máy tính tiền), chặn hoàn thành khi lỗi hóa đơn kéo dài quá 12 giờ, các cảnh báo cấu hình hóa đơn. |
| BR-thuho-028 | Thêm hai phân loại hệ thống: "Thu hộ, chi hộ" (thu) và "Chi hoàn tiền thu hộ, chi hộ" (chi). Hai phân loại được tạo sẵn cho mọi cửa hàng, gồm cửa hàng đang có và cửa hàng tạo mới; không sửa, không xóa được; dùng tự động khi sinh phiếu từ đơn hàng, không chọn được khi lập phiếu thu, chi thủ công. |

### 4.5. FR-06 – Hủy, thay thế, trả hàng, đổi hàng, gộp/tách đơn có khoản thu hộ, chi hộ

#### 4.5.1. Màn hình chức năng

Dùng các màn Đơn hàng hiện có, không thêm trường.

#### 4.5.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Xử lý sau bán cho đơn có khoản thu hộ, chi hộ mà không phát sinh hóa đơn sai |
| Điều kiện kích hoạt | Người dùng hủy, thay thế, trả hàng, đổi hàng, gộp hoặc tách đơn có dòng thu hộ, chi hộ |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Hủy đơn đã hoàn thành có khoản thu hộ, chi hộ | Hủy như đơn hàng thường hiện tại; phiếu chi hoàn tiền tách phân loại cho phần thu hộ, chi hộ; không có thao tác hóa đơn với đơn chỉ có khoản thu hộ, chi hộ (BR-thuho-017) |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Hủy đơn gộp | Phần hóa đơn khoản thường theo quy tắc hủy hiện tại; phiếu chi hoàn tiền tách theo phân loại (BR-thuho-017) |
| 1b | Trả hàng dòng thu hộ, chi hộ (kể cả đơn chỉ có khoản thu hộ, chi hộ, không có hóa đơn) | Sinh đơn trả và phiếu chi hoàn tiền phân loại "Chi hoàn tiền thu hộ, chi hộ"; không lập hóa đơn điều chỉnh cho dòng thu hộ, chi hộ; không hiện cảnh báo quyền thay thế/điều chỉnh hóa đơn (BR-thuho-017) |
| 1c | Trả hàng dòng thường của đơn gộp | Như đơn hàng thường hiện tại |
| 1d | Đổi hàng | Đơn cũ áp quy tắc hủy (BR-thuho-017); đơn mới áp BR-thuho-011, 012, 013 |
| 1e | Gộp/tách đơn chưa hoàn thành | Như đơn hàng thường hiện tại |
| 1f | Thay thế đơn gộp, đơn mới còn ít nhất một dòng thường | Như đơn hàng thường hiện tại cho phần hóa đơn khoản thường; đơn thay thế áp lại BR-thuho-011, 012, 013; phiếu chi thay thế tách theo phân loại (BR-thuho-018) |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1g | Thay thế đơn chỉ có khoản thu hộ, chi hộ | "Không thể thay thế **đơn không có hóa đơn**. Vui lòng **hủy và tạo lại**." | Không thay thế (BR-thuho-018) |
| 1h | Lưu đơn thay thế mà đơn mới chỉ còn khoản thu hộ, chi hộ | "Không thể thay thế do **đơn mới chỉ có khoản thu hộ, chi hộ**." | Không lưu (BR-thuho-018) |

#### 4.5.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-thuho-017 | Hủy hoặc trả phần thu hộ, chi hộ: phiếu chi hoàn tiền cho phần thu hộ, chi hộ dùng phân loại "Chi hoàn tiền thu hộ, chi hộ", phần khoản thường dùng phân loại hiện có; không sinh, không hủy, không điều chỉnh hóa đơn cho dòng thu hộ, chi hộ. Đơn chỉ có khoản thu hộ, chi hộ hủy và trả hàng được dù không có hóa đơn. Công nợ, tồn kho và các cập nhật khác theo quy tắc hủy, trả hàng hiện tại. |
| BR-thuho-018 | Đơn chỉ có khoản thu hộ, chi hộ không thay thế được. Đơn thay thế phải còn ít nhất một dòng thường. Phiếu chi thay thế tách theo phân loại như BR-thuho-017. |

### 4.6. FR-07 – Loại khoản thu hộ, chi hộ khỏi doanh thu

#### 4.6.1. Màn hình chức năng

Dùng các màn báo cáo, tờ khai, sổ, kết ca hiện có, không thêm trường.

#### 4.6.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Số liệu doanh thu, thuế, tích điểm, hoa hồng không gồm khoản thu hộ, chi hộ; sổ quỹ, công nợ, tiền mặt kết ca vẫn đủ |
| Điều kiện kích hoạt | Người dùng mở báo cáo, tờ khai, sổ, kết ca; hoặc hệ thống tính tích điểm, hạng thẻ, hoa hồng, khấu trừ TNCN |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Mở báo cáo doanh thu, tờ khai, Sổ S1a, S2a | Tính doanh thu không gồm khoản thu hộ, chi hộ (BR-thuho-019) |
| 2 | Mở Sổ quỹ, công nợ khách hàng, kết ca | Gồm đủ khoản thu hộ, chi hộ theo tiền thực thu, còn nợ (BR-thuho-020) |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Màn cài đặt hoa hồng nhân viên | Sản phẩm thu hộ, chi hộ vẫn hiện và lọc được, ô mức hoa hồng khóa (BR-thuho-021) |
| 1b | Tích điểm, xét hạng thẻ khi đơn hoàn thành | Không tính các dòng thu hộ, chi hộ ở mọi chế độ tích điểm (BR-thuho-026) |

**Exception flow – Luồng lỗi**

Không có.

#### 4.6.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-thuho-019 | Các số liệu sau không gồm khoản thu hộ, chi hộ: báo cáo doanh thu, trang chủ tổng quan, báo cáo doanh thu đa chi nhánh, doanh thu theo hình thức thanh toán, doanh thu theo nhân viên, theo nhân viên và sản phẩm, sản phẩm bán chạy, báo cáo bán hàng theo sản phẩm, báo cáo lợi nhuận, phần doanh thu của báo cáo cuối ngày, doanh thu ca; tờ khai 01/CNKD, 01/TKN-CNKD; Sổ S1a-HKD (lấy tổng đơn trừ tổng các dòng thu hộ, chi hộ), Sổ S2a-HKD; tự động khấu trừ doanh thu tính thuế TNCN. Số liệu doanh thu tính theo tiền thu dùng phân bổ của BR-thuho-024. Áp dụng cả khi dữ liệu lấy từ đơn hàng (cửa hàng không kết nối hóa đơn) lẫn từ hóa đơn. |
| BR-thuho-020 | Sổ quỹ (tiền mặt, ngân hàng), công nợ khách hàng, phần tiền thu theo hình thức thanh toán của báo cáo cuối ngày và tiền mặt dự tính khi kết ca gồm đủ khoản thu hộ, chi hộ theo tiền thực thu, còn nợ. |
| BR-thuho-021 | Sản phẩm thu hộ, chi hộ không tính hoa hồng nhân viên; ô mức hoa hồng khóa ở màn cài đặt hoa hồng và ở chi tiết dòng trên đơn. |
| BR-thuho-026 | Tích điểm và giá trị xét hạng thẻ không tính các dòng thu hộ, chi hộ ở mọi chế độ tích điểm, kể cả chế độ "Tích điểm theo hóa đơn". |

## 5. Luồng ảnh hưởng

| Chức năng bị ảnh hưởng | Ảnh hưởng | Tham chiếu |
| :---- | :---- | :---- |
| Sản phẩm: Combo, Thành phẩm định mức, Liệu trình, Sản xuất, bán kèm, bảng giá | Không chọn được sản phẩm thu hộ, chi hộ | BR-thuho-023 |
| Sản phẩm: cập nhật hàng loạt, nhập/xuất Excel | Cập nhật hàng loạt bỏ qua trường không áp dụng; không nhập Excel cho sản phẩm thu hộ, chi hộ | BR-thuho-029, 030 |
| Kho: nhập, xuất, chuyển kho, kiểm kê | Không chọn được sản phẩm thu hộ, chi hộ | BR-thuho-023 |
| Danh bạ khách hàng / nhà cung cấp | Chặn xóa, đổi loại, ngừng hoạt động nhà cung cấp đang là bên nhận tiền: "Không thể xóa do **nhà cung cấp đang nhận tiền thu hộ, chi hộ**.", "Không thể đổi loại do **nhà cung cấp đang nhận tiền thu hộ, chi hộ**.", "Không thể ngừng hoạt động do **đang nhận tiền thu hộ, chi hộ**." | BR-thuho-027 |
| Sàn TMĐT, ShopeeFood, BeFood, GrabFood, QR Order, Zalo OA, TikTok Shop | Sản phẩm thu hộ, chi hộ không đăng bán, không ghép cặp, không hiện trên thực đơn và danh sách chọn | BR-thuho-023 |
| EasyBooks | Không đồng bộ sản phẩm thu hộ, chi hộ | BR-thuho-023 |
| Bán hàng: chiết khấu, voucher, chương trình khuyến mại, nhập đơn từ Excel | Không giảm giá dòng thu hộ, chi hộ | BR-thuho-009 |
| Thanh toán: nhiều hình thức, QR, điểm, thẻ khách hàng, ghi nợ, thu nợ | Phân bổ tiền thu cho khoản thu hộ, chi hộ trước; không dùng điểm cho khoản thu hộ, chi hộ | BR-thuho-024, 025 |
| Hóa đơn: 5 loại hình phát hành, máy tính tiền, phát hành lại cuối ngày, thuế đơn, giảm trừ thuế | Chỉ gồm dòng thường; đơn chỉ có khoản thu hộ, chi hộ không xuất hóa đơn | BR-thuho-012 |
| Chặn bán, chặn hoàn thành đơn do cấu hình, lỗi hóa đơn | Không áp dụng cho đơn chỉ có khoản thu hộ, chi hộ | BR-thuho-015 |
| Cấu hình phụ thu | Không đổi. Phụ thu là doanh thu của cửa hàng; khoản thu hộ, chi hộ không khai báo bằng phụ thu mà bằng sản phẩm loại "Thu hộ, chi hộ" | — |
| Bill in, xuất hóa đơn qua QR trên bill | Ẩn mã tra cứu với đơn chỉ có khoản thu hộ, chi hộ; in bên nhận tiền dưới dòng thu hộ, chi hộ | BR-thuho-014 |
| Phân loại thu chi, phiếu thu, phiếu chi, sổ quỹ | Hai phân loại hệ thống mới; phiếu tách theo phân loại | BR-thuho-013, 017, 028 |
| Hủy, trả hàng, đổi hàng, thay thế đơn | Đơn không có hóa đơn vẫn hủy, trả được; không thay thế đơn chỉ có khoản thu hộ, chi hộ | BR-thuho-017, 018 |
| Báo cáo doanh thu các loại, trang chủ, cuối ngày, quản lý ca, kết ca | Doanh thu không gồm khoản thu hộ, chi hộ; tiền thu, tiền mặt két giữ đủ | BR-thuho-019, 020 |
| Tờ khai 01/CNKD, 01/TKN-CNKD, Sổ S1a-HKD, Sổ S2a-HKD, khấu trừ doanh thu tính thuế TNCN | Không gồm khoản thu hộ, chi hộ | BR-thuho-019 |
| Tích điểm, hạng thẻ | Không tính khoản thu hộ, chi hộ ở mọi chế độ | BR-thuho-026 |
| Hoa hồng nhân viên | Không tính, khóa mức hoa hồng ở cài đặt và trên đơn | BR-thuho-021 |
| App (Mobile), bán offline | Áp dụng như Web | Mục 4 |
