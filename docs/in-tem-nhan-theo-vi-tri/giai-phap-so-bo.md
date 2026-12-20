# Giải pháp sơ bộ – In tem nhãn theo vị trí (Web, Mobile)

| | |
|---|---|
| Jira | [EPB-28197](https://jira-sds.softdreams.vn:8080/browse/EPB-28197) |
| Tài liệu chi tiết | [Confluence 64538230](https://confluence-sds.softdreams.vn:8090/spaces/EP/pages/64538230) |
| Ngày | 20/12/2026 |

## 1. Vấn đề

- Cửa hàng F&B dùng cả in bill và in tem nhãn. Khách ăn tại quán chỉ cần bill, khách mang về cần thêm tem dán ly/bao bì.
- Hiện công tắc **"In tem nhãn khi thanh toán"** (Cấu hình cửa hàng › Bán hàng) chỉ bật/tắt cho cả cửa hàng → đã bật thì đơn ăn tại quán cũng in tem, tốn giấy và thao tác.

## 2. Giải pháp

Ở **Cấu hình cửa hàng › Bán hàng** (Web và Mobile), bổ sung option **"In tem nhãn theo vị trí"** để quản lý chọn vị trí (hình thức giao đơn) nào được in tem. Khi bán hàng, hệ thống tự xét vị trí của đơn để quyết định có in tem hay không, nhân viên không thêm thao tác.

### 2.1 Cấu hình

| Thành phần | Mô tả |
|---|---|
| Công tắc "In tem nhãn khi thanh toán" | Giữ nguyên như hiện tại. Tắt → không in tem cho mọi đơn, ẩn option bên dưới |
| Option "In tem nhãn theo vị trí" | Chỉ hiện khi công tắc bật. Ô chọn nhiều, danh sách lấy theo hình thức giao đơn ở màn Bán hàng: Ăn tại bàn, Khách mang về, Vận chuyển, Giao hàng, Ăn tại cửa hàng. Có "Chọn tất cả". Hiển thị "Tất cả" hoặc "Đã chọn N vị trí" |
| Lưu | Dùng nút "Sửa"/"Cập nhật" chung của màn. Công tắc bật mà chưa chọn vị trí nào → không lưu, báo "Vui lòng chọn ít nhất một vị trí in tem nhãn." |

**Ví dụ thiết lập:** bật công tắc, chọn "Khách mang về", "Giao hàng", "Vận chuyển" → đơn ăn tại bàn/tại cửa hàng chỉ in bill.

### 2.2 Luồng in khi bán hàng

1. Nhân viên chọn hình thức giao đơn cho đơn, bấm **"Thông báo"** (cửa hàng có bếp) hoặc **thanh toán**.
2. Hệ thống kiểm tra:
   - Công tắc bật **và** vị trí của đơn nằm trong danh sách đã chọn → in tem theo cấu hình hiện tại (mẫu, máy in, số lượng tem giữ nguyên).
   - Ngược lại → không in tem; bill, phiếu bếp và các phiếu khác vẫn in bình thường.
3. Cửa hàng chưa có mẫu tem mặc định → không in tem như hiện tại.

### 2.3 Quy tắc chính

- Thiết lập áp dụng cho cả cửa hàng, có hiệu lực từ lần in sau khi lưu; không ảnh hưởng đơn đã in.
- In bill và in tem độc lập: không in tem không làm thay đổi việc in bill.
- **Dữ liệu cũ:** cửa hàng đang bật công tắc được chọn sẵn **tất cả vị trí** → giữ đúng hành vi hiện tại, không ai bị mất tem sau khi lên bản.
- Bật lại công tắc sau khi tắt → ô chọn để trống, bắt buộc chọn lại.
- Hình thức giao đơn mới thêm sau này: mặc định **không** nằm trong danh sách in tem, quản lý tự chọn thêm.

## 3. Phạm vi và ảnh hưởng

| Chức năng | Ảnh hưởng |
|---|---|
| Web, Mobile: Cấu hình cửa hàng › Bán hàng | Thêm option "In tem nhãn theo vị trí" dưới công tắc in tem. Mobile bổ sung luôn công tắc nếu chưa có |
| Web, Mobile: Bán hàng › Thông báo, Thanh toán | Điều kiện in tem xét thêm vị trí của đơn |
| In tem hàng loạt, in lại, đơn từ sàn | Không đổi, ngoài phạm vi |

## 4. Câu hỏi mở

- [ ] Đổi hình thức giao đơn sau khi đã bấm "Thông báo" (đã in tem) rồi mới thanh toán: có in bù tem khi chuyển sang vị trí được in không? Đề xuất: không in bù, dùng in lại thủ công. (PO)
- [ ] Tên hiển thị dùng "vị trí" hay "hình thức giao đơn" cho đồng nhất với màn Bán hàng? Trang Confluence đang dùng "Hình thức giao đơn". (PO)
- [ ] Mobile hiện đã có công tắc "In tem nhãn khi thanh toán" chưa, hay phải làm mới cả công tắc? (Dev Mobile)
