---
feature: hoa-don-dien-tu-mobile
nguon_goc: >
  Viết lại từ C:\Users\Admin\Downloads\SRS-EasyPOS-review\SRS-EasyPOS-review\srs-hoa-don-mobile-app.html
  (bản reverse-engineer từ mã nguồn EasyPOS Mobile App, nhánh dev, commit 34572da, khảo sát ngày 26/12/2026).
  Giữ nguyên bản chất nghiệp vụ, bỏ toàn bộ chi tiết kỹ thuật (route, API, tên lớp/hàm, tên file),
  viết lại đúng template SRS công ty và đề xuất lại nội dung Toast/Popup.
ngay_viet: "2026-12-31"
trang_thai: draft
phien_ban: 1
---

# SRS — Nghiệp vụ Hoá đơn điện tử (EasyPOS Mobile App)

## 1. Tổng quan

### 1.1 Mục đích

Đặc tả nghiệp vụ hoá đơn điện tử trên EasyPOS Mobile & Tablet: cấu hình kết nối nhà cung cấp hoá đơn điện tử, phát sinh thông tin hoá đơn khi bán hàng, tính thuế, danh sách — tìm kiếm — chi tiết hoá đơn, phát hành, sửa, gửi email, xem/in, đồng bộ từ EasyInvoice, lý do thay thế/điều chỉnh, các thao tác hoá đơn gắn với đơn hàng, và báo cáo thống kê hoá đơn. Tài liệu phục vụ PO, BA, QA, CSKH tra cứu hành vi hệ thống và chốt lại nội dung thông báo hiển thị cho người dùng.

### 1.2 Luồng chính trên App

```mermaid
flowchart LR
    A[Cấu hình hoá đơn điện tử] --> B[Bán hàng / Thanh toán]
    B --> C[Hoá đơn chưa phát hành]
    C --> D[Phát hành hoá đơn]
    D --> E{Cơ quan thuế kiểm tra}
    E -->|Hợp lệ| F[Gửi email / Xem / In]
    E -->|Không hợp lệ| G[Sửa và phát hành lại]
    H[Đồng bộ từ EasyInvoice] --> C
    B --> I[Trả hàng / Thay thế / Huỷ đơn]
    I --> J[Lý do thay thế, điều chỉnh / Thông báo sai sót]
```

Hai luồng vòng đời:
- **Hoá đơn phát hành qua EasyPos:** Chưa phát hành → (Sửa nếu cần) → Phát hành → Cơ quan thuế kiểm tra (Đang kiểm tra / Hợp lệ / Không hợp lệ) → Gửi email, Xem PDF.
- **Hoá đơn trên EasyInvoice:** Xem trên EasyInvoice → Đồng bộ dữ liệu về EasyPos.

## 2. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích |
|---|---|---|---|
| US-01 | Thu ngân / Kế toán | Tìm và lọc hoá đơn theo trạng thái, ngày, khách hàng, mã cơ quan thuế, mẫu số. | Tra cứu nhanh hoá đơn cần xử lý. |
| US-02 | Kế toán | Phát hành hoá đơn đơn lẻ hoặc hàng loạt, sửa trước khi phát hành. | Hoàn tất hoá đơn đúng hạn. |
| US-03 | Thu ngân | Gửi email, xem và in hoá đơn cho khách. | Giao hoá đơn ngay tại quầy. |
| US-04 | Kế toán | Đồng bộ hoá đơn từ EasyInvoice. | Dữ liệu trên EasyPos đầy đủ. |
| US-05 | Chủ cửa hàng / Kế toán | Cấu hình hoá đơn điện tử, kết nối nhà cung cấp, theo dõi số hoá đơn còn lại. | Phát hành được hoá đơn, không bị gián đoạn. |
| US-06 | Thu ngân | Chọn đúng thông tin hoá đơn, người mua, thuế ngay khi bán hàng. | Hoá đơn đúng ngay từ lúc bán, không phải sửa lại. |
| US-07 | Quản lý | Xử lý hoá đơn gắn với đơn hàng (trả hàng, thay thế, huỷ) và xem báo cáo hoá đơn. | Kiểm soát sai sót và số liệu. |

## 3. Danh sách các chức năng

| FR-ID | Tên chức năng | Quyền truy cập |
|---|---|---|
| FR-01 | Danh sách hoá đơn, tìm kiếm & bộ lọc | Xem hoá đơn |
| FR-02 | Chi tiết hoá đơn, xem PDF & in | Xem hoá đơn; in (riêng cho hoá đơn xăng dầu) |
| FR-03 | Phát hành hoá đơn điện tử | Phát hành hoá đơn |
| FR-04 | Sửa & xoá hoá đơn | Sửa hoá đơn |
| FR-05 | Gửi hoá đơn qua email | Gửi hoá đơn |
| FR-06 | Đồng bộ hoá đơn từ EasyInvoice | Đồng bộ hoá đơn |
| FR-07 | Cấu hình hoá đơn điện tử | Xem / sửa cấu hình hoá đơn |
| FR-08 | Kết nối nhà cung cấp hoá đơn điện tử, gói hoá đơn & cảnh báo | Kết nối tài khoản HĐĐT; cấu hình thông báo |
| FR-09 | Thông tin hoá đơn khi bán hàng & thanh toán | Theo quyền bán hàng |
| FR-10 | Tính thuế trên hoá đơn | Theo quyền bán hàng |
| FR-11 | Lý do thay thế / điều chỉnh hoá đơn | Theo quyền bán hàng (chỉ áp dụng khi nhà cung cấp là EasyInvoice) |
| FR-12 | Thao tác hoá đơn gắn với đơn hàng | Xem đơn hàng; trả hàng; huỷ đơn |
| FR-13 | Báo cáo & thống kê hoá đơn | Xem báo cáo |
| FR-14 | Hoá đơn ở các màn khác (khách hàng, Trang chủ, thông báo, vận chuyển, khách sạn) | Theo màn tương ứng |

Ghi chú về mức hỗ trợ: in hoá đơn chỉ áp dụng cho hoá đơn xăng dầu (từ nguồn EasyInvoice); xoá hoá đơn hiện chưa có nút thao tác trên giao diện (xem FR-04); lý do thay thế/điều chỉnh chỉ áp dụng khi nhà cung cấp là EasyInvoice.

---

## 4.1. FR-01 — Danh sách hoá đơn, Tìm kiếm & Bộ lọc

### 4.1.1 Bảng UI

| Màn hình | Vai trò | Quyền |
|---|---|---|
| Danh sách hoá đơn | Xem, tìm, lọc, chọn và phát hành. Trên tablet: danh sách và chi tiết hiển thị song song. | Xem hoá đơn |
| Chi tiết hoá đơn | Sửa, phát hành, gửi email, xem PDF, in. | Theo từng nút (FR-02 → FR-05) |
| Sửa hoá đơn | Trên điện thoại mở thành trang riêng; trên tablet mở dạng hộp thoại giữa màn hình. | Sửa hoá đơn |
| Đồng bộ hoá đơn & Kết quả đồng bộ | Kéo hoá đơn từ EasyInvoice về EasyPos. | Đồng bộ hoá đơn |
| Chọn mẫu số | Chọn mẫu số cho màn Đồng bộ. | — |
| Xem PDF | Hiển thị PDF, chia sẻ file. | Chia sẻ cần quyền in |

**Điểm vào màn danh sách:** tab Hoá đơn ở Trang chủ; nút "Đến hoá đơn" từ màn Danh sách đơn (mở sẵn tab Chưa phát hành, áp khoảng ngày đã chọn); màn Báo cáo (biểu đồ, "Xem tất cả hoá đơn"); thông báo đẩy về hoá đơn lỗi hoặc hoá đơn chưa phát hành (mở sẵn tab tương ứng; có hoá đơn cụ thể thì mở thẳng chi tiết — xem rủi ro ở mục "Điểm cần xác nhận với Dev" cuối tài liệu).

**Bộ lọc:**

| Trường | Loại | Ghi chú |
|---|---|---|
| Từ khoá | Nhập tay | Gợi ý "Mã đơn hàng, Số hoá đơn". |
| Khoảng ngày | Chọn ngày | Mặc định Hôm nay; khoảng lọc tối đa 1 năm. |
| Mã cơ quan thuế | Nhập tay | Tìm chính xác, hệ thống tự bỏ khoảng trắng thừa. |
| Khách hàng | Chọn từ danh mục | "Tất cả khách hàng" = bỏ lọc. |
| Mẫu số hoá đơn | Chọn 1 giá trị | "Tất cả" = bỏ lọc. |
| Nguồn dữ liệu | Công tắc EasyPos / EasyInvoice | Đổi nguồn làm mất bộ nhớ tạm của danh sách. |
| Trạng thái | 6 tab: Tất cả, Chưa phát hành, Mới tạo lập, Đang kiểm tra, Hợp lệ, Không hợp lệ | Chỉ 2 tab đầu (Chưa phát hành, Mới tạo lập) cho chọn hoá đơn để phát hành hàng loạt. |

Đóng bộ lọc mà không bấm Áp dụng → khôi phục điều kiện đang áp dụng. Đặt lại → xoá mọi điều kiện và bỏ chọn các hoá đơn đã tích.

Mỗi thẻ hoá đơn hiển thị: nhãn trạng thái phát hành, nhãn kết quả kiểm tra của cơ quan thuế, tên khách hàng (ngành vé hiện cả tên khách và tên người mua), mẫu số hoá đơn (kèm số hoá đơn nếu đã có), thời gian, tổng tiền.

### 4.1.2 Luồng xử lý

**Luồng chính:** Người dùng mở tab Hoá đơn → chọn nguồn dữ liệu và trạng thái cần xem → gõ từ khoá hoặc mở bộ lọc, áp dụng → xem danh sách thẻ hoá đơn → chạm một thẻ để xem chi tiết (FR-02).

**Nhánh thay thế:**
- 1a. Đã tích sẵn ít nhất 1 hoá đơn, chạm thêm thẻ khác → hệ thống tích/bỏ tích thẻ đó thay vì mở chi tiết.
- 1b. Đang ở tab Chưa phát hành hoặc Mới tạo lập → bấm "Chọn tất cả" để tích mọi hoá đơn đủ điều kiện đã tải, chuẩn bị phát hành hàng loạt (FR-03).

**Ngoại lệ:**
- 1c. Thiết bị mất mạng → ẩn nút Phát hành và nút Đồng bộ; có mạng trở lại thì danh sách tự tải lại.

### 4.1.3 Quy tắc nghiệp vụ (BR)

- **BR-hoadon-001:** Nhãn hoá đơn thay thế chỉ hiện khi hoá đơn đã phát hành, đúng loại GTGT một thuế hoặc bán hàng, và cơ quan thuế đã xác nhận hợp lệ.
- **BR-hoadon-002:** Danh sách được ghi nhớ tạm theo từng tab; đổi mã cơ quan thuế, khách hàng, mẫu số hoặc nguồn dữ liệu làm bộ nhớ tạm mất hiệu lực. Hoá đơn đã tích được giữ lại khi đổi tab.
- **BR-hoadon-003:** Quay về danh sách từ màn chi tiết: nguồn EasyPos thì tải lại danh sách; nguồn EasyInvoice thì không.

### 4.1.4 Đề xuất Toast/Popup

Mục này không có toast lỗi riêng (chỉ có nhãn trạng thái tĩnh) — không cần sửa.

---

## 4.2. FR-02 — Chi tiết hoá đơn, Xem PDF & In

### 4.2.1 Bảng UI

Màn Chi tiết hiển thị: lý do lỗi phát hành (chỉ hiện khi có lỗi); thông tin chung (tên khách hàng, 2 nhãn trạng thái, mã đơn hoặc mẫu số, ngày tạo lập, mẫu số và số hoá đơn, mã cơ quan thuế, nguyên nhân không hợp lệ nếu có, hình thức thanh toán); danh sách sản phẩm (hàng khuyến mại gắn nhãn "Quà tặng"); chi tiết thanh toán (số dòng, giảm giá đơn hàng, tổng tiền trước thuế, thuế giảm trừ nếu có, tổng tiền thuế, tổng tiền thanh toán).

Nút đáy theo trạng thái:

| Trạng thái | Nút trái | Nút phải |
|---|---|---|
| Chưa phát hành, chưa có số | Sửa | Phát hành |
| Mới tạo lập | Phát hành | Xem hoá đơn |
| Còn lại | Gửi email | Xem hoá đơn |

### 4.2.2 Luồng xử lý

**Luồng chính:** Người dùng mở chi tiết hoá đơn → xem thông tin → bấm "Xem hoá đơn" → hệ thống tải và mở bản PDF.

**Nhánh thay thế:**
- 1a. Nguồn là EasyInvoice, công ty bật hoá đơn xăng dầu, có quyền in → hiện thêm nút in trên thanh tiêu đề, mở màn xem trước mẫu in riêng cho xăng dầu.
- 1b. Trên tablet, chưa chọn hoá đơn nào → hiện khung trống, không gọi dữ liệu.

**Ngoại lệ:**
- 1c. Không tải hoặc không mở được PDF (mọi nguyên nhân) → báo không tìm thấy hoá đơn.
- 1d. Không có quyền in → báo không có quyền truy cập chức năng.

### 4.2.3 Quy tắc nghiệp vụ (BR)

- **BR-hoadon-004:** Dòng sản phẩm mặc định dùng để giữ chỗ (không phải sản phẩm thật) bị loại khỏi danh sách hiển thị.
- **BR-hoadon-005:** PDF được lưu tạm theo hoá đơn; chỉ tải lại bản mới khi trạng thái, số hoá đơn, kết quả cơ quan thuế, ngày phát hành hoặc tổng tiền thay đổi.

### 4.2.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất |
|---|---|---|---|
| 1 | Không tải hoặc giải mã được PDF | "Không tìm thấy hoá đơn" | "**Không tìm thấy hoá đơn**." (giữ nguyên) |
| 2 | Lấy dữ liệu in hoá đơn xăng dầu thất bại | "Không tìm thấy hoá đơn, <lỗi>" | "**Không tải được mẫu in hoá đơn**. Vui lòng **thử lại**." *(→ tách khỏi STT 1, không nên dùng chung vì nguyên nhân khác nhau — một bên là xem PDF, một bên là lấy dữ liệu in.)* |
| 3 | Không có quyền in | "Bạn không có quyền truy cập chức năng này" | "**Không có quyền in hoá đơn**. Vui lòng **liên hệ quản trị viên**." |

---

## 4.3. FR-03 — Phát hành hoá đơn điện tử

### 4.3.1 Bảng UI

Không có trường nhập riêng — thao tác chọn hoá đơn (từ danh sách) hoặc bấm nút (từ chi tiết).

### 4.3.2 Luồng xử lý

**Luồng chính (phát hành từ danh sách):**
1. Ở tab Chưa phát hành hoặc Mới tạo lập, đang online: tích từng hoá đơn hoặc "Chọn tất cả" → bấm "Phát hành (n)".
2. Hệ thống kiểm tra cấu hình kết nối hoá đơn điện tử (4.3.3).
3. Hệ thống hỏi xác nhận phát hành.
4. Phát hành thành công → hiện kết quả, sau 1 giây tải lại danh sách và bỏ chọn.

**Nhánh thay thế:**
- 3a. Có hoá đơn mang ngày tạo lập cũ hơn hôm nay → hỏi riêng có muốn chuyển các hoá đơn này về ngày hiện tại trước khi phát hành không.
- 3b. Phát hành từ màn Chi tiết (chỉ 1 hoá đơn) → sau xác nhận, trên điện thoại tự quay về danh sách dù thành công hay thất bại; trên tablet, thành công thì làm mới danh sách bên trái sau 1 giây. Màn Chi tiết không hỏi riêng về ngày tạo lập cũ.

**Ngoại lệ:**
- 4a. Thiếu thông tin kết nối hoá đơn điện tử → chặn, đề nghị đi cấu hình ngay.
- 4b. Phát hành hàng loạt thất bại → chỉ phân biệt thành công/lỗi chung, không hiển thị chi tiết từng hoá đơn lỗi (người dùng xem lại ở tab Không hợp lệ).
- 4c. Không có quyền phát hành → chặn.

### 4.3.3 Cổng kiểm tra cấu hình hoá đơn điện tử

| Nhà cung cấp | Trường bắt buộc | Khi thiếu |
|---|---|---|
| EasyInvoice / Ngô Gia Phát (để trống hiểu là EasyInvoice) | Đường dẫn, Tài khoản, Mật khẩu | Chặn, đề nghị "Cấu hình ngay" hoặc "Quay lại". |
| Viettel | Tài khoản, Mật khẩu | Chặn, cùng cách xử lý. |

Chuỗi chỉ toàn khoảng trắng được coi là trống. Cổng này khác cổng kiểm tra lúc thanh toán ở màn Bán hàng (FR-09): không xét mẫu số, ký hiệu, mã cơ quan thuế, và chặn cả khi chưa cấu hình gì.

### 4.3.4 Quy tắc nghiệp vụ (BR)

- **BR-hoadon-006:** Hoá đơn được phép tích chọn để phát hành khi chưa được cơ quan thuế xác nhận và chưa có số hoá đơn, đồng thời không ở trạng thái đã phát hành / đã báo thuế / bị điều chỉnh / bị huỷ.
- **BR-hoadon-007:** "Chọn tất cả" chỉ tích các hoá đơn đủ điều kiện đã tải; khi dùng cờ này, hệ thống phát hành theo đúng bộ lọc đang áp dụng (không giới hạn ở các hoá đơn đã hiển thị trên màn — xem lưu ý xác nhận bên dưới).

### 4.3.5 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất |
|---|---|---|---|
| 1 | Phát hành 1 hoá đơn | "Bạn có chắc chắn muốn phát hành hoá đơn đã chọn không?" | "Xác nhận **phát hành hoá đơn đã chọn**?" (giữ ý, bỏ "Bạn") |
| 2 | Phát hành nhiều hoá đơn | "Bạn có chắc chắn muốn phát hành @amount hoá đơn đã chọn không?" | "Xác nhận **phát hành @amount hoá đơn đã chọn**?" |
| 3 | Có hoá đơn ngày tạo lập cũ hơn hôm nay | "Tồn tại hoá đơn có ngày tạo lập nhỏ hơn ngày hiện tại. Bạn có muốn chuyển những hoá đơn này về ngày hiện tại không?" | "Có hoá đơn **ngày tạo lập cũ hơn hôm nay**. Vui lòng xác nhận **chuyển về ngày hiện tại**?" |
| 4 | Thiếu thông tin kết nối hoá đơn điện tử | "Bạn chưa cấu hình hoá đơn điện tử. Vui lòng cấu hình hệ thống để tiếp tục phát hành hoá đơn nhé." | "Không thể phát hành do **chưa cấu hình hoá đơn điện tử**." — Popup 2 nút: "Cấu hình ngay" (mở FR-07) / "Quay lại" (giữ popup có nút hành động, không chuyển toast) |
| 5 | Phát hành từ danh sách thành công | "HĐ xử lý thành công" | "**Phát hành hoá đơn thành công**." |
| 6 | Phát hành từ danh sách thất bại | "Có lỗi xảy ra, vui lòng thử lại sau!" | "Phát hành hoá đơn không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 7 | Không có quyền phát hành | "Bạn không có quyền truy cập chức năng này" | "**Không có quyền phát hành hoá đơn**." |

---

## 4.4. FR-04 — Sửa & Xoá hoá đơn

### 4.4.1 Bảng UI

Chỉ mở được từ hoá đơn Chưa phát hành.

| Trường | Sửa được | Ghi chú |
|---|---|---|
| Khách hàng | Có | Chọn từ danh mục. |
| Ngày tạo lập | Có | Không chọn được ngày trong tương lai. |
| Hình thức thanh toán | Có | Mở màn Thanh toán để chọn nguồn tiền. |
| Tổng tiền trước thuế | Không | Chỉ đọc. |
| Tổng tiền thuế | Có | Nhập số; hệ thống tự tính lại tổng tiền thanh toán. |
| Tổng tiền thanh toán | Không | Chỉ đọc. |

### 4.4.2 Luồng xử lý

**Luồng chính:** Người dùng mở Sửa hoá đơn → đổi khách hàng / ngày tạo lập / hình thức thanh toán / tổng tiền thuế → bấm "Cập nhật" → hệ thống lưu → ở lại màn sửa; đóng màn thì chi tiết hoá đơn được tải lại.

**Nhánh thay thế:**
- 1a. Sau khi sửa, tổng tiền thanh toán bằng 0 → hệ thống hỏi xác nhận trước khi lưu.
- 1b. Thoát màn khi còn thay đổi chưa lưu → hỏi "Bỏ thay đổi?".

**Ngoại lệ:** chưa ghi nhận lỗi validate trường trên màn Sửa ngoài chặn lưu khi tổng tiền bằng 0.

**Xoá hoá đơn:** đã có quy tắc xác nhận trong hệ thống nhưng **chưa có nút thao tác trên màn Chi tiết** — người dùng hiện không xoá được hoá đơn từ App. [cần xác nhận] đây có phải chủ đích hay là thiếu sót cần bổ sung nút.

### 4.4.3 Quy tắc nghiệp vụ (BR)

- **BR-hoadon-008:** Nút "Cập nhật" chỉ bật khi có thay đổi so với lần lưu gần nhất.

### 4.4.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất |
|---|---|---|---|
| 1 | Lưu hoá đơn có tổng tiền thanh toán = 0 | "Hoá đơn chưa có giá trị [Tổng tiền thanh toán]. Bạn có muốn tiếp tục lưu hoá đơn không?" | "Hoá đơn **chưa có giá trị thanh toán**. Xác nhận **tiếp tục lưu**?" |
| 2 | Kết quả lưu (thành công/thất bại) | nội dung máy chủ trả về | "**Lưu hoá đơn thành công**." / nếu lỗi: "Lưu hoá đơn không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." *(→ không dùng câu chung chung che hết nguyên nhân cho mọi lỗi lưu — nếu máy chủ trả lý do cụ thể [ví dụ hoá đơn đã bị khoá do đang xử lý ở nơi khác], hiển thị đúng lý do đó thay vì câu mặc định.)* |
| 3 | Xoá hoá đơn (chưa có nút gọi) | "Bạn có chắc chắn muốn xoá hoá đơn này không?" | Giữ nguyên nội dung — chờ bổ sung nút thao tác trước khi áp dụng. |

---

## 4.5. FR-05 — Gửi hoá đơn qua Email

### 4.5.1 Bảng UI

| Trường | Loại | Ràng buộc |
|---|---|---|
| Email người nhận | Nhập nhiều giá trị dạng thẻ | Gõ khoảng trắng, dấu phẩy, dấu chấm phẩy hoặc Enter để tạo thẻ; bấm × để xoá; không tự điền email của khách hàng trên hoá đơn. |

### 4.5.2 Luồng xử lý

**Luồng chính:** Người dùng mở "Gửi email" → nhập một hoặc nhiều email → bấm "Gửi" → hệ thống gửi → đóng sheet, báo gửi thành công.

**Ngoại lệ:**
- 1a. Chưa nhập email nào khi bấm Gửi → báo lỗi dưới ô nhập.
- 1b. Email sai định dạng → giữ lại trong ô để sửa, chặn gửi.
- 1c. Gửi thất bại → giữ nguyên sheet để thử lại, hiển thị lý do.

### 4.5.3 Quy tắc nghiệp vụ (BR)

- **BR-hoadon-009:** Email trùng không được thêm lần hai.

### 4.5.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất |
|---|---|---|---|
| 1 | Email sai định dạng | "Email không hợp lệ" | Inline FE — báo lỗi dưới ô nhập email, bỏ toast. |
| 2 | Bấm Gửi khi chưa có email | "Địa chỉ email không được bỏ trống" | Inline FE — báo lỗi dưới ô nhập email, bỏ toast. |
| 3 | Hướng dẫn dưới ô nhập | "Nhấn [Space] hoặc [,] để thêm email" | Giữ nguyên (đây là hướng dẫn thao tác, không phải lỗi). |
| 4 | Gửi thành công | "Đã gửi email thành công" | "**Gửi email thành công**." (giữ ý) |
| 5 | Gửi thất bại | nội dung máy chủ trả về | "Gửi email không thành công. Vui lòng **thử lại**." |

---

## 4.6. FR-06 — Đồng bộ hoá đơn từ EasyInvoice

### 4.6.1 Bảng UI

Chỉ hiện khi đang xem nguồn EasyInvoice và đang online.

| Điều kiện lọc | Mặc định |
|---|---|
| Khoảng thời gian | 30 ngày gần nhất |
| Mẫu số hoá đơn | Mẫu số đầu tiên của công ty, có ô tìm kiếm |
| Trạng thái hoá đơn | Tất cả (Đã phát hành, Bị thay thế, Bị điều chỉnh, Bị huỷ) |
| Kết quả cơ quan thuế | Tất cả (Hợp lệ, Không hợp lệ, Đang kiểm tra) |

### 4.6.2 Luồng xử lý

**Luồng chính:** Người dùng mở màn Đồng bộ → chỉnh điều kiện lọc (hoặc giữ mặc định) → bấm "Tìm kiếm" → xem danh sách kết quả → chọn hoá đơn chưa có trên EasyPos (từng hoá đơn, chọn nhiều, hoặc "Chọn tất cả") → bấm "Đồng bộ (n)" → hệ thống lưu dữ liệu, báo kết quả, tải lại danh sách.

**Nhánh thay thế:**
- 1a. Hoá đơn đã có trên EasyPos → hiện nhãn "Đã đồng bộ" (khoá), không chọn được.
- 1b. Đổi mẫu số ở màn Chọn mẫu số → cập nhật ngay điều kiện lọc.

Không hỏi xác nhận trước khi đồng bộ.

### 4.6.3 Quy tắc nghiệp vụ (BR)

- **BR-hoadon-010:** "Đặt lại" trên thanh công cụ chỉ bật khi khoảng ngày, trạng thái hoặc kết quả khác mặc định (không tính mẫu số).

### 4.6.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất |
|---|---|---|---|
| 1 | Kết quả đồng bộ | nội dung máy chủ trả về | "**Đồng bộ hoá đơn thành công**." / nếu lỗi: "Đồng bộ hoá đơn không thành công. Vui lòng **thử lại**." |

---

## 4.7. FR-07 — Cấu hình hoá đơn điện tử

### 4.7.1 Bảng UI

| Trường | Điều kiện hiện | Loại |
|---|---|---|
| Ký hiệu | Chỉ nhà cung cấp Viettel | Chọn từ danh mục ký hiệu |
| Mẫu số (và Ký hiệu với EasyInvoice/Ngô Gia Phát) | Luôn hiện | Chọn từ danh mục, có ô tìm kiếm |
| Loại hình hoá đơn | Luôn hiện | Phụ thuộc mẫu số đã chọn (bán hàng / GTGT một thuế / GTGT nhiều thuế) |
| Loại hình phát hành hoá đơn | Luôn hiện | 5 lựa chọn: tự động, thủ công, mới tạo lập (ký số), mới tạo lập (dùng token), tự động theo giờ trong ngày |
| Thời gian phát hành tự động | Chỉ khi chọn loại hình "tự động theo giờ" | Chọn nhiều mốc giờ trong ngày |
| Giá trị phần trăm thuế GTGT | Có loại hình hoá đơn và không phải "Bán hàng" hay "GTGT nhiều thuế" | 0%, 5%, 8%, 10%, Không chịu thuế, Không kê khai nộp thuế |
| Lý do thay thế / Lý do điều chỉnh | Chỉ nhà cung cấp EasyInvoice | Chọn một lý do mặc định, không bắt buộc |

Đầu màn hiển thị mã cơ quan thuế đã cấp (chỉ đọc). Màn gồm 2 tab không vuốt được: Thông tin đăng nhập (FR-08) và Cấu hình hoá đơn.

### 4.7.2 Luồng xử lý

**Luồng chính:** Người dùng mở màn Cấu hình hoá đơn điện tử → bấm "Sửa" (chỉ hiện khi đã kết nối tài khoản) → chỉnh các trường cấu hình → bấm "Cập nhật" → hệ thống kiểm tra lần lượt từng điều kiện → lưu thành công → về chế độ Xem, cập nhật cảnh báo liên quan ở Trang chủ nếu mẫu số đổi.

**Nhánh thay thế:**
- 1a. Bấm "Huỷ" khi đã có thay đổi → hỏi "Bỏ thay đổi?"; đồng ý thì khôi phục giá trị gốc.
- 1b. Đổi tab khi còn thay đổi chưa lưu → hỏi "Bỏ thay đổi?"; đồng ý thì huỷ chế độ sửa rồi chuyển tab.
- 1c. Thoát màn khi còn thay đổi → hỏi "Bỏ thay đổi?"; nếu cấu hình đã lưu còn thiếu trường bắt buộc, hỏi thêm xác nhận thoát.
- 1d. Doanh nghiệp bật thuế tiêu thụ đặc biệt và không thuộc ngành được miễn (vàng bạc, vé, taxi, xăng dầu) → chỉ được chọn "GTGT một thuế".

**Ngoại lệ:** xem bảng toast 4.7.4 — mỗi điều kiện có thông báo riêng, không gộp chung.

### 4.7.3 Quy tắc nghiệp vụ (BR)

- **BR-hoadon-011:** Khi phương thức phát hành đã có giá trị và hệ thống không cho sửa, màn chỉ cho xem, không cho chọn lại.
- **BR-hoadon-012:** Đổi loại hình phát hành sang khác "theo giờ" thì xoá thời gian đã chọn trước đó.
- **BR-hoadon-013:** Ngành vàng bạc không được chọn "Hoá đơn GTGT nhiều thuế".
- **BR-hoadon-014:** Ẩn ô thuế suất không xoá giá trị thuế suất đã chọn trước đó; giá trị này vẫn được lưu.
- **BR-hoadon-015:** Thứ tự kiểm tra khi lưu: mẫu số trống → ký hiệu trống (Viettel) → loại hình hoá đơn không khớp mẫu số → chưa chọn giờ (khi phát hành theo giờ) → vi phạm điều kiện thuế tiêu thụ đặc biệt → thiếu thuế suất GTGT (khi cần) — dừng ở điều kiện đầu tiên sai.

### 4.7.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Đề xuất |
|---|---|---|
| 1 | Không có quyền xem/sửa/cập nhật | "**Không có quyền truy cập chức năng này**." |
| 2 | Lưu khi chưa chọn mẫu số | Inline FE — báo lỗi dưới ô Mẫu số, bỏ toast. |
| 3 | Viettel, chưa chọn ký hiệu | Inline FE — báo lỗi dưới ô Ký hiệu, bỏ toast. |
| 4 | Loại hình không thuộc danh sách của mẫu số | Inline FE — báo lỗi dưới ô Loại hình hoá đơn, bỏ toast. |
| 5 | Phát hành theo giờ, chưa chọn giờ | Inline FE — báo lỗi dưới ô Thời gian, bỏ toast. |
| 6 | Thiếu thuế suất khi loại hình cần | Inline FE — báo lỗi dưới ô Thuế suất GTGT, bỏ toast. |
| 7 | Có thuế TTĐB, chọn/lưu GTGT nhiều thuế | "**Thuế tiêu thụ đặc biệt không áp dụng với loại hình hoá đơn nhiều thuế**." (giữ nguyên — đây là ràng buộc nghiệp vụ giữa 2 lựa chọn, không phải lỗi 1 ô đơn lẻ.) |
| 8 | Có thuế TTĐB, chọn/lưu hoá đơn bán hàng | "**Thuế tiêu thụ đặc biệt không áp dụng với loại hình hoá đơn bán hàng**." (giữ nguyên, cùng lý do như STT 7.) |
| 9 | Vàng bạc chọn GTGT nhiều thuế | "**Không thể chọn cấu hình hoá đơn GTGT nhiều thuế với loại hình kinh doanh vàng bạc**." (giữ nguyên) |
| 10 | Xăng dầu chọn mẫu bán hàng | "**Loại hình kinh doanh xăng dầu không thể chọn hoá đơn bán hàng**." (giữ nguyên) |
| 11 | Vàng bạc (tiền công theo sản phẩm) chọn mẫu nhiều thuế | "**Tiền công theo từng sản phẩm không áp dụng loại hình hoá đơn GTGT nhiều thuế**." (giữ nguyên) |
| 12 | Bấm phương thức phát hành đã chốt, không sửa được | "**Loại hình phát hành hoá đơn không được phép sửa**. Vui lòng **liên hệ hỗ trợ**." (giữ nguyên) |
| 13 | Lưu thành công | "**Lưu cấu hình hoá đơn thành công**." |
| 14 | Lưu thất bại | "Lưu cấu hình không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 15 | Huỷ/đổi tab/thoát khi có thay đổi | "Bạn có thay đổi chưa lưu. Xác nhận **huỷ bỏ các thay đổi này**?" (giữ ý, bỏ câu hỏi dạng khẳng định kép) |
| 16 | Thoát khi cấu hình còn thiếu trường | "Cấu hình hoá đơn điện tử còn thiếu **@fields** nên chưa thể thanh toán. Xác nhận **thoát**?" |
| 17 | Tạo đơn/vào bán hàng khi thiếu cấu hình | Popup 2 nút: "Không thể tạo đơn hàng vì thiếu **@fields**." — nút "Quay lại" / "Cấu hình ngay" (giữ popup có nút hành động) |
| 18 | Thanh toán với mẫu máy tính tiền chưa có mã cơ quan thuế | Popup 2 nút: "Không thể tạo đơn hàng vì chưa có **mã Cơ quan Thuế**." — nút "Quay lại" / "Cấu hình ngay" |

---

## 4.8. FR-08 — Kết nối nhà cung cấp hoá đơn điện tử, gói hoá đơn & cảnh báo

### 4.8.1 Bảng UI

| Trường | Ràng buộc |
|---|---|
| Hệ thống hoá đơn điện tử | Bắt buộc chọn: EasyInvoice (mặc định), Ngô Gia Phát, Viettel |
| Tài khoản | Bắt buộc |
| Mật khẩu | Bắt buộc, 6–50 ký tự, ẩn ký tự |
| Đường dẫn kết nối | Không bắt buộc; nếu nhập phải đúng định dạng URL. Với Viettel, đường dẫn cố định, không sửa được |

Chú thích dưới form: "Vui lòng nhập chính xác thông tin đăng nhập hệ thống hoá đơn điện tử. Hệ thống này kết nối đẩy dữ liệu lên Tổng Cục Thuế."

### 4.8.2 Luồng xử lý

**Luồng chính:** Người dùng mở tab Thông tin đăng nhập → nhập hệ thống, tài khoản, mật khẩu, (đường dẫn nếu cần) → bấm "Đăng nhập" → hệ thống kết nối thành công → báo kết quả → mở popup "Kết nối thành công", đề nghị sang tab Cấu hình hoá đơn để hoàn tất.

**Nhánh thay thế:**
- 1a. Đã kết nối trước đó → màn ở chế độ Xem; bấm "Sửa" để đổi thông tin; "Huỷ" khôi phục giá trị cũ (hỏi xác nhận nếu đã đổi).
- 1b. Đổi hệ thống hoá đơn điện tử → đường dẫn được đặt lại theo hệ thống mới chọn.

**Ngoại lệ:** xem bảng toast 4.8.6.

### 4.8.3 Gói hoá đơn & cảnh báo số lượng

Thông tin gói hoá đơn hiển thị tại màn "Thông tin gói dịch vụ": mẫu số đang dùng, số lượng đã mua, đã sử dụng, còn lại (= đã mua − đã sử dụng). Ẩn hoàn toàn mục này nếu công ty chưa mua gói nào.

Cảnh báo ở Trang chủ (chỉ xét mẫu số công ty đang dùng):

| Số lượng còn lại | Mức cảnh báo |
|---|---|
| Bằng 0 | Đã hết (nền đỏ) |
| Còn lại / đã mua ≤ 10% | Sắp hết (nền cam) |
| Còn lại nhiều hơn | Không cảnh báo |

### 4.8.4 Cấu hình thông báo hoá đơn

Nhóm "Thông báo hoá đơn điện tử" gồm 2 mục: "Hoá đơn chưa phát hành và mới tạo lập", "Hoá đơn không hợp lệ". Mỗi mục có: công tắc bật/tắt, người nhận thông báo (chỉ chọn trong số nhân viên đang hoạt động), email nhận thông báo (không bắt buộc, tối đa 255 ký tự, không dấu, không trùng), thời gian gửi (một mốc giờ trong ngày). Mục đang bật bắt buộc có người nhận; mục gửi định kỳ bắt buộc có thời gian.

### 4.8.5 Quy tắc nghiệp vụ (BR)

- **BR-hoadon-016:** Sau mỗi lần kết nối hoặc cập nhật tài khoản thành công, cấu hình hoá đơn đã lưu tạm bị xoá và phải tải/kiểm tra lại.
- **BR-hoadon-017:** Ngưỡng cảnh báo "sắp hết" là 10% số lượng hoá đơn đã mua.

### 4.8.6 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Đề xuất |
|---|---|---|
| 1 | Không có quyền kết nối/sửa thông báo | "**Không có quyền truy cập chức năng này**." |
| 2 | Trống tài khoản | Inline FE — báo lỗi dưới ô Tài khoản, bỏ toast. |
| 3 | Mật khẩu sai độ dài | Inline FE — báo lỗi dưới ô Mật khẩu, bỏ toast. |
| 4 | Đường dẫn sai định dạng | Inline FE — báo lỗi dưới ô Đường dẫn, bỏ toast. |
| 5 | Kết nối thành công | "**Kết nối thành công**." |
| 6 | Kết nối thất bại | "Kết nối không thành công. Vui lòng **kiểm tra lại tài khoản, mật khẩu**." |
| 7 | Popup sau kết nối thành công | "Kết nối tài khoản hoá đơn điện tử thành công. Vui lòng **cập nhật và kiểm tra lại cấu hình hoá đơn**." (giữ, kèm nút "Cấu hình ngay") |
| 8 | Thẻ Trang chủ: hết hoá đơn | "Số lượng hoá đơn đã hết. Vui lòng **liên hệ 1900 3369** để gia hạn." (giữ ý) |
| 9 | Thẻ Trang chủ: sắp hết hoá đơn | "Số lượng hoá đơn sắp hết. Vui lòng **liên hệ 1900 3369** để gia hạn." (giữ ý) |
| 10 | Lưu thông báo: mục bật chưa có người nhận | Inline FE — báo lỗi ngay dưới mục thông báo tương ứng, bỏ toast. |
| 11 | Lưu thông báo: chưa chọn thời gian gửi | Inline FE — báo lỗi ngay dưới mục thông báo tương ứng, bỏ toast. |
| 12 | Lưu thông báo thành công | "**Cập nhật cấu hình thông báo thành công**." |
| 13 | Lưu thông báo thất bại | "Cập nhật cấu hình thông báo không thành công. Vui lòng **thử lại**." |
| 14 | Email quá dài | Inline FE — báo lỗi dưới ô Email, bỏ toast. |
| 15 | Email có dấu | Inline FE — báo lỗi dưới ô Email, bỏ toast. |
| 16 | Email sai định dạng | Inline FE — báo lỗi dưới ô Email, bỏ toast. |
| 17 | Email trùng | Inline FE — báo lỗi dưới ô Email, bỏ toast. |
| 18 | Xoá email | "Xác nhận **xoá email này**?" (giữ popup xác nhận) |
| 19 | Đóng sheet email khi còn chữ chưa thêm | "Email đang nhập **chưa được lưu**. Vui lòng **thêm hoặc xoá** trước khi đóng." (giữ ý) |

---

## 4.9. FR-09 — Thông tin hoá đơn khi bán hàng & thanh toán

### 4.9.1 Bảng UI

| Trường | Vị trí | Điều kiện hiện |
|---|---|---|
| Tên người mua | Khối khách hàng, màn Bán hàng | Khi công ty bật hiển thị tên người mua; tối đa 400 ký tự |
| Phương thức thanh toán hoá đơn | Màn Thanh toán | Luồng bán hàng, trả hàng, thay thế đơn (trừ ngành xăng dầu) |
| Checkbox "Đẩy ghi chú lên hoá đơn" | Cuối màn Bán hàng | Đơn có nhập ghi chú |
| Công tắc "Đẩy phụ thu lên hoá đơn" | Từng dòng phụ thu | Phụ thu đang được chọn |
| Lý do thay thế/điều chỉnh | Cuối màn Bán hàng | Xem FR-11 |

Người mua gửi kèm đơn lấy theo khách hàng đang chọn (mã, tên, địa chỉ, mã số thuế, số điện thoại); tên người mua nhập tay trên đơn được ưu tiên, để trống thì lấy theo khách hàng.

### 4.9.2 Luồng xử lý

**Luồng chính:** Người dùng mở màn Bán hàng hoặc bấm Thanh toán → hệ thống kiểm tra cấu hình hoá đơn điện tử (bảng dưới) → đủ điều kiện → chọn phương thức thanh toán hoá đơn (nếu cần) → hoàn tất thanh toán, thông tin được gửi kèm đơn.

**Kiểm tra cấu hình theo thứ tự:**

| # | Tình huống | Khi thanh toán | Khi chỉ lưu đơn tạm |
|---|---|---|---|
| 1 | Chưa nhập trường kết nối nào | Cho đi tiếp, gán mã cơ quan thuế mặc định | Như khi thanh toán |
| 2 | Thiếu trường kết nối bắt buộc | Chặn, liệt kê trường thiếu | Không chặn, gán mã mặc định |
| 3 | Đủ kết nối nhưng thiếu Mẫu số/Loại hình hoá đơn/Loại hình phát hành | Chặn, liệt kê trường thiếu | Không chặn, gán mã mặc định |
| 4 | Đã có mã cơ quan thuế | Cho đi tiếp | Cho đi tiếp |
| 5 | Chưa có mã, mẫu máy tính tiền | EasyInvoice/Ngô Gia Phát: chặn. Viettel: không chặn | Không chặn, gán mã mặc định |
| 6 | Chưa có mã, mẫu không phải máy tính tiền | Cho đi tiếp | Như khi thanh toán |

**Nhánh thay thế:**
- 1a. Nguồn thanh toán thuộc nhóm "Khác" hoặc không thu thêm tiền nhưng dùng điểm/thẻ kèm ghi nợ → ô phương thức thanh toán hoá đơn hiện ra, bắt buộc nhập.
- 1b. Nguồn tiền chuẩn (tiền mặt, chuyển khoản, VietQR, cổng thanh toán, điểm, thẻ khách hàng) → tự gán giá trị tương ứng, ẩn ô nhập.

**Ngoại lệ:** xem bảng toast 4.9.4.

### 4.9.3 Quy tắc nghiệp vụ (BR)

- **BR-hoadon-018:** Lưu đơn tạm không bao giờ bị cổng kiểm tra cấu hình chặn.
- **BR-hoadon-019:** Chưa nhập trường kết nối nào thì bán hàng tự do, không xét thêm Mẫu số/Ký hiệu/mã cơ quan thuế còn thiếu.

### 4.9.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Đề xuất |
|---|---|---|
| 1 | Thiếu trường kết nối/cấu hình khi mở Bán hàng hoặc Thanh toán | Popup 2 nút: "Không thể tạo đơn hàng vì thiếu **@fields**." — "Quay lại" / "Cấu hình ngay" (giữ) |
| 2 | Mẫu máy tính tiền chưa có mã cơ quan thuế | Popup 2 nút: "Không thể tạo đơn hàng vì chưa có **mã Cơ quan Thuế**." — "Quay lại" / "Cấu hình ngay" (giữ) |
| 3 | Ô phương thức thanh toán hoá đơn bắt buộc bị bỏ trống | Inline FE — báo lỗi dưới ô Phương thức thanh toán hoá đơn, bỏ toast. |
| 4 | Taxi kiểu cũ thanh toán khi chưa chọn nguồn thanh toán | Inline FE — báo lỗi dưới ô chọn nguồn thanh toán, bỏ toast. |

---

## 4.10. FR-10 — Tính thuế trên hoá đơn

### 4.10.1 Quy tắc tính (cấu hình công ty quyết định)

| Loại hình hoá đơn công ty | Cách tính thuế |
|---|---|
| Hoá đơn bán hàng | Toàn đơn và từng dòng hàng không chịu thuế; không kiểm tra lệch thuế; ẩn dòng Tổng tiền thuế. |
| GTGT một thuế suất | Một thuế suất áp cho cả đơn, chọn ở dòng thuế cuối màn Bán hàng. |
| GTGT nhiều thuế suất | Thuế suất khai báo theo từng sản phẩm. |

Công ty có thể bật thêm: giảm trừ thuế (chung cho cả đơn, hoặc riêng theo từng sản phẩm — chỉ áp dụng cho hoá đơn bán hàng) và thuế tiêu thụ đặc biệt.

### 4.10.2 Thuế suất sản phẩm & dòng hàng

Mỗi sản phẩm khai báo mức thuế: 0%, 5%, 8%, 10%, Không chịu thuế, hoặc Không kê khai nộp thuế (ngành dịch vụ dùng mức giảm trừ riêng 1–5% thay cho thuế suất). Dòng hàng trên đơn lấy thuế suất theo cấu hình công ty: ẩn với hoá đơn bán hàng; theo thuế suất đơn với GTGT một thuế; theo sản phẩm với GTGT nhiều thuế (sản phẩm chưa khai thuế suất coi là 0%).

**Công thức tổng quát (GTGT một thuế):** Thuế đơn = tổng thuế các dòng hàng − thuế của chiết khấu đơn − thuế của khuyến mại + thuế sản phẩm trong khuyến mại + thuế tiền tiêu thụ đặc biệt.

**Công thức tổng quát (GTGT nhiều thuế):** Thuế đơn = tổng thuế các dòng hàng + thuế sản phẩm khuyến mại − thuế của giảm giá, voucher, chiết khấu đơn.

Giá trước thuế đơn = tiền hàng + phụ thu − voucher − chiết khấu đơn (+ thuế tiêu thụ đặc biệt nếu có). Tổng thanh toán = giá trước thuế + thuế − tiền giảm trừ thuế; phí vận chuyển cộng sau cùng, không tính thuế hay áp giảm giá lên phí vận chuyển.

### 4.10.3 Sửa tay tổng tiền thuế & kiểm tra khớp thuế

Dòng "Tổng tiền thuế" hiện khi công ty dùng GTGT một hoặc nhiều thuế và giỏ hàng còn sản phẩm (đơn trả hàng chỉ xem, không sửa được). So giá trị người dùng nhập với số hệ thống tự tính:

| Chênh lệch | Xử lý |
|---|---|
| Bằng 0 | Áp ngay, không hỏi. |
| Lớn hơn 0 và không quá 1 đơn vị tiền tệ | Hỏi xác nhận; đồng ý thì hệ thống tự điều chỉnh phần chênh vào dòng hàng cuối giỏ. |
| Lớn hơn 1 đơn vị tiền tệ | Hỏi xác nhận; đồng ý thì áp giá trị người dùng nhập, không tự sửa dòng hàng — người dùng cần tự chỉnh lại dòng hàng cho khớp trước khi thanh toán. |

Trước khi mở màn Thanh toán và trước khi gửi đơn, hệ thống luôn so lại tổng thuế dòng hàng với thuế đơn; còn lệch (ở bất kỳ mức nào) thì **chặn thanh toán**.

### 4.10.4 Quy tắc nghiệp vụ (BR)

- **BR-hoadon-020:** Loại hình hoá đơn bỏ trống được coi là hoá đơn bán hàng.
- **BR-hoadon-021:** Chênh lệch thuế được làm tròn theo số chữ số thập phân tiền tệ của công ty trước khi so sánh.
- **BR-hoadon-022:** Sửa tay tổng tiền thuế dù chênh lệch không quá 1 đơn vị (được hệ thống tự điều chỉnh) vẫn phải qua bước kiểm tra khớp thuế khi thanh toán.

### 4.10.5 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Đề xuất |
|---|---|---|
| 1 | Sửa tổng tiền thuế, chênh lệch ≤ 1 đơn vị | "Chênh lệch tiền thuế là **@difference đồng**. Hệ thống sẽ **tự điều chỉnh vào thuế của sản phẩm cuối cùng**." (giữ, popup xác nhận) |
| 2 | Sửa tổng tiền thuế, chênh lệch > 1 đơn vị | "Chênh lệch tiền thuế là **@difference đồng**. Vui lòng **chỉnh lại thuế của sản phẩm** để khớp với thuế đơn." (giữ, popup xác nhận) |
| 3 | Thanh toán/gửi đơn khi thuế dòng hàng còn lệch thuế đơn | "Chênh lệch tiền thuế là **@difference đồng**. Vui lòng **chỉnh lại thuế của sản phẩm** để khớp với thuế đơn." (giữ, chặn thanh toán — khác STT 2 ở chỗ đây là lỗi chặn không có lựa chọn tiếp tục) |

---

## 4.11. FR-11 — Lý do thay thế / điều chỉnh hoá đơn

Chỉ áp dụng khi nhà cung cấp hoá đơn điện tử là EasyInvoice (để trống hoặc giá trị khác cũng tính là EasyInvoice); ẩn hoàn toàn với Ngô Gia Phát, Viettel.

### 4.11.1 Bảng UI

| Trường | Bắt buộc | Ghi chú |
|---|---|---|
| Lý do thay thế | Không | Dùng cho đơn thay thế; đặt mặc định ở màn Cấu hình hoá đơn (FR-07). |
| Lý do điều chỉnh | Không | Dùng cho đơn trả hàng; đặt mặc định ở màn Cấu hình hoá đơn. |

Danh sách lý do được lọc theo mẫu số đang dùng (mẫu máy tính tiền chỉ lấy đúng loại thay thế hoặc đúng loại điều chỉnh; mẫu khác lấy cả loại dùng chung). Chỉ lý do đang bật mới chọn được.

### 4.11.2 Luồng xử lý

**Luồng chính:** Người dùng vào màn Bán hàng ở chế độ trả hàng hoặc thay thế đơn → ô lý do tự điền theo lý do mặc định đã cấu hình (hoặc tự chọn nếu danh sách chỉ còn 1 lý do) → người dùng có thể chạm ô để đổi lý do khác → xác nhận hoàn tất đơn.

**Nhánh thay thế:** đổi mẫu số/ký hiệu ở màn cấu hình làm lý do mặc định đang chọn không còn hợp lệ → hệ thống tự bỏ chọn.

### 4.11.3 Quy tắc nghiệp vụ (BR)

- **BR-hoadon-023:** Lý do không bắt buộc — hệ thống không chặn thanh toán khi chưa chọn.
- **BR-hoadon-024:** Mọi đơn thay thế (kể cả thay thế về giá trị 0) đều gửi kèm lý do, kể cả khi người dùng bỏ chọn (gửi giá trị rỗng để xoá lý do cũ).

### 4.11.4 Đề xuất Toast/Popup

Không có toast lỗi riêng — chỉ có nhãn hiển thị ("Lý do thay thế", "Lý do điều chỉnh", "Chọn lý do thay thế/điều chỉnh"), không cần sửa.

---

## 4.12. FR-12 — Thao tác hoá đơn gắn với Đơn hàng

Màn Đơn hàng không có nút phát hành hoá đơn trực tiếp; các thao tác ở đây là: cảnh báo hoá đơn lỗi, xem hoá đơn (bản in và bản nháp), tra cứu trạng thái hoá đơn để quyết định được phép Trả hàng/Thay thế/Huỷ hay không, và gửi Thông báo sai sót.

### 4.12.1 Bảng UI — Sheet "Thông báo sai sót"

| Trường | Bắt buộc | Ghi chú |
|---|---|---|
| Tỉnh/thành theo đăng ký kinh doanh | Có | Chọn từ danh mục. |
| Ngày tạo lập | Có | Mặc định hôm nay; chọn trong khoảng 5 năm trước đến hôm nay. |
| Lý do | Có | Nhập tay. |

### 4.12.2 Luồng xử lý — Trả hàng theo trạng thái hoá đơn

Bấm "Trả hàng" trên chi tiết đơn, hệ thống xét lần lượt theo thứ tự, dừng ở điều kiện đầu tiên khớp:

1. Đơn đã trả hết → báo lỗi, không cho trả tiếp.
2. Đơn còn dư nợ → báo lỗi, yêu cầu thanh toán trước.
3. Mã cơ quan thuế là mã mặc định (chưa phát mã thật) → cho trả hàng ngay theo luồng tạo đơn trả mới, không hỏi thêm.
4. Không tra cứu được trạng thái hoá đơn → không cho thao tác tiếp.
5. Hoá đơn đã phát hành nhưng cơ quan thuế trả về không hợp lệ/đang chờ/chưa xử lý → hỏi xác nhận rồi mới cho trả theo luồng tạo đơn mới.
6. Hoá đơn chưa phát hành → hỏi xác nhận (đơn sẽ bị huỷ nếu tiếp tục).
7. Hoá đơn mới tạo lập (chưa chính thức) → hỏi xác nhận (đơn sẽ bị huỷ nếu tiếp tục).
8. Còn lại (hoá đơn đã phát hành và hợp lệ) → cho trả hàng bình thường.

**Thay thế:** chặn nếu đơn giao qua đơn vị vận chuyển hoặc còn dư nợ; đạt điều kiện thì mở màn Bán hàng ở chế độ Thay thế.

**Huỷ đơn:** đơn hoàn tất hoặc đã thay thế có hàng quản lý lô → chọn lô nhập lại kho trước → màn hoàn tiền → nếu hoá đơn đã hợp lệ và đã phát hành thành công thì mở sheet Thông báo sai sót thay vì huỷ trực tiếp; ngược lại hỏi xác nhận huỷ bình thường. Đơn chưa hoàn tất: hỏi xác nhận huỷ, có thể yêu cầu mã PIN quản lý.

**[cần xác nhận với Dev]** Theo khảo sát mã nguồn, luồng mở sheet Thông báo sai sót và câu cảnh báo kèm khi huỷ hoá đơn đã phát hành hiện **không tới được từ menu** do điều kiện ẩn mục Huỷ đơn hàng trùng với điều kiện bật 2 luồng này — cần Dev xác nhận có phải lỗi hay chủ đích trước khi đưa vào kiểm thử.

### 4.12.3 Quy tắc nghiệp vụ (BR)

- **BR-hoadon-025:** Được phép "Trả hàng" khi đơn đã hoàn tất hoặc đã trả một phần, hoá đơn đã được cơ quan thuế xác nhận hợp lệ, và không thuộc ngành xăng dầu; hoặc đơn hoàn tất mà công ty chưa đăng ký mẫu số hoá đơn (không áp dụng cho ShopeeFood).
- **BR-hoadon-026:** Được phép "Thay thế" khi đơn đã hoàn tất hoặc đã thay thế, hoá đơn hợp lệ, và loại hình hoá đơn là bán hàng hoặc GTGT một thuế (GTGT nhiều thuế không có chức năng này).
- **BR-hoadon-027:** Mục "Huỷ đơn hàng" bị ẩn khi đơn đã trả/đã gộp/đã tách, hoặc hoá đơn đã hợp lệ/đang kiểm tra, hoặc hoá đơn đã phát hành thành công, hoặc đơn đã được thay thế.
- **BR-hoadon-028:** Đơn bán offline báo lỗi đồng bộ liên quan khách hàng hoặc mã số thuế → cho phép sửa thông tin khách hàng ngay tại đây; sửa xong và có mạng thì hệ thống tự đẩy lại đơn.

### 4.12.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Đề xuất |
|---|---|---|
| 1 | Banner, có hoá đơn lỗi cả hôm qua và hôm nay | "Ngày **@yesterday và @today** có **@count hoá đơn lỗi**." (giữ) |
| 2 | Banner, chỉ có hôm nay | "Ngày **@today** có **@count hoá đơn lỗi**." (giữ) |
| 3 | Xem hoá đơn nháp khi chưa kết nối EasyInvoice | "Không thể xem trước hoá đơn do **chưa kết nối EasyInvoice**." |
| 4 | Trả hàng khi đã trả hết | "Không thể trả hàng do **sản phẩm đã được trả hết** trước đó." |
| 5 | Trả hàng khi còn nợ | "Không thể trả hàng do **đơn còn dư nợ**. Vui lòng **thanh toán trước**." |
| 6 | Thay thế khi còn nợ | "Không thể thay thế do **đơn còn dư nợ**. Vui lòng **thanh toán trước**." |
| 7 | Trả hàng, hoá đơn đã ký nhưng chưa hợp lệ | "Hoá đơn của đơn này đang **không hợp lệ**. Xác nhận **trả hàng và tạo đơn mới**?" |
| 8 | Trả hàng, hoá đơn chưa phát hành | "Đơn này **chưa được phát hành hoá đơn**. Trả hàng sẽ **huỷ đơn hiện tại**. Xác nhận **tiếp tục**?" |
| 9 | Trả hàng, hoá đơn mới tạo lập | "Đơn này đang có **hoá đơn mới tạo lập**. Trả hàng sẽ **huỷ đơn hiện tại**. Xác nhận **tiếp tục**?" |
| 10 | Huỷ đơn | "Xác nhận **huỷ đơn hàng này**?" |
| 11 | Đoạn nối thêm khi huỷ hoá đơn đã phát hành | "Huỷ đơn sẽ **huỷ cả hoá đơn đã phát hành**. Vui lòng **làm Thông báo sai sót** trên hệ thống hoá đơn điện tử." (giữ) |
| 12 | Lưu thông báo sai sót khi chưa chọn tỉnh | Inline FE — báo lỗi dưới ô Tỉnh/thành, bỏ toast. |
| 13 | Xác nhận lưu thông báo sai sót | "Xác nhận **huỷ đơn hàng này**? Hệ thống sẽ tự huỷ hoá đơn sau khi cơ quan thuế chấp thuận thông báo sai sót." (giữ) |
| 14 | Kết quả gửi thông báo sai sót / huỷ đơn | "**Gửi thông báo sai sót thành công**." / nếu lỗi: "Gửi thông báo sai sót không thành công. Vui lòng **thử lại**." *(→ tách rõ 2 trường hợp thay vì 1 câu chung "theo server trả về".)* |

---

## 4.13. FR-13 — Báo cáo & Thống kê hoá đơn

### 4.13.1 Nội dung thống kê

Mặc định xem "Hôm nay", chọn lại khoảng ngày thì tải lại. Biểu đồ gồm 3 phần: hoá đơn chưa xử lý, đang xử lý, xử lý thành công; tổng số hoá đơn hiển thị ở giữa biểu đồ. Không tải được dữ liệu mới thì giữ nguyên số liệu cũ, không báo lỗi riêng.

Gói số lượng hoá đơn (xem thêm FR-08): hiển thị mẫu số đang dùng, số đã mua, đã sử dụng, còn lại.

### 4.13.2 Quy tắc nghiệp vụ (BR)

- **BR-hoadon-029:** Biểu đồ coi là không có dữ liệu khi hoá đơn chưa xử lý, đang xử lý và tổng số đều bằng 0.
- **BR-hoadon-030:** Không tải thống kê khi thiết bị đang offline.

### 4.13.3 Đề xuất Toast/Popup

Mục này chỉ có nhãn biểu đồ tĩnh (không phải toast lỗi) — không cần sửa.

---

## 4.14. FR-14 — Hoá đơn ở các màn khác

### 4.14.1 Bảng UI — Thẻ "Thông tin xuất hoá đơn" (màn Khách hàng)

| Trường | Ràng buộc |
|---|---|
| Loại khách hàng | Chọn trong thẻ |
| Mã số thuế | Tối đa 14 ký tự; nút "Lấy dữ liệu" bật khi đủ từ 10 ký tự |
| Số căn cước công dân | Nhập số, có nút quét |
| Mã quan hệ ngân sách | Chọn từ danh mục riêng |
| Hộ chiếu | Tối đa 50 ký tự |
| Email nhận hoá đơn | Nhiều địa chỉ dạng thẻ, đúng định dạng, không trùng |

### 4.14.2 Luồng xử lý

**Luồng chính (lấy dữ liệu theo mã số thuế):** Người dùng nhập mã số thuế (≥ 10 ký tự) → bấm "Lấy dữ liệu" → hệ thống tra cứu → có dữ liệu thì ghi đè Tên khách hàng và Địa chỉ, báo lấy thành công.

**Ngoại lệ:** không tìm thấy thông tin theo mã số thuế đã nhập → báo không tìm thấy.

**Nhánh liên quan:** Trang chủ hiển thị cảnh báo hết/sắp hết hoá đơn (xem FR-08) và trạng thái tờ khai 01 (gửi cơ quan thuế thành công/lỗi/đã tiếp nhận/không tiếp nhận/đã chấp nhận/không chấp nhận — chưa kết nối hiển thị "Chưa có thông tin"). Vận chuyển: nút "Hoàn thành" đơn giao hãng sinh hoá đơn ngay khi đủ điều kiện (đơn đã hoàn tất, chưa có hoá đơn, công ty có mẫu hoá đơn).

### 4.14.3 Quy tắc nghiệp vụ (BR)

- **BR-hoadon-031:** Nút "Lấy dữ liệu" theo mã số thuế chỉ bật khi đã nhập đủ từ 10 ký tự.
- **BR-hoadon-032:** Email nhận hoá đơn phải đúng định dạng và không trùng với email đã thêm (không phân biệt hoa thường).

### 4.14.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Đề xuất |
|---|---|---|
| 1 | Lấy thông tin theo mã số thuế thành công | "**Lấy thông tin khách hàng thành công**." |
| 2 | Không tìm thấy theo mã số thuế | "**Không tìm thấy thông tin khách hàng**." |
| 3 | Email sai định dạng | Inline FE — báo lỗi dưới ô Email, bỏ toast. |
| 4 | Email trùng | Inline FE — báo lỗi dưới ô Email, bỏ toast. |
| 5 | Hết hoá đơn / sắp hết hoá đơn | Xem FR-08 STT 8, 9 (dùng chung câu). |
| 6 | Xác nhận "Hoàn thành" đơn vận chuyển | "Xác nhận **hoàn thành đơn hàng này**? Hệ thống sẽ **tạo hoá đơn ngay**." (giữ) |
| 7 | Chạm cảnh báo hoá đơn chưa hợp lệ ở đơn hoàn | "Hoá đơn điện tử **chưa hợp lệ hoặc đang kiểm tra**. Chưa thể **xác nhận hàng hoàn** cho đến khi hoá đơn hợp lệ." (giữ) |

---

## 5. Luồng ảnh hưởng

| Phân hệ liên quan | Ảnh hưởng từ nghiệp vụ Hoá đơn |
|---|---|
| Đơn hàng | Danh sách đơn có banner cảnh báo hoá đơn lỗi, chuyển sang tab Chưa phát hành; huỷ/trả/thay thế đơn phải tra cứu trạng thái hoá đơn trước (FR-12). |
| Thông báo & Báo cáo | Thông báo đẩy và ô báo cáo điều hướng thẳng vào màn Hoá đơn, mở sẵn tab tương ứng. |
| Cấu hình hoá đơn điện tử | Cổng kiểm tra cấu hình ở Bán hàng/Phát hành dẫn thẳng sang màn cấu hình khi thiếu thông tin kết nối (FR-07, FR-08). |
| Vận chuyển | Thời điểm sinh hoá đơn phụ thuộc thiết lập vận chuyển (khi hoàn thành đơn hoặc khi giao hàng thành công); đơn hoàn có cờ hoá đơn chưa hợp lệ ảnh hưởng xác nhận hàng hoàn. |
| Khách hàng | Thẻ "Thông tin xuất hoá đơn" cung cấp dữ liệu người mua gửi kèm hoá đơn (FR-09). |

Tài liệu gốc chỉ khảo sát trong phạm vi Mobile App — phần đối chiếu với Web/Backoffice và các phân hệ khác chưa thực hiện ở bước này. [cần xác nhận] nếu cần luồng ảnh hưởng đầy đủ hơn, nên chạy `impact-analysis` trên toàn hệ thống.

## Ghi chú phạm vi

Tài liệu gốc có thêm một phụ lục kỹ thuật "Điểm cần xác minh" (34 nghi vấn rút ra từ đọc mã nguồn, chưa chạy thử trên thiết bị — ví dụ: khả năng mất mục Thay thế khi mở đơn từ thông báo, số đếm trong popup xác nhận phát hành có thể nhỏ hơn số thực tế khi còn trang chưa tải, nhãn trạng thái "Thất bại" dùng cho mã lưu là "Đã báo thuế"...). Đây là danh sách để Dev/QA tái hiện và xác nhận, không phải yêu cầu nghiệp vụ nên **không đưa vào SRS này** — đề nghị giữ riêng thành phụ lục kỹ thuật cho Dev/QA, BA chỉ cần biết để không đặc tả nhầm theo các hành vi nghi là lỗi.

## Lịch sử thay đổi

| Ngày | Người viết | Mô tả |
|---|---|---|
| 2026-12-31 | BA (viết lại từ tài liệu reverse-engineer) | Tạo mới SRS theo đúng template công ty từ bản khảo sát mã nguồn Mobile App; bỏ toàn bộ chi tiết kỹ thuật (route, API, tên lớp/hàm); viết lại BR liên tục theo mã `BR-hoadon-NNN`; đề xuất lại toàn bộ nội dung Toast/Popup theo quy tắc: không gộp nhiều nguyên nhân khác nhau thành 1 câu chung chung, validate 1 trường trên form đang mở chuyển thành Inline FE. |
