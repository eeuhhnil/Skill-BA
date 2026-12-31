---
feature: san-pham-mobile-app
nguon_goc: SRS-EasyPOS-review/SRS-EasyPOS-review/srs-san-pham-mobile-app.html (bản reverse-engineer từ mã nguồn EasyPOS Mobile App, Flutter)
ngay_viet: 2026-12-31
trang_thai: draft
---

# SRS — Nghiệp vụ Sản phẩm (EasyPOS Mobile App)

## 1. Tổng quan

### 1.1 Mục đích

Đặc tả nghiệp vụ quản lý sản phẩm trên EasyPOS Mobile & Tablet: danh mục, tạo/sửa sản phẩm, đơn vị tính, thuộc tính/biến thể, tồn kho, nguyên vật liệu/combo, quét mã tạo nhanh, in tem, bảng giá, nhóm sản phẩm, bán kèm, lô/hạn dùng, IMEI/Serial — để PO, CSKH, QA, Dev dùng chung một nguồn tham chiếu khi làm việc với màn Sản phẩm trên App.

### 1.2 Luồng chính trên App

```mermaid
flowchart TD
    A[Mở danh sách sản phẩm] --> B{Tạo sản phẩm}
    B -->|Tạo đầy đủ| C[Khai tên, giá, thuế, đơn vị tính]
    B -->|Quét mã hàng loạt| D[Quét liên tiếp, điền nhanh từng dòng]
    C --> E[Khai thuộc tính / biến thể]
    C --> F[Khai tồn kho theo từng kho]
    E --> G[Gán nhóm sản phẩm, bán kèm]
    F --> H{Có quản lý lô / IMEI?}
    H -->|Có| I[Phân bổ lô hoặc nhập IMEI]
    H -->|Không| J[Lưu sản phẩm]
    I --> J
    G --> J
    D --> J
    J --> K[Thiết lập bảng giá áp dụng]
    K --> L[Sẵn sàng bán hàng / nhập xuất kho]
```

## 2. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích |
|---|---|---|---|
| US-01 | Chủ cửa hàng / Nhân viên kho | Tìm, lọc, sắp xếp và quét mã để thấy sản phẩm cùng tồn kho | Tra cứu nhanh hàng hoá, kể cả khi mất mạng |
| US-02 | Chủ cửa hàng | Tạo và sửa sản phẩm kèm ảnh, giá, thuế | Có danh mục đúng để bán và xuất hoá đơn |
| US-03 | Chủ cửa hàng | Ngừng kinh doanh, sao chép hoặc xoá sản phẩm | Giữ danh mục gọn, tạo nhanh hàng tương tự |
| US-04 | Chủ cửa hàng | Khai đơn vị tính quy đổi và biến thể (màu, size...) | Bán lẻ và bán sỉ cùng một mặt hàng |
| US-05 | Nhân viên kho | Khai tồn theo từng kho, hạn mức tồn, tồn đầu kỳ | Theo dõi tồn chính xác và nhận cảnh báo hết hàng |
| US-06 | Chủ quán ăn uống | Khai định mức nguyên vật liệu và khu vực chế biến | Trừ nguyên liệu và in đúng bếp/bar |
| US-07 | Chủ nhà thuốc | Lấy thông tin thuốc từ CSDL Dược Quốc gia | Đủ dữ liệu để liên thông |
| US-08 | Chủ tiệm cho thuê dịch vụ/phòng | Thiết lập giá theo giờ, ngày, khung giờ | Tính tiền tự động theo thời gian sử dụng |
| US-09 | Chủ cửa hàng tạp hoá/siêu thị | Quét liên tiếp mã vạch để thêm nhiều sản phẩm | Nhập danh mục ban đầu nhanh |
| US-10 | Nhân viên bán hàng | Tạo sản phẩm ngay khi quét mã không thấy | Không gián đoạn đơn đang bán |
| US-11 | Nhân viên cửa hàng | In tem mã vạch có tên, giá | Dán lên hàng để quét khi bán |
| US-12 | Chủ cửa hàng / Quản lý | Tạo bảng giá tăng/giảm so với giá chung, đặt thời gian hiệu lực | Bán theo nhiều mức giá |
| US-13 | Quản lý kho / Quản lý | Phân nhóm sản phẩm nhiều cấp | Tìm và bán nhanh, quản lý danh mục gọn |
| US-14 | Chủ cửa hàng F&B | Tạo nhóm bán kèm và gán cho sản phẩm | Thu ngân chọn đúng topping khi bán |
| US-15 | Thủ kho / Quản lý | Xem danh sách lô, lọc theo hạn và tồn, thêm, sửa, xoá lô | Kiểm soát hàng sắp hết hạn, hết hạn |
| US-16 | Thủ kho / Thu ngân | Phân bổ số lượng vào lô khi bật quản lý lô, xoá chứng từ kho hoặc huỷ đơn | Tồn kho theo lô đúng thực tế |
| US-17 | Nhân viên bán hàng / Thủ kho | Tra IMEI/Serial của sản phẩm theo kho và trạng thái | Biết máy nào còn, ở đâu |
| US-18 | Nhà thuốc | Lấy thông tin thuốc và đơn vị tính từ CSDL Dược Quốc gia | Khai báo nhanh, đủ điều kiện liên thông |

## 3. Danh sách các chức năng

| FR-ID | Tên chức năng |
|---|---|
| FR-01 | Danh sách sản phẩm, tìm kiếm, bộ lọc, chọn nhiều |
| FR-02 | Thêm, xem, sửa, sao chép, xoá, ngừng kinh doanh sản phẩm |
| FR-03 | Đơn vị tính chuyển đổi, thuộc tính, biến thể |
| FR-04 | Tồn kho, tồn đầu kỳ, định mức nguyên vật liệu, combo |
| FR-05 | Quét mã vạch thêm nhiều sản phẩm |
| FR-06 | In tem mã vạch |
| FR-07 | Bảng giá |
| FR-08 | Nhóm sản phẩm |
| FR-09 | Bán kèm / Topping |
| FR-10 | Danh sách lô, hạn sử dụng: tìm, lọc, thêm, xoá |
| FR-11 | Chi tiết & sửa lô, lô theo sản phẩm |
| FR-12 | Chọn lô & phân bổ lô |
| FR-13 | IMEI/Serial, chọn kho, chọn thuốc, chọn đơn vị tính |

Ghi chú: Combo chỉ xem được thành phần trên Mobile, không tạo/sửa/sao chép được (tạo trên Web).

---

## 4.1. FR-01 — Danh sách sản phẩm, tìm kiếm, bộ lọc & chọn nhiều

### 4.1.1 Bảng UI

| Thành phần | Loại | Ràng buộc |
|---|---|---|
| Ô tìm kiếm / quét mã | Text + quét camera/máy quét | Quét trùng khớp đúng 1 mã vạch thì lọc còn đúng sản phẩm đó |
| Lọc: Trạng thái | Chọn 1 | Đang kinh doanh (mặc định) / Ngừng kinh doanh |
| Lọc: Loại | Chọn 1 | Tất cả / Nguyên vật liệu / Thành phẩm / Dịch vụ / Combo |
| Lọc: Kho | Chọn 1 | Danh sách kho đang hoạt động |
| Lọc: Lô hàng | Chọn 1 | Chỉ hiện khi cửa hàng bật quản lý lô |
| Lọc: Nhóm sản phẩm | Chọn nhiều | Chỉ hiện khi bật nhóm sản phẩm |
| Sắp xếp | Chọn 1 | Ngày tạo, Tên, Số lượng tồn, Giá bán — mỗi tiêu chí có chiều tăng/giảm |

### 4.1.2 Luồng xử lý

**Main flow**
1. Người dùng mở màn Sản phẩm, hệ thống hiển thị danh sách sản phẩm Đang kinh doanh.
2. Người dùng tìm theo tên/mã, quét mã vạch, hoặc áp bộ lọc/sắp xếp.
3. Người dùng chạm một sản phẩm để xem chi tiết (FR-02).

**Alternative flow**
- 3a. Người dùng chạm nút thêm (+) để tạo sản phẩm mới (ẩn khi offline) — mở FR-02 hoặc FR-05 (quét mã tạo nhiều).
- 3b. Người dùng bật chế độ chọn nhiều để in tem (chỉ chọn được sản phẩm đã có mã vạch) — mở FR-06.

**Exception flow**
- Thiết bị đang offline: không mở được chi tiết sản phẩm và không tạo được sản phẩm mới.
- Quét mã không khớp sản phẩm nào: hệ thống báo lý do trả về từ máy chủ.

### 4.1.3 Quy tắc nghiệp vụ (BR)

| Mã | Quy tắc |
|---|---|
| BR-sanpham-001 | Danh sách mặc định chỉ hiện sản phẩm Đang kinh doanh. |
| BR-sanpham-002 | Offline: không mở chi tiết, không tạo sản phẩm mới. |
| BR-sanpham-003 | Chọn nhiều để in tem chỉ áp dụng cho sản phẩm đã có mã vạch. |

### 4.1.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Đề xuất nội dung mới |
|---|---|---|
| 1 | Mở chi tiết sản phẩm khi đang offline | "Không thể mở sản phẩm khi **mất kết nối mạng**." |
| 2 | Bấm "Tiếp tục" khi chưa chọn sản phẩm nào để in tem | "**Vui lòng chọn sản phẩm**." (giữ nguyên câu gốc) |
| 3 | Sản phẩm được chọn không có mã vạch | "Sản phẩm **chưa có mã vạch**." |
| 4 | Lỗi tải danh sách hoặc quét mã không thành công | "**Không tải được danh sách sản phẩm**. Vui lòng thử lại." |

---

## 4.2. FR-02 — Thêm, xem, sửa, sao chép, xoá sản phẩm

### 4.2.1 Bảng UI

| Trường | Bắt buộc | Ràng buộc |
|---|---|---|
| Ảnh sản phẩm | Không | Tối đa 5 ảnh |
| Tên sản phẩm | Có | Tối đa 500 ký tự, không chứa emoji |
| Loại sản phẩm (hàng hoá dịch vụ / đặc trưng) | Không | Chỉ hiện với cửa hàng bật "hàng đặc trưng" |
| Mã sản phẩm | Không | Tối đa 500 ký tự |
| Mã vạch | Không | Tối đa 500 ký tự, có quét camera |
| Khu vực chế biến | Không | Chỉ ngành ăn uống / Gas |
| Nhóm sản phẩm / Nhóm bán kèm | Không | Chọn nhiều, xem FR-08/FR-09 |
| Ngành nghề tính thuế | Không | Chọn từ danh sách |
| Mô tả | Không | Không giới hạn đặc biệt |
| Giá nhập | Có khi theo dõi tồn hoặc theo lô | Tối đa 15 ký tự số |
| Giá đã bao gồm thuế (công tắc) | — | Bật thì bắt buộc nhập "Giá bán sau thuế" |
| Giá bán | Có | Tối đa 15 ký tự số |
| Áp dụng thuế (VAT) | Không | Chọn 1 mức, mặc định theo cấu hình cửa hàng |
| Giảm trừ thuế | Không | Chỉ hiện khi cửa hàng cấu hình giảm thuế tách riêng |
| Thiết lập giá dịch vụ / tính giờ | Có (sản phẩm Dịch vụ) | Giá theo block / theo thời gian sử dụng / theo khung giờ / theo ngày; giờ trả phải sau giờ nhận |
| Mã thuốc, Số đăng ký, Đường dùng, Biệt dược, Hàm lượng, Hãng SX, Nước SX, Quy cách đóng gói | Có khi bật "Là thuốc" | Ngành Dược |

### 4.2.2 Luồng xử lý

**Main flow**
1. Người dùng chọn tính chất sản phẩm (Nguyên vật liệu / Thành phẩm / Dịch vụ) và nhập các trường bắt buộc.
2. Người dùng khai tồn kho ban đầu nếu có theo dõi tồn (FR-04).
3. Người dùng bấm Lưu; hệ thống tạo sản phẩm ở trạng thái Đang kinh doanh.
4. Hệ thống báo tạo sản phẩm thành công.

**Alternative flow**
- 3a. Giá bán = 0: hệ thống hỏi xác nhận trước khi lưu.
- 3b. Người dùng sửa số lượng tồn của sản phẩm đã có: hệ thống hỏi xác nhận tạo phiếu nhập/xuất chênh lệch tương ứng.
- 3c. Sản phẩm đã có biến thể và người dùng sửa thông tin chung (tên, giá, mã vạch, thuộc tính, đơn vị): hệ thống hiện bảng so sánh Cũ → Mới để xác nhận áp xuống từng biến thể.
- 3d. Người dùng bật "Là thuốc": bắt buộc bật theo dõi tồn kho và theo dõi lô; có thể lấy thông tin từ CSDL Dược Quốc gia (FR-13) để điền sẵn các trường thuốc.
- 3e. Người dùng ngừng kinh doanh / sao chép / xoá sản phẩm từ menu chi tiết.

**Exception flow**
- Offline: không lưu được thay đổi.
- Sao chép sản phẩm có kho đã ngừng hoạt động: "Không thể thêm sản phẩm do **kho {tên kho} đã ngừng hoạt động**."
- Đổi trạng thái (ngừng/kinh doanh lại) khi sản phẩm còn đơn hàng đang xử lý: "Không thể ngừng kinh doanh do **sản phẩm còn đơn hàng đang xử lý**."
- Tắt "Là thuốc" khi sản phẩm đã liên thông CSDL Dược có phiếu tồn đầu kỳ: hệ thống chặn, không cho tắt.
- Máy chủ từ chối lưu vì lý do không xác định: hệ thống báo lỗi chung, không mất dữ liệu người dùng vừa nhập.

### 4.2.3 Quy tắc nghiệp vụ (BR)

| Mã | Quy tắc |
|---|---|
| BR-sanpham-004 | Sản phẩm mới luôn ở trạng thái Đang kinh doanh. |
| BR-sanpham-005 | Combo chỉ xem thành phần; không tạo/sao chép được trên Mobile. |
| BR-sanpham-006 | Sản phẩm là thuốc bắt buộc có đơn vị tính, theo dõi tồn kho và theo dõi lô. |
| BR-sanpham-007 | Giá bán = 0 chỉ được lưu sau khi người dùng xác nhận. |

### 4.2.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Đề xuất nội dung mới |
|---|---|---|
| 1 | Thoát khi có thay đổi chưa lưu | Giữ nguyên popup xác nhận "Bỏ thay đổi?" — "Bạn có thay đổi chưa lưu. Bạn có chắc muốn huỷ bỏ các thay đổi này?" |
| 2 | Tạo sản phẩm thành công | "**Tạo sản phẩm thành công**." |
| 3 | Sửa sản phẩm thành công | "**Chỉnh sửa sản phẩm thành công**." |
| 4 | Máy chủ từ chối lưu không rõ lý do cụ thể | "**Lưu sản phẩm không thành công**. Vui lòng thử lại hoặc liên hệ tổng đài." |
| 5 | Giá bán = 0 | Giữ popup xác nhận: "Sản phẩm có giá bán = 0. Bạn có muốn tiếp tục lưu không?" |
| 6 | Sửa số lượng tồn | Giữ popup xác nhận hệ thống tự tạo phiếu nhập/xuất chênh lệch |
| 7 | Sao chép sản phẩm có kho đã ngừng hoạt động | "Không thể thêm sản phẩm do **kho {0} đã ngừng hoạt động**." |
| 8 | Bật "Giá đã bao gồm thuế" nhưng chưa nhập giá sau thuế | **Inline FE** — báo lỗi dưới ô "Giá bán sau thuế", bỏ toast |
| 9 | Giờ trả không lớn hơn giờ nhận (thiết lập giá theo khung giờ) | **Inline FE** — báo lỗi dưới ô "Giờ trả", bỏ toast |
| 10 | Quét mã không có dữ liệu gợi ý | "**Chưa có dữ liệu cho mã vạch này**." |
| 11 | Cập nhật/xoá ảnh thất bại | "**Cập nhật ảnh không thành công**. Vui lòng thử lại." |
| 12 | Xoá sản phẩm | Giữ popup xác nhận "Bạn có muốn xoá sản phẩm này không?" |
| 13 | Đổi trạng thái kinh doanh | Giữ popup xác nhận theo hành động (Ngừng kinh doanh / Kinh doanh lại) |
| 14 | Đổi trạng thái thất bại do còn đơn hàng đang xử lý | "Không thể ngừng kinh doanh **{tên sản phẩm}** do **còn đơn hàng đang xử lý**." |
| 15 | In tem khi sản phẩm chưa có mã vạch | "Sản phẩm **chưa có mã vạch**." |
| 16 | Tắt "Là thuốc" khi đã liên thông CSDL Dược có phiếu tồn đầu kỳ | "Không thể tắt **Là thuốc** do **đã liên thông CSDL Dược**." |
| 17 | Bật "Là thuốc" nhưng chưa bật theo dõi lô | **Inline FE** — báo lỗi cạnh công tắc "Sử dụng lô" (sản phẩm thuốc bắt buộc dùng lô), bỏ toast |
| 18 | Thuốc thiếu đơn vị tính | **Inline FE** — báo lỗi dưới ô "Đơn vị tính", bỏ toast |
| 19 | Chọn thuốc CSDL Dược có đơn vị tính không tương thích với dữ liệu đã phát sinh | "Cần **tạo sản phẩm mới** để dùng liên thông CSDL Dược với tồn kho hiện tại." |
| 20 | Đơn vị của thuốc chưa có trong hệ thống | Giữ popup xác nhận thêm đơn vị tính mới |
| 21 | Thêm đơn vị tính từ CSDL Dược thành công | "**Thêm đơn vị tính thành công**." |

---

## 4.3. FR-03 — Đơn vị tính chuyển đổi, thuộc tính & biến thể

### 4.3.1 Bảng UI

| Trường | Bắt buộc | Ràng buộc |
|---|---|---|
| Đơn vị tính chính | Có | Chọn từ danh mục đơn vị tính; không đổi được khi sản phẩm đã phát sinh giao dịch |
| Tên đơn vị tính mới | Có (khi tạo đơn vị) | Tối đa 25 ký tự |
| Đơn vị tính chuyển đổi | Có | Không trùng đơn vị chính và các đơn vị chuyển đổi khác |
| Giá trị quy đổi | Có | Khác 0 |
| Mã vạch (đơn vị chuyển đổi) | Không | Tối đa 50 ký tự |
| Giá bán (đơn vị chuyển đổi) | Có | Tự tính = giá bán đơn vị chính × tỷ lệ quy đổi, có thể sửa |
| Thuộc tính | Không | Tối đa 5 thuộc tính/sản phẩm |
| Giá trị thuộc tính | Không | Tối đa 400 ký tự, không trùng (không phân biệt hoa/thường) |

### 4.3.2 Luồng xử lý

**Main flow**
1. Người dùng chọn đơn vị tính chính cho sản phẩm.
2. Người dùng thêm đơn vị tính chuyển đổi (tỷ lệ quy đổi, giá bán riêng) nếu cần bán theo nhiều đơn vị.
3. Người dùng khai thuộc tính (ví dụ: màu, size) và giá trị của từng thuộc tính; hệ thống tự sinh biến thể là tổ hợp của các giá trị.
4. Người dùng bổ sung giá, mã vạch, kho hàng cho từng biến thể.

**Alternative flow**
- 3a. Người dùng sửa tên/giá/mã vạch/đơn vị ở sản phẩm chính: hệ thống đề nghị áp thay đổi tương ứng xuống các biến thể.
- 3b. Người dùng xoá một giá trị thuộc tính hoặc cả thuộc tính: hệ thống xác nhận trước khi xoá biến thể liên quan.

**Exception flow**
- Sản phẩm đã phát sinh chứng từ: không đổi được đơn vị tính.
- Còn thuộc tính chưa có giá trị nào: không cho lưu / không mở thêm thuộc tính mới.
- Biến thể theo dõi tồn kho nhưng thiếu thông tin kho: không lưu được.

### 4.3.3 Quy tắc nghiệp vụ (BR)

| Mã | Quy tắc |
|---|---|
| BR-sanpham-008 | Đơn vị chuyển đổi không trùng tên nhau và không trùng đơn vị chính. |
| BR-sanpham-009 | Tối đa 5 thuộc tính mỗi sản phẩm. |
| BR-sanpham-010 | Sản phẩm đã phát sinh giao dịch không đổi đơn vị tính. |
| BR-sanpham-011 | Sản phẩm theo dõi tồn kho thì mọi biến thể phải có thông tin kho. |

### 4.3.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Đề xuất nội dung mới |
|---|---|---|
| 1 | Thêm đơn vị chuyển đổi khi chưa chọn đơn vị chính | **Inline FE** — báo lỗi dưới ô "Đơn vị tính" chính, bỏ toast |
| 2 | Đổi đơn vị tính khi sản phẩm đã phát sinh chứng từ | "Không thể đổi đơn vị tính do **sản phẩm đã có giao dịch**." |
| 3 | Tên đơn vị chuyển đổi trùng đơn vị chính | **Inline FE** — báo lỗi dưới ô tên đơn vị chuyển đổi, bỏ toast |
| 4 | Tên đơn vị chuyển đổi trùng đơn vị chuyển đổi khác | **Inline FE** — báo lỗi dưới ô tên đơn vị chuyển đổi, bỏ toast |
| 5 | Chưa nhập tên đơn vị (khi tạo đơn vị mới) | **Inline FE** — báo lỗi dưới ô "Đơn vị tính", bỏ toast |
| 6 | Giá trị quy đổi = 0 | **Inline FE** — báo lỗi dưới ô "Giá trị quy đổi" ("Giá trị quy đổi phải khác 0"), bỏ toast |
| 7 | Xoá đơn vị chuyển đổi | Giữ popup xác nhận "Bạn có muốn xoá đơn vị tính này không?" |
| 8 | Nhập giá trị thuộc tính đã tồn tại | **Inline FE** — báo lỗi dưới ô giá trị thuộc tính, bỏ toast |
| 9 | Có thuộc tính chưa có giá trị (khi thêm thuộc tính mới / lưu sản phẩm) | "**Thuộc tính {tên}** chưa có giá trị. Vui lòng **bổ sung giá trị**." |
| 10 | Xoá một thuộc tính khỏi sản phẩm | Giữ popup xác nhận "Xoá thuộc tính này? Hàng hoá sẽ không còn thuộc tính {tên}." |
| 11 | Xoá một giá trị/biến thể | Giữ popup xác nhận "Xoá biến thể này? Hàng hoá sẽ không còn biến thể {tên}." |
| 12 | Xoá thuộc tính trong danh mục dùng chung | Giữ popup xác nhận |
| 13 | Cập nhật thông tin chung xuống biến thể | Giữ popup xác nhận "Xác nhận cập nhật các thông tin thay đổi cho các hàng hoá biến thể tương ứng." |
| 14 | Biến thể thiếu thông tin kho khi lưu | "Có biến thể **chưa khai thông tin kho**. Vui lòng **bổ sung kho hàng**." |

---

## 4.4. FR-04 — Tồn kho, tồn đầu kỳ, định mức nguyên vật liệu & combo

### 4.4.1 Bảng UI

| Trường | Bắt buộc | Ràng buộc |
|---|---|---|
| Theo dõi hàng tồn kho (công tắc) | — | Một khi đã bật và lưu thì không tắt lại được |
| Theo dõi số lô, hạn dùng (công tắc) | — | Loại trừ với quản lý IMEI/Serial |
| Quản lý IMEI/Serial (công tắc) | — | Chỉ đổi được lúc tạo mới, loại trừ với lô |
| Hạn mức tồn kho | Không | Áp dụng cho sản phẩm không biến thể |
| Số lượng trong kho (từng kho) | Có khi theo dõi tồn | Số nguyên/thập phân theo cấu hình làm tròn |
| Số lượng khởi tạo (tồn đầu kỳ) | Có | Sửa được sau khi khởi tạo |
| Giá khởi tạo | Có | — |
| Ngày khởi tạo | Có | Từ đầu năm trước đến hôm nay |
| Nhà cung cấp (tồn đầu kỳ) | Không | Chọn từ danh bạ nhà cung cấp |
| Dòng định mức nguyên vật liệu | Không | Mỗi dòng: chọn nguyên vật liệu + định mức số lượng |

### 4.4.2 Luồng xử lý

**Main flow**
1. Người dùng bật "Theo dõi hàng tồn kho" cho sản phẩm cần quản lý số lượng.
2. Người dùng chọn kho và nhập số lượng tồn ban đầu (tồn đầu kỳ: giá khởi tạo, ngày khởi tạo, nhà cung cấp).
3. Với Thành phẩm: người dùng khai định mức nguyên vật liệu để hệ thống tự trừ nguyên liệu khi bán.

**Alternative flow**
- 2a. Sản phẩm quản lý theo lô hoặc IMEI/Serial: số lượng được nhập qua màn chọn lô (FR-12) hoặc nhập IMEI (FR-13) thay vì gõ trực tiếp.
- 2b. Người dùng bật theo dõi lô cho sản phẩm đang có tồn kho sẵn: hệ thống yêu cầu phân bổ số lượng hiện có vào các lô (FR-12).
- 2c. Người dùng sửa số lượng tồn của sản phẩm đã lưu: hệ thống tự tạo phiếu nhập/xuất kho ghi nhận phần chênh lệch.

**Exception flow**
- Tắt theo dõi lô cho sản phẩm đã có giao dịch phát sinh: hệ thống chặn, không cho tắt.
- Xoá một kho đã có giao dịch: hệ thống chặn, báo sản phẩm còn đơn hàng đang xử lý.
- Thêm dòng định mức nguyên vật liệu khi còn dòng chưa chọn nguyên liệu: chặn thêm dòng mới.

### 4.4.3 Quy tắc nghiệp vụ (BR)

| Mã | Quy tắc |
|---|---|
| BR-sanpham-012 | Đã theo dõi tồn kho thì không quay về trạng thái không theo dõi. |
| BR-sanpham-013 | Theo dõi lô và quản lý IMEI/Serial loại trừ nhau. |
| BR-sanpham-014 | Mỗi kho chỉ có một dòng tồn trên một sản phẩm. |
| BR-sanpham-015 | Sản phẩm dùng theo dõi tồn nhưng chưa khai kho thì được gán kho mặc định với tồn 0 khi lưu. |

### 4.4.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Đề xuất nội dung mới |
|---|---|---|
| 1 | Bấm "Xong" ở màn kho khi còn thiếu thông tin | **Inline FE** — báo lỗi dưới ô kho/số lượng còn thiếu, bỏ toast |
| 2 | Cố sửa số lượng của sản phẩm quản lý lô/IMEI trực tiếp | "Vui lòng **nhập/xuất kho** để thay đổi số lượng." |
| 3 | Xoá một kho | Giữ popup xác nhận "Bạn có muốn xoá thông tin tồn kho này không?" |
| 4 | Xoá kho thành công | "**Xoá kho hàng thành công**." |
| 5 | Xoá kho thất bại do còn đơn hàng đang xử lý | "Không thể xoá kho do **sản phẩm còn đơn hàng đang xử lý**." |
| 6 | Thêm dòng nguyên vật liệu khi còn dòng trống | "Vui lòng **chọn nguyên vật liệu**ở dòng trước đó." |
| 7 | Tắt theo dõi lô khi sản phẩm đã có giao dịch | "Không thể tắt theo dõi lô do **sản phẩm đã có giao dịch**." |
| 8 | Tắt theo dõi lô của thuốc liên thông CSDL Dược | Giữ popup xác nhận, nêu rõ hậu quả mất liên thông |
| 9 | Bật theo dõi lô cho sản phẩm đang có tồn kho | Giữ popup điều hướng sang "Phân bổ lô" (FR-12) |
| 10 | Lưu sản phẩm theo dõi tồn mà thiếu đơn vị tính | **Inline FE** — báo lỗi dưới ô "Đơn vị tính", bỏ toast |
| 11 | Lưu tồn đầu kỳ | "**Cập nhật tồn đầu kỳ thành công**." / nêu lý do cụ thể nếu máy chủ từ chối |

---

## 4.5. FR-05 — Quét mã vạch thêm nhiều sản phẩm

### 4.5.1 Bảng UI

| Trường (mỗi dòng sản phẩm) | Bắt buộc | Ràng buộc |
|---|---|---|
| Mã vạch | Có | Không trùng trong danh sách đang quét |
| Tên sản phẩm | Có | — |
| Giá bán | Có | — |
| Giá mua vào | Có khi theo dõi tồn | — |
| Mã sản phẩm | Không | Không trùng trong danh sách đang quét |
| Đơn vị tính | Theo điều kiện cấu hình | Chọn từ danh mục đơn vị tính |
| Kho / theo dõi tồn | Không | Nhiều kho: chọn kho hoặc "Không theo dõi"; một kho: dùng công tắc |
| Số lượng tồn | Không | Chỉ nhập được khi bật theo dõi tồn |

### 4.5.2 Luồng xử lý

**Main flow**
1. Người dùng quét liên tiếp (camera hoặc máy quét) hoặc gõ tay mã vạch; mỗi mã được hệ thống gợi ý điền sẵn tên, giá, ảnh nếu có dữ liệu.
2. Người dùng bổ sung các trường còn thiếu cho từng dòng sản phẩm.
3. Người dùng bấm Lưu; hệ thống xác nhận số lượng sản phẩm sẽ thêm.
4. Hệ thống tạo các sản phẩm hợp lệ, báo kết quả.

**Alternative flow**
- 4a. Có dòng tạo thất bại: hệ thống giữ lại các dòng lỗi để người dùng sửa, các dòng hợp lệ đã được tạo.

**Exception flow**
- Danh sách trống: không bấm được Lưu.
- Thoát màn khi còn sản phẩm chưa lưu: hệ thống hỏi xác nhận.

### 4.5.3 Quy tắc nghiệp vụ (BR)

| Mã | Quy tắc |
|---|---|
| BR-sanpham-016 | Một mã vạch chỉ xuất hiện một lần trong một lượt quét. |
| BR-sanpham-017 | Chỉ gửi tạo sản phẩm khi dữ liệu từng dòng hợp lệ. |

### 4.5.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Đề xuất nội dung mới |
|---|---|---|
| 1 | Quét/nhập mã vạch đã có trong danh sách | **Inline FE** — báo lỗi ngay dòng vừa quét trùng, bỏ toast |
| 2 | Có dòng chưa hợp lệ khi kiểm tra trước khi gửi | **Inline FE** — đánh dấu từng ô lỗi theo dòng tương ứng, bỏ toast |
| 3 | Thiếu Mã vạch / Tên sản phẩm / Giá bán / Giá mua vào / Đơn vị tính / Mã sản phẩm trùng | **Inline FE** — báo lỗi dưới từng ô tương ứng của dòng, bỏ toast |
| 4 | Trước khi tạo (xác nhận số lượng) | Giữ popup xác nhận "Bạn có chắc chắn muốn thêm {n} sản phẩm vào danh mục?" |
| 5 | Có dòng tạo thất bại | "Có **{n} sản phẩm không thể thêm**. Vui lòng kiểm tra lại." |
| 6 | Tạo thành công | "**Đã thêm {n} sản phẩm**." |
| 7 | Thoát khi còn sản phẩm chưa lưu | Giữ popup xác nhận "Chưa lưu thay đổi, bạn chắc chắn muốn thoát?" |

---

## 4.6. FR-06 — In tem mã vạch

### 4.6.1 Bảng UI

| Trường | Bắt buộc | Ràng buộc |
|---|---|---|
| Số lượng tem (mỗi dòng) | Có | Số nguyên; về 0 thì bỏ dòng khỏi danh sách in |
| Giá bán trên tem (mỗi dòng) | Không | Sửa riêng cho lần in, không đổi giá sản phẩm |
| Thông tin hiển thị trên tem | Không | Tên cửa hàng, tên sản phẩm, mã vạch, giá bán — bật/tắt từng mục |
| Định dạng mã | Chọn 1 | Mã vạch / Mã hàng (Code93) |

### 4.6.2 Luồng xử lý

**Main flow**
1. Người dùng chọn sản phẩm cần in tem (từ FR-01 chế độ chọn nhiều, hoặc từ chi tiết sản phẩm).
2. Người dùng chỉnh số lượng/giá bán trên từng dòng tem nếu cần.
3. Người dùng chọn máy in và bấm "In".

**Exception flow**
- Danh sách tem rỗng (mọi dòng về số lượng 0): không in được.
- Tắt hết mọi thông tin hiển thị trên tem: không cho lưu mẫu tem.
- Chưa kết nối hoặc không chọn được máy in tem: báo lỗi và dừng in.

### 4.6.3 Quy tắc nghiệp vụ (BR)

| Mã | Quy tắc |
|---|---|
| BR-sanpham-018 | Chỉ in được tem cho sản phẩm đã có mã vạch. |
| BR-sanpham-019 | Mẫu tem phải bật ít nhất một thông tin hiển thị. |
| BR-sanpham-020 | Sửa giá trên màn in chỉ ảnh hưởng tem đang in, không đổi giá bán của sản phẩm. |

### 4.6.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Đề xuất nội dung mới |
|---|---|---|
| 1 | Tắt hết thông tin hiển thị trên tem | "Vui lòng **chọn ít nhất một thông tin** hiển thị trên tem." |
| 2 | Chưa kết nối máy in tem | "**Chưa kết nối máy in tem**. Vui lòng kiểm tra lại kết nối." |
| 3 | Lỗi khi in | "**In tem không thành công**. Vui lòng thử lại." |
| 4 | Kết nối máy in thành công | "**Kết nối máy in thành công**." |
| 5 | Kết nối máy in thất bại | "**Không thể kết nối với máy in**." |

---

## 4.7. FR-07 — Bảng giá

### 4.7.1 Bảng UI

| Trường | Bắt buộc | Ràng buộc |
|---|---|---|
| Tên bảng giá | Có | Tối đa 400 ký tự |
| Từ ngày + giờ hiệu lực | Không | Phải có đủ cả ngày và giờ nếu chọn |
| Đến ngày + giờ hiệu lực | Không | Phải sau thời điểm bắt đầu |
| Tiêu chí | Chọn 1 | Tăng / Giảm so với giá chung |
| Áp dụng theo | Chọn 1 | Số tiền (VND) / Phần trăm (tối đa 100%) |
| Trạng thái | Chọn 1 | Kích hoạt / Chưa kích hoạt |
| Tự động thay đổi theo bảng giá chung | Công tắc | Một khi bật thì không tắt lại được |

### 4.7.2 Luồng xử lý

**Main flow**
1. Người dùng tạo bảng giá: đặt tên, chọn tiêu chí tăng/giảm, loại áp dụng và giá trị.
2. Người dùng thêm sản phẩm vào bảng giá (chọn từ danh mục) hoặc để hệ thống tự áp dụng theo công thức cho toàn bộ sản phẩm.
3. Người dùng có thể vào từng sản phẩm để thiết lập giá riêng theo từng bảng giá.

**Alternative flow**
- 2a. Người dùng cập nhật giá hàng loạt theo công thức (giá vốn / giá chung / giá hiện tại ± số tiền hoặc %) cho các sản phẩm đã chọn.
- 2b. Người dùng xoá một phần hoặc toàn bộ sản phẩm khỏi bảng giá.

**Exception flow**
- Bảng giá mặc định của hệ thống: không sửa, không xoá, không thêm/bớt sản phẩm được từ App.
- Không có bảng giá nào đang hoạt động: màn thiết lập giá từ chi tiết sản phẩm hiện thông báo trạng thái rỗng.

### 4.7.3 Quy tắc nghiệp vụ (BR)

| Mã | Quy tắc |
|---|---|
| BR-sanpham-021 | Tên bảng giá bắt buộc; ngày và giờ hiệu lực phải đi theo cặp đầy đủ. |
| BR-sanpham-022 | Phần trăm không vượt quá 100. |
| BR-sanpham-023 | Bảng giá mặc định không được sửa/xoá/thêm sản phẩm từ App. |

### 4.7.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Đề xuất nội dung mới |
|---|---|---|
| 1 | Bấm chức năng không có quyền | "Bạn **không có quyền truy cập** chức năng này." |
| 2 | Lưu bảng giá khi tên để trống | **Inline FE** — báo lỗi dưới ô "Tên bảng giá", bỏ toast |
| 3 | Chỉ có một trong ngày/giờ bắt đầu | **Inline FE** — báo lỗi dưới ô "Từ ngày", bỏ toast |
| 4 | Chỉ có một trong ngày/giờ kết thúc | **Inline FE** — báo lỗi dưới ô "Đến ngày", bỏ toast |
| 5 | Xoá bảng giá | Giữ popup xác nhận "Bạn có chắc muốn xoá bảng giá {tên} không?" |
| 6 | Bấm "Xoá" khi chưa chọn sản phẩm nào | "Vui lòng **chọn sản phẩm**." |
| 7 | Xoá sản phẩm khỏi bảng giá (một phần hoặc tất cả) | Giữ popup xác nhận theo đúng phạm vi đang xoá |
| 8 | Thiết lập giá: không có bảng giá nào đang hoạt động | "**Chưa có bảng giá nào đang hoạt động**." |

---

## 4.8. FR-08 — Nhóm sản phẩm

### 4.8.1 Bảng UI

| Trường | Bắt buộc | Ràng buộc |
|---|---|---|
| Tên nhóm sản phẩm | Có | Tối đa 513 ký tự |
| Mô tả | Không | Tối đa 513 ký tự |
| Nhóm cha | Không | Chỉ hiện khi cửa hàng cho phép phân cấp nhóm nhiều hơn 1 cấp |

### 4.8.2 Luồng xử lý

**Main flow**
1. Người dùng xem cây nhóm sản phẩm, tìm kiếm theo tên.
2. Người dùng thêm nhóm mới: nhập tên, mô tả, chọn nhóm cha nếu có.
3. Hệ thống lưu và cập nhật cây nhóm.

**Alternative flow**
- 2a. Người dùng sửa nhóm đã có: hệ thống chặn chọn chính nhóm đó hoặc một nhóm con của nó làm nhóm cha.
- 2b. Người dùng xoá nhóm.

**Exception flow**
- Đang sửa có thay đổi chưa lưu, thoát màn: hệ thống hỏi xác nhận bỏ thay đổi.

### 4.8.3 Quy tắc nghiệp vụ (BR)

| Mã | Quy tắc |
|---|---|
| BR-sanpham-024 | Tên nhóm sản phẩm bắt buộc. |
| BR-sanpham-025 | Không được chọn chính nhóm đó hoặc nhóm con của nó làm nhóm cha. |

### 4.8.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Đề xuất nội dung mới |
|---|---|---|
| 1 | Bấm chức năng không có quyền | "Bạn **không có quyền truy cập** chức năng này." |
| 2 | Để trống tên nhóm | **Inline FE** — báo lỗi dưới ô "Tên nhóm sản phẩm", bỏ toast |
| 3 | Chọn chính nó làm nhóm cha | **Inline FE** — báo lỗi dưới ô "Nhóm cha", bỏ toast |
| 4 | Chọn nhóm con làm nhóm cha | **Inline FE** — báo lỗi dưới ô "Nhóm cha", bỏ toast |
| 5 | Xoá một nhóm | Giữ popup xác nhận "Bạn có muốn xoá danh mục này không?" |
| 6 | Xoá thành công | "**Xoá nhóm sản phẩm thành công**." |
| 7 | Đang sửa có thay đổi, thoát màn | Giữ popup xác nhận "Bỏ thay đổi?" |

---

## 4.9. FR-09 — Bán kèm / Topping

### 4.9.1 Bảng UI

| Trường | Bắt buộc | Ràng buộc |
|---|---|---|
| Tên nhóm bán kèm | Có | Tối đa 400 ký tự |
| Bắt buộc bán kèm (công tắc) | — | Mặc định tắt |
| Danh sách sản phẩm bán kèm | Có | Ít nhất 1 sản phẩm |

### 4.9.2 Luồng xử lý

**Main flow**
1. Người dùng tạo nhóm bán kèm: đặt tên, chọn danh sách sản phẩm bán kèm, bật/tắt "Bắt buộc bán kèm".
2. Người dùng gán nhóm bán kèm vào sản phẩm chính (chỉ sản phẩm đã bật "Là sản phẩm bán kèm" mới xuất hiện trong danh sách chọn).

**Exception flow**
- Tên nhóm để trống hoặc chưa chọn sản phẩm nào: không lưu được.
- Đang sửa có thay đổi, thoát màn: hệ thống hỏi xác nhận.

### 4.9.3 Quy tắc nghiệp vụ (BR)

| Mã | Quy tắc |
|---|---|
| BR-sanpham-026 | Mỗi nhóm bán kèm phải có tên và ít nhất một sản phẩm. |
| BR-sanpham-027 | Chỉ sản phẩm bật cờ "Là sản phẩm bán kèm" mới được chọn vào nhóm bán kèm. |

### 4.9.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Đề xuất nội dung mới |
|---|---|---|
| 1 | Bấm chức năng không có quyền | "Bạn **không có quyền truy cập** chức năng này." |
| 2 | Để trống tên nhóm bán kèm | **Inline FE** — báo lỗi dưới ô "Tên nhóm bán kèm", bỏ toast |
| 3 | Chưa chọn sản phẩm bán kèm nào | **Inline FE** — báo lỗi ngay khu vực danh sách sản phẩm bán kèm, bỏ toast |
| 4 | Xoá nhóm bán kèm | Giữ popup xác nhận "Bạn có chắc chắn muốn xoá nhóm bán kèm này không?" |
| 5 | Đang sửa có thay đổi, thoát màn | Giữ popup xác nhận "Bỏ thay đổi?" |

---

## 4.10. FR-10 — Danh sách lô, hạn sử dụng: tìm, lọc, thêm, xoá

### 4.10.1 Bảng UI

| Trường | Bắt buộc | Ràng buộc |
|---|---|---|
| Tên lô hàng | Có | Nhập tự do |
| Ngày sản xuất | Không | Không được sau hôm nay |
| Hạn sử dụng | Có | Không được trước ngày sản xuất |
| Cảnh báo hết hạn trước | Có | Số nguyên |
| Đơn vị cảnh báo | Có | Ngày / Tháng / Năm |
| Lọc: Trạng thái hạn | Chọn 1 | Tất cả / Còn hạn / Sắp hết hạn / Hết hạn |
| Lọc: Trạng thái tồn | Chọn 1 | Tất cả / Còn tồn / Hết tồn |

### 4.10.2 Luồng xử lý

**Main flow**
1. Người dùng xem danh sách lô toàn cửa hàng, lọc theo trạng thái hạn và trạng thái tồn.
2. Người dùng thêm lô mới: nhập tên lô, hạn sử dụng, ngưỡng cảnh báo hết hạn.
3. Người dùng xoá một lô không còn dùng.

**Exception flow**
- Thiếu tên lô, hạn sử dụng hoặc ngưỡng cảnh báo: không lưu được.

### 4.10.3 Quy tắc nghiệp vụ (BR)

| Mã | Quy tắc |
|---|---|
| BR-sanpham-028 | Danh sách lô là danh mục dùng chung toàn cửa hàng, không giới hạn theo kho hay sản phẩm cụ thể. |
| BR-sanpham-029 | Xoá lô yêu cầu quyền xoá sản phẩm. |

### 4.10.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Đề xuất nội dung mới |
|---|---|---|
| 1 | Để trống Tên lô hàng | **Inline FE** — báo lỗi dưới ô "Tên lô hàng", bỏ toast |
| 2 | Để trống Hạn sử dụng | **Inline FE** — báo lỗi dưới ô "Hạn sử dụng", bỏ toast |
| 3 | Để trống Cảnh báo hết hạn trước | **Inline FE** — báo lỗi dưới ô "Cảnh báo hết hạn trước", bỏ toast |
| 4 | Tạo lô thành công | "**Tạo lô hàng thành công**." |
| 5 | Xoá lô | Giữ popup xác nhận "Bạn có chắc muốn xoá lô {số lô}?" |
| 6 | Xoá lô thành công | "**Xoá lô hàng thành công**." |
| 7 | Bấm chức năng không có quyền | "Bạn **không có quyền truy cập** chức năng này." |

---

## 4.11. FR-11 — Chi tiết & sửa lô, lô theo sản phẩm

### 4.11.1 Bảng UI

Dùng chung các trường với FR-10 (Tên lô hàng, Ngày sản xuất, Hạn sử dụng, Cảnh báo hết hạn trước, Đơn vị cảnh báo) ở chế độ sửa.

### 4.11.2 Luồng xử lý

**Main flow**
1. Người dùng xem chi tiết một lô: thông tin hạn dùng và danh sách sản phẩm đang có trong lô (lọc theo kho, trạng thái tồn).
2. Người dùng sửa thông tin lô (số lô, ngày sản xuất, hạn sử dụng, cảnh báo) và lưu.

**Exception flow**
- Thiếu Tên lô / Hạn sử dụng / Cảnh báo hết hạn trước khi cập nhật: không lưu được.
- Thoát màn khi có thay đổi chưa lưu: hệ thống hỏi xác nhận.

### 4.11.3 Quy tắc nghiệp vụ (BR)

| Mã | Quy tắc |
|---|---|
| BR-sanpham-030 | Sửa lô yêu cầu quyền sửa sản phẩm. |
| BR-sanpham-031 | Trạng thái lô (còn hạn/sắp hết hạn/hết hạn) do hệ thống tính và cập nhật, không do người dùng chỉnh tay. |

### 4.11.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Đề xuất nội dung mới |
|---|---|---|
| 1 | Để trống Tên lô / Hạn sử dụng / Cảnh báo hết hạn trước khi cập nhật | **Inline FE** — báo lỗi dưới từng ô tương ứng, bỏ toast |
| 2 | Cập nhật lô thành công | "**Cập nhật lô hàng thành công**." |
| 3 | Thoát khi có thay đổi chưa lưu | Giữ popup xác nhận "Bỏ thay đổi?" |
| 4 | Bấm chức năng không có quyền | "Bạn **không có quyền truy cập** chức năng này." |

---

## 4.12. FR-12 — Chọn lô & phân bổ lô

### 4.12.1 Bảng UI

| Trường | Bắt buộc | Ràng buộc |
|---|---|---|
| Lô được chọn (mỗi dòng) | — | Chọn 1 hoặc nhiều lô có sẵn, nhập số lượng cho từng lô |
| Số lượng phân bổ (mỗi lô) | Có khi chọn lô đó | Không vượt quá phần còn lại cần phân bổ của kho |

### 4.12.2 Luồng xử lý

**Main flow**
1. Người dùng bật "Theo dõi số lô, hạn dùng" cho sản phẩm đang có sẵn tồn kho.
2. Hệ thống yêu cầu phân bổ toàn bộ số lượng tồn hiện có vào các lô (chọn lô có sẵn hoặc tạo lô mới).
3. Người dùng xác nhận; hệ thống cập nhật tồn kho theo lô.

**Alternative flow**
- Khi xoá chứng từ nhập/xuất kho hoặc huỷ đơn bán có sản phẩm quản lý lô: hệ thống yêu cầu chọn lại lô để hoàn trả số lượng vào đúng lô tương ứng.

**Exception flow**
- Xác nhận khi chưa phân bổ đủ số lượng cho tất cả sản phẩm/kho: hệ thống chặn, không cho xác nhận.
- Thoát màn phân bổ mà không xác nhận: huỷ việc bật theo dõi lô (quay về trạng thái trước đó).

### 4.12.3 Quy tắc nghiệp vụ (BR)

| Mã | Quy tắc |
|---|---|
| BR-sanpham-032 | Mỗi kho phải có ít nhất một lô và tổng số lượng các lô phải khớp đúng tồn kho của kho đó mới xác nhận được. |
| BR-sanpham-033 | Huỷ đơn bán hoặc xoá chứng từ kho không có sản phẩm quản lý lô thì không cần mở màn phân bổ. |

### 4.12.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Đề xuất nội dung mới |
|---|---|---|
| 1 | Xác nhận khi phân bổ chưa đủ số lượng | "Vui lòng **phân bổ lô hàng** cho tất cả sản phẩm." |
| 2 | Bấm "Thêm lô" khi kho đã phân bổ đủ số lượng tối đa | "**Đã phân bổ đủ số lượng**. Không thể thêm lô." |
| 3 | Bật theo dõi lô cho sản phẩm đang có tồn kho | Giữ popup xác nhận, nhắc kiểm tra kỹ số lô/hạn dùng trước khi cập nhật |
| 4 | Tắt theo dõi lô khi sản phẩm đã có giao dịch | "Không thể tắt theo dõi lô do **sản phẩm đã có giao dịch**." |
| 5 | Tắt lô cho thuốc từ CSDL Dược | Giữ popup xác nhận, nêu rõ hậu quả mất liên thông |
| 6 | Xoá chứng từ kho không cần phân bổ lô | Giữ popup xác nhận "Bạn có chắc chắn muốn xoá chứng từ này không?" |

---

## 4.13. FR-13 — IMEI/Serial, chọn kho, chọn thuốc, chọn đơn vị tính

### 4.13.1 Bảng UI

| Trường | Bắt buộc | Ràng buộc |
|---|---|---|
| Tên đơn vị tính (khi thêm mới) | Có | Tối đa 25 ký tự |
| Mô tả (khi thêm đơn vị) | Không | — |
| Chọn kho | Chọn 1 | Danh sách kho đang hoạt động |
| Chọn thuốc (CSDL Dược) | Chọn 1 | Tìm theo tên/mã |

### 4.13.2 Luồng xử lý

**Main flow**
1. Người dùng xem danh sách IMEI/Serial của sản phẩm, lọc theo kho và trạng thái (Còn hàng/Hết hàng).
2. Người dùng chọn kho hoặc chọn đơn vị tính khi khai báo sản phẩm (dùng chung cho nhiều màn khác).
3. Người dùng tra thông tin thuốc từ CSDL Dược Quốc gia để điền nhanh thông tin sản phẩm thuốc (FR-02).

**Alternative flow**
- 3a. Đơn vị tính của thuốc chưa có trong hệ thống: hệ thống hỏi xác nhận thêm đơn vị tính mới.

**Exception flow**
- Sản phẩm đã phát sinh giao dịch mà chọn thuốc có đơn vị tính không tương thích: hệ thống chặn, yêu cầu tạo sản phẩm mới.
- Để trống tên đơn vị tính khi thêm mới: không lưu được.

### 4.13.3 Quy tắc nghiệp vụ (BR)

| Mã | Quy tắc |
|---|---|
| BR-sanpham-034 | Sản phẩm đã phát sinh giao dịch chỉ được liên kết thuốc có quy cách trùng đơn vị tính hiện tại. |
| BR-sanpham-035 | Thêm đơn vị tính mới yêu cầu quyền thêm đơn vị tính hoặc quyền thêm nhóm sản phẩm. |

### 4.13.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Đề xuất nội dung mới |
|---|---|---|
| 1 | Chọn thuốc không có đơn vị tính tương thích, sản phẩm đã phát sinh giao dịch | "Cần **tạo sản phẩm mới** để dùng liên thông CSDL Dược với tồn kho hiện tại." |
| 2 | Đơn vị tính của thuốc chưa có trong hệ thống | Giữ popup xác nhận thêm đơn vị tính mới |
| 3 | Tạo đơn vị tính từ CSDL Dược thành công | "**Thêm đơn vị tính thành công**." |
| 4 | Để trống tên đơn vị tính | **Inline FE** — báo lỗi dưới ô "Đơn vị tính", bỏ toast |
| 5 | Bấm chức năng không có quyền | "Bạn **không có quyền truy cập** chức năng này." |

---

## 5. Luồng ảnh hưởng (Mobile App)

| Thao tác | Ảnh hưởng tới |
|---|---|
| Tạo / sửa sản phẩm | Danh mục bán hàng, giá và thuế trên đơn/hoá đơn, bảng giá, bán kèm, combo, khu vực chế biến |
| Ngừng kinh doanh | Ẩn khỏi danh sách bán; bị chặn nếu đang có đơn xử lý |
| Xoá sản phẩm | Gỡ khỏi danh mục bán hàng, bảng giá, nhóm bán kèm, combo |
| Sửa số lượng tồn khi sửa sản phẩm | Sinh phiếu nhập/xuất kho chênh lệch; báo cáo tồn kho |
| Bật theo dõi tồn / lô / IMEI | Bán hàng trừ tồn, bắt buộc chọn lô/IMEI khi bán và khi nhập xuất kho; không tắt lại được |
| Sửa tồn đầu kỳ | Phiếu nhập tồn đầu, giá vốn, công nợ nhà cung cấp, báo cáo tồn/lãi lỗ; liên thông Dược |
| Thêm/xoá đơn vị chuyển đổi, đổi giá | Giá bán theo đơn vị, quy đổi tồn, biến thể |
| Đổi định mức nguyên vật liệu | Trừ tồn nguyên vật liệu khi bán thành phẩm |
| Thêm/sửa/xoá bảng giá, sản phẩm trong bảng giá | Giá bán hiển thị khi chọn bảng giá ở màn Bán hàng |
| Thêm/sửa/xoá nhóm sản phẩm | Bộ lọc và phân loại sản phẩm ở màn Sản phẩm, Bán hàng, bảng giá |
| Thêm/sửa/xoá nhóm bán kèm | Chọn topping khi bán hàng |
| Thêm/sửa/xoá lô, phân bổ lô | Tồn kho theo lô, chứng từ nhập/xuất kho, huỷ đơn bán có sản phẩm quản lý lô |
| Chọn thuốc CSDL Dược | Thông tin sản phẩm, đơn vị tính, bắt buộc theo dõi lô, liên thông CSDL Dược |

---

## Câu hỏi mở / [ASSUMPTION]

| # | Nội dung | Người trả lời |
|---|---|---|
| 1 | [ASSUMPTION] Tài liệu gốc liệt kê ~40 điểm nghi là lỗi logic trong mã nguồn hiện tại (vd: tổng lô bị cắt thành số nguyên khiến sản phẩm tồn lẻ không phân bổ được; "Chọn tất cả" ở màn chọn sản phẩm bán kèm có thể làm mất lựa chọn ngoài trang đang xem...). Đây là các mục cần Dev kiểm tra/sửa code, không thuộc nội dung đặc tả nghiệp vụ nên không đưa vào SRS này — đề xuất tách thành một danh sách bug riêng để Dev rà và xác nhận trước khi sửa. | PO / Dev |
| 2 | Bảng giá: khi % lẻ bị cắt phần thập phân hoặc chưa chặn giờ kết thúc = giờ bắt đầu trong cùng ngày — SRS giữ nguyên theo hành vi hiện tại, cần PO xác nhận có phải cố ý hay cần sửa. | PO |

## Lịch sử thay đổi

| Ngày | Người viết | Mô tả |
|---|---|---|
| 2026-12-31 | BA (viết lại từ tài liệu reverse-engineer) | Viết lại toàn bộ tài liệu "srs-san-pham-mobile-app.html" (bản dò từ mã nguồn, có lộ chi tiết kỹ thuật/API) thành SRS đúng template công ty: bỏ phụ lục API và chi tiết code, viết thuần nghiệp vụ theo US/FR/BR, và đề xuất lại toàn bộ nội dung Toast/Popup theo bộ quy tắc đang áp dụng cho các tài liệu Toast/Popup khác (giọng văn trang trọng, không gộp nhiều lỗi khác nhau thành 1 câu chung chung, áp dụng quy tắc "validate 1 ô trên form → Inline FE, bỏ toast"). |
