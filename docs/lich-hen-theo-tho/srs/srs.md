
# Đặt lịch hẹn theo thợ (Nail & Spa)

## Lịch sử thay đổi tài liệu

| Ngày thay đổi | Vị trí thay đổi | Người viết | Mô tả thay đổi |
| :---- | :---- | :---- | :---- |
| 02/01/2027 | Toàn bộ | BA | Tạo mới từ giải pháp sơ bộ, luồng nghiệp vụ và UX đã chốt ngày 02/01/2027 |
| 02/01/2027 | 1.3, FR-01, 03, 05–12; BR-007, 013, 019, 020, 023, 026, 028, 030, 034, 035, 037, 038; mục 5 | BA | Sửa theo review PO: bỏ tiền cọc (tiệm không nhận cọc; BR-020 thành "không có tiền cọc"); Lịch sử có mốc bỏ thợ; nguồn khách trừ Khách lẻ; nhãn Sắp đến / Quá giờ cho cả Chưa có thợ; tìm kiếm mọi ngày từ hôm nay; khách có sẵn chưa có SĐT vẫn chọn được; giờ bận luôn theo giờ hẹn, kể cả khách đến sớm / muộn; hủy đơn sau ngày hẹn → Đã hủy; cảnh báo ở Bán hàng so cả lịch Đang làm, không so giữa các dòng bán; thợ gỡ khỏi chi nhánh như ngừng làm việc; Excel cột Thời lượng để đợt sau; chặn xóa liệt kê đủ lịch; Zalo chỉ mở Zalo, nhắn xong tích tay đã nhắc; lịch đã hủy một nút theo ngày |
| 02/01/2027 | 1.4, FR-01, 02, 03, 05, 06, 08, 12; BR-007, 009, 012, 023, 024, 025, 027, 038; mục 5 | BA | Review lượt 5: lịch xếp thợ một phần hiện cả ở lưới và nhóm Chưa có thợ; hủy đơn đã hoàn thành giữ Xong; khôi phục khi khách / dịch vụ đã xóa; lối tắt Thêm nhân viên theo quyền; đổi ngày cũng bỏ dấu nhắc; thêm nút Sao chép tin nhắc, ghi người nhắc; chặn tách đơn từ lịch cho mọi nền tảng |
| 02/01/2027 | FR-06; BR-029 | BA | Tách Hủy gộp (lịch về đơn gốc, vẫn Đang làm) với hủy hẳn đơn sau gộp (lịch mở lại) |


## 1. Tổng Quan

### 1.1 Mục đích

Chức năng Đặt lịch hẹn theo thợ được xây dựng nhằm giúp tiệm nail, spa, salon ghi và quản lý lịch khách đặt theo từng thợ, giúp chủ tiệm, thu ngân, lễ tân biết thợ nào trống, giờ nào kín, nhắc khách đúng lúc và khi khách tới thì mở đơn bán hàng có sẵn dịch vụ, thợ, gói mà không phải nhập lại.

Chức năng dựng trên nghiệp vụ Đặt bàn trước đang chạy, thay bàn bằng **thợ**. Điều gì không nêu trong tài liệu này thì giữ như Đặt bàn trước hiện tại.

### 1.2 Đối tượng sử dụng

| Role | Mô tả |
| :---- | :---- |
| Chủ tiệm / quản lý | Thiết lập thợ hiện trên lịch, thời gian cảnh báo; xem toàn bộ lịch; sửa kết quả lịch |
| Thu ngân / lễ tân | Ghi lịch khi khách gọi, xếp thợ, nhắc khách, bấm Khách đến, thanh toán, hủy lịch |
| Thợ | Xem lịch của mình và của tiệm |

Lịch hẹn không phân quyền riêng: mọi người dùng đăng nhập chi nhánh đều làm được mọi thao tác (BR-lichhen-002).

### 1.3 Phạm vi áp dụng

Áp dụng cho loại hình kinh doanh:
* Nail & Spa (spa, nail, salon)

Áp dụng cho nền tảng: Web (máy tính, máy tính bảng). Ứng dụng Mobile làm ở đợt sau (T2/2027), cùng nghiệp vụ.

Ngoài phạm vi đợt này: tiền cọc (tiệm nail, spa, salon không nhận cọc khi đặt lịch); giữ chỗ theo phòng / giường; khách tự đặt lịch online (T3); gửi tin Zalo xác nhận / nhắc lịch tự động (T2); cảnh báo trùng lịch thợ giữa các chi nhánh; kéo thả khối lịch trên lưới.

### 1.4 Tổng quan luồng nghiệp vụ (Business process)

```mermaid
flowchart LR
  A[Khách gọi / nhắn / tới tiệm] --> C[Tạo lịch hẹn]
  C --> D{Mọi dịch vụ đã có thợ?}
  D -- Chưa --> E[Chưa có thợ]
  D -- Rồi --> F[Đã hẹn]
  E -- Xếp thợ --> F
  E -- Khách đến --> G[Đang làm: đơn Bán hàng mở]
  F -- Khách đến --> G
  G -- Thanh toán xong --> H[Xong]
  G -- Hủy đơn chưa thanh toán --> D
  E -- Hủy lịch / 0h hôm sau --> X[Đã hủy]
  F -- Hủy lịch / 0h hôm sau --> X
  X -- Khôi phục (lịch từ hôm nay) --> D
  G -- Hủy đơn sau ngày hẹn --> X
  X -- Sửa kết quả: khách đã đến (lịch ngày cũ) --> H2[Xong · ghi bổ sung]
  H2 -- Sửa kết quả lại --> X
```

## 2. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích |
| :---- | :---- | :---- | :---- |
| US-01 | Thu ngân / lễ tân | Xem lịch theo thợ và theo giờ trên một màn | Biết ngay thợ nào trống khi khách gọi đặt |
| US-02 | Chủ tiệm | Tự chọn thợ hiện trên lịch và thời gian cảnh báo ngay trên màn lịch | Lịch chỉ có người làm dịch vụ, không phải vào cài đặt riêng |
| US-03 | Thu ngân / lễ tân | Ghi lịch nhanh chỉ với khách, giờ, dịch vụ và thợ | Ghi xong trong lúc khách còn trên điện thoại |
| US-04 | Thu ngân / lễ tân | Được cảnh báo khi thợ đã bận giờ đó | Không xếp trùng thợ ngoài ý muốn |
| US-05 | Thu ngân / lễ tân | Xếp thợ cho lịch chưa có thợ bằng một chạm | Lịch lên đúng dòng thợ mà không mở form |
| US-06 | Thu ngân / lễ tân | Nhắn Zalo nhắc khách ngay trên lịch và đánh dấu đã nhắc | Giảm khách quên hẹn, ca sau không gọi trùng |
| US-07 | Thu ngân | Khi khách tới, mở đơn bán hàng có sẵn khách, dịch vụ, thợ, gói | Không nhập lại, tính đúng hoa hồng và trừ đúng lượt gói |
| US-08 | Thu ngân | Khi bán cho khách không đặt lịch, biết nhân viên nào sắp có khách hẹn | Không giao khách vào thẳng cho thợ sắp có lịch |
| US-09 | Thu ngân / lễ tân | Hủy lịch kèm lý do, khôi phục khi khách quay lại | Thợ trống giờ để nhận khách khác; thống kê được khách không đến |
| US-10 | Chủ tiệm | Lịch chưa ai xử lý được tự ghi không đến, có báo, và sửa lại được khi sai | Dữ liệu không treo, báo cáo tỷ lệ không đến đúng thực tế |
| US-11 | Chủ tiệm | Xem ai đã tạo, sửa, hủy một lịch và lúc nào | Truy vết khi khách phàn nàn, vì ai cũng thao tác được |
| US-12 | Chủ tiệm | Khai báo thời lượng cho dịch vụ | Lịch tự tính giờ kết thúc, cảnh báo trùng chính xác |
| US-13 | Chủ tiệm | Không xóa nhầm dịch vụ hoặc khách đang có lịch | Lịch chưa xử lý không mất thông tin |

## 3. Danh sách các chức năng

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng |
| :---- | :---- | :---- | :---- | :---- |
| FR-01 | Mọi người dùng | Lịch hẹn | Xem lịch hẹn | Lưới thợ × giờ, nhóm Chưa có thợ, lọc, tìm, xem nhanh, lịch sử |
| FR-02 | Mọi người dùng | Lịch hẹn › Thiết lập | Thiết lập lịch hẹn | Thời gian cảnh báo, giữ lịch, thợ hiện trên lịch, lối tắt thêm nhân viên |
| FR-03 | Thu ngân, lễ tân | Lịch hẹn › Đặt / sửa lịch | Đặt lịch, sửa lịch | Chọn khách, giờ, dịch vụ + thợ; thông tin thêm; cảnh báo trùng thợ |
| FR-04 | Thu ngân, lễ tân | Lịch hẹn › Xem nhanh | Xếp thợ | Chạm chọn thợ cho lịch chưa có thợ |
| FR-05 | Thu ngân, lễ tân | Lịch hẹn › Xem nhanh | Nhắc khách | Mở Zalo nhắn khách, đánh dấu đã nhắc kèm giờ |
| FR-06 | Thu ngân | Lịch hẹn → Bán hàng | Khách đến | Mở đơn có sẵn khách, dịch vụ, thợ, gói |
| FR-07 | Thu ngân | Bán hàng | Cảnh báo trùng giờ khi chọn nhân viên phục vụ ở Bán hàng | Khách vào thẳng: danh sách nhân viên ghi ai có lịch hẹn sắp tới |
| FR-08 | Thu ngân, lễ tân | Lịch hẹn › Xem nhanh | Hủy lịch, khôi phục | Hủy có lý do chọn sẵn; khôi phục lịch từ hôm nay |
| FR-09 | Chủ tiệm, thu ngân | Lịch hẹn › Xem nhanh | Sửa kết quả lịch ngày cũ | Đổi lý do, hoặc ghi khách đã đến |
| FR-10 | Hệ thống | Lịch hẹn | Xử lý tự động theo giờ | Nhãn Sắp đến / Quá giờ, 0h tự ghi không đến, thợ ngừng làm việc / bị gỡ khỏi chi nhánh / bị xóa |
| FR-11 | Chủ tiệm | Thêm / sửa dịch vụ | Thời lượng dịch vụ | Trường Thời lượng (phút) mới trên dịch vụ |
| FR-12 | Chủ tiệm | Danh mục dịch vụ, Danh bạ khách hàng | Chặn xóa dữ liệu đang có lịch | Báo rõ từng lịch kèm link mở lịch đó |

## 4. Chi tiết các chức năng

### Trạng thái lịch hẹn (dùng chung cho mọi FR)

| Trạng thái | Nghĩa | Thao tác được phép |
| :---- | :---- | :---- |
| Chưa có thợ | Còn dịch vụ chưa có thợ, hoặc chưa có dịch vụ | Xếp thợ · Khách đến · Zalo · Sửa · In phiếu · Hủy lịch |
| Đã hẹn | Mọi dịch vụ đã có thợ | Khách đến · Zalo · Sửa · In phiếu · Hủy lịch |
| Đang làm | Đã bấm Khách đến, đơn bán hàng đang mở | Xem đơn |
| Xong | Đơn từ Khách đến đã hoàn thành (kể cả ghi nợ) | Xem đơn |
| Xong · ghi bổ sung | Lịch ngày cũ được sửa kết quả thành khách đã đến; không có đơn | Sửa kết quả |
| Đã hủy | Hủy lịch, có lý do | Khôi phục (lịch từ hôm nay) hoặc Sửa kết quả (lịch ngày đã qua) |

**Lịch chưa xử lý** = lịch ở trạng thái Chưa có thợ hoặc Đã hẹn, kể cả đang Sắp đến / Quá giờ; lịch Đang làm, Xong, Đã hủy không tính. Cụm này dùng thống nhất trong toàn tài liệu.

Nhãn tính theo giờ trên lịch chưa xử lý (Chưa có thợ hoặc Đã hẹn; không phải trạng thái): **Sắp đến**, **Quá giờ**. Lịch Đã hủy hiện nhãn theo lý do: **Đã hủy**, **Không đến**, **Không đến ⓘ** (hệ thống tự ghi).

### 4.1. FR-01 – Xem lịch hẹn

#### 4.1.1. Màn hình chức năng

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Màn Bán hàng | Nút Lịch hẹn | Button | — | — | Kèm số lịch đang Sắp đến của chi nhánh (ẩn số khi bằng 0). Mở màn Lịch hẹn |
| 2 | Thanh đầu | Ngày | Date picker + nút ‹ › + Hôm nay | Hôm nay | — | Định dạng DD/MM/YYYY |
| 3 | Thanh đầu | Nút + Đặt lịch | Button | — | — | Mở FR-03 |
| 4 | Thanh lọc | Tìm kiếm | Textbox | Trống | Không | Tìm theo tên khách, SĐT, mã lịch trên mọi ngày từ hôm nay (BR-lichhen-003); tối đa 100 ký tự; mọi ký tự |
| 4a | Thanh lọc | Lưới · Danh sách | Nút chuyển chọn một | Lưới (máy tính bảng dựng đứng: Danh sách) | — | Đổi cách hiển thị, giữ nguyên điều kiện lọc |
| 5 | Thanh lọc | Thợ | Dropdown | Tất cả | Không | Nguồn: Thợ hiện trên lịch (BR-lichhen-011) |
| 6 | Thanh lọc | Nút ⚙ Thiết lập | Button | — | — | Mở FR-02 |
| 7 | Thanh lọc | Lọc nhanh | Nhóm nút chọn một | Tất cả | — | Tất cả · Chưa có thợ · Quá giờ · Chưa nhắc · Đã hủy (BR-lichhen-004) |
| 8 | Thanh lọc | Chú thích màu | Nhãn | — | — | Chưa có thợ · Đã hẹn · Sắp đến · Quá giờ · Đang làm · Xong (BR-lichhen-005) |
| 9 | Nhóm Chưa có thợ | Danh sách lịch chưa có thợ | List | — | — | Giờ · khách · dịch vụ; gợi ý "Chọn thợ cho các dịch vụ còn thiếu.". Dịch vụ đã có thợ của lịch này vẫn hiện trên dòng thợ đó ở lưới (BR-lichhen-009) |
| 10 | Lưới | Dòng thợ × cột giờ | Grid | Cuộn tới giờ hiện tại | — | Mỗi dòng là một thợ hiện trên lịch; khối lịch đặt đúng khoảng giờ dịch vụ của thợ đó; có vạch giờ hiện tại |
| 11 | Lưới | Khối lịch | Card | — | — | Tên khách (dấu ✓ nếu đã nhắc) · giờ · dịch vụ; màu theo trạng thái / nhãn |
| 12 | Xem nhanh | Thông tin lịch | Popover | — | — | Mã lịch · SĐT · giờ hẹn · dịch vụ – thợ (dịch vụ đã ngừng kinh doanh có nhãn "Ngừng kinh doanh" để đổi trước khi khách đến) · kênh đặt · ghi chú · đơn (nếu có) |
| 13 | Xem nhanh | Nút thao tác | Button | — | — | Theo trạng thái (bảng Trạng thái lịch hẹn) |
| 14 | Xem nhanh | Lịch sử | Dòng thu gọn | Thu gọn | — | Bấm mở danh sách mốc (BR-lichhen-007) |
| 15 | Đầu màn | Thông báo tự ghi không đến | Alert một dòng | Ẩn | — | Hiện suốt ngày sau lần tự ghi, với mọi người dùng (BR-lichhen-036); nút Xem, không có nút đóng |
| 16 | Vùng lưới | Hướng dẫn ngày trống | Empty state | — | — | "Chưa có lịch hẹn trong ngày." + 3 bước + nút Đặt lịch (BR-lichhen-006) |

Máy tính bảng dựng đứng: hiện dạng Danh sách theo giờ, nhóm Chưa có thợ ở đầu, cùng bộ lọc.

#### 4.1.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Xem lịch theo thợ, theo giờ; mở thông tin một lịch để thao tác |
| Điều kiện kích hoạt | Người dùng đăng nhập chi nhánh thuộc loại hình Nail & Spa (BR-lichhen-001) |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm nút Lịch hẹn trên màn Bán hàng | Mở màn Lịch hẹn ngày hôm nay của chi nhánh đang đăng nhập (BR-lichhen-003), lưới cuộn tới giờ hiện tại |
| 2 | Đổi ngày, chọn thợ hoặc bấm nút lọc nhanh | Hiển thị lịch của ngày đang xem khớp điều kiện; đổi Lưới ↔ Danh sách vẫn giữ điều kiện |
| 3 | Bấm một khối lịch hoặc một lịch trong nhóm Chưa có thợ | Mở xem nhanh kèm nút thao tác theo trạng thái và dòng Lịch sử thu gọn |
| 4 | Bấm dòng "Cập nhật lần cuối …" | Mở danh sách mốc lịch sử của lịch (BR-lichhen-007) |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Ngày đang xem chưa có lịch | Hiện hướng dẫn ngày trống (BR-lichhen-006) |
| 1b | Hôm nay hệ thống đã tự ghi không đến | Đầu màn hiện thông báo tự ghi; bấm Xem mở lọc Đã hủy của ngày đó; sang ngày mới tự ẩn |
| 2a | Chọn ngày đã qua | Chỉ xem; bấm ô trống trên lưới không mở form đặt lịch (BR-lichhen-015) |
| 2b | Chọn lọc Đã hủy | Hiện các lịch Đã hủy với nhãn theo lý do |
| 2c | Không có lịch khớp điều kiện lọc | Hiện "Không tìm thấy lịch hẹn phù hợp." |
| 2d | Gõ tìm kiếm | Chuyển sang Danh sách, hiện lịch khớp của mọi ngày từ hôm nay, nhóm theo ngày; xóa ô tìm thì về ngày đang xem |
| 3a | Lịch nhiều thợ | Lịch hiện ở dòng của từng thợ, đúng khoảng giờ thợ đó làm, cùng mã lịch (BR-lichhen-009) |
| 3b | Lịch Đang làm / Xong của thợ không còn trên lịch | Dạng Danh sách vẫn hiện đủ; Lưới không có dòng của thợ đó |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1c | Tải lịch không thành công | "Chưa tải được lịch hẹn. Vui lòng thử lại." | Hiện nút Thử lại, không hiển thị dữ liệu cũ như dữ liệu mới |
| 1d | Chi nhánh chưa có nhân viên đang hoạt động | "Chi nhánh chưa có nhân viên đang hoạt động." | Lưới không có dòng; Danh sách và Đặt lịch vẫn dùng được, lịch mới vào Chưa có thợ |
| 3c | Lịch vừa bị người khác thay đổi khi đang thao tác | "Lịch hẹn đã được cập nhật. Vui lòng tải lại." | Không ghi thao tác, tải lại lịch (BR-lichhen-008) |

#### 4.1.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-lichhen-001 | Lịch hẹn chỉ có ở chi nhánh loại hình Nail & Spa và luôn bật sẵn, không có công tắc bật / tắt |
| BR-lichhen-002 | Không phân quyền riêng: mọi người dùng đăng nhập chi nhánh đều xem, tạo, sửa, xếp thợ, Khách đến, hủy, khôi phục, sửa kết quả, chỉnh thiết lập được. Người thao tác được ghi lại (BR-lichhen-007) |
| BR-lichhen-003 | Lịch và thiết lập lịch hẹn tách theo chi nhánh đang đăng nhập. Tìm kiếm theo tên khách, SĐT, mã lịch lấy lịch của mọi ngày từ hôm nay; các lọc khác theo ngày đang xem |
| BR-lichhen-004 | Lọc nhanh: Tất cả (mọi lịch trừ Đã hủy) · Chưa có thợ · Quá giờ · Chưa nhắc (lịch Chưa có thợ / Đã hẹn chưa đánh dấu nhắc) · Đã hủy |
| BR-lichhen-005 | Tên trạng thái hiển thị: Chưa có thợ · Đã hẹn · Đang làm · Xong · Đã hủy. Màn lịch luôn có chú thích màu |
| BR-lichhen-006 | Ngày chưa có lịch hiện: "Chưa có lịch hẹn trong ngày." kèm 3 bước "1. Bấm Đặt lịch · 2. Khách tới, bấm Khách đến · 3. Thanh toán như bán hàng thường" và nút Đặt lịch; dùng chung cho Lưới và Danh sách |
| BR-lichhen-007 | Mọi lịch có Lịch sử, thu gọn mặc định một dòng "Cập nhật lần cuối {giờ} · {người làm} ▸". Ghi từ lúc tạo các mốc: tạo lịch, đổi ngày / giờ / khách / thợ / dịch vụ, tích / bỏ tích đã nhắc, Khách đến, hủy đơn, hủy lịch, tự ghi không đến, bỏ thợ khỏi lịch (BR-lichhen-035, ghi "Bỏ thợ {tên} do {lý do}": bỏ khỏi lịch / ngừng làm việc / gỡ khỏi chi nhánh / bị xóa; người làm là người bỏ tích hoặc "Hệ thống"), sửa kết quả, khôi phục. Mỗi mốc: thời điểm · người làm (mốc tự động ghi "Hệ thống") · việc đã làm. Mới nhất trên cùng; chỉ xem. Nguồn là Nhật ký hệ thống |
| BR-lichhen-008 | Thao tác trên lịch vừa bị người khác thay đổi (trạng thái hoặc nội dung) thì không ghi, yêu cầu tải lại. Một lịch chỉ sinh một đơn |
| BR-lichhen-009 | Lịch nhiều dịch vụ hiện ở dòng của từng thợ, theo khoảng giờ của dịch vụ thợ đó làm, cùng mã lịch. Lịch Chưa có thợ mà đã xếp thợ cho một phần dịch vụ: phần đã có thợ hiện trên dòng thợ đó, đồng thời lịch vẫn nằm trong nhóm Chưa có thợ cho tới khi đủ thợ |

### 4.2. FR-02 – Thiết lập lịch hẹn

#### 4.2.1. Màn hình chức năng

Popover mở từ nút ⚙ Thiết lập trên màn Lịch hẹn. Không có màn cấu hình riêng.

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Thiết lập | Cảnh báo khách sắp đến trước | Number (phút) | 60 | Có | Số nguyên 1–1440; chỉ chữ số. Helper: "Lịch hiện màu vàng trước giờ hẹn {X} phút." |
| 2 | Thiết lập | Giữ lịch sau giờ hẹn | Number (phút) | 15 | Có | Số nguyên 1–1440; chỉ chữ số. Helper: "Quá {Y} phút khách chưa đến, lịch hiện màu đỏ." |
| 3 | Thiết lập | Thợ hiện trên lịch | Checkbox list | Mọi nhân viên đang hoạt động của chi nhánh | Có (≥ 1) | Nguồn: nhân viên đang hoạt động của chi nhánh. Helper: "Bỏ tích thu ngân, tạp vụ không làm dịch vụ." |
| 4 | Thiết lập | + Thêm nhân viên | Link | — | — | Lối tắt sang màn Nhân viên; ẩn khi không có quyền thêm nhân viên (BR-lichhen-012) |
| 5 | Thiết lập | Hủy bỏ · Lưu | Button | — | — | |

#### 4.2.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Chỉnh thời gian cảnh báo, giữ lịch và danh sách thợ hiện trên lưới |
| Điều kiện kích hoạt | Đang ở màn Lịch hẹn |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm ⚙ Thiết lập | Mở popover với giá trị đang áp dụng của chi nhánh |
| 2 | Đổi giá trị, bấm Lưu | Lưu cho cả chi nhánh (BR-lichhen-010, BR-lichhen-011), áp dụng ngay, báo "Đã cập nhật thiết lập lịch hẹn." |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 2a | Bỏ tích thợ đang có lịch chưa xử lý | Hỏi "Bỏ {n} thợ khỏi lịch? {m} lịch chưa xử lý sẽ về Chưa có thợ." · Đồng ý: lưu, các lịch đó bỏ thợ và về Chưa có thợ (BR-lichhen-035) · Đóng: quay lại popover |
| 2b | Tích lại thợ đã bỏ | Dòng thợ hiện lại; lịch đã về Chưa có thợ không tự gán lại |
| 2c | Bấm Hủy bỏ hoặc bấm ra ngoài | Đóng popover, không lưu |
| 1a | Bấm + Thêm nhân viên (chỉ hiện khi người dùng có quyền thêm nhân viên) | Có thay đổi chưa lưu thì hỏi "Thoát mà không lưu thay đổi?"; rồi chuyển sang màn Nhân viên với pop-up Thêm nhân viên mở sẵn (BR-lichhen-012) |
| 1b | Lưu nhân viên mới ở màn Nhân viên | Như Thêm nhân viên hiện tại; nhân viên mới tự được tích vào Thợ hiện trên lịch; nút "← Quay lại Lịch hẹn" đưa về màn Lịch hẹn |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 2d | Để trống Cảnh báo khách sắp đến trước | "Vui lòng nhập thời gian cảnh báo." | Không lưu, giữ dữ liệu đang nhập |
| 2e | Để trống Giữ lịch sau giờ hẹn | "Vui lòng nhập thời gian giữ lịch." | Không lưu |
| 2f | Nhập 0, số âm, số lẻ hoặc quá 1440 | "Thời gian phải từ 1 đến 1440 phút." | Không lưu |
| 2g | Bỏ hết tích Thợ hiện trên lịch | "Vui lòng chọn ít nhất một thợ." | Không lưu |
| 2h | Lưu không thành công | "Chưa lưu được thiết lập. Vui lòng thử lại." | Giữ dữ liệu đang nhập |

#### 4.2.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-lichhen-010 | Thời gian cảnh báo và giữ lịch lưu chung theo chi nhánh, mặc định 60 / 15 phút; dùng cho nhãn Sắp đến, Quá giờ (BR-lichhen-034) |
| BR-lichhen-011 | Thợ hiện trên lịch lưu chung theo chi nhánh; mặc định mọi nhân viên đang hoạt động. Nhân viên mới thêm vào chi nhánh tự được tích; nhân viên ngừng làm việc tự bỏ tích. Danh sách chọn thợ ở FR-03, FR-04 chỉ gồm thợ hiện trên lịch |
| BR-lichhen-012 | Lối tắt + Thêm nhân viên mở màn Nhân viên với pop-up Thêm nhân viên mở sẵn; thêm nhân viên theo đúng luồng Nhân viên hiện tại, không làm form riêng. Màn Nhân viên mở từ lối tắt có nút Quay lại Lịch hẹn. Người dùng không có quyền thêm nhân viên (theo phân quyền Nhân viên hiện tại) thì không hiện lối tắt |

### 4.3. FR-03 – Đặt lịch, sửa lịch

#### 4.3.1. Màn hình chức năng

Drawer bên phải màn Lịch hẹn; lưới vẫn thấy phía sau.

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Khách | Khách hàng | Combobox tìm kiếm | Trống | Có | Nguồn: danh bạ loại Khách hàng / Khách hàng và Nhà cung cấp, trừ khách mặc định Khách lẻ. Tìm theo tên hoặc SĐT, từ 2 ký tự, tối đa 100 ký tự; mọi ký tự. Kết quả hiện tên · SĐT · gói còn lượt. Cuối danh sách "+ Thêm khách mới" |
| 2 | Khách (khi thêm mới) | Tên khách | Textbox | Trống | Có | Như Thêm khách hàng hiện tại |
| 3 | Khách (khi thêm mới) | Số điện thoại | Textbox | Trống | Có | Như Thêm khách hàng hiện tại; trùng khách có sẵn thì tự gắn khách đó (BR-lichhen-013) |
| 4 | Thời gian | Ngày hẹn | Date picker | Ngày đang xem; ngày đang xem đã qua thì hôm nay | Có | DD/MM/YYYY; từ hôm nay trở đi (BR-lichhen-015) |
| 5 | Thời gian | Giờ hẹn | Time picker | Theo ô đã bấm, hoặc mốc 15 phút kế tiếp (hôm nay) / 09:00 (ngày sau) | Có | HH:mm, bước 15 phút |
| 6 | Dịch vụ + thợ | Dịch vụ | Combobox (theo dòng) | Trống | Không | Nguồn: nhóm "Gói của khách" (gói còn lượt, kèm "còn x/y lượt") trên cùng, rồi dịch vụ đang kinh doanh. Thêm dòng bằng "+ Thêm dịch vụ" |
| 7 | Dịch vụ + thợ | Thợ | Dropdown (theo dòng) | Thợ của ô đã bấm (dòng đầu) | Không | Nguồn: Thợ hiện trên lịch; cạnh tên ghi "Trống" / "Bận {giờ}–{giờ}"; chỉ thợ chính (BR-lichhen-016) |
| 8 | Dịch vụ + thợ | Giờ | Nhãn, bấm để sửa | Tự tính nối tiếp | — | Hiện "14:00–14:45"; bấm mới cho sửa giờ bắt đầu, HH:mm bước 5 phút (BR-lichhen-017) |
| 9 | Dịch vụ + thợ | Tổng thời lượng | Nhãn | Tự cộng | — | "Tổng {n} phút" |
| 10 | Thêm thông tin (thu gọn) | Kênh đặt | Dropdown | Gọi điện | Không | Gọi điện · Zalo · Facebook · Đến trực tiếp · Khác (BR-lichhen-018) |
| 11 | Thêm thông tin | Ghi chú | Textarea | Trống | Không | Tối đa 500 ký tự; mọi ký tự |
| 12 | Cảnh báo | Thợ bận | Alert (dưới dòng dịch vụ) | Ẩn | — | "Thợ {tên} bận {giờ}–{giờ}." (BR-lichhen-019) |
| 13 | Chân form | Hủy bỏ · Lưu & In · Lưu | Button | — | — | |

#### 4.3.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Ghi lịch khách đặt, hoặc sửa lịch chưa xử lý |
| Điều kiện kích hoạt | Bấm + Đặt lịch, bấm ô trống trên lưới (ngày từ hôm nay), hoặc bấm Sửa trên lịch Chưa có thợ / Đã hẹn |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm ô trống trên lưới | Mở form với ngày, giờ của ô và thợ của dòng điền sẵn cho dòng dịch vụ đầu |
| 2 | Chọn khách (BR-lichhen-013) | Hiện khách đã chọn; nếu khách có gói còn lượt thì nhóm Gói của khách lên đầu danh sách dịch vụ (BR-lichhen-021) |
| 3 | Chọn dịch vụ và thợ cho từng dòng | Tự tính giờ từng dịch vụ và tổng thời lượng (BR-lichhen-017, BR-lichhen-037); kiểm tra thợ bận (BR-lichhen-019) |
| 4 | Bấm Lưu | Lưu lịch, xác định trạng thái (BR-lichhen-014); ghi mốc lịch sử; báo "Đã lưu lịch hẹn."; lịch hiện trên lưới |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Mở từ nút + Đặt lịch | Ngày đang xem (ngày đang xem đã qua thì hôm nay), giờ mặc định (mục 4.3.1 dòng 5), chưa có thợ |
| 1b | Mở từ Sửa | Form có sẵn thông tin lịch; lưu xong ghi mốc lịch sử đổi ngày / giờ / khách / thợ / dịch vụ |
| 2a | Khách chưa có trong danh bạ | Chọn "+ Thêm khách mới", nhập tên và SĐT; lưu lịch thì tạo khách mới |
| 3a | Không chọn dịch vụ nào | Cho lưu; lịch Chưa có thợ, thời lượng 60 phút |
| 3b | Thợ bận giờ đó | Hiện cảnh báo dưới dòng; vẫn cho lưu (BR-lichhen-019) |
| 3c | Sửa giờ bắt đầu một dòng cho hai thợ làm cùng lúc | Các dòng sau không tự dời; tổng thời lượng tính từ giờ hẹn tới giờ kết thúc muộn nhất |
| 3d | Dòng dịch vụ đã ngừng kinh doanh (khi sửa) | Dòng hiện nhãn "Ngừng kinh doanh", vẫn cho lưu; không chọn lại được dịch vụ đó |
| 3e | Gói trên dòng đã hết lượt / hết hạn (khi sửa) | Dòng hiện "Gói {tên gói} đã hết lượt." hoặc "Gói {tên gói} đã hết hạn."; người dùng đổi dịch vụ lẻ hoặc gói khác, không chặn lưu |
| 4a | Bấm Lưu & In | Lưu xong mới in Phiếu lịch hẹn (như in phiếu Đặt bàn trước hiện tại; mẫu gồm tên tiệm, mã lịch, khách, SĐT, ngày giờ, dịch vụ – thợ, ghi chú); in không được vẫn giữ lịch, báo "Đã lưu lịch hẹn. Chưa in được phiếu." |
| 4b | Đổi ngày hoặc giờ hẹn của lịch đã nhắc | Bỏ dấu đã nhắc (BR-lichhen-025) |
| 4c | Bấm Hủy bỏ hoặc đóng khi đã sửa | Hỏi "Thoát mà không lưu thay đổi?" |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 4d | Thiếu khách, ngày hoặc giờ | "Vui lòng chọn khách hàng." / "Vui lòng nhập {tên trường}." | Báo tại trường, focus trường lỗi đầu tiên, không lưu |
| 4e | Giờ hẹn đã qua (tạo mới hoặc đổi giờ) | "Giờ hẹn phải sau thời điểm hiện tại." | Không lưu (BR-lichhen-015) |
| 4f | Lịch vừa bị người khác bấm Khách đến / hủy | "Lịch hẹn đã được cập nhật. Vui lòng tải lại." | Không lưu, đóng form (BR-lichhen-008) |
| 4g | Lưu không thành công | "Chưa cập nhật được lịch hẹn. Vui lòng thử lại." | Giữ form và dữ liệu |

#### 4.3.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-lichhen-013 | Khách mới tạo từ lịch bắt buộc có tên và SĐT. Khách có sẵn trong danh bạ chưa có SĐT vẫn chọn được (không hiện nút Zalo, BR-lichhen-024). SĐT trùng khách có sẵn của chi nhánh thì gắn khách đó, không tạo khách trùng |
| BR-lichhen-014 | Lịch lưu xong: mọi dịch vụ có thợ → Đã hẹn; còn dịch vụ chưa có thợ hoặc chưa có dịch vụ nào → Chưa có thợ |
| BR-lichhen-015 | Không tạo mới hoặc đổi giờ lịch về thời điểm đã qua; sửa nội dung khác của lịch đang Quá giờ mà giữ nguyên giờ vẫn lưu được. Lịch Đang làm, Xong, Đã hủy không mở được form sửa |
| BR-lichhen-016 | Mỗi dòng dịch vụ có tối đa một thợ chính; thợ phụ chọn trên đơn lúc thanh toán (như Tính hoa hồng hiện tại) |
| BR-lichhen-017 | Giờ bắt đầu dòng đầu = giờ hẹn; dòng sau = giờ kết thúc dòng trước. Giờ kết thúc dòng = giờ bắt đầu + thời lượng dịch vụ (BR-lichhen-037). Người dùng sửa được giờ bắt đầu từng dòng |
| BR-lichhen-018 | Kênh đặt không bắt buộc, mặc định Gọi điện; danh sách cố định Gọi điện, Zalo, Facebook, Đến trực tiếp, Khác; dùng cho báo cáo lịch hẹn |
| BR-lichhen-019 | Thợ bận = khoảng giờ dịch vụ của thợ chồng lên khoảng giờ dịch vụ khác của cùng thợ trong chi nhánh (trừ lịch Đã hủy). Không tính dòng bán của khách vào thẳng vì thu ngân thêm dòng lúc nào cũng có (đầu, giữa hoặc cuối buổi làm). Chỉ cảnh báo, không chặn. Giờ bận luôn tính theo giờ hẹn trên lịch, kể cả khi khách đến sớm / muộn; khối lịch trên lưới không dời |
| BR-lichhen-020 | Lịch hẹn không có tiền cọc (khác Đặt bàn trước): không nhập cọc, không hiện cọc trên lịch, đơn, phiếu in, hộp hủy lịch |
| BR-lichhen-021 | Gói chọn khi đặt lịch chỉ ghi nhớ, không trừ lượt; lượt trừ khi thanh toán đơn |

### 4.4. FR-04 – Xếp thợ

#### 4.4.1. Màn hình chức năng

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Xem nhanh (lịch Chưa có thợ, một dịch vụ) | Chạm để xếp thợ | List chọn một | — | — | Nguồn: Thợ hiện trên lịch; thợ trống lên đầu; mỗi dòng ghi "Trống" / "Bận {giờ}–{giờ}" |
| 2 | Xem nhanh (lịch nhiều dịch vụ) | Nút Xếp thợ | Button | — | — | Mở FR-03 tại phần dịch vụ |
| 3 | Xem nhanh (lịch chưa có dịch vụ) | Nút Thêm dịch vụ | Button | — | — | Mở FR-03 tại phần dịch vụ |

#### 4.4.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Gán thợ cho lịch chưa có thợ |
| Điều kiện kích hoạt | Lịch ở trạng thái Chưa có thợ |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm một lịch trong nhóm Chưa có thợ | Xem nhanh hiện danh sách thợ (BR-lichhen-022) |
| 2 | Chạm một thợ | Gán thợ cho dịch vụ, lịch chuyển Đã hẹn và lên dòng của thợ, ghi mốc lịch sử, báo "Đã xếp thợ {tên}." |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Lịch có nhiều dịch vụ | Chỉ có nút Xếp thợ; mở FR-03 để chọn thợ từng dịch vụ |
| 1b | Lịch chưa có dịch vụ | Không có danh sách chọn thợ; xem nhanh hiện nút Thêm dịch vụ, mở FR-03 tại phần dịch vụ |
| 2a | Chạm thợ đang bận | Vẫn gán; hiện cảnh báo "Thợ {tên} bận {giờ}–{giờ}." (BR-lichhen-019) |
| 2b | Đổi thợ cho lịch Đã hẹn | Dùng Sửa (FR-03) |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 2c | Thợ vừa bị bỏ khỏi lịch / ngừng làm việc / bị gỡ khỏi chi nhánh / bị xóa | "Thợ {tên} không còn trên lịch." | Không gán, tải lại danh sách thợ |
| 2d | Lịch vừa bị người khác xếp thợ / Khách đến / hủy | "Lịch hẹn đã được cập nhật. Vui lòng tải lại." | Không gán (BR-lichhen-008) |
| 2e | Lưu không thành công | "Chưa cập nhật được lịch hẹn. Vui lòng thử lại." | Giữ trạng thái cũ |

#### 4.4.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-lichhen-022 | Thợ chỉ gán được cho dòng dịch vụ; lịch chưa có dịch vụ không chọn được thợ và luôn là Chưa có thợ. Xếp thợ một chạm chỉ áp dụng cho lịch Chưa có thợ có đúng một dịch vụ; lịch nhiều dịch vụ xếp qua form. Xếp thợ chỉ giữ chỗ, chưa phát sinh đơn, chưa ghi doanh thu |

### 4.5. FR-05 – Nhắc khách

#### 4.5.1. Màn hình chức năng

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Xem nhanh (Chưa có thợ / Đã hẹn) | Zalo | Button | — | — | Mở Zalo trò chuyện với SĐT khách ở tab mới (BR-lichhen-024) |
| 1a | Xem nhanh | Sao chép tin nhắc | Button | — | — | Chép câu nhắc mẫu vào bộ nhớ tạm (BR-lichhen-024) |
| 2 | Xem nhanh | Đã nhắc khách | Checkbox | Chưa tích | — | Đã tích thì nhãn đổi "Đã nhắc {giờ} · {người nhắc}" |

#### 4.5.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Nhắc khách trước giờ hẹn và ghi nhận đã nhắc |
| Điều kiện kích hoạt | Lịch Chưa có thợ hoặc Đã hẹn, kể cả đang Quá giờ |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm Sao chép tin nhắc rồi bấm Zalo trên xem nhanh | Chép câu nhắc mẫu, báo "Đã sao chép tin nhắc."; mở Zalo trò chuyện với khách ở tab mới (BR-lichhen-024); chưa đánh dấu gì |
| 2 | Nhắn xong, quay lại tab Lịch hẹn, tích ô Đã nhắc khách | Lưu giờ và người nhắc, ghi mốc lịch sử (BR-lichhen-023), lịch hiện "Đã nhắc {giờ} · {người nhắc}", khối lịch có dấu ✓, báo "Đã đánh dấu nhắc khách." |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Nhắc bằng cách khác (gọi điện, nhắn tin) | Tích thẳng ô Đã nhắc khách; lưu giờ nhắc |
| 2a | Bỏ tích Đã nhắc khách (tích nhầm) | Lịch trở lại Chưa nhắc, báo "Đã bỏ đánh dấu nhắc khách." |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 2b | Lịch vừa bị người khác thay đổi | "Lịch hẹn đã được cập nhật. Vui lòng tải lại." | Không đánh dấu (BR-lichhen-008) |
| 2c | Lưu dấu nhắc không thành công | "Chưa cập nhật được lịch hẹn. Vui lòng thử lại." | Không đánh dấu |

#### 4.5.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-lichhen-023 | Đã nhắc khách luôn do người dùng tự tích sau khi nhắc được (Zalo, gọi điện hay cách khác); bấm Zalo chỉ mở Zalo, không tự đánh dấu. Lưu giờ và người nhắc; hiện "Đã nhắc {giờ} · {người nhắc}"; tích và bỏ tích đều ghi mốc Lịch sử. Khi có tin Zalo nhắc lịch (T2), gửi thành công thì tự đánh dấu |
| BR-lichhen-024 | Nút Zalo mở Zalo trò chuyện với SĐT khách ở tab mới. Nút Sao chép tin nhắc chép câu cố định: "{Tên cửa hàng} xin nhắc {tên khách} lịch hẹn {giờ} ngày {ngày} với thợ {tên thợ}. Hẹn gặp lại!" (lịch chưa có thợ thì bỏ vế "với thợ …"); người dùng dán vào Zalo và sửa nếu cần. Khách chưa có SĐT thì không hiện nút Zalo |
| BR-lichhen-025 | Đổi ngày hoặc giờ hẹn thì bỏ dấu đã nhắc |

### 4.6. FR-06 – Khách đến

#### 4.6.1. Màn hình chức năng

Đơn mở trên màn Bán hàng hiện tại; chỉ nêu phần khác.

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Xem nhanh | Nút Khách đến | Button | — | — | Chỉ hiện với lịch chưa xử lý của hôm nay, kể cả Sắp đến / Quá giờ (BR-lichhen-026) |
| 2 | Đơn | Tab đơn | Tab | — | — | "{Tên khách} · {mã lịch}" |
| 3 | Đơn | Khách hàng | Như Bán hàng hiện tại | Khách của lịch | — | |
| 4 | Đơn | Nhãn nguồn | Nhãn | — | — | "Từ lịch hẹn {mã lịch} · {giờ hẹn} · Đang làm" |
| 5 | Đơn | Dòng dịch vụ | Như Bán hàng hiện tại | Dịch vụ của lịch | — | Nhân viên phục vụ điền sẵn theo thợ; dòng thuộc gói hiện "Trừ gói {tên gói}: còn x/y → x−1/y" |

#### 4.6.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Chuyển lịch hẹn thành đơn bán hàng không phải nhập lại |
| Điều kiện kích hoạt | Lịch hôm nay, trạng thái Đã hẹn hoặc Chưa có thợ |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm Khách đến | Lịch chuyển Đang làm, ghi mốc lịch sử; mở màn Bán hàng với đơn mới có sẵn khách, dịch vụ, nhân viên phục vụ, gói (BR-lichhen-020, BR-lichhen-026) |
| 2 | Thêm / bớt dịch vụ, đổi nhân viên nếu cần | Như Bán hàng hiện tại |
| 3 | Thanh toán | Như Bán hàng hiện tại; lịch chuyển Xong (BR-lichhen-027) |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Khách đến sớm hoặc muộn trong ngày | Cho bấm bình thường; lịch giữ nguyên giờ hẹn (BR-lichhen-019) |
| 1b | Lịch Chưa có thợ | Dòng dịch vụ chưa có nhân viên phục vụ; thu ngân chọn trên đơn |
| 1c | Lịch chưa có dịch vụ | Đơn chỉ có khách |
| 1d | Gói đã hết lượt / hết hạn / bị hủy, hoàn | Dòng đó tính giá bán thường, báo "Gói {tên gói} đã hết lượt.", "Gói {tên gói} đã hết hạn." hoặc "Gói {tên gói} không còn hiệu lực." |
| 1e | Thợ trên lịch đã ngừng làm việc / bị gỡ khỏi chi nhánh / bị xóa | Dòng vào đơn với nhân viên phục vụ để trống |
| 1i | Khách tới vào ngày khác ngày hẹn | Không có nút Khách đến; lễ tân Sửa ngày hẹn về hôm nay (FR-03) rồi bấm Khách đến. Lịch ngày cũ dùng Sửa kết quả (FR-09) |
| 2a | Lưu đơn chưa thanh toán | Lịch giữ Đang làm; Xem đơn mở lại đơn đó |
| 2b | Gộp đơn này với đơn khác | Cho gộp; lịch đi theo đơn sau gộp (BR-lichhen-029) |
| 2c | Hủy đơn khi chưa thanh toán | Mở lại lịch (BR-lichhen-028), báo "Đã mở lại lịch hẹn." |
| 2e | Hủy đơn chưa thanh toán vào ngày sau ngày hẹn | Lịch chuyển Đã hủy, lý do Khác (BR-lichhen-028) |
| 2f | Hủy gộp đơn | Lịch về lại đơn gốc của nó, vẫn Đang làm (BR-lichhen-029) |
| 3a | Thanh toán thiếu (ghi nợ) | Đơn hoàn thành theo Bán hàng hiện tại → lịch Xong |
| 3b | Đơn đã thanh toán sau đó trả hàng, thay thế hoặc hủy đơn | Lịch giữ Xong (BR-lichhen-027) |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1f | Dịch vụ đã ngừng kinh doanh | "Dịch vụ {tên} đã ngừng kinh doanh." | Không đưa dòng đó vào đơn; các dòng khác vẫn vào |
| 1g | Tạo đơn không thành công | "Chưa tạo được đơn. Vui lòng thử lại." | Lịch giữ trạng thái cũ |
| 1h | Lịch vừa được người khác bấm Khách đến | "Lịch hẹn đã được cập nhật. Vui lòng tải lại." | Không tạo đơn thứ hai; lịch hiện nút Xem đơn (BR-lichhen-008) |
| 2d | Tách đơn tạo từ lịch hẹn | "Không tách được đơn tạo từ lịch hẹn." | Không tách (BR-lichhen-029) |

#### 4.6.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-lichhen-026 | Lịch không sinh đơn, không ghi doanh thu; đơn chỉ sinh khi bấm Khách đến. Khách đến chỉ áp dụng cho lịch của hôm nay; lịch ngày khác vẫn sửa được. Đơn kế thừa khách, dịch vụ, nhân viên phục vụ theo thợ, gói đã chọn; gói hết lượt, hết hạn hoặc đã hủy / hoàn thì tính giá bán thường. Đơn từ lịch được thanh toán hoặc hủy trên bất kỳ thiết bị nào (kể cả Mobile) đều cập nhật trạng thái lịch |
| BR-lichhen-027 | Đơn từ Khách đến hoàn thành (kể cả ghi nợ) → lịch Xong. Trả hàng, thay thế hoặc hủy đơn đã hoàn thành sau đó không đổi trạng thái lịch (lịch giữ Xong) |
| BR-lichhen-028 | Hủy đơn từ Khách đến khi chưa thanh toán → lịch về Đã hẹn (đủ thợ) hoặc Chưa có thợ, bỏ liên kết đơn; thợ lấy lại theo lịch, không theo thợ đã đổi trên đơn; quá giờ thì hiện Quá giờ. Nếu ngày hẹn đã qua thì lịch chuyển Đã hủy, lý do Khác, ghi chú "Đơn đã hủy"; sửa lại được ở FR-09 |
| BR-lichhen-029 | Đơn từ Khách đến: gộp với đơn khác được, lịch đi theo đơn sau gộp (gộp hai đơn từ lịch hẹn thì cả hai lịch theo đơn sau gộp. Hủy gộp: mỗi lịch về lại đơn gốc của nó, vẫn Đang làm; Hủy hẳn đơn sau gộp khi chưa thanh toán: các lịch đó cùng mở lại theo BR-lichhen-028); không tách được |

### 4.7. FR-07 – Cảnh báo trùng giờ khi chọn nhân viên phục vụ ở Bán hàng

#### 4.7.1. Màn hình chức năng

Bổ sung cho bước chọn Nhân viên phục vụ của SRS Tính hoa hồng (FR-06 trang 60555704); chỉ nêu phần thêm.

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Dòng bán (ô 👤 chọn nhanh) và drawer Chi tiết sản phẩm | Nhân viên phục vụ | Select | Như hiện tại | Như hiện tại | Nhân viên có lịch hẹn chồng giờ thì cạnh tên ghi "Có lịch hẹn {giờ}–{giờ}" và xếp cuối; người khác giữ như hiện tại |
| 2 | Dưới dòng bán | Cảnh báo | Alert | Ẩn | — | "{Tên} có lịch hẹn {giờ}–{giờ} với {khách}." |

#### 4.7.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Giúp thu ngân không giao khách vào thẳng cho người sắp có khách hẹn |
| Điều kiện kích hoạt | Chi nhánh Nail & Spa; chọn nhân viên phục vụ cho dòng bán không qua lịch hẹn; có mạng |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Thêm dịch vụ vào đơn, mở chọn nhân viên phục vụ | Danh sách ghi trạng thái từng nhân viên (BR-lichhen-030) |
| 2 | Chọn nhân viên có lịch hẹn chồng giờ | Gán nhân viên như hiện tại; hiện cảnh báo dưới dòng; không chặn |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 2a | Chọn nhân viên không có lịch hẹn chồng giờ | Không cảnh báo |
| 2b | Dòng thuộc đơn mở từ Khách đến | Không cảnh báo với chính lịch của đơn; dịch vụ thêm vào đơn giao cho thợ khác có lịch hẹn chồng giờ thì vẫn cảnh báo |
| 2c | Đang bán offline | Không cảnh báo, bán như hiện tại |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1a | Không tải được lịch hẹn để so | — | Danh sách không ghi trạng thái, bán như hiện tại |

#### 4.7.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-lichhen-030 | Khi chọn nhân viên cho dòng bán không qua lịch hẹn: lấy khoảng từ lúc chọn + thời lượng dịch vụ (BR-lichhen-037), so với khoảng giờ dịch vụ của lịch chưa xử lý và lịch Đang làm của nhân viên đó trong ngày. Chỉ so với lịch hẹn, không so giữa các dòng bán với nhau (thu ngân thêm dòng lúc nào cũng có nên giờ không tin được). Dòng bán không tính vào giờ bận của lịch hẹn. Chồng giờ thì cảnh báo, không chặn. Chỉ ở Bán hàng Web / máy tính bảng khi có mạng |

### 4.8. FR-08 – Hủy lịch, khôi phục

#### 4.8.1. Màn hình chức năng

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Xem nhanh › ⋮ | In phiếu | Menu item | — | — | Lịch Chưa có thợ / Đã hẹn; in Phiếu lịch hẹn như Lưu & In (FR-03) |
| 2 | Xem nhanh › ⋮ | Hủy lịch | Menu item | — | — | Lịch Chưa có thợ / Đã hẹn |
| 3 | Hộp Hủy lịch hẹn? | Lý do | Radio | Khách không đến (lịch Quá giờ) / Khách báo hủy (còn lại) | Có | Khách không đến · Khách báo hủy · Khác |
| 4 | Hộp Hủy lịch hẹn? | Ghi chú | Textbox | Trống | Không | Chỉ hiện khi chọn Khác; tối đa 200 ký tự; mọi ký tự |
| 5 | Hộp Hủy lịch hẹn? | Mô tả | Text | — | — | "Lịch của {khách} lúc {giờ} sẽ chuyển sang Đã hủy." |
| 6 | Hộp Hủy lịch hẹn? | Đóng · Hủy lịch | Button | — | — | |
| 7 | Xem nhanh (Đã hủy) | Khôi phục | Button | — | — | Chỉ hiện với lịch từ hôm nay trở đi; lịch ngày đã qua hiện Sửa kết quả (FR-09) |

#### 4.8.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Giải phóng giờ của thợ khi khách hủy / không đến; lấy lại lịch khi khách quay lại |
| Điều kiện kích hoạt | Lịch Chưa có thợ / Đã hẹn (hủy); lịch Đã hủy (khôi phục) |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm ⋮ › Hủy lịch | Mở hộp "Hủy lịch hẹn?" — "Lịch của {khách} lúc {giờ} sẽ chuyển sang Đã hủy.", lý do chọn sẵn (BR-lichhen-031) |
| 2 | Bấm Hủy lịch | Lịch chuyển Đã hủy, rời lưới, không tính vào thợ bận; ghi mốc lịch sử; báo "Đã hủy lịch hẹn." |
| 3 | Lọc Đã hủy, bấm Khôi phục | Lịch về Đã hẹn (đủ thợ) hoặc Chưa có thợ; ghi mốc lịch sử; báo "Đã khôi phục lịch hẹn." |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Lịch Quá giờ, khách tới muộn | Bấm Khách đến thay vì hủy (FR-06) |
| 3a | Thợ trên lịch đã bỏ khỏi lịch / ngừng làm việc / bị gỡ khỏi chi nhánh / bị xóa | Dịch vụ của thợ đó bỏ thợ, lịch về Chưa có thợ |
| 3b | Thợ đã bận giờ đó | Cảnh báo "Thợ {tên} bận {giờ}–{giờ}.", vẫn khôi phục |
| 3c | Lịch hôm nay đã quá giờ hẹn + giữ lịch | Khôi phục được, lịch hiện Quá giờ |
| 3d | Dịch vụ trên lịch đã bị xóa | Bỏ dòng dịch vụ đó, khôi phục phần còn lại; thợ xử lý như 3a |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 2a | Lịch vừa bị người khác thay đổi | "Lịch hẹn đã được cập nhật. Vui lòng tải lại." | Không hủy (BR-lichhen-008) |
| 2b | Hủy không thành công | "Chưa cập nhật được lịch hẹn. Vui lòng thử lại." | Lịch giữ trạng thái cũ |
| 3e | Lịch vừa bị người khác thay đổi | "Lịch hẹn đã được cập nhật. Vui lòng tải lại." | Không khôi phục (BR-lichhen-008) |
| 3f | Khách hàng của lịch đã bị xóa | "Khách hàng của lịch đã bị xóa." | Không khôi phục |
| 3g | Khôi phục không thành công | "Chưa cập nhật được lịch hẹn. Vui lòng thử lại." | Lịch giữ Đã hủy |

#### 4.8.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-lichhen-031 | Hủy lịch luôn có lý do, chọn sẵn Khách không đến khi lịch Quá giờ, Khách báo hủy với các trường hợp còn lại; Khác thì có thể nhập ghi chú (không bắt buộc). Lý do dùng cho nhãn và báo cáo tỷ lệ không đến. Lịch Đang làm / Xong không hủy được (hủy đơn ở FR-06). Lịch đã hủy từ hôm nay trở đi chỉ có Khôi phục (hủy nhầm lý do thì khôi phục rồi hủy lại); lịch ngày đã qua chỉ có Sửa kết quả (FR-09) |

### 4.9. FR-09 – Sửa kết quả lịch ngày cũ

#### 4.9.1. Màn hình chức năng

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Xem nhanh (Đã hủy hoặc Xong · ghi bổ sung, ngày đã qua) | Nút Sửa kết quả | Button | — | — | Kể cả lịch hệ thống tự ghi |
| 2 | Hộp Sửa kết quả lịch hẹn | Kết quả | Radio | Kết quả hiện tại | Có | Khách đã đến · Khách không đến · Khách báo hủy · Khác. Helper khi chọn Khách đã đến: "Chỉ ghi nhận, không tạo đơn, không thay đổi tiền." |
| 3 | Hộp | Ghi chú | Textbox | Trống | Không | Tối đa 200 ký tự; mọi ký tự |
| 4 | Hộp | Hủy bỏ · Lưu | Button | — | — | |

#### 4.9.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Sửa kết quả lịch ngày cũ cho đúng thực tế, gồm ghi bổ sung khách đã đến |
| Điều kiện kích hoạt | Lịch ngày đã qua, trạng thái Đã hủy hoặc Xong · ghi bổ sung |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm Sửa kết quả | Mở hộp "Sửa kết quả lịch hẹn" |
| 2 | Chọn kết quả mới, bấm Lưu | Cập nhật kết quả (BR-lichhen-032, BR-lichhen-033), bỏ ⓘ; ghi mốc lịch sử; báo "Đã cập nhật kết quả lịch hẹn." |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 2a | Chọn Khách đã đến | Lịch chuyển Xong · ghi bổ sung |
| 2b | Chọn một lý do không đến / hủy | Lịch là Đã hủy, nhãn theo lý do mới |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 2c | Lịch vừa bị người khác thay đổi | "Lịch hẹn đã được cập nhật. Vui lòng tải lại." | Không lưu (BR-lichhen-008) |
| 2d | Lưu không thành công | "Chưa cập nhật được lịch hẹn. Vui lòng thử lại." | Lịch giữ kết quả cũ |

#### 4.9.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-lichhen-032 | Sửa kết quả chỉ cho lịch ngày đã qua; chỉ sửa kết quả và ghi chú, không sửa giờ, thợ, dịch vụ. Sửa được nhiều lần, kể cả lịch hệ thống tự ghi. Mỗi lần sửa ghi một mốc lịch sử "kết quả cũ → kết quả mới". Báo cáo tỷ lệ không đến tính theo kết quả mới |
| BR-lichhen-033 | Khách đã đến chỉ là ghi nhận: lịch chuyển Xong · ghi bổ sung, không tạo đơn, không liên kết đơn, không thay đổi tiền, doanh thu, thuế, gói, hoa hồng |

### 4.10. FR-10 – Xử lý tự động theo giờ

#### 4.10.1. Màn hình chức năng

Không có màn riêng; kết quả hiện trên FR-01.

#### 4.10.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Giữ nhãn và trạng thái lịch đúng theo thời gian mà không cần người dùng thao tác |
| Điều kiện kích hoạt | Theo mốc thời gian hoặc sự kiện nhân viên |

**Main flow – Luồng chính**

| Bước | Thời điểm | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Trước giờ hẹn X phút | Lịch chưa xử lý hiện nhãn Sắp đến (vàng); nút Lịch hẹn ở Bán hàng đếm số lịch này (BR-lichhen-034) |
| 2 | Sau giờ hẹn Y phút, chưa bấm Khách đến | Hiện nhãn Quá giờ (đỏ); không tự hủy trong ngày (BR-lichhen-034) |
| 3 | 0h ngày hôm sau | Tự ghi Khách không đến cho lịch ngày cũ chưa xử lý (BR-lichhen-036) |
| 4 | Thợ bị bỏ khỏi Thợ hiện trên lịch / ngừng làm việc / bị gỡ khỏi chi nhánh / bị xóa | Bỏ thợ khỏi lịch chưa xử lý của thợ đó (BR-lichhen-035), ghi mốc lịch sử (BR-lichhen-007); màn đang thao tác (Lịch hẹn hoặc Nhân viên) báo "{n} lịch của thợ {tên} đã chuyển sang Chưa có thợ." |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 3a | Có lịch được tự ghi | Màn Lịch hẹn hiện suốt ngày "{n} lịch ngày {ngày} chưa xử lý đã được ghi Khách không đến." kèm Xem; lịch có nhãn "Không đến ⓘ", xem nhanh ghi "Tự ghi Khách không đến lúc {giờ} {ngày} do lịch chưa được xử lý." |
| 4a | Thợ bị ngừng hoạt động ở nơi không có màn đang thao tác (ngừng nhân viên trên app Mobile) | Không báo; lịch vẫn chuyển sang nhóm Chưa có thợ và có mốc lịch sử |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1a | Giờ máy người dùng lệch | — | Nhãn tính theo giờ hệ thống |

#### 4.10.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-lichhen-034 | Áp cho lịch chưa xử lý (Chưa có thợ hoặc Đã hẹn). Sắp đến: từ giờ hẹn − X phút tới giờ hẹn + Y phút. Quá giờ: sau giờ hẹn + Y phút chưa Khách đến. X, Y theo BR-lichhen-010. Nhãn không phải trạng thái, không lưu; trong ngày không tự hủy |
| BR-lichhen-035 | Thợ bị bỏ khỏi lịch, ngừng làm việc, bị gỡ khỏi chi nhánh hoặc bị xóa: lịch chưa xử lý của thợ đó bỏ thợ khỏi dịch vụ, chuyển Chưa có thợ; lịch Đang làm / Xong / Đã hủy giữ nguyên tên thợ |
| BR-lichhen-036 | 0h ngày hôm sau, lịch ngày cũ còn Chưa có thợ / Đã hẹn tự hủy, lý do Khách không đến, nguồn Hệ thống, lưu thời điểm. Báo một dòng đầu màn Lịch hẹn suốt ngày hôm đó (không cần đóng), nhãn "Không đến ⓘ", dòng giải thích ở xem nhanh. Không đụng tiền, đơn, gói. Sửa lại được ở FR-09 |

### 4.11. FR-11 – Thời lượng dịch vụ

#### 4.11.1. Màn hình chức năng

Thêm một trường vào màn Thêm / sửa sản phẩm loại Dịch vụ hiện tại; các trường khác giữ nguyên.

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Thông tin dịch vụ | Thời lượng (phút) | Number | Trống | Không | Số nguyên 1–600; chỉ chữ số. Chỉ hiện với chi nhánh loại hình Nail & Spa. Helper: "Dùng để xếp lịch hẹn, không ảnh hưởng giá." |

#### 4.11.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Khai báo thời gian làm dịch vụ để lịch tự tính giờ kết thúc |
| Điều kiện kích hoạt | Thêm hoặc sửa dịch vụ ở chi nhánh Nail & Spa |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Nhập Thời lượng khi thêm / sửa dịch vụ, bấm Lưu | Lưu như sản phẩm hiện tại (BR-lichhen-037) |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Để trống | Lưu bình thường; lịch tính 60 phút |
| 1b | Sửa thời lượng khi đã có lịch dùng dịch vụ này | Chỉ áp dụng cho lịch tạo / sửa sau đó; lịch đã lưu giữ nguyên giờ |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1c | Nhập 0, số âm, số lẻ hoặc quá 600 | "Thời lượng phải từ 1 đến 600 phút." | Không lưu |

#### 4.11.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-lichhen-037 | Thời lượng dịch vụ không bắt buộc, trống thì tính 60 phút; chỉ dùng để xếp lịch và tính giờ bận, không đổi giá, không đổi cách tính tiền theo thời gian của loại Dịch vụ (block, thời gian sử dụng, khung giờ). Đợt này chỉ nhập trên màn thêm / sửa dịch vụ; nhập / xuất Excel sản phẩm chưa có cột Thời lượng (đợt sau) |

### 4.12. FR-12 – Chặn xóa dữ liệu đang có lịch

#### 4.12.1. Màn hình chức năng

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Hộp thông báo | Tiêu đề | Alert dialog | — | — | "Không xóa được dịch vụ đang có lịch hẹn chưa xử lý." / "Không xóa được khách hàng đang có lịch hẹn chưa xử lý." |
| 2 | Hộp thông báo | Mô tả | Text | — | — | "Vui lòng xử lý các lịch dưới đây trước khi xóa." |
| 3 | Hộp thông báo | Danh sách lịch | List link | — | — | Mỗi dòng "{mã lịch} · {ngày} {giờ} · {khách} · {dịch vụ}"; liệt kê đủ mọi lịch, gần nhất trước, danh sách cuộn được |
| 4 | Hộp thông báo | Đóng | Button | — | — | |

#### 4.12.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Không để lịch chưa xử lý mất dịch vụ hoặc khách |
| Điều kiện kích hoạt | Xóa dịch vụ (Danh mục sản phẩm) hoặc xóa khách hàng (Danh bạ) |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Xóa dịch vụ / khách hàng đang có lịch chưa xử lý | Không xóa; hiện hộp thông báo kèm danh sách lịch (BR-lichhen-038) |
| 2 | Bấm một dòng lịch | Mở màn Lịch hẹn đúng ngày đó, mở sẵn xem nhanh của lịch |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Không có lịch chưa xử lý | Xóa như hiện tại |
| 1b | Xóa hàng loạt | Mục bị chặn liệt kê riêng trong kết quả; các mục khác vẫn xóa |
| 1c | Ngừng kinh doanh dịch vụ / ngừng hoạt động khách | Cho như hiện tại; lịch giữ nguyên |

**Exception flow – Luồng lỗi**

Như luồng xóa hiện tại.

#### 4.12.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-lichhen-038 | Chặn xóa dịch vụ hoặc khách hàng còn lịch chưa xử lý (lịch Đã hủy không chặn; khôi phục lịch đó xử lý ở FR-08); thông báo liệt kê từng lịch có link mở đúng lịch đó. Ngừng kinh doanh / ngừng hoạt động vẫn cho |

## 5. Luồng ảnh hưởng

Chưa có tài liệu phân tích ảnh hưởng riêng; mục này đi theo danh mục điểm chạm EasyPOS và kết quả soát phạm vi ngày 02/01/2027.

**Chức năng gần giống:** Đặt bàn trước (F&B) — dùng lại nghiệp vụ (trạng thái, in phiếu, hủy, khôi phục; bỏ tiền cọc), đổi đối tượng giữ chỗ từ bàn sang thợ. Không giữ chỗ theo phòng / giường vì tiệm nail, salon bị giới hạn bởi thợ; phòng / giường để đợt sau.

**Dịch vụ tính tiền theo thời gian** (block, thời gian sử dụng, khung giờ) — không dùng lại: các trường đó để tính tiền theo thời gian khách thực dùng, còn Thời lượng chỉ để ước giờ kết thúc khi xếp lịch, không đổi giá. Hai trường tách riêng để chủ tiệm không nhầm.

| Nhóm | Chức năng | Ảnh hưởng |
| :---- | :---- | :---- |
| Dữ liệu nền | Danh mục dịch vụ | Thêm trường Thời lượng (FR-11); chặn xóa dịch vụ còn lịch (FR-12). Nhập / xuất Excel, cập nhật hàng loạt: không đổi đợt này (cột Thời lượng làm đợt sau) |
| Dữ liệu nền | Danh sách sản phẩm | Không đổi: Thời lượng chỉ hiện trong màn thêm / sửa dịch vụ, không thêm cột danh sách |
| Dữ liệu nền | Khách hàng | Tạo khách mới từ lịch theo SĐT; chặn xóa khách còn lịch (FR-12) |
| Dữ liệu nền | Đổi loại danh bạ, khách ngừng hoạt động | Đổi loại danh bạ: lịch giữ nguyên khách. Khách ngừng hoạt động: lịch giữ nguyên; bấm Khách đến xử lý như Bán hàng hiện tại với khách ngừng hoạt động |
| Dữ liệu nền | Nhân viên | Nhân viên mới tự có trên lịch; ngừng làm việc, gỡ khỏi chi nhánh hoặc xóa nhân viên → lịch chưa xử lý về Chưa có thợ; nhận lối tắt Thêm nhân viên từ Lịch hẹn (FR-02) |
| Dữ liệu nền | Phân quyền | Không thêm quyền, mọi người dùng chi nhánh dùng được Lịch hẹn. Lối tắt + Thêm nhân viên theo quyền Nhân viên hiện tại, không có quyền thì ẩn (BR-lichhen-012) |
| Dữ liệu nền | Khuyến mại, voucher, thẻ thành viên, điểm | Không đổi: áp trên đơn như hiện tại; lịch không có giá trị tiền |
| Dữ liệu nền | Liệu trình | Hiện gói còn lượt khi đặt lịch; trừ lượt vẫn theo thanh toán |
| Giao dịch bán | Bán hàng | Nút Lịch hẹn + số Sắp đến; đơn từ Khách đến (FR-06); cảnh báo chọn nhân viên phục vụ (FR-07); hủy đơn chưa thanh toán trả lịch về; gộp được, không tách |
| Giao dịch bán | Tính hoa hồng | Không đổi cách tính; nhân viên phục vụ lấy từ thợ trên lịch; thêm trạng thái có lịch hẹn ở bước chọn nhân viên (FR-07) |
| Giao dịch bán | Bán hàng offline, Mobile | Offline không cảnh báo trùng giờ; màn Lịch hẹn trên Mobile làm T2. Ngay đợt này: đơn từ lịch thanh toán hoặc hủy trên Mobile vẫn cập nhật trạng thái lịch (BR-lichhen-026). Tách đơn tạo từ lịch (BR-lichhen-029) chặn ở hệ thống cho mọi nền tảng; app Mobile hiện tách được đơn chưa hoàn thành nên nhận thông báo lỗi chung khi tách đơn loại này. Gộp đơn chạy như nhau trên mọi nền tảng. Dev xác nhận app Mobile có cần sửa để hiện lỗi đúng không |
| Giao dịch bán | Mẫu in | Thêm mẫu Phiếu lịch hẹn (khách, giờ, dịch vụ – thợ, ghi chú), tạo sẵn cho mọi cửa hàng Nail & Spa hiện có |
| Giao dịch bán | Phụ thu | Không đổi: phụ thu áp trên đơn như hiện tại; lịch không có phụ thu |
| Giao dịch bán | Đặt món QR, nhập Excel đơn, máy POS | Không đổi: không tạo được đơn từ lịch qua các kênh này; lịch hẹn chỉ dùng trên Web và máy tính bảng |
| Giao dịch bán | Sàn TMĐT, vận chuyển | Không đổi: đơn sàn / giao hàng không liên quan lịch hẹn, không tính vào thợ bận |
| Hậu bán hàng | Hủy đơn, trả hàng, thay thế, gộp / tách | Hủy đơn chưa thanh toán → lịch về (BR-lichhen-028); trả hàng, thay thế hoặc hủy đơn đã hoàn thành: lịch giữ Xong (BR-lichhen-027); gộp theo đơn sau gộp, không tách (BR-lichhen-029) |
| Tiền và chứng từ | Phiếu thu / chi, sổ quỹ, công nợ, ca / kết ca, đối soát | Không đổi: lịch không sinh chứng từ, không có tiền cọc |
| Hóa đơn và thuế | Hóa đơn điện tử, tờ khai, sổ S1a / S2a, TNCN | Không đổi: doanh thu ghi trên đơn như hiện tại; sửa kết quả "khách đã đến" không tạo đơn |
| Báo cáo | Doanh thu, lợi nhuận, theo nhân viên, hoa hồng, cuối ngày | Không đổi. Báo cáo lịch hẹn (tỷ lệ không đến, kênh đặt) làm T3, dùng lý do hủy và kênh đặt của đợt này |
| Báo cáo | Báo cáo theo dịch vụ, theo khách hàng | Không đổi: số liệu lấy từ đơn; lịch chưa Khách đến không vào báo cáo |
| Tích hợp | Zalo OA – Gửi tin tự động | Sự kiện tạo / đổi lịch, mốc nhắc (T2); gửi được thì tự đánh dấu đã nhắc |
| Tích hợp | EasyBooks, EasyInvoice | Không đổi |
| Tích hợp | HRM | Không áp dụng: EasyPOS chưa tích hợp HRM |
| Hệ thống | Nhật ký hệ thống | Ghi mọi thao tác lịch hẹn và thiết lập (người làm, thời điểm); nguồn cho mục Lịch sử |
| Dữ liệu cũ | Cửa hàng Nail & Spa hiện có | Thiết lập mặc định 60 / 15 phút, mọi nhân viên đang hoạt động hiện trên lịch; dịch vụ cũ chưa có thời lượng tính 60 phút, tiệm nhập dần trên màn sửa dịch vụ; tạo sẵn mẫu Phiếu lịch hẹn |
| Dữ liệu cũ | Đổi loại hình | Hiện chưa có chức năng đổi loại hình; nếu có: rời Nail & Spa thì ẩn Lịch hẹn, giữ dữ liệu |
| Khác | Đặt bàn F&B | Không đổi |
| Khác | CSKH, triển khai | Cần hướng dẫn sử dụng Lịch hẹn và câu trả lời mẫu (không có tiền cọc, tự ghi không đến lúc 0h, sửa kết quả không tạo đơn) trước khi ra mắt. |
