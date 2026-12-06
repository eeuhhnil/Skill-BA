---
title: "SRS – Module Quản lý Sản phẩm & Nguyên vật liệu"
type: srs
feature: product-material
status: draft
version: "1.0"
created: 2026-12-04
updated: 2026-12-04
inputs:
  - "Codebase: easypos-product-material"
  - "Shared model: easyposmodel (BaseExceptionMessages + i18n messages_vi.properties)"
---

## Lịch sử thay đổi tài liệu

| Ngày | Vị trí | Người viết | Mô tả |
| :---- | :---- | :---- | :---- |
| 2026-12-04 | Toàn bộ | AI-generated (cần review) | Khởi tạo v1.0 – trích xuất từ codebase |

## Tài liệu liên quan

| Tên tài liệu | Liên kết |
| :---- | :---- |
| SRS – Nghiệp vụ Bán hàng | srs.md (bản mẫu tham chiếu) |
| Codebase easypos-product-material | C:/Projects/easypos-product-material |
| Shared model (BaseExceptionMessages) | C:/Projects/easyposmodel/src/main/java/sds/ep/modelservice/errors/BaseExceptionMessages.java |
| i18n tiếng Việt | C:/Projects/easyposmodel/src/main/resources/i18n_custom/messages_vi.properties |

---

## 1. Tổng Quan

### 1.1 Mục đích

Tài liệu mô tả đặc tả yêu cầu phần mềm cho **Module Quản lý Sản phẩm & Nguyên vật liệu** trong hệ thống EasyPOS. Trọng tâm là **danh mục đầy đủ các Toast/Popup cảnh báo, thông báo, báo lỗi** — phục vụ cải tiến trải nghiệm người dùng trên màn bán hàng.

### 1.2 Đối tượng sử dụng

| Vai trò | Mô tả |
| :---- | :---- |
| Chủ cửa hàng / Quản lý | Tạo, sửa, xoá sản phẩm; quản lý danh mục, combo, bảo hành |
| Nhân viên bán hàng | Tra cứu sản phẩm, kiểm tồn, chọn đơn vị tính, lô hàng |
| Nhân viên kho | Quản lý tồn kho, lô hàng, IMEI/Serial, kiểm kê |
| Dược sĩ (loại hình nhà thuốc) | Quản lý thông tin thuốc theo CSDL Dược Quốc gia |
| Developer / Tester | Tham chiếu mã lỗi, điều kiện kích hoạt, nội dung toast |

### 1.3 Phạm vi áp dụng

Module `easypos-product-material` bao gồm các nhóm chức năng:
- Quản lý sản phẩm (CRUD, biến thể, trạng thái)
- Quản lý danh mục/nhóm sản phẩm
- Quản lý đơn vị tính (chính + chuyển đổi)
- Quản lý combo
- Quản lý nhóm bán kèm (topping)
- Quản lý lô hàng (batch) & hạn dùng
- Quản lý IMEI/Serial
- Quản lý bảo hành
- Quản lý liệu trình (treatment – loại hình spa)
- Quản lý phiếu sản xuất (production order)
- Import/Export sản phẩm qua Excel
- Quản lý ảnh sản phẩm
- Cấu hình mã vạch tự động (barcode)
- Kiểm kê tồn kho (inventory check)

---

## 2. Danh sách các chức năng (FR)

| FR-ID | Actor | Tên | Mô tả | Độ ưu tiên |
| :---- | :---- | :---- | :---- | :---- |
| FR-01 | Chủ CH / QL | Tạo & Sửa sản phẩm | Tạo mới hoặc cập nhật thông tin sản phẩm, bao gồm thuộc tính, biến thể, giá, tồn kho, đơn vị tính | CORE |
| FR-02 | Chủ CH / QL | Xoá sản phẩm | Xoá một hoặc nhiều sản phẩm, kiểm tra ràng buộc đơn hàng/kho/combo | CORE |
| FR-03 | Chủ CH / QL | Thay đổi trạng thái sản phẩm | Ngừng kinh doanh / Kích hoạt lại sản phẩm | HIGH |
| FR-04 | Chủ CH / QL | Quản lý danh mục/nhóm sản phẩm | CRUD nhóm sản phẩm, hỗ trợ cây đa cấp | HIGH |
| FR-05 | Chủ CH / QL | Quản lý đơn vị tính | Tạo/sửa/xoá đơn vị tính chính và chuyển đổi | CORE |
| FR-06 | Chủ CH / QL | Quản lý Combo | Tạo/sửa/xoá combo gồm nhiều nhóm sản phẩm | HIGH |
| FR-07 | Chủ CH / QL | Quản lý nhóm bán kèm (Topping) | Tạo/sửa/xoá nhóm topping, gắn/gỡ sản phẩm | HIGH |
| FR-08 | NV Kho | Quản lý lô hàng & hạn dùng | Tạo/sửa/xoá lô, cảnh báo hạn dùng, phân bổ tồn kho | HIGH |
| FR-09 | NV Kho | Quản lý IMEI/Serial | Nhập/xuất/xoá IMEI/Serial cho sản phẩm theo kho | MEDIUM |
| FR-10 | Chủ CH / QL | Quản lý bảo hành | Tạo/sửa/xoá chính sách bảo hành, gắn sản phẩm | MEDIUM |
| FR-11 | Chủ CH / QL | Quản lý liệu trình | Tạo/sửa liệu trình, theo dõi buổi sử dụng (loại hình spa) | MEDIUM |
| FR-12 | NV Kho | Quản lý phiếu sản xuất | Tạo/sửa/xoá phiếu sản xuất, phân bổ NVL | MEDIUM |
| FR-13 | Chủ CH / QL | Import/Export sản phẩm qua Excel | Nhập hàng loạt sản phẩm từ file Excel, xuất danh sách | HIGH |
| FR-14 | Chủ CH / QL | Quản lý ảnh sản phẩm | Upload/xoá/sắp xếp ảnh sản phẩm | LOW |
| FR-15 | Chủ CH / QL | Cấu hình mã vạch tự động | Thiết lập tiền tố, độ dài, loại mã vạch tự sinh | LOW |
| FR-16 | NV Kho | Kiểm kê tồn kho | Tạo/sửa/xoá/xử lý phiếu kiểm kê | HIGH |

**Thang ưu tiên:**

| Mức | Ý nghĩa |
| :---- | :---- |
| CORE | Bắt buộc – chặn vận hành nếu thiếu |
| HIGH | Quan trọng – ảnh hưởng lớn đến hiệu quả |
| MEDIUM | Cần có – không chặn vận hành cơ bản |
| LOW | Cải thiện trải nghiệm |

---

## 3. Chi tiết Toast/Popup theo chức năng

> **Quy ước chung:**
> - Mã lỗi (error code) là giá trị constant trong `BaseExceptionMessages.java`.
> - Nội dung tiếng Việt lấy từ `messages_vi.properties`. Nếu chưa có bản dịch, hiển thị mã lỗi thô (raw code).
> - `{0}`, `{1}`... là placeholder được thay thế bằng dữ liệu thực tế tại runtime.
> - Cột **Loại**: `Lỗi` = chặn thao tác; `Cảnh báo` = cảnh báo nhưng cho tiếp tục; `Thành công` = thông báo hoàn tất; `Popup` = yêu cầu xác nhận.

---

### 3.1. FR-01 – Tạo & Sửa sản phẩm

#### 3.1.1. Danh mục Toast/Popup

| STT | Loại | Mã lỗi (Error Code) | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | PRODUCT_NAME_NOT_NULL | Tên sản phẩm để trống | "Tên sản phẩm không được để trống" | Chặn, không lưu |
| 2 | Lỗi | PRODUCT_NAME_MUST_NOT_EMPTY | Tên sản phẩm rỗng (validate request) | "Tên sản phẩm không được để trống" | Chặn, không lưu |
| 3 | Lỗi | PRODUCT_NAME_INVALID | Tên sản phẩm chứa ký tự không hợp lệ | "Tên sản phẩm không hợp lệ" | Chặn, không lưu |
| 4 | Lỗi | PRODUCT_NAME_MAX_LENGTH_INVALID | Tên sản phẩm vượt quá 500 ký tự | "Trường tên vượt quá 500 ký tự." | Chặn, không lưu |
| 5 | Lỗi | PRODUCT_CODE_NOT_NULL | Mã sản phẩm để trống | "Mã sản phẩm không được để trống" | Chặn, không lưu |
| 6 | Lỗi | PRODUCT_CODE_INVALID | Mã sản phẩm chứa ký tự không hợp lệ | "Mã sản phẩm không hợp lệ" | Chặn, không lưu |
| 7 | Lỗi | PRODUCT_CODE_DUPLICATED | Trùng mã sản phẩm với sản phẩm khác | "Trùng mã sản phẩm" | Chặn, không lưu |
| 8 | Lỗi | PRODUCT_CODE2_EMPTY | Mã sản phẩm 2 để trống (khi bắt buộc) | "Mã sản phẩm không được để trống" | Chặn, không lưu |
| 9 | Lỗi | PRODUCT_CODE2_EXISTS | Trùng mã sản phẩm 2 | "Trùng mã sản phẩm" | Chặn, không lưu |
| 10 | Lỗi | PRODUCT_CODE2_MAX_LENGTH | Mã sản phẩm 2 vượt quá 50 ký tự | "Mã sản phẩm 2 không được vượt quá 50 ký tự" | Chặn, không lưu |
| 11 | Lỗi | PRODUCT_BARCODE_DUPLICATED | Trùng mã vạch sản phẩm | "Trùng mã vạch sản phẩm" | Chặn, không lưu |
| 12 | Lỗi | PRODUCT_BARCODE_INVALID_FORMAT | Mã vạch chứa ký tự đặc biệt | "Mã vạch chỉ được chứa số và chữ cái" | Chặn, không lưu |
| 13 | Lỗi | PRODUCT_BARCODE_LENGTH_INVALID | Mã vạch vượt quá 50 ký tự | "Mã vạch có độ dài tối đa là 50 ký tự" | Chặn, không lưu |
| 14 | Lỗi | PRODUCT_SCALE_BARCODE_LENGTH_MUST_BE_5 | Mã vạch cân (scale barcode) khác 5 ký tự | "PRODUCT_SCALE_BARCODE_LENGTH_MUST_BE_5" (mã thô) | Chặn, không lưu |
| 15 | Lỗi | PRODUCT_OUT_PRICE_MUST_NOT_EMPTY | Giá bán để trống | "Giá bán không được để trống" | Chặn, không lưu |
| 16 | Lỗi | PRODUCT_OUT_PRICE_INVALID | Giá bán ≤ 0 | "Giá bán sản phẩm phải lớn hơn 0" | Chặn, không lưu |
| 17 | Lỗi | PRODUCT_IN_PRICE_TOO_LARGE | Giá bán vượt ngưỡng cho phép | "Giá bán quá lớn" | Chặn, không lưu |
| 18 | Lỗi | PRODUCT_PURCHASE_PRICE_INVALID | Giá mua/nhập không hợp lệ | "Giá mua không hợp lệ" | Chặn, không lưu |
| 19 | Lỗi | PRODUCT_PURCHASE_PRICE_TOO_LARGE | Giá nhập vượt ngưỡng | "Giá nhập quá lớn" | Chặn, không lưu |
| 20 | Lỗi | PRODUCT_UNIT_MUST_NOT_EMPTY | Đơn vị tính để trống | "Đơn vị không được để trống" | Chặn, không lưu |
| 21 | Lỗi | PRODUCT_UNIT_ID_MUST_NOT_EMPTY | Mã đơn vị tính để trống | "Mã đơn vị không được để trống" | Chặn, không lưu |
| 22 | Lỗi | PRODUCT_ID_NOT_NULL | Id sản phẩm để trống (khi sửa) | "Id sản phẩm không được để trống" | Chặn, không lưu |
| 23 | Lỗi | PRODUCT_NOT_FOUND | Sản phẩm không tồn tại (khi sửa) | "Không tìm thấy thông tin sản phẩm" | Chặn, không lưu |
| 24 | Lỗi | PRODUCT_VAT_RATE_INVALID | Thuế suất > 100 | "Thuế suất có giá trị tối đa là 100" | Chặn, không lưu |
| 25 | Lỗi | PRODUCT_IS_INVENTORY_MUST_NOT_EMPTY | Chưa chọn trạng thái theo dõi tồn kho | "Theo dõi đơn hàng không được để trống" | Chặn, không lưu |
| 26 | Lỗi | PRODUCT_INVENTORY_COUNT_NULL | Bật theo dõi tồn nhưng không nhập số lượng | "Số lượng tồn kho không được để trống khi theo dõi tồn kho" | Chặn, không lưu |
| 27 | Lỗi | PRODUCT_IN_PRICE_NULL | Bật theo dõi tồn nhưng không nhập giá nhập | "Giá nhập không được để trống khi theo dõi tồn kho" | Chặn, không lưu |
| 28 | Lỗi | PRODUCT_MIN_QUANTITY_INVALID | Tồn tối thiểu > tồn kho hiện tại | "Số lượng tồn tối thiểu không được lớn hơn Số lượng tồn kho" | Chặn, không lưu |
| 29 | Lỗi | PRODUCT_ENABLE_TRACKING_ERROR | Bật tồn kho cho sản phẩm đã có ĐVT chuyển đổi | "Không bật tồn kho với sản phẩm có đơn vị tính chuyển đổi" | Chặn, không lưu |
| 30 | Lỗi | PRODUCT_ENABLE_TRACKING_INVALID | Sản phẩm đã bật tồn kho, thao tác trùng | "Sản phẩm này đã bật theo dõi tồn kho" | Chặn, không lưu |
| 31 | Lỗi | PRODUCT_ENABLE_TRACKING_FALSE | Sản phẩm chưa bật tồn kho, thao tác yêu cầu tồn | "Sản phẩm này chưa bật theo dõi tồn kho" | Chặn, không lưu |
| 32 | Lỗi | PRODUCT_INVENTORY_TRACKING_ERROR | Sản phẩm đã bật tồn, không cho tắt | "Sản phẩm đã bật theo dõi tồn kho không được phép chuyển trạng thái" | Chặn, không lưu |
| 33 | Lỗi | PRODUCT_GROUP_NOT_FOUND | Nhóm sản phẩm gắn vào không tồn tại | "Không tìm thấy danh mục" | Chặn, không lưu |
| 34 | Lỗi | PRODUCT_MATERIAL_INVALID | Định lượng nguyên vật liệu không hợp lệ | "Định lượng nguyên vật liệu không hợp lệ" | Chặn, không lưu |
| 35 | Lỗi | PRODUCT_MATERIAL_NOT_DELETE | Xoá liên kết NVL nhưng còn đơn đang xử lý | "Không thể xoá liên kết với Nguyên vật liệu này do còn đơn hàng đang xử lý" | Chặn, không lưu |
| 36 | Lỗi | PRODUCT_NOT_NULL | Sản phẩm để trống (validate) | "Sản phẩm không được để trống" | Chặn, không lưu |
| 37 | Lỗi | PRODUCT_INVALID | Sản phẩm không hợp lệ (validate tổng quát) | "Sản phẩm {0} không hợp lệ" | Chặn, không lưu |
| 38 | Lỗi | BATCH_CONVERSION_UNIT_IN_VALID | Sản phẩm là ĐVT chuyển đổi, không thể bật tồn | "Sản phẩm là đơn vị tính chuyển đổi không thể bật tồn kho" | Chặn, không lưu |
| 39 | Lỗi | MEDICINE_PRODUCT_INVALID | Thông tin thuốc không hợp lệ (loại hình nhà thuốc) | "Thông tin thuốc không hợp lệ" | Chặn, không lưu |
| 40 | Lỗi | EXCEPTION_ERROR | Lỗi hệ thống không xác định | "EXCEPTION_ERROR" | Chặn, chuyển Dev tra log |

#### 3.1.2. Toast/Popup cho Thuộc tính & Biến thể

| STT | Loại | Mã lỗi | Điều kiện kích hoạt | Nội dung hiển thị | Hành động hệ thống |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | ATTRIBUTE_ID_NOT_NULL | Id thuộc tính trống | "ID thuộc tính không được để trống" | Chặn, không lưu |
| 2 | Lỗi | ATTRIBUTE_NAME_NOT_NULL | Tên thuộc tính trống | "Tên thuộc tính không được để trống" | Chặn, không lưu |
| 3 | Lỗi | ATTRIBUTE_NOT_FOUND | Thuộc tính không tồn tại | "Thuộc tính không tồn tại" | Chặn, không lưu |
| 4 | Lỗi | DUPLICATE_ATTRIBUTE | Thuộc tính trùng nhau | "Thuộc tính không được trùng nhau" | Chặn, không lưu |
| 5 | Lỗi | IN_CORRECT_ATTRIBUTE_NAME | Tên thuộc tính không khớp | "Tên thuộc tính không trùng khớp" | Chặn, không lưu |
| 6 | Lỗi | ATTRIBUTE_MAX_SIZE | Vượt quá 5 thuộc tính/sản phẩm | "Chỉ được tạo tối đa 5 thuộc tính cho 1 sản phẩm" | Chặn, không lưu |
| 7 | Lỗi | ATTRIBUTE_NOT_DELETE | Thuộc tính đang liên kết sản phẩm | "Tồn tại sản phẩm liên kết với Thuộc tính này, tạm thời không thể xoá" | Chặn, không xoá |
| 8 | Lỗi | ATTRIBUTE_LIST_INVALID | Danh sách thuộc tính không hợp lệ | "Danh sách thuộc tính không hợp lệ" | Chặn, không lưu |
| 9 | Lỗi | DUPLICATE_VARIANT_NAME | Tên biến thể trùng | "Biến thể không được trùng nhau" | Chặn, không lưu |
| 10 | Lỗi | VARIANT_PRODUCT_LIST_INVALID | Danh sách biến thể không hợp lệ | "Danh sách sản phẩm không hợp lệ" | Chặn, không lưu |
| 11 | Lỗi | VARIANT_INFOS_INVALID | Thông tin biến thể thiếu/sai | "Danh sách thông tin biến thể không hợp lệ. Vui lòng cung cấp danh sách thuộc tính hợp lệ cho từng biến thể sản phẩm." | Chặn, không lưu |
| 12 | Lỗi | BARCODE_DUPLICATE_VARIANT_PRODUCT | Mã vạch biến thể trùng sản phẩm khác | "Mã vạch cửa thuộc tính đã tồn tại ở sản phẩm khác" | Chặn, không lưu |
| 13 | Lỗi | INVENTORY_DETAIL_INVALID | Tồn kho theo kho không hợp lệ | "Thông tin tồn kho theo kho không hợp lệ" | Chặn, không lưu |

---

### 3.2. FR-02 – Xoá sản phẩm

#### 3.2.1. Danh mục Toast/Popup

| STT | Loại | Mã lỗi | Điều kiện kích hoạt | Nội dung hiển thị | Hành động hệ thống |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Popup | — | Người dùng bấm nút Xoá | "Bạn có chắc chắn muốn xoá sản phẩm này?" | Chờ xác nhận |
| 2 | Lỗi | PRODUCT_NOT_DELETE | Sản phẩm đã có đơn hàng hoặc chứng từ nhập/xuất kho | "Sản phẩm không thể xóa do đã có đơn hàng hoặc giao dịch nhập/xuất kho liên quan." | Chặn, không xoá |
| 3 | Lỗi | PRODUCT_NOT_DELETE_2 | Sản phẩm đang gắn với vòi bơm (loại hình xăng dầu) | "Sản phẩm {0} đang gắn với vòi bơm, tạm thời không thể xóa" | Chặn, không xoá |
| 4 | Lỗi | PRODUCT_NOT_DELETE_4 | Sản phẩm đã phát sinh chứng từ Nhập/Xuất kho | "Sản phẩm {0} đã phát sinh chứng từ Nhập/Xuất kho, không thể xóa" | Chặn, không xoá |
| 5 | Lỗi | PRODUCT_DEFAULT_NOT_DELETE | Sản phẩm mặc định của hệ thống | "Sản phẩm không thể xóa!" | Chặn, không xoá |
| 6 | Lỗi | PRODUCT_NOT_DELETE_USING_BY_COMBO | Sản phẩm đang được sử dụng trong combo | "Sản phẩm không thể xóa do đang được sử dụng trong combo." | Chặn, không xoá |
| 7 | Lỗi | PRODUCT_IN_GROUP_CANNOT_DELETE | Sản phẩm trong nhóm bán kèm, còn đơn đang xử lý | "Không thể hủy liên kết với nhóm bán kèm {0} do còn đơn hàng đang xử lý" | Chặn, không xoá |
| 8 | Lỗi | PRODUCT_IN_TOPPING_CANNOT_DELETE | Sản phẩm là topping, còn đơn đang xử lý | "Không thể hủy liên kết với sản phẩm {0} do còn đơn hàng đang xử lý" | Chặn, không xoá |
| 9 | Lỗi | PRODUCT_IN_TOPPING_GROUP_CANNOT_DELETE | Sản phẩm là topping cuối cùng trong nhóm | "{0} là sản phẩm bán cuối cùng thuộc nhóm bàn kèm {1}, không thể bỏ" | Chặn, không xoá |
| 10 | Lỗi | PRICE_LIST_PRODUCT_NOT_DELETE | Sản phẩm nằm trong bảng giá chung | "Không thể xoá sản phẩm trong bảng giá chung" | Chặn, không xoá |
| 11 | Lỗi | WARRANTY_TICKET_USED | Sản phẩm có phiếu bảo hành đã sử dụng | "Thất bại. Sản phẩm có phiếu bảo hành đã sử dụng" | Chặn, không xoá |
| 12 | Lỗi | PRODUCT_NOT_FOUND | Sản phẩm không tồn tại (đã xoá trước đó) | "Không tìm thấy thông tin sản phẩm" | Chặn |

---

### 3.3. FR-03 – Thay đổi trạng thái sản phẩm

#### 3.3.1. Danh mục Toast/Popup

| STT | Loại | Mã lỗi | Điều kiện kích hoạt | Nội dung hiển thị | Hành động hệ thống |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | PRODUCT_NOT_UN_BUSINESS | Ngừng kinh doanh nhưng sản phẩm có đơn đang xử lý | "Sản phẩm {0} có đơn hàng đang xử lý, không thể Ngừng kinh doanh" | Chặn, giữ nguyên trạng thái |
| 2 | Lỗi | PRODUCT_DELETED | Sản phẩm đã bị xoá trước đó | "Sản phẩm đã bị xóa." | Chặn |
| 3 | Lỗi | PRODUCT_OUT_OF_BUSINESS | Sản phẩm đã ngừng kinh doanh | "Sản phẩm đã ngừng kinh doanh." | Chặn (khi thao tác cần SP active) |
| 4 | Lỗi | PRODUCT_NAME_OUT_OF_BUSINESS | Sản phẩm cụ thể đã ngừng kinh doanh | "Sản phẩm {0} đã ngừng kinh doanh" | Chặn |
| 5 | Lỗi | PRODUCT_NAME_NOT_SELLABLE | Sản phẩm chưa bật bán trực tiếp | "Sản phẩm {0} chưa bật bán trực tiếp" | Chặn |
| 6 | Lỗi | PRODUCT_NOT_EXIST | Sản phẩm không tồn tại | "Sản phẩm không tồn tại." | Chặn |

---

### 3.4. FR-04 – Quản lý danh mục/nhóm sản phẩm

#### 3.4.1. Danh mục Toast/Popup

| STT | Loại | Mã lỗi | Điều kiện kích hoạt | Nội dung hiển thị | Hành động hệ thống |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | PRODUCT_GROUP_NOT_BLANK | Tên nhóm SP trống | "Tên danh mục trống" | Chặn, không lưu |
| 2 | Lỗi | PRODUCT_GROUP_NAME_GROUP_MAX_LENGTH | Tên nhóm SP vượt quá ký tự cho phép | "Tên nhóm sản phẩm vượt quá độ dài cho phép" | Chặn, không lưu |
| 3 | Lỗi | DESCRIPTION_PRODUCT_GROUP_MAX_LENGTH | Mô tả nhóm quá dài | "Mô tả vượt quá độ dài cho phép" | Chặn, không lưu |
| 4 | Lỗi | PRODUCT_GROUP_DUPLICATE | Trùng mã/tên danh mục | "Mã danh mục đã trùng" | Chặn, không lưu |
| 5 | Lỗi | PRODUCT_GROUP_DUPLICATE_NAME | Trùng tên danh mục | "Tên danh mục đã tồn tại" | Chặn, không lưu |
| 6 | Lỗi | PRODUCT_GROUP_NOT_FOUND | Nhóm SP không tồn tại | "Không tìm thấy danh mục" | Chặn |
| 7 | Lỗi | PRODUCT_GROUP_NOT_EXISTS | Loại sản phẩm không tồn tại | "Loại sản phẩm không tồn tại" | Chặn |
| 8 | Lỗi | PRODUCT_GROUP_EXCEED_MAX_LEVEL | Vượt quá số cấp nhóm cho phép | "Vượt quá số cấp nhóm cho phép" | Chặn, không lưu |
| 9 | Lỗi | PRODUCT_GROUP_IS_MAX_LEVEL | Nhóm đã ở cấp con tối đa | "Nhóm sản phẩm không thể thêm hoặc sửa do đã đạt cấp con tối đa" | Chặn, không lưu |
| 10 | Lỗi | PRODUCT_GROUP_PARENT_CANNOT_BE_ITSELF | Nhóm cha là chính nó | "Nhóm sản phẩm cha không thể là chính nó." | Chặn, không lưu |
| 11 | Lỗi | PRODUCT_GROUP_NOT_BE_ITSELF | Nhóm cha là chính nó (validate khác) | "Nhóm sản phẩm cha không thể là chính nó" | Chặn, không lưu |
| 12 | Lỗi | PRODUCT_GROUP_MUST_HAVE_PARENT_ABOVE | Nhóm không có nhóm cha (khi level > 1) | "Nhóm sản phẩm không có nhóm chính" | Chặn, không lưu |
| 13 | Lỗi | PRODUCT_GROUP_PARENT_DUPLICATE_NAME | Trùng tên nhóm con trong cùng nhóm cha | "Tên nhóm sản phẩm không được trùng" | Chặn, không lưu |
| 14 | Lỗi | PRODUCT_GROUP_IS_PARENT | Nhóm đang là cha, không gán được cho SP | "Không thể gán nhóm chính cho sản phẩm" | Chặn |
| 15 | Lỗi | GROUP_ID_NOT_NULL | Id nhóm SP trống | "Id nhóm sản phẩm không được bỏ trống" | Chặn, không lưu |
| 16 | Lỗi | PRODUCT_GROUP_EMPTY | Danh sách loại SP trống trên hệ thống | "Danh sách loại sản phẩm trống trên hệ thống EasyPos" | Thông báo |

---

### 3.5. FR-05 – Quản lý đơn vị tính

#### 3.5.1. Danh mục Toast/Popup

| STT | Loại | Mã lỗi | Điều kiện kích hoạt | Nội dung hiển thị | Hành động hệ thống |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | UNIT_NAME_NOT_NULL | Tên đơn vị trống | "Tên đơn vị không được bỏ trống" | Chặn, không lưu |
| 2 | Lỗi | UNIT_NAME_IS_EXISTED | Tên đơn vị đã tồn tại | "Đơn vị tính đã tồn tại" | Chặn, không lưu |
| 3 | Lỗi | UNIT_NAME_IS_NOT_VALID | ĐVT chính trống khi có ĐVT chuyển đổi | "Sản phẩm có đơn vị tính chuyển đổi thì đơn vị tính chính không được để trống" | Chặn, không lưu |
| 4 | Lỗi | CONVERSION_UNIT_IS_NOT_VALID | Có ĐVT chính nhưng thiếu danh sách ĐVT chuyển đổi | "Sản phẩm có đơn vị tính chính thì cũng cần đưa vào danh sách đơn vị tính chuyển đổi" | Chặn, không lưu |
| 5 | Lỗi | CONVERSION_UNIT_NAME_EMPTY | Chưa chọn ĐVT chuyển đổi | "Vui lòng chọn đơn vị tính chuyển đổi" | Chặn, không lưu |
| 6 | Lỗi | CONVERSION_RATE_MUST_NOT_EMPTY | Giá trị quy đổi ≤ 0 | "Giá trị quy đổi phải lớn hơn 0" | Chặn, không lưu |
| 7 | Lỗi | CONVERSION_RATE_INVALID | Tỷ lệ chuyển đổi sai format | "Tỷ lệ chuyển đổi chỉ chấp nhận số thập phân lẻ 2 chữ số" | Chặn, không lưu |
| 8 | Lỗi | CONVERSION_OUT_PRICE_INVALID | Giá bán ĐVT chuyển đổi trống | "Vui lòng nhập giá bán" | Chặn, không lưu |
| 9 | Lỗi | DUPLICATE_CONVERSION_UNIT | Các ĐVT chuyển đổi trùng nhau | "Các đơn vị tính chuyển đổi không được trùng nhau" | Chặn, không lưu |
| 10 | Lỗi | DUPLICATE_CONVERSION_UNIT_BARCODE | Mã vạch các ĐVT trùng nhau | "Mã vạch các đơn vị tính không được trùng nhau" | Chặn, không lưu |
| 11 | Lỗi | DUPLICATE_CONVERSION_UNIT_BARCODE_EXIST_IN_OTHER_PRODUCT | Mã vạch ĐVT chuyển đổi trùng SP khác | "Mã vạch của đơn vị tính chuyển đổi đã tồn tại trong sản phẩm khác" | Chặn, không lưu |
| 12 | Lỗi | DUPLICATE_WITH_UNIT | ĐVT chuyển đổi trùng ĐVT chính | "Các đơn vị tính chuyển đổi không được trùng đơn vị tính chính" | Chặn, không lưu |
| 13 | Lỗi | MAIN_UNIT_IS_NOT_VALID | Nhiều hơn 1 ĐVT chính | "Mỗi sản phẩm chỉ có 1 đơn vị tính chính" | Chặn, không lưu |
| 14 | Lỗi | MAIN_UNIT_IS_NOT_MATCH | ĐVT chính không khớp | "Đơn vị tính chính không trùng khớp" | Chặn, không lưu |
| 15 | Lỗi | UNIT_IS_NOT_VALID | Danh sách ĐVT không hợp lệ | "Danh sách đơn vị tính không hợp lệ" | Chặn, không lưu |
| 16 | Lỗi | UNIT_NOT_FOUND | Đơn vị tính không tìm thấy | "Không tìm thấy mã đơn vị" | Chặn, không lưu |
| 17 | Lỗi | UNIT_CAN_NOT_CHANGE | Sản phẩm có đơn đang xử lý | "Sản phẩm {0} có đơn hàng đang xử lý, không thể cập nhật đơn vị tính" | Chặn, không lưu |
| 18 | Lỗi | UNIT_IMPORT_CAN_NOT_CHANGE | Sản phẩm không cho cập nhật ĐVT (import) | "Sản phẩm không thể cập nhật đơn vị tính" | Chặn |
| 19 | Lỗi | PRODUCT_UNIT_NOT_FOUND | Đơn vị tính không tồn tại | "Đơn vị tính không tồn tại" | Chặn |
| 20 | Lỗi | PRODUCT_UNIT_CANNOT_DELETE | Đơn vị tính đã xoá trước đó | "Đơn vị tính đã bị xóa trước đó" | Chặn |
| 21 | Lỗi | PRODUCT_UNIT_CANNOT_DELETE_2 | Đơn vị tính còn đơn đang xử lý | "Đơn vị tính không thể xóa do còn đơn hàng đang xử lý" | Chặn |
| 22 | Lỗi | PRODUCT_UNIT_CANNOT_DELETE_3 | Đơn vị tính đang liên kết ĐVT chuyển đổi SP khác | "Không thể xóa đơn vị tính này do đang có liên kết với đơn vị tính chuyển đổi của sản phẩm {0}" | Chặn |
| 23 | Lỗi | PRODUCT_UNIT_CANNOT_UPDATE | Đơn vị tính không thể sửa do đơn đang xử lý | "Đơn vị tính không thể sửa do còn đơn hàng đang xử lý" | Chặn |
| 24 | Lỗi | PRODUCT_UNIT_NOT_DELETE | Xoá ĐVT chính khi đã có ĐVT chuyển đổi | "Đơn vị tính chính không được phép xóa khi đã phát sinh đơn vị tính chuyển đổi" | Chặn |
| 25 | Lỗi | PRODUCT_PRODUCT_UNIT_NOT_DELETE | ĐVT đã phát sinh chứng từ | "Đơn vị tính đã phát sinh chứng từ, không thể xóa" | Chặn |
| 26 | Lỗi | PRODUCT_UNIT_NOT_UPDATE | Sản phẩm đã phát sinh chứng từ | "Sản phẩm đã phát sinh chứng từ, không thể thay đổi đơn vị tính" | Chặn |
| 27 | Lỗi | PRODUCT_CONVERSION_UNIT_NOT_FOUND | ĐVT chuyển đổi không tồn tại | "Đơn vị tính chuyển đổi không tồn tại" | Chặn |
| 28 | Lỗi | ID_CREATE_CONVERSION_NULL | Thêm mới ĐVT chuyển đổi mà truyền id | "Khi thực hiên thêm mới đơn vị tính chuyển đổi thì không được truyền id" | Chặn |
| 29 | Lỗi | PRODUCT_UNIT_SAVE_ALL_ERROR | Lỗi khi lưu danh sách ĐVT | "Lưu danh sách đơn vị sản phẩm lỗi" | Chặn |

---

### 3.6. FR-06 – Quản lý Combo

#### 3.6.1. Danh mục Toast/Popup

| STT | Loại | Mã lỗi | Điều kiện kích hoạt | Nội dung hiển thị | Hành động hệ thống |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | COMBO_NAME_NOT_BLANK | Tên combo trống | "Tên combo không được để trống." | Chặn, không lưu |
| 2 | Lỗi | COMBO_NAME_TOO_SHORT | Tên combo quá ngắn | "Tên combo quá ngắn." | Chặn, không lưu |
| 3 | Lỗi | COMBO_MUST_HAVE_AT_LEAST_ONE_GROUP | Combo không có nhóm nào | "Combo phải có ít nhất một nhóm." | Chặn, không lưu |
| 4 | Lỗi | COMBO_GROUP_NAME_NOT_NULL | Tên nhóm combo trống | "Tên nhóm combo không được để trống." | Chặn, không lưu |
| 5 | Lỗi | COMBO_GROUP_NAME_NOT_BLANK | Tên nhóm combo rỗng | "Tên nhóm combo không được để trống." | Chặn, không lưu |
| 6 | Lỗi | COMBO_FIELD_CANNOT_BLANK | Trường bắt buộc của combo trống | "Trường combo không được để trống." | Chặn, không lưu |
| 7 | Lỗi | PRODUCT_LIST_NOT_NULL | Danh sách sản phẩm trong nhóm combo null | "Danh sách sản phẩm không được để trống." | Chặn, không lưu |
| 8 | Lỗi | PRODUCT_LIST_NOT_EMPTY | Danh sách sản phẩm rỗng | "Danh sách sản phẩm không được rỗng." | Chặn, không lưu |
| 9 | Lỗi | CREATE_COMBO_REQUEST_INVALID | Request tạo combo không hợp lệ | "Yêu cầu tạo combo không hợp lệ." | Chặn, không lưu |
| 10 | Lỗi | UPDATE_COMBO_FAILED | Cập nhật combo thất bại | "Cập nhật combo thất bại." | Chặn |
| 11 | Lỗi | PRODUCT_NOT_FOUND | Sản phẩm trong combo không tồn tại | "Không tìm thấy thông tin sản phẩm" | Chặn, không lưu |
| 12 | Lỗi | PRODUCT_NOT_FOUND_WITH_PPUID | Sản phẩm không tìm thấy theo PPU ID | "Không tìm thấy sản phẩm với PPU ID." | Chặn, không lưu |
| 13 | Lỗi | BAD_REQUEST | Request không hợp lệ | "BAD_REQUEST" (mã thô) | Chặn |

---

### 3.7. FR-07 – Quản lý nhóm bán kèm (Topping)

#### 3.7.1. Danh mục Toast/Popup

| STT | Loại | Mã lỗi | Điều kiện kích hoạt | Nội dung hiển thị | Hành động hệ thống |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | TOPPING_GROUP_NAME_NOT_NULL | Tên nhóm bán kèm trống | "Tên nhóm bán kèm không được để trống" | Chặn, không lưu |
| 2 | Lỗi | TOPPING_GROUP_ID_NOT_NULL | Id nhóm bán kèm trống | "Id nhóm bán kèm không được để trống" | Chặn, không lưu |
| 3 | Lỗi | TOPPING_ID_NOT_NULL | Id sản phẩm/nhóm bán kèm trống | "Id sản phẩm bán kèm/nhóm bán kèm không được để trống" | Chặn, không lưu |
| 4 | Lỗi | TOPPING_PRODUCT_NOT_NULL | Danh sách SP trong nhóm trống | "Danh sách sản phẩm không được để trống" | Chặn, không lưu |
| 5 | Lỗi | TOPPING_PRODUCT_NOT_NULL_CODE | Danh sách SP trống (kèm context) | "Danh sách {0}sản phẩm không được để trống" | Chặn, không lưu |
| 6 | Lỗi | TOPPING_GROUP_NOT_FOUND | Nhóm bán kèm không tồn tại | "Không tìm thấy nhóm bán kèm" | Chặn |
| 7 | Lỗi | DUPLICATE_TOPPING_PRODUCT_NAME_CODE | Tên nhóm bán kèm đã tồn tại | "Tên nhóm bán kèm đã tồn tại" | Chặn, không lưu |
| 8 | Lỗi | DUPLICATE_TOPPING_PRODUCT_ID_CODE | SP bán kèm trùng trong nhóm | "Các sản phẩm bán kèm trong một nhóm không được trùng nhau" | Chặn, không lưu |
| 9 | Lỗi | TOPPING_LIST_INVALID | Danh sách SP bán kèm không hợp lệ | "Danh sách sản phẩm bán kèm không hợp lệ" | Chặn, không lưu |
| 10 | Lỗi | TOPPING_GROUP_LIST_INVALID_CODE | Danh sách nhóm bán kèm không hợp lệ | "Danh sách nhóm sản phẩm bán kèm không hợp lệ" | Chặn, không lưu |
| 11 | Lỗi | TOPPING_ITSELF_CODE | Sản phẩm tự bán kèm chính nó | "Sản phẩm không thể bán kèm cùng chính nó" | Chặn, không lưu |
| 12 | Lỗi | TOPPING_ITSELF_GROUP_CODE | SP bán kèm nhóm chứa chính nó | "Sản phẩm không thể bán kèm cùng các nhóm bán kèm chứa chính nó" | Chặn, không lưu |
| 13 | Lỗi | PRODUCT_TOPPING_IN_VALID | Danh sách SP bán kèm không hợp lệ | "Danh sách sản phẩm bán kèm không hợp lệ" | Chặn, không lưu |
| 14 | Lỗi | PRODUCT_TOPPING_CANNOT_DELETE | Xoá SP khỏi nhóm nhưng còn đơn đang xử lý | "Không thể xóa sản phẩm {0} khỏi nhóm bán kèm do còn đơn hàng đang xử lý" | Chặn, không xoá |
| 15 | Lỗi | PRODUCT_TOPPING_CANNOT_UPDATE | Sửa SP nhưng còn đơn đang xử lý | "Không thể sửa sản phẩm {0} do còn đơn hàng đang xử lý" | Chặn, không lưu |
| 16 | Lỗi | TOPPING_GROUP_CANNOT_DELETE | Xoá nhóm nhưng còn đơn đang xử lý | "Không thể xóa nhóm bán kèm {0} do còn đơn hàng đang xử lý" | Chặn, không xoá |
| 17 | Lỗi | TOPPING_GROUP_CANNOT_UPDATE | Sửa tên nhóm nhưng còn đơn đang xử lý | "Không thể sửa tên nhóm bán kèm {0} do còn đơn hàng đang xử lý" | Chặn, không lưu |
| 18 | Lỗi | MISSING_REQUIRED_GROUP_CODE | SP bắt buộc bán kèm nhưng chưa chọn topping | "Sản phẩm  bắt buộc phải bán cùng sản phẩm bán kèm. Vui lòng kiểm tra lại" | Chặn, không lưu |
| 19 | Thành công | TOPPING_GROUP_CREATE_SUCCESS | Tạo nhóm bán kèm thành công | "Tạo nhóm bán kèm thành công" | Đóng form |
| 20 | Thành công | TOPPING_GROUP_UPDATE_SUCCESS | Cập nhật nhóm bán kèm thành công | "Cập nhật nhóm bán kèm thành công" | Đóng form |
| 21 | Thành công | TOPPING_GROUP_DELETE_SUCCESS | Xoá nhóm bán kèm thành công | "Xoá nhóm bán kèm thành công" | Refresh danh sách |

---

### 3.8. FR-08 – Quản lý lô hàng & hạn dùng

#### 3.8.1. Danh mục Toast/Popup

| STT | Loại | Mã lỗi | Điều kiện kích hoạt | Nội dung hiển thị | Hành động hệ thống |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | LOT_NO_NOT_BLANK | Số lô trống | "Số lô không được để trống" | Chặn, không lưu |
| 2 | Lỗi | LOT_NO_MAX_LENGTH | Số lô vượt quá 50 ký tự | "Số lô không được vượt quá 50 ký tự" | Chặn, không lưu |
| 3 | Lỗi | LOT_NO_DUPLICATE | Trùng số lô | "Số lô đã tồn tại" | Chặn, không lưu |
| 4 | Lỗi | LOT_NO_NOT_FOUND | Số lô không tồn tại | "Số lô không tồn tại" | Chặn |
| 5 | Lỗi | LOT_NO_NOT_NULL | Sản phẩm quản lý lô chưa chọn lô | "Vui lòng bổ sung lô hàng cho sản phẩm {0}" | Chặn, không lưu |
| 6 | Lỗi | LOT_HAS_TRANSACTIONS_CANNOT_DELETE | Số lô đã phát sinh giao dịch | "Số lô đã phát sinh giao dịch, không được xóa" | Chặn, không xoá |
| 7 | Lỗi | CANNOT_UN_TICK_LOT_NO | Bỏ theo dõi lô nhưng đã phát sinh giao dịch | "Sản phẩm đã có giao dịch phát sinh. Không thể bỏ theo dõi Số lô, hạn dùng" | Chặn |
| 8 | Lỗi | MATERIAL_NOT_USE_BATCH | Bật lô cho nguyên vật liệu (chưa hỗ trợ) | "Chưa hỗ trợ quản lý số lô, hạn dùng cho nguyên vật liệu" | Chặn |
| 9 | Lỗi | NOT_ADD_PRODUCT_WITH_BATCH_EXPIRED | Thêm SL vào lô hết hạn | "Không thể thêm số lượng vào lô hàng đã hết hạn" | Chặn |
| 10 | Lỗi | MFG_DATE_EXCEED_EXP_DATE | Ngày sản xuất > hạn sử dụng | "Ngày sản xuất không được vượt quá hạn sử dụng" | Chặn, không lưu |
| 11 | Lỗi | EXPIRY_WARNING_VALUE_NOT_NULL | Thời gian cảnh báo hạn dùng trống | "Thời gian cảnh báo không được để trống" | Chặn, không lưu |
| 12 | Lỗi | EXPIRY_WARNING_VALUE_POSITIVE_OR_ZERO | Thời gian cảnh báo âm | "Thời gian cảnh báo không được âm" | Chặn, không lưu |
| 13 | Lỗi | EXPIRY_WARNING_VALUE_MAX_DAYS | Thời gian cảnh báo > 36000 ngày | "Thời gian cảnh báo không được vượt quá 36000 ngày" | Chặn, không lưu |
| 14 | Lỗi | EXPIRY_WARNING_VALUE_MAX_MONTHS | Thời gian cảnh báo > 1200 tháng | "Thời gian cảnh báo không được vượt quá 1200 tháng" | Chặn, không lưu |
| 15 | Lỗi | EXPIRY_WARNING_VALUE_MAX_YEARS | Thời gian cảnh báo > 100 năm | "Thời gian cảnh báo không được vượt quá 100 năm" | Chặn, không lưu |
| 16 | Lỗi | EXPIRY_WARNING_UNIT_NOT_NULL | Đơn vị thời gian cảnh báo trống | "Đơn vị thời gian cảnh báo không được để trống" | Chặn, không lưu |
| 17 | Lỗi | EXPIRY_WARNING_UNIT_BETWEEN_VALUE | Đơn vị cảnh báo ngoài khoảng [1,3] | "Đơn vị thời gian cảnh báo phải nằm trong khoảng [1,3]" | Chặn, không lưu |
| 18 | Lỗi | BATCH_OVER_STOCK | Lô không đủ tồn (xuất kho) | "Sản phẩm [{0} - {1}]: Số lô [{2}] không đủ số lượng tồn kho" | Chặn, không lưu |
| 19 | Lỗi | BATCH_OVER_STOCK_2 | Lô không đủ tồn (cần chọn lô khác) | "Sản phẩm [{0}]: Số lô [{1}] không đủ số lượng tồn, vui lòng chọn lô khác và nhập số lượng để xoá" | Chặn |
| 20 | Lỗi | BATCH_OVER_STOCK_3 | Lô không đủ tồn kho (variant 3) | "Sản phẩm [{0}]: Số lô [{1}] không đủ số lượng tồn kho" | Chặn |
| 21 | Lỗi | BATCH_ID_NOT_NULL | Chưa chọn lô hàng | "Vui lòng chọn lô hàng cho sản phẩm [{0}]" | Chặn, không lưu |
| 22 | Lỗi | BATCH_NOT_FOUND | Lô không tìm thấy | "Lô [{0}] không tìm thấy" | Chặn |
| 23 | Lỗi | BATCH_INVALID | Lô không hợp lệ | "Lô không hợp lệ" | Chặn |
| 24 | Lỗi | CANNOT_UPDATE_INITIAL_BATCH | Phiếu khởi tạo đã phân bổ lô | "Không thể sửa phiếu khởi tạo của sản phẩm đã thực hiện phân bổ lô hàng" | Chặn |
| 25 | Lỗi | ALLOCATION_BATCH_QUANTITY_INVALID | Số lượng phân bổ lô không hợp lệ | "Số lượng phân bổ lô không hợp lệ" | Chặn |
| 26 | Lỗi | ERROR_BATCH_REQUIRED_ALLOCATION | SP có lô nhưng chưa phân bổ | "Sản phẩm có quản lý lô nhưng chưa chọn batch, cần phân bổ đủ số lượng" | Chặn |
| 27 | Lỗi | ERROR_PRODUCT_BATCH_REQUIRED | Chưa chọn lô cho SP quản lý lô | "Vui lòng chọn lô cho sản phẩm có quản lý lô" | Chặn |
| 28 | Lỗi | ERROR_COMBO_PRODUCT_BATCH_REQUIRED | SP thành phần combo chưa chọn lô | "Vui lòng chọn lô cho sản phẩm thành phần trong combo" | Chặn |
| 29 | Lỗi | ERROR_PRODUCT_BATCH_DETAIL_MISMATCH | Danh sách lô không khớp thông tin hiện có | "Danh sách lô của sản phẩm không khớp với thông tin lô hiện có, vui lòng kiểm tra lại" | Chặn |
| 30 | Lỗi | CREATE_BATCH_QR_UNSUPPORTED | Tạo QR cho lô không hỗ trợ | "Tính năng tạo danh sách qr không hỗ trợ" | Chặn |
| 31 | Lỗi | COMPANY_USING_BATCH_NOT_SUPPORTED | Công ty dùng batch cũ, chưa hỗ trợ kết nối | "Phần mềm POS đã có dữ liệu cũ quản lý theo Số lô, tính năng này chưa hỗ trợ kết nối với phầm mềm kế toán. Vui lòng liên hệ bộ phận hỗ trợ" | Chặn |
| 32 | Lỗi | UPDATE_PHARMA_PRODUCT_NOT_USE_BATCH | SP chưa bật lô, không cập nhật dữ liệu dược | "Tồn tại sản phẩm chưa bật cấu hình lô, không được phép cập nhật dữ liệu" | Chặn |

---

### 3.9. FR-09 – Quản lý IMEI/Serial

#### 3.9.1. Danh mục Toast/Popup

| STT | Loại | Mã lỗi | Điều kiện kích hoạt | Nội dung hiển thị | Hành động hệ thống |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | SERIAL_IMEI_INVALID | IMEI/Serial không hợp lệ | "Serial/IMEI không hợp lệ" | Chặn, không lưu |
| 2 | Lỗi | IMEI_SERIAL_LIST_INVALID | Danh sách IMEI/Serial không hợp lệ | "Danh sách imei/serial không hợp lệ" | Chặn, không lưu |
| 3 | Lỗi | SERIAL_IMEI_REQUEST_CONFLICT | IMEI/Serial trùng lặp trong request | "Có Serial/IMEI bị trùng lặp trong request" | Chặn, không lưu |
| 4 | Lỗi | SERIAL_IMEI_EXISTED | IMEI/Serial đã tồn tại | "Đã tồn tại Serial/IMEI" | Chặn, không lưu |
| 5 | Lỗi | SERIAL_IMEI_EXISTED_IN_SYSTEM | IMEI/Serial đã tồn tại trong hệ thống | "IMEI/Serial đã tồn tại trong hệ thống" | Chặn, không lưu |
| 6 | Lỗi | SERIAL_IMEI_QUANTITY_EXCEEDED | SL IMEI/Serial vượt quá SL có thể nhập | "Số lượng Serial/IMEI vượt quá số lượng có thể nhập" | Chặn, không lưu |
| 7 | Lỗi | SERIAL_IMEI_QUANTITY_INVALID | Số lượng ≤ 0 khi nhập IMEI/Serial | "Số lượng phải lớn hơn 0 khi nhập IMEI/Serial" | Chặn, không lưu |
| 8 | Lỗi | SERIAL_IMEI_WAREHOUSE_REQUIRED | Chưa chọn kho khi nhập IMEI/Serial | "Phải chọn kho khi nhập IMEI/Serial" | Chặn, không lưu |
| 9 | Lỗi | SERIAL_IMEI_EXCEED_QUANTITY | Số IMEI/Serial vượt quá tồn kho | "Số IMEI/Serial vượt quá số lượng tồn của kho" | Chặn |
| 10 | Lỗi | SERIAL_IMEI_DUPLICATE_IN_WAREHOUSE | IMEI/Serial trùng trong cùng kho | "IMEI/Serial bị trùng trong cùng kho" | Chặn |
| 11 | Lỗi | SERIAL_IMEI_DUPLICATE_BETWEEN_WAREHOUSE | IMEI/Serial trùng giữa các kho | "IMEI/Serial bị trùng giữa các kho" | Chặn |
| 12 | Lỗi | SERIAL_IMEI_INVALID_SELL_EXIST | IMEI/Serial đã bán, không bán lại được | "Mã serial/imei {0} đã bán không thể bán lại" | Chặn |
| 13 | Lỗi | SERIAL_IMEI_MUST_EQUAL_QUANTITY | SL IMEI phải bằng SL tồn kho | "Số lượng IMEI nhập vào phải đúng bằng số lượng tồn kho" | Chặn |
| 14 | Lỗi | SERIAL_IMEI_NOT_EXISTED_IN_SYSTEM | IMEI/Serial không có trong hệ thống | "IMEI/Serial {0} không tồn tại trong hệ thống" | Chặn |
| 15 | Lỗi | PRODUCTS_MISSING_SERIAL_IMEI | Có SP thiếu IMEI/Serial | "Có sản phẩm thiếu Serial/IMEI" | Chặn |
| 16 | Lỗi | SERIAL_IMEI_SOLD_NOT_DELETABLE | IMEI/Serial đã bán, không xoá được | "Mã serial/imei {0} đã bán không thể xóa" | Chặn, không xoá |

---

### 3.10. FR-10 – Quản lý bảo hành

#### 3.10.1. Danh mục Toast/Popup

| STT | Loại | Mã lỗi | Điều kiện kích hoạt | Nội dung hiển thị | Hành động hệ thống |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | WARRANTY_CODE_EXISTED | Mã bảo hành đã tồn tại | "Mã bảo hành đã tồn tại trong hệ thống" | Chặn, không lưu |
| 2 | Lỗi | WARRANTY_NOT_FOUND | Không tìm thấy mã bảo hành | "Không tìm thấy mã bảo hành" | Chặn |
| 3 | Lỗi | WARRANTY_CANNOT_DELETE_HAS_SOLD_PRODUCTS | Bảo hành đã có SP bán ra | "Không thể xóa bảo hành vì đã có sản phẩm được bán" | Chặn, không xoá |
| 4 | Thành công | CREATE_WARRANTY_SUCCESS | Tạo bảo hành thành công | "CREATE_WARRANTY_SUCCESS" | Đóng form |
| 5 | Thành công | UPDATE_WARRANTY_SUCCESS | Cập nhật bảo hành thành công | "UPDATE_WARRANTY_SUCCESS" | Đóng form |
| 6 | Thành công | DELETE_WARRANTY_SUCCESS | Xoá bảo hành thành công | "DELETE_WARRANTY_SUCCESS" | Refresh danh sách |
| 7 | Thành công | DELETE_LIST_WARRANTY_SUCCESS | Xoá danh sách bảo hành thành công | "DELETE_LIST_WARRANTY_SUCCESS" | Refresh danh sách |

---

### 3.11. FR-11 – Quản lý liệu trình

#### 3.11.1. Danh mục Toast/Popup

| STT | Loại | Mã lỗi | Điều kiện kích hoạt | Nội dung hiển thị | Hành động hệ thống |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | TREATMENT_NOT_FOUND | Liệu trình không tồn tại | "Không tìm thấy liệu trình" | Chặn |
| 2 | Lỗi | TREATMENT_CONTENT_IS_NULL | Nội dung liệu trình trống | "Nội dung liệu trình trống hoặc chưa khởi tạo" | Chặn, không lưu |
| 3 | Lỗi | TREATMENT_HAS_EXPIRED | Liệu trình đã hết hạn | "Liệu trình đã hết hạn" | Chặn |
| 4 | Lỗi | TREATMENT_ALREADY_COMPLETED | Liệu trình đã hoàn thành | "Liệu trình đã hoàn thành" | Chặn |
| 5 | Lỗi | TREATMENT_NOT_YET_VALID | Liệu trình chưa đến hạn sử dụng | "Liệu trình chưa đến hạn sử dụng" | Chặn |
| 6 | Lỗi | TREATMENT_SESSIONS_EXCEEDED | Số buổi liệu trình vượt giới hạn | "Số buổi liệu trình vượt quá giới hạn cho phép" | Chặn |
| 7 | Lỗi | TREATMENT_DETAIL_NOT_FOUND | Chi tiết liệu trình không tìm thấy | "Không tìm thấy chi tiết liệu trình" | Chặn |
| 8 | Lỗi | TREATMENT_DETAIL_NOT_BELONG_TO_PARENT | Chi tiết liệu trình sai cha | "Chi tiết liệu trình không thuộc liệu trình cha được chọn" | Chặn |
| 9 | Lỗi | TREATMENT_NOT_BELONG_TO_BILL | Liệu trình không thuộc hoá đơn | "Liệu trình không thuộc hóa đơn được chọn" | Chặn |
| 10 | Lỗi | TREATMENT_ID_REQUIRED | ID liệu trình trống | "ID liệu trình là bắt buộc" | Chặn, không lưu |
| 11 | Lỗi | TREATMENT_TYPE_INVALID | Loại liệu trình không hợp lệ | "Loại liệu trình không hợp lệ" | Chặn, không lưu |
| 12 | Lỗi | INVALID_TREATMENT_DETAIL_ID | ID chi tiết liệu trình không hợp lệ | "ID chi tiết liệu trình không hợp lệ" | Chặn |
| 13 | Lỗi | CREATE_TREATMENT_PRODUCT_REQUEST_FAILURE | Tạo yêu cầu SP liệu trình thất bại | "Tạo yêu cầu sản phẩm liệu trình thất bại" | Chặn |
| 14 | Lỗi | SAVE_TREATMENT_FAILURE | Lưu liệu trình thất bại | "Lưu liệu trình thất bại" | Chặn |
| 15 | Lỗi | CANNOT_RETURN_BILL_WITH_USED_TREATMENT | Trả hoá đơn nhưng liệu trình đã dùng | "Không thể trả hóa đơn vì liệu trình đã được sử dụng" | Chặn |
| 16 | Lỗi | CANNOT_CANCEL_BILL_WITH_USED_TREATMENT | Huỷ hoá đơn nhưng liệu trình đã dùng | "Không thể hủy hóa đơn vì liệu trình đã được sử dụng" | Chặn |
| 17 | Lỗi | CANNOT_IMPORT_WAREHOUSE_TREATMENT | Nhập kho sản phẩm liệu trình | "Không thể nhập kho với sản phẩm là liệu trình" | Chặn |

---

### 3.12. FR-12 – Quản lý phiếu sản xuất

#### 3.12.1. Danh mục Toast/Popup

| STT | Loại | Mã lỗi | Điều kiện kích hoạt | Nội dung hiển thị | Hành động hệ thống |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | PRODUCTION_NOT_FOUND | SP sản xuất không tồn tại | "Sản phẩm sản xuất không tồn tại" | Chặn |
| 2 | Lỗi | PRODUCTION_CODE_EXISTED | Mã phiếu sản xuất đã tồn tại | "Mã phiếu sản xuất đã tồn tại" | Chặn, không lưu |
| 3 | Lỗi | PRODUCTION_DATE_GREATER_THAN_NOW | Ngày SX > ngày hiện tại | "Ngày sản xuất không được lớn hơn ngày hiện tại" | Chặn, không lưu |
| 4 | Lỗi | MUST_HAVE_LEAST_ONE_MANUFACTURED_PRODUCT | Phiếu SX không có SP nào | "Phiếu sản xuất phải có ít nhất một sản phẩm sản xuất" | Chặn, không lưu |
| 5 | Lỗi | PRODUCTION_MUST_HAVE_LEAST_ONE_MATERIAL | SP thiếu NVL | "Sản phẩm {0} phải có ít nhất một nguyên vật liệu" | Chặn, không lưu |
| 6 | Lỗi | QUOTA_PRODUCT_HAVE_LEAST_ONE_MATERIAL | SP định mức thiếu NVL phân bổ | "Sản phẩm định mức {0} phải có ít nhất một nguyên vật liệu được phân bổ" | Chặn, không lưu |
| 7 | Lỗi | MATERIAL_CANNOT_BE_SAME_AS_PRODUCED_PRODUCT | NVL trùng SP sản xuất | "Nguyên vật liệu {0} không được trùng với sản phẩm sản xuất" | Chặn, không lưu |
| 8 | Lỗi | MATERIAL_EXCEED_QUANTITY | NVL vượt tồn kho | "Nguyên vật liệu {0} vượt quá số lượng tồn kho" | Chặn, không lưu |
| 9 | Lỗi | PRODUCTION_ORDER_ID_NOT_EXISTS | ID phiếu SX không tồn tại | "ID phiếu sản xuất không tồn tại" | Chặn |
| 10 | Lỗi | PRODUCTION_ORDER_NOT_DELETE | Tồn kho hiện tại < SL từ phiếu SX | "Không thể xóa phiếu sản xuất vì số lượng tồn kho hiện tại của sản phẩm {0} nhỏ hơn số lượng được tạo từ phiếu sản xuất này." | Chặn, không xoá |
| 11 | Lỗi | PRODUCTION_ORDER_NOT_UPDATE | Tồn kho hiện tại < SL từ phiếu SX (khi sửa) | "Không thể cập nhật phiếu sản xuất vì số lượng tồn kho hiện tại của sản phẩm {0} nhỏ hơn số lượng được tạo từ phiếu sản xuất này." | Chặn, không lưu |
| 12 | Thành công | PRODUCTION_ORDER_CREATE_SUCCESS | Tạo phiếu SX thành công | "Tạo phiếu sản xuất thành công" | Đóng form |
| 13 | Thành công | PRODUCTION_ORDER_UPDATE_SUCCESS | Cập nhật phiếu SX thành công | "Cập nhật phiếu sản xuất thành công" | Đóng form |
| 14 | Thành công | PRODUCTION_ORDER_DELETE_SUCCESS | Xoá phiếu SX thành công | "Xóa phiếu sản xuất thành công" | Refresh danh sách |

---

### 3.13. FR-13 – Import/Export sản phẩm qua Excel

#### 3.13.1. Danh mục Toast/Popup

| STT | Loại | Mã lỗi | Điều kiện kích hoạt | Nội dung hiển thị | Hành động hệ thống |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | PRODUCT_IMPORT_EXCEL_FAIL | Import sản phẩm thất bại (tổng quát) | "Nhập sản phẩm thất bại" | Chặn |
| 2 | Lỗi | PRODUCT_IMPORT_EXCEL_ERROR | Danh sách SP trong file không hợp lệ | "Danh sách sản phẩm không hợp lệ" | Chặn |
| 3 | Lỗi | PRODUCT_IMPORT_INVALID_TYPE_ERROR | File không đúng định dạng | "Tệp không hợp lệ" | Chặn |
| 4 | Lỗi | EXCEL_FILE_EXCEEDS_1000_ROWS_LIMIT | File vượt quá 1000 dòng | "File vượt quá giới hạn 1000 dòng. Vui lòng chia nhỏ file và import từng phần" | Chặn |
| 5 | Lỗi | EXCEL_FILE_PRODUCT_NAME_BLANK | Tên SP trống trong file | "Tên sản phẩm trống" | Lỗi dòng |
| 6 | Lỗi | EXCEL_FILE_PRODUCT_NAME_TOO_LONG | Tên SP vượt quá ký tự cho phép | "Tên sản phẩm vượt quá số ký tự cho phép" | Lỗi dòng |
| 7 | Lỗi | EXCEL_FILE_PRODUCT_NAME_INVALID | Sản phẩm không hợp lệ (tên) | "Sản phẩm không hợp lệ" | Lỗi dòng |
| 8 | Lỗi | EXCEL_FILE_PRODUCT_CODE_BLANK | Mã SP trống | "Mã sản phẩm trống" | Lỗi dòng |
| 9 | Lỗi | EXCEL_FILE_PRODUCT_CODE_NULL | Mã hàng trống | "Mã hàng trống" | Lỗi dòng |
| 10 | Lỗi | EXCEL_FILE_PRODUCT_CODE_INVALID | Mã hàng không hợp lệ | "Mã hàng không hợp lệ" | Lỗi dòng |
| 11 | Lỗi | EXCEL_FILE_PRODUCT_CODE_INVALID_2 | Mã SP không tồn tại | "Mã sản phẩm không tồn tại" | Lỗi dòng |
| 12 | Lỗi | EXCEL_FILE_PRODUCT_CODE_INVALID_3 | Mã SP không khớp | "Mã sản phẩm không khớp" | Lỗi dòng |
| 13 | Lỗi | EXCEL_FILE_PRODUCT_CODE2_BLANK | Mã SP 2 trống | "Mã sản phẩm trống" | Lỗi dòng |
| 14 | Lỗi | EXCEL_FILE_PRODUCT_CODE2_DUPLICATE | Trùng mã SP trong file | "Trùng mã sản phẩm" | Lỗi dòng |
| 15 | Lỗi | EXCEL_FILE_PRODUCT_BAR_CODE_DUPLICATE | Trùng mã vạch trong file | "Trùng mã vạch sản phẩm" | Lỗi dòng |
| 16 | Lỗi | EXCEL_FILE_PRODUCT_BAR_CODE_INVALID | Mã vạch không hợp lệ | "Mã vạch sản phẩm không hợp lệ" | Lỗi dòng |
| 17 | Lỗi | EXCEL_FILE_PRODUCT_SALE_PRICE_NULL | Giá bán trống | "Giá bán trống" | Lỗi dòng |
| 18 | Lỗi | EXCEL_FILE_UNIT_NULL | Đơn vị tính trống | "Đơn vị tính trống" | Lỗi dòng |
| 19 | Lỗi | EXCEL_FILE_UNIT_INVALID | Đơn vị tính không hợp lệ | "Đơn vị tính không hợp lệ" | Lỗi dòng |
| 20 | Lỗi | EXCEL_FILE_UNIT_PRICE_NULL | Đơn giá trống | "Đơn giá trống" | Lỗi dòng |
| 21 | Lỗi | EXCEL_FILE_UNIT_PRICE_INVALID | Đơn giá không hợp lệ | "Đơn giá không hợp lệ" | Lỗi dòng |
| 22 | Lỗi | EXCEL_FILE_PRODUCT_GROUP_NOT_EXISTS | Nhóm SP trong file không tồn tại | "Nhóm sản phẩm không tồn tại" | Lỗi dòng |
| 23 | Lỗi | EXCEL_FILE_PRODUCT_INVALID | SP và ĐVT không khớp | "Sản phẩm và Đơn vị tính không khớp" | Lỗi dòng |
| 24 | Lỗi | EXCEL_FILE_PRODUCT_OVER_STOCK | SL vượt tồn kho | "Số lượng vượt quá số lượng tồn kho" | Lỗi dòng |
| 25 | Lỗi | EXCEL_FILE_PRODUCT_INVENTORY_TRACKING_INVALID | SP chưa bật theo dõi tồn | "Sản phẩm chưa bật theo dõi tồn kho" | Lỗi dòng |
| 26 | Lỗi | EXCEL_FILE_PRODUCT_STATUS_FALSE | SP đã ngừng kinh doanh | "Sản phẩm đã ngừng kinh doanh" | Lỗi dòng |
| 27 | Lỗi | EXCEL_FILE_PRODUCT_CODE_NOT_EXIST_IN_COMPANY | Mã SP không tồn tại trong chi nhánh | "Mã sản phẩm không tồn tại trong chi nhánh này" | Lỗi dòng |
| 28 | Lỗi | EXCEL_FILE_PRODUCT_NOT_EXIST_IN_COMPANY | SP không tồn tại trong chi nhánh | "Sản phẩm không tồn tại trong chi nhánh này" | Lỗi dòng |
| 29 | Lỗi | EXCEL_FILE_PRODUCT_NAME_CODE_MISMATCH | Tên và mã SP không khớp | "Tên sản phẩm và mã sản phẩm không khớp nhau" | Lỗi dòng |
| 30 | Lỗi | EXCEL_FILE_PRODUCT_NOT_BELONG_TO_COMPANY | SP không thuộc chi nhánh | "Sản phẩm không thuộc chi nhánh này" | Lỗi dòng |
| 31 | Lỗi | EXCEL_FILE_PRODUCT_SPECIAL_INVALID | Loại hàng đặc trưng chưa bật cấu hình | "Loại hàng hóa đặc trưng không khả dụng. Vui lòng bật cấu hình Sử dụng hàng hóa đặc trưng" | Lỗi dòng |
| 32 | Lỗi | EXCEL_FILE_PRODUCT_CAREER_TAX_NAME | Nhóm ngành nghề tính thuế không tồn tại | "Không tồn tại nhóm ngành nghề tính thuế" | Lỗi dòng |
| 33 | Lỗi | EXCEL_FILE_PRODUCT_INVENTORY_CANNOT_UPDATE | Không được cập nhật SL tồn | "Không được cập nhật số lượng tồn kho" | Lỗi dòng |
| 34 | Cảnh báo | EXCEL_FILE_PRODUCT_ON_HAND_INVENTORY_HAS_CHANGE | Điều chỉnh SL tồn → tự tạo phiếu nhập/xuất | "Bạn đang điều chỉnh số lượng tồn kho của sản phẩm. Hệ thống sẽ tự động tạo phiếu nhập/xuất kho tương ứng với số lượng chênh lệch." | Cảnh báo, cho tiếp tục |
| 35 | Lỗi | EXCEL_FILE_PRODUCT_HAVE_BATCH_CANNOT_UPDATE_INVENTORY | SP có lô, không cập nhật SL tồn | "Sản phẩm có quản lý lô không được phép cập nhật số lượng tồn kho" | Lỗi dòng |
| 36 | Lỗi | EXCEL_FILE_PRODUCT_VARIANT | Cập nhật SP có biến thể bằng file | "Không thể cập nhật sản phẩm có biến thể bằng File" | Lỗi dòng |
| 37 | Lỗi | EXCEL_FILE_PRODUCT_QUOTA | Cập nhật thành phẩm định mức bằng file | "Không thể cập nhật thành phẩm định mức bằng File" | Lỗi dòng |
| 38 | Lỗi | EXCEL_FILE_PRODUCT_MANUFACTORY | Cập nhật SP sản xuất bằng file | "Không thể cập nhật sản phẩm sản xuất bằng File" | Lỗi dòng |
| 39 | Lỗi | EXCEL_FILE_PRODUCT_MANUFACTORY_RS | Nhập kho SP sản xuất | "Không thể nhập kho sản phẩm sản xuất" | Lỗi dòng |
| 40 | Lỗi | EXCEL_FILE_PRODUCT_TOPPING_INVALID | SP chưa có topping | "Lỗi do chưa có sản phẩm bán kèm" | Lỗi dòng |
| 41 | Thành công | PRODUCT_IMPORT_VALIDATE_SUCCESS | Kiểm tra file thành công | "Kiểm tra tệp thành công" | Cho phép import |

---

### 3.14. FR-14 – Quản lý ảnh sản phẩm

#### 3.14.1. Danh mục Toast/Popup

| STT | Loại | Mã lỗi | Điều kiện kích hoạt | Nội dung hiển thị | Hành động hệ thống |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | IMAGE_PROCESSING_ERROR | Xử lý ảnh lỗi | "Xử lý ảnh sản phẩm có lỗi" | Chặn |
| 2 | Lỗi | IMAGE_NOT_FOUND | Ảnh không tìm thấy | "Không tìm thấy ảnh sản phẩm" | Chặn |
| 3 | Lỗi | PRODUCT_MUST_HAVE_AT_LEAST_ONE_IMAGE | SP phải có tối thiểu 1 ảnh | "Sản phẩm phải có ít nhất 1 ảnh" | Chặn, không xoá |
| 4 | Lỗi | VERSION_UPDATE_IMAGE_NOT_VALID | Ảnh không hợp lệ (version conflict) | "Ảnh không hợp lệ" | Chặn |
| 5 | Lỗi | ERROR_INVALID_UPLOADED_IMAGE | Hình ảnh tải lên không hợp lệ hoặc vượt SL | "Hình ảnh tải lên không hợp lệ. Vui lòng kiểm tra lại số lượng hình ảnh được phép tải lên." | Chặn |

---

### 3.15. FR-15 – Cấu hình mã vạch tự động

#### 3.15.1. Danh mục Toast/Popup

| STT | Loại | Mã lỗi | Điều kiện kích hoạt | Nội dung hiển thị | Hành động hệ thống |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | BARCODE_AUTO_ENABLE_INVALID | Trạng thái auto barcode không hợp lệ | "Trạng thái tự động sinh mã vạch không hợp lệ." | Chặn |
| 2 | Lỗi | BARCODE_PREFIX_LENGTH_INVALID | Tiền tố không đúng độ dài 1–6 | "Tiền tố mã vạch phải có từ 1 đến 6 ký tự." | Chặn, không lưu |
| 3 | Lỗi | BARCODE_EAN13_PREFIX_INVALID | Tiền tố EAN13 chứa chữ cái | "Tiền tố EAN13 chỉ được chứa chữ số." | Chặn, không lưu |
| 4 | Lỗi | BARCODE_CODE128_PREFIX_INVALID | Tiền tố CODE128 chứa ký tự đặc biệt | "Tiền tố CODE128 chỉ được chứa chữ và số." | Chặn, không lưu |
| 5 | Lỗi | BARCODE_LENGTH_INVALID | Độ dài CODE128 ngoài 5–50 | "Độ dài CODE128 phải nhập số từ 5 đến 50." | Chặn, không lưu |
| 6 | Lỗi | BARCODE_COUNTER_LENGTH_INVALID | Độ dài mã ≤ độ dài tiền tố | "Độ dài mã phải lớn hơn độ dài tiền tố." | Chặn, không lưu |
| 7 | Lỗi | BARCODE_COUNTER_INVALID | Bộ đếm mã vạch hiện tại sai | "Bộ đếm mã vạch hiện tại không hợp lệ." | Chặn |
| 8 | Lỗi | BARCODE_COUNTER_OVERFLOW | Bộ đếm vượt quá cấu hình | "Bộ đếm mã vạch đã vượt quá độ dài cấu hình." | Chặn |
| 9 | Lỗi | BARCODE_TYPE_INVALID | Loại mã vạch không hợp lệ | "Loại mã vạch không hợp lệ." | Chặn |
| 10 | Lỗi | BARCODE_DEFAULT_CONFIG_MISSING | Thiếu cấu hình barcode mẫu | "Thiếu cấu hình barcode mẫu ở công ty mặc định." | Chặn |

---

### 3.16. FR-16 – Kiểm kê tồn kho

#### 3.16.1. Danh mục Toast/Popup

| STT | Loại | Mã lỗi | Điều kiện kích hoạt | Nội dung hiển thị | Hành động hệ thống |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | INVENTORY_CHECK_NOT_FOUND | Phiếu kiểm kê không tồn tại | "Phiếu kiểm kê không tồn tại" | Chặn |
| 2 | Lỗi | INVENTORY_CHECK_PROCESSED | Phiếu đã xử lý, không thao tác được | "Phiếu kiểm kê đã được xử lý, không thể thao tác" | Chặn |
| 3 | Lỗi | INVENTORY_CHECK_CREATE_ID_INVALID | Tạo mới mà truyền id | "Tạo mới phiếu kiểm kê không được truyền id" | Chặn |
| 4 | Lỗi | INVENTORY_CHECK_ID_NOT_NULL | Id phiếu kiểm kê trống | "Id phiếu kiểm kê không được để trống" | Chặn |
| 5 | Lỗi | INVENTORY_CHECK_WAREHOUSE_INVALID | Kho kiểm kê không tồn tại hoặc ngừng hoạt động | "Kho kiểm kê không tồn tại hoặc đã ngừng hoạt động" | Chặn |
| 6 | Lỗi | INVENTORY_CHECK_DATE_INVALID | Ngày kiểm kê > ngày hiện tại | "Ngày kiểm kê không được lớn hơn ngày hiện tại" | Chặn, không lưu |
| 7 | Lỗi | INVENTORY_CHECK_DATE_RANGE_INVALID | Từ ngày > đến ngày | "Từ ngày không được lớn hơn đến ngày" | Chặn |
| 8 | Lỗi | INVENTORY_CHECK_ITEM_DUPLICATE | SP kiểm kê bị trùng | "Sản phẩm kiểm kê bị trùng" | Chặn, không lưu |
| 9 | Lỗi | INVENTORY_CHECK_ITEM_INVALID | SP kiểm kê không hợp lệ | "Sản phẩm kiểm kê không hợp lệ" | Chặn, không lưu |
| 10 | Lỗi | INVENTORY_CHECK_PRINT_ROW_TEMPLATE_MISSING | Mẫu in thiếu dòng SP | "Mẫu in phiếu kiểm kê thiếu phần dòng sản phẩm" | Chặn |
| 11 | Lỗi | INVENTORY_CHECK_RS_INOUTWARD_NOT_DELETABLE | Phiếu N/X từ kiểm kê không xoá được | "Phiếu nhập/xuất sinh từ phiếu kiểm kê không được phép xóa" | Chặn |
| 12 | Lỗi | INVENTORY_CHECK_RS_INOUTWARD_NOT_EDITABLE | Phiếu N/X từ kiểm kê không sửa được | "Phiếu nhập/xuất sinh từ phiếu kiểm kê không được phép sửa" | Chặn |

---

## 4. Toast/Popup chung (không gắn FR cụ thể)

| STT | Loại | Mã lỗi | Điều kiện kích hoạt | Nội dung hiển thị | Hành động hệ thống |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | BAD_REQUEST | Request sai format tổng quát | "BAD_REQUEST" (mã thô) | Chặn |
| 2 | Lỗi | UNAUTHORIZED | Chưa đăng nhập hoặc hết phiên | "UNAUTHORIZED" (mã thô) | Redirect đăng nhập |
| 3 | Lỗi | UNAUTHORIZED_BY_CHECK | Không có quyền thao tác | "UNAUTHORIZED_BY_CHECK" (mã thô) | Chặn |
| 4 | Lỗi | INTERNAL_SERVER | Lỗi hệ thống | "INTERNAL_SERVER" (mã thô) | Chặn, chuyển Dev |
| 5 | Lỗi | EXCEPTION_ERROR | Lỗi không xác định | "EXCEPTION_ERROR" | Chặn, chuyển Dev tra log |
| 6 | Lỗi | ID_MUST_NOT_NULL | Thiếu ID bắt buộc | "ID_MUST_NOT_NULL" (mã thô) | Chặn |
| 7 | Lỗi | ID_INVALID | ID không hợp lệ | "ID_INVALID" (mã thô) | Chặn |
| 8 | Lỗi | EMPLOYEE_DEACTIVATED_AT_COMPANY | Nhân viên bị vô hiệu hoá | "EMPLOYEE_DEACTIVATED_AT_COMPANY" (mã thô) | Chặn |
| 9 | Lỗi | ERROR_CALL_MEDICINE | Lỗi gọi hệ thống thuốc Quốc gia | "Có lỗi phát sinh khi gọi sang hệ thống thuốc Quốc gia" | Chặn |

---

## 5. Tổng hợp thống kê

| Chức năng | Số Toast/Popup |
| :---- | :---- |
| FR-01 – Tạo & Sửa sản phẩm | 40 + 13 (thuộc tính/biến thể) = 53 |
| FR-02 – Xoá sản phẩm | 12 |
| FR-03 – Thay đổi trạng thái | 6 |
| FR-04 – Danh mục/Nhóm SP | 16 |
| FR-05 – Đơn vị tính | 29 |
| FR-06 – Combo | 13 |
| FR-07 – Topping | 21 |
| FR-08 – Lô hàng & Hạn dùng | 32 |
| FR-09 – IMEI/Serial | 16 |
| FR-10 – Bảo hành | 7 |
| FR-11 – Liệu trình | 17 |
| FR-12 – Phiếu sản xuất | 14 |
| FR-13 – Import/Export Excel | 41 |
| FR-14 – Ảnh sản phẩm | 5 |
| FR-15 – Cấu hình mã vạch | 10 |
| FR-16 – Kiểm kê tồn kho | 12 |
| Chung (không gắn FR) | 9 |
| **TỔNG CỘNG** | **313** |

---

## 6. Ghi chú cải tiến

> Danh sách dưới đây là các vấn đề phát hiện khi trích xuất, cần xem xét cải tiến cho màn bán hàng.

1. **Toast chỉ hiện mã thô (raw code):** Các mã `BAD_REQUEST`, `UNAUTHORIZED`, `INTERNAL_SERVER`, `EXCEPTION_ERROR`, `PRODUCT_SCALE_BARCODE_LENGTH_MUST_BE_5`, một số mã `EXT_SALE_PRICE_INVALID`, `TIME_PRICE_CONFIG_INVALID` chưa có bản dịch tiếng Việt → người dùng không hiểu.
2. **Toast nội dung mơ hồ:** "Sản phẩm không thể xóa!" (PRODUCT_DEFAULT_NOT_DELETE) không giải thích lý do cụ thể.
3. **Thiếu gợi ý hành động:** Nhiều toast chỉ nói "không hợp lệ" nhưng không gợi ý người dùng cần sửa gì (ví dụ: "Danh sách đơn vị không hợp lệ" – sai ở đâu?).
4. **Nội dung thừa placeholder:** `TOPPING_PRODUCT_NOT_NULL_CODE` hiện "Danh sách {0}sản phẩm..." – thiếu khoảng trắng sau `{0}`.
5. **Lỗi chính tả i18n:** `BARCODE_DUPLICATE_VARIANT_PRODUCT` = "Mã vạch **cửa** thuộc tính..." → phải là "**của**".
6. **Trùng nội dung giữa các mã:** `PRODUCT_NAME_NOT_NULL` và `PRODUCT_NAME_MUST_NOT_EMPTY` cùng hiện "Tên sản phẩm không được để trống" → nên hợp nhất.
7. **Toast dùng cho dev, không cho user:** `ID_CREATE_CONVERSION_NULL` nội dung kỹ thuật quá, cần viết lại cho dễ hiểu.
