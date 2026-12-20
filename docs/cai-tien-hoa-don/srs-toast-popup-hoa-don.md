# SRS – Toast/Popup nhóm màn Hóa đơn

## Lịch sử thay đổi tài liệu

| Ngày | Vị trí | Người viết | Mô tả |
| --- | --- | --- | --- |
| 20/12/2026 | Toàn bộ | BA | Khởi tạo — trích danh mục toast/popup từ `srs-hoa-don-tong-hop.md` (5 phần A–E), đi kèm trang `de-xuat-toast-popup-hoa-don.md` |

## Tài liệu liên quan

| Tên tài liệu | Liên kết |
| --- | --- |
| SRS tổng hợp nhóm màn Hóa đơn (nguồn đầy đủ: luồng xử lý, BR, open questions) | `docs/cai-tien-hoa-don/srs-hoa-don-tong-hop.md` |
| Đề xuất nội dung Toast/Popup — Hóa đơn | `docs/cai-tien-hoa-don/de-xuat-toast-popup-hoa-don.md` |
| Mẫu tham chiếu: SRS – Module Quản lý Sản phẩm & NVL | Confluence EP, pageId 64535748 |

---

## 1. Tổng quan

### 1.1 Mục đích

Tài liệu liệt kê **danh mục đầy đủ các Toast/Popup cảnh báo, thông báo, báo lỗi** của nhóm màn Hóa đơn trên EasyPOS web, làm căn cứ để rà soát và cải tiến câu chữ (xem trang Đề xuất). Luồng xử lý và quy tắc nghiệp vụ chi tiết nằm ở SRS tổng hợp.

### 1.2 Đối tượng sử dụng

| Vai trò | Mô tả |
| --- | --- |
| Thu ngân / Kế toán | Tra cứu, phát hành, sửa, xem, gửi mail, xuất Excel hóa đơn; lấy dữ liệu EasyInvoice; tạo phiếu nhập/đơn hàng từ hóa đơn thuế |
| Chủ cửa hàng / Quản lý | Cấu hình hóa đơn, kết nối tài khoản hóa đơn điện tử, ngân hàng, cơ quan thuế; xử lý cảnh báo cấu hình |
| CSKH / Tester | Tra cứu nguyên văn toast và điều kiện phát sinh |
| Developer | Đối chiếu mã lỗi, điều kiện kích hoạt, nội dung toast |

### 1.3 Phạm vi áp dụng

| Phần | Màn | Mã chức năng |
| --- | --- | --- |
| A | Màn Danh sách hóa đơn (/invoice) | `FR-LIST-NN` |
| B | Màn Hóa đơn EasyInvoice (/invoice-ei) | `FR-EI-NN` |
| C | Màn Hóa đơn sàn TMĐT | `FR-ECOM-NN` |
| D | Màn Cấu hình hóa đơn | `FR-CFG-NN` |
| E | Màn Hóa đơn từ thuế (EB HUB / Tổng cục Thuế) | `FR-TAX-NN` |

---

## 2. Danh sách các chức năng (FR)

### Phần A — Màn Danh sách hóa đơn (/invoice)

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng | Độ ưu tiên |
| :---- | :---- | :---- | :---- | :---- | :---- |
| FR-LIST-01 | Thu ngân/Kế toán | Danh sách hoá đơn | Tra cứu, lọc, chọn hoá đơn, cảnh báo hết hoá đơn | Tab trạng thái, khoảng ngày (tối đa 12 tháng/365 ngày), từ khoá, khách hàng, mã CQT, cấu hình cột, chọn nhiều | P1 |
| FR-LIST-02 | Thu ngân/Kế toán | Danh sách hoá đơn | Phát hành 1 hoá đơn | Kiểm tra cấu hình, readiness, ngày phát sinh, mẫu số, rồi gửi phát hành (ký token nếu cấu hình) | P1 |
| FR-LIST-03 | Thu ngân/Kế toán | Danh sách hoá đơn | Phát hành hàng loạt | Phát hành các hoá đơn đã chọn / toàn bộ kết quả lọc, hiện bảng kết quả xử lý | P1 |
| FR-LIST-04 | Thu ngân/Kế toán | Modal Sửa hoá đơn | Sửa hoá đơn chưa phát hành | Đổi khách hàng, ngày, mẫu số, tiền thuế, phương thức thanh toán | P2 |
| FR-LIST-05 | Thu ngân | Danh sách hoá đơn | Xem hoá đơn (PDF) và xem chi tiết | Mở PDF hoá đơn; hoá đơn thuế tích hợp mở modal xem trước | P2 |
| FR-LIST-06 | Thu ngân | Danh sách hoá đơn | Gửi hoá đơn qua email | Nhập tối đa 5 email, gửi qua nhà cung cấp hoá đơn | P2 |
| FR-LIST-07 | Kế toán | Danh sách hoá đơn | Đổi mẫu số hoá đơn hàng loạt | Đổi mẫu số cho hoá đơn chưa phát hành, tuỳ chọn phát hành ngay (xử lý nền) | P2 |
| FR-LIST-08 | Thu ngân/Kế toán | Danh sách hoá đơn | Xuất Excel | Xuất danh sách hoá đơn / chi tiết hoá đơn | P2 |
| FR-LIST-09 | Thu ngân/Quản lý | Danh sách hoá đơn | Xem lỗi phát hành & hướng dẫn khắc phục | Biểu tượng cảnh báo trên dòng hoá đơn lỗi, modal hướng dẫn, tour hướng dẫn lần đầu | P2 |
| FR-LIST-10 | Hệ thống | Toàn cục | Toast/pop-up dùng chung | Toast lỗi từ interceptor, pop-up phiên hết hạn, quá nhiều yêu cầu, mất mạng | P2 |

### Phần B — Màn Hóa đơn EasyInvoice (/invoice-ei)

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng | Độ ưu tiên |
| :---- | :---- | :---- | :---- | :---- | :---- |
| FR-EI-01 | Kế toán/Quản lý | Hoá đơn EasyInvoice | Truy cập màn, tra cứu, lọc, cấu hình cột | Menu/quyền, 4 tab kết quả CQT, khoảng ngày, từ khoá tên khách hàng, số hoá đơn, cột cấu hình, phân trang | P1 |
| FR-EI-02 | Kế toán | Modal Chi tiết hoá đơn | Xem chi tiết hoá đơn | Bấm dòng → modal chỉ xem (thông tin chung, dòng hàng, tổng tiền) | P2 |
| FR-EI-03 | Kế toán | Hoá đơn EasyInvoice | Xem hoá đơn (PDF) | Icon "Xem hóa đơn" → mở PDF ở tab mới | P2 |
| FR-EI-04 | Thu ngân/Kế toán | Hoá đơn EasyInvoice | Phát hành 1 hoá đơn | Icon "Phát hành" → xác nhận → gửi yêu cầu phát hành | P2 |
| FR-EI-05 | Thu ngân/Kế toán | Modal Sửa hoá đơn | Sửa hoá đơn | Đổi khách hàng, ngày, mẫu số, tiền thuế, phương thức thanh toán | P2 |
| FR-EI-06 | Thu ngân | Modal Gửi mail | Gửi hoá đơn qua email | Nhập email (tối đa 5, ngăn cách bằng dấu phẩy) → gửi qua EasyInvoice | P2 |
| FR-EI-07 | Kế toán | Modal Lấy dữ liệu hoá đơn | Lấy dữ liệu hoá đơn từ EasyInvoice | Tìm hoá đơn trên EasyInvoice theo bộ lọc, chọn và đồng bộ về EasyPOS (xử lý nền) | P1 |
| FR-EI-08 | Hệ thống | Toàn cục | Toast/pop-up dùng chung | Toast lỗi từ interceptor, pop-up phiên hết hạn/tài khoản khoá, quá nhiều yêu cầu, mất mạng | P2 |

### Phần C — Màn Hóa đơn sàn TMĐT

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng | Độ ưu tiên |
| :---- | :---- | :---- | :---- | :---- | :---- |
| FR-ECOM-01 | Kế toán | Danh sách hoá đơn sàn | Tra cứu, lọc, chọn hoá đơn, banner cảnh báo | Tab trạng thái, khoảng ngày, gian hàng, số hoá đơn, từ khoá, chọn nhiều | P1 |
| FR-ECOM-02 | Kế toán | Danh sách hoá đơn sàn | Xem chi tiết, xem PDF, gửi mail | Modal chi tiết chỉ xem; mở PDF; gửi tối đa 5 email | P2 |
| FR-ECOM-03 | Kế toán | Danh sách hoá đơn sàn | Phát hành hoá đơn (1 và hàng loạt) | Kiểm tra ngày, xác nhận, ký token (nếu cấu hình), bảng kết quả xử lý | P1 |
| FR-ECOM-04 | Kế toán | Danh sách hoá đơn sàn | Xoá hoá đơn chưa phát hành | Xoá hoá đơn chưa có kết quả CQT (kèm xác nhận) | P2 |
| FR-ECOM-05 | Kế toán | Danh sách hoá đơn sàn | Xuất Excel | Xuất danh sách hoá đơn / chi tiết hoá đơn | P2 |
| FR-ECOM-06 | Kế toán | Sửa / chi tiết hoá đơn sàn | Sửa hoá đơn | Sửa người mua, thanh toán, sản phẩm, thuế; kiểm tra dữ liệu, xác nhận | P1 |
| FR-ECOM-07 | Kế toán | Modal Xuất hoá đơn (từ đơn sàn) | Xuất hoá đơn từ đơn hàng sàn | Rà soát dữ liệu đơn, xác nhận nguồn sản phẩm, tạo hoá đơn | P1 |
| FR-ECOM-08 | Quản lý | Modal Thông báo sai sót | Gửi thông báo sai sót hoá đơn | Chọn tỉnh/thành, ngày, lý do rồi gửi | P2 |
| FR-ECOM-09 | Quản lý | Cấu hình gian hàng — Cấu hình phát hành hoá đơn | Cấu hình phát hành hoá đơn của gian hàng | Tự động tạo hoá đơn, trạng thái đơn, loại hình phát hành, loại hoá đơn, thuế suất | P1 |
| FR-ECOM-10 | Hệ thống | Toàn cục | Toast/pop-up dùng chung | Cảnh báo cấu hình hoá đơn (readiness), toast tự động của interceptor, toast "Hỏi trợ lý AI" | P2 |

### Phần D — Màn Cấu hình hóa đơn

| FR | Tên chức năng | Ưu tiên |
|---|---|---|
| FR-CFG-01 | Khung màn hình & điều hướng tab | Cao |
| FR-CFG-02 | Kết nối tài khoản HĐĐT (EI/NGP/VTE/MOBI) | Cao |
| FR-CFG-03 | Huỷ liên kết tài khoản HĐĐT | Cao |
| FR-CFG-04 | Cấu hình thông tin hoá đơn (mẫu số, loại hình, VAT, phát hành, thời gian, lý do) | Cao |
| FR-CFG-05 | Cập nhật đường dẫn hoá đơn (modal URL) | Trung bình |
| FR-CFG-06 | Modal nhắc cấu hình sau khi kết nối | Trung bình |
| FR-CFG-07 | Mã Cơ quan Thuế cấp (làm mới) | Thấp |
| FR-CFG-08 | Cấu hình bán hàng (gồm cân điện tử) | Cao |
| FR-CFG-09 | Cấu hình sản phẩm (mã vạch, hàng đặc thù) | Trung bình |
| FR-CFG-10 | Cấu hình khách hàng | Trung bình |
| FR-CFG-11 | Cấu hình thông báo | Trung bình |
| FR-CFG-12 | Cấu hình HKD | Trung bình |
| FR-CFG-13 | Kết nối CSDL Dược Quốc gia (nhà thuốc) | Cao |
| FR-CFG-14 | Kết nối ngân hàng / cổng thanh toán (BIDV, TCB, VCB) | Cao |
| FR-CFG-15 | Xác nhận OTP (BIDV) | Cao |
| FR-CFG-16 | Thông tin cửa hàng | Cao |
| FR-CFG-17 | Định dạng số | Trung bình |
| FR-CFG-18 | Kết nối Cơ quan Thuế | Trung bình |
| FR-CFG-19 | Các khối phụ theo ngành (gas, vàng, khách sạn, điều chỉnh phát hành) | Thấp |
| FR-CFG-20 | Toast/Pop-up dùng chung (interceptor, xác thực phiên) | Cao |

### Phần E — Màn Hóa đơn từ thuế (EB HUB / Tổng cục Thuế)

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng | Độ ưu tiên |
| :---- | :---- | :---- | :---- | :---- | :---- |
| FR-TAX-01 | Kế toán/Thu ngân | Hóa đơn từ thuế (`/tax-invoice`) | Danh sách hoá đơn thuế, tìm kiếm, bộ lọc, cấu hình cột, khoá tính năng | Tab Mua vào/Bán ra, khoảng ngày, từ khoá, số hoá đơn, bộ lọc, cột cấu hình được, điều hướng theo mã chứng từ | P1 |
| FR-TAX-02 | Kế toán | Modal "Đồng bộ hóa đơn" | Đồng bộ hoá đơn từ thuế | Chọn loại hoá đơn, khoảng thời gian, gửi yêu cầu đồng bộ; tạo lại tiến trình | P1 |
| FR-TAX-03 | Kế toán/Quản trị | Lịch sử đồng bộ hóa đơn từ thuế | Lịch sử đồng bộ và hủy tiến trình | Danh sách tiến trình, lọc, tạo lại, hủy tiến trình | P2 |
| FR-TAX-04 | Kế toán | Modal "Hóa đơn" | Xem hoá đơn dạng PDF và xuất PDF | Giải nén gói hoá đơn, hiển thị, xuất PDF; mở từ màn `/invoice` | P2 |
| FR-TAX-05 | Kế toán/Thủ kho | Tạo phiếu nhập kho | Tạo phiếu nhập kho từ hoá đơn mua vào | Ghép NCC/sản phẩm/ĐVT/kho/lô, chiết khấu, chi phí, phụ thu, thanh toán | P1 |
| FR-TAX-06 | Thu ngân/Kế toán | Thông tin đơn hàng | Tạo đơn hàng từ hoá đơn bán ra | Ghép khách hàng/sản phẩm/kho/lô, thanh toán | P1 |
| FR-TAX-07 | Hệ thống | Nhiều màn | Liên kết hoá đơn thuế ↔ phiếu nhập kho / đơn hàng | Gắn mã chứng từ, gỡ liên kết khi xoá, giới hạn thao tác với đơn "ĐH từ HĐ bán ra" | P1 |
| FR-TAX-08 | Quản trị | Cấu hình hoá đơn → Cấu hình kết nối Cơ Quan Thuế | Kết nối tài khoản Cơ quan Thuế, trạng thái xác minh, tự động đồng bộ | Nhập tài khoản/mật khẩu, nhận kết quả xác minh qua WebSocket | P1 |
| FR-TAX-09 | Hệ thống | Không có giao diện | Callback và xử lý nền của dịch vụ thuế | Nhận kết quả đăng nhập thuế, danh sách hoá đơn, chi tiết hoá đơn từ EB HUB | P2 |
| FR-TAX-10 | Hệ thống | Toàn cục | Toast/pop-up dùng chung | Toast lỗi interceptor, pop-up phiên hết hạn, tài khoản khoá, spam, mất mạng | P2 |

---

## 3. Chi tiết Toast/Popup theo chức năng

> **Quy ước chung:**
>
> * Nội dung trong ngoặc kép là nguyên văn trên giao diện (theo code nhánh `deploy-realese`); `{{...}}`, `{...}` là giá trị thay thế khi chạy.
> * Mã lỗi BE (nếu có) ghi trong cột Điều kiện kích hoạt. Mã chưa có bản dịch tiếng Việt hiển thị nguyên mã thô.
> * Request **không phải GET** lỗi → interceptor tự hiện toast "Thông báo" với câu BE trả; request GET lỗi → không hiện toast.
> * Mọi chỗ ghi `[ASSUMPTION]` là suy đoán từ code, chưa kiểm chứng bằng chạy ứng dụng.

### 3.1. Phần A — Màn Danh sách hóa đơn (/invoice)

#### 3.1.1. FR-LIST-01 – Tra cứu, lọc, chọn hoá đơn, cảnh báo hết hoá đơn

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Cảnh báo (banner) | Số hoá đơn còn lại thấp | "Quý khách còn {{count}} hóa đơn cho mẫu {{pattern}}, vui lòng gia hạn sớm!" (tiêu đề "Cảnh báo hết hóa đơn") | Banner + nút "Gia hạn ngay" |
| 2 | Cảnh báo (banner) | Đã hết số hoá đơn | "Số lượng hóa đơn mẫu {{pattern}} đã hết, hóa đơn mới sẽ bị lỗi khi phát hành. Vui lòng gia hạn ngay!" · "Đã hết số lượng hóa đơn, không thể phát hành hóa đơn mới" · "Số lượng hóa đơn của quý khách đã hết" · "Vui lòng liên hệ 19003369 để được hỗ trợ" | Banner |
| 3 | Cảnh báo (banner) | Có hoá đơn chưa phát hành/lỗi theo ngày | "{{dates}} có tổng {{unissuedCount}} hóa đơn chưa phát hành và {{errorCount}} hóa đơn lỗi" / "{{dates}} có {{errorCount}} hóa đơn lỗi" / "{{dates}} có tổng {{unissuedCount}} hóa đơn chưa phát hành" | Nhấn để lọc tab Chưa phát hành theo ngày |
| 4 | Thông tin (dòng bảng) | Danh sách rỗng | "Không tìm thấy dữ liệu" | — |
| 5 | Lỗi (không hiện toast) | Khoảng ngày vượt giới hạn / id khách hàng âm / lỗi mạng khi GET | (BE) "Chỉ được chọn tối đa 12 tháng (từ ngày đầu tháng đến ngày cuối tháng) hoặc tối đa 365 ngày." · "customerId không hợp lệ" — FE không hiển thị | Màn hình giữ nguyên dữ liệu cũ |
| 6 | Tooltip | Rê chuột vào biểu tượng cảnh báo trên dòng | Nội dung lỗi phát hành của hoá đơn | — |
| 7 | Cảnh báo (pop-up readiness, mới) | Mở màn Hoá đơn khi bộ nhớ đệm readiness đã có và chứa cảnh báo | Tiêu đề "Cảnh báo cấu hình hóa đơn" + các mục cảnh báo như FR-LIST-02 STT 2–10 (tài khoản kết nối, loại ký HSM, chứng thư số, mẫu số, hết số lượng hoá đơn…) + nút "Để sau" | Đóng pop-up, tiếp tục dùng màn; nút xử lý ("Cập nhật ngay", "Mở EasyInvoice"…) chuyển màn tương ứng. Không hiện khi chưa có dữ liệu đệm |

#### 3.1.2. FR-LIST-02 – Phát hành 1 hoá đơn

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Cảnh báo (pop-up) | Chưa cấu hình hoá đơn điện tử | Tiêu đề "Cảnh báo": "Bạn chưa cấu hình hóa đơn điện tử. Vui lòng cấu hình hệ thống để tiếp tục phát hành hóa đơn." · nút "Cấu hình" / "Đóng" | Chặn phát hành |
| 2 | Cảnh báo (pop-up readiness) | Tài khoản kết nối hoá đơn không hợp lệ | Tiêu đề pop-up "Cảnh báo cấu hình hóa đơn"; mục: "Tài khoản kết nối hóa đơn không đúng" — "Tài khoản kết nối hóa đơn chưa hợp lệ hoặc đã hết hiệu lực. Bạn cập nhật lại thông tin kết nối để tiếp tục phát hành hóa đơn và đồng bộ trạng thái hóa đơn." · nút "Cập nhật ngay" | Chuyển màn Cấu hình hoá đơn |
| 3 | Cảnh báo (pop-up readiness) | Loại ký HSM không được phép | "Loại hình phát hành hóa đơn không được hỗ trợ" — "Loại hình phát hành hóa đơn {{method}} không được hỗ trợ khi chọn ký token trên hệ thống hóa đơn. Bạn cần cập nhật lại Loại hình phát hành hóa đơn hoặc chọn lại loại ký trên trang hóa đơn EasyInvoice" · nút "Cập nhật loại hình" | Chuyển màn cấu hình |
| 4 | Cảnh báo (pop-up readiness) | Chưa có chứng thư số | "Chứng thư số không hợp lệ" — "Chứng thư số không hợp lệ, bạn cần đăng ký lại hoặc chọn chứng thư số hợp lệ trên trang EasyInvoice" · nút "Mở EasyInvoice" | Mở EasyInvoice ở tab mới |
| 5 | Cảnh báo (pop-up readiness) | Chứng thư số hết hạn | "Chứng thư số hết hạn" — (mô tả như STT 4) · nút "Mở EasyInvoice" | Như trên |
| 6 | Cảnh báo (pop-up readiness) | Lỗi chứng thư khác | Tiêu đề = thông điệp lỗi do EasyInvoice trả — (mô tả như STT 4) | Như trên |
| 7 | Cảnh báo (pop-up readiness) | Lỗi mẫu số đang dùng | Tiêu đề = "{{message}}" do dịch vụ trả; mô tả "Cập nhật mẫu số hóa đơn đang dùng." · nút "Cập nhật mẫu số" | Chuyển màn cấu hình |
| 8 | Cảnh báo (pop-up readiness) | Hết số lượng hoá đơn của mẫu đang dùng | "Gói hóa đơn đã hết số lượng" — "Gia hạn gói để tiếp tục phát hành hóa đơn." | Không có nút xử lý |
| 9 | Cảnh báo (pop-up readiness) | Bị chặn bán hàng nhưng không rõ lý do cụ thể | "Cấu hình hóa đơn chưa đầy đủ hoặc đã bị chặn phát hành hóa đơn" — "Cấu hình hóa đơn chưa đầy đủ hoặc đã bị chặn phát hành hóa đơn, vui lòng kiểm tra và cập nhật lại thông tin." | — |
| 10 | Cảnh báo (chân pop-up readiness) | Pop-up có thời hạn khoá | "Lưu ý: Quý khách cần xử lý toàn bộ cảnh báo trước {{time}} ngày {{date}} để đảm bảo tính năng tạo đơn hàng không bị gián đoạn. Sau thời hạn trên, hệ thống sẽ tự động khóa tính năng này." (khi không có hạn: "Vui lòng xử lý toàn bộ cảnh báo trong vòng 12 giờ. Nếu quá thời hạn, hệ thống sẽ tự động khóa tính năng tạo đơn hàng.") | Nút "Để sau" tiếp tục phát hành; nút "Bỏ qua"/"Xác nhận"/"Cập nhật"/"Cài đặt ngay" tuỳ ngữ cảnh |
| 11 | Cảnh báo (pop-up) | Loại hình phát hành = Token mới tạo lập, status = 0 | Tiêu đề "Thông báo": "Quý khách vui lòng lên hóa đơn phát hành hóa đơn để ký gửi thông điệp!" · nút "Hủy" | Dừng |
| 12 | Cảnh báo (pop-up xác nhận) | Ngày phát sinh < hôm nay | Tiêu đề "Thông báo": "Tồn tại hóa đơn có ngày tạo lập nhỏ hơn ngày hiện tại. Bạn có muốn chuyển những hóa đơn này về ngày hiện tại không?" · nút "Đồng ý" | Đồng ý → tiếp tục phát hành |
| 13 | Xác nhận (pop-up) | Phát hành 1 hoá đơn | Tiêu đề "Phát hành hóa đơn": "Bạn có chắc chắn muốn phát hành hóa đơn này không?" · nút "Phát hành" | Đồng ý → kiểm tra mẫu số → gọi API |
| 14 | Cảnh báo (pop-up) | Mẫu số trống | Tiêu đề "Mẫu số hóa đơn không hợp lệ": "Mẫu số hóa đơn đang để trống vui lòng cập nhật lại mẫu số để phát hành" | Chọn mẫu số mới |
| 15 | Cảnh báo (pop-up) | Mẫu số khác năm hiện tại | Tiêu đề "Mẫu số hóa đơn không hợp lệ": "Mẫu số hóa đơn chọn khác năm hiện tại vui lòng cập nhật lại mẫu số để phát hành" | Chọn mẫu số mới |
| 16 | Lỗi (validate trong pop-up chọn mẫu số) | Gửi khi chưa chọn mẫu số | Ô chọn đổi viền đỏ (không có toast); nội dung validate trong modal Sửa là "Vui lòng chọn mẫu số hóa đơn!" | Chặn gửi |
| 17 | Thành công (toast) | Đổi mẫu số + phát hành 1 hoá đơn thành công | "Gửi dữ liệu thành công!" | Tải lại danh sách sau 0,5 giây |
| 18 | Thành công (toast) | Phát hành 1 hoá đơn thành công | Nội dung do BE trả (`reason`) — theo đoán từ code là "Gửi dữ liệu thành công" [ASSUMPTION: cần Test chốt câu thật] | Đóng pop-up, tải lại danh sách |
| 19 | Lỗi (toast) | Không cài chứng thư số (Token) | "Vui lòng cài đặt chứng thư số trước khi phát hành hóa đơn!" (tiêu đề "Thông báo") | Dừng |
| 20 | Lỗi (toast) | Token: chọn quá 20 hoá đơn | "Vui lòng chọn tối đa 20 hóa đơn để phát hành" (tiêu đề "Thông báo") | Dừng |
| 21 | Thành công (toast) | Token: ký và gửi xong | "Phát hành hóa đơn thành công" | Đóng pop-up |
| 22 | Lỗi (toast, từ BE) | Task type không xác định được (trạng thái/loại hình không khớp) | "Loại nhật ký không được để trống" | Dừng |
| 23 | Lỗi (toast, từ BE) | Lỗi kết nối nhà cung cấp hoá đơn | Nội dung do nhà cung cấp/BE trả (không liệt kê hết ở đây); nếu chưa dịch sẽ hiện mã thô | Dừng |

#### 3.1.3. FR-LIST-03 – Phát hành hàng loạt

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi (toast) | Bấm Phát hành khi chưa chọn | "Vui lòng chọn hóa đơn để phát hành" (tiêu đề "Thông báo") | Dừng |
| 2 | Cảnh báo (pop-up) | Có hoá đơn ngày < hôm nay | "Tồn tại hóa đơn có ngày tạo lập nhỏ hơn ngày hiện tại. Bạn có muốn chuyển những hóa đơn này về ngày hiện tại không?" | Đồng ý → tiếp tục |
| 3 | Xác nhận (pop-up) | Phát hành hàng loạt | Tiêu đề "Phát hành hóa đơn": "Bạn có chắc chắn muốn phát hành những hóa đơn này không?" · nút "Phát hành" | Gọi API |
| 4 | Thông báo (modal) | Có kết quả xử lý | Tiêu đề "Kết quả xử lý": "Số chứng từ được xử lý: {n}" · "Số chứng từ xử lý thành công: {n}" · "Số chứng từ xử lý không thành công: {n}" | Đóng → tải lại danh sách |
| 5 | Lỗi (dòng trong modal) | Mẫu số trống | "Mẫu số hóa đơn để trống, cập nhật lại mẫu số để phát hành hóa đơn" | Loại hoá đơn khỏi lô |
| 6 | Lỗi (dòng trong modal) | Mẫu số khác năm | "Mẫu số hóa đơn khác năm hiện tại, cập nhật lại mẫu số để phát hành hóa đơn" | Loại hoá đơn khỏi lô |
| 7 | Lỗi (dòng trong modal) | Hoá đơn có kết quả CQT | "Trạng thái hóa đơn không hợp lệ" | Loại hoá đơn khỏi lô |
| 8 | Lỗi (toast) | Token: > 20 hoá đơn | "Vui lòng chọn tối đa 20 hóa đơn để phát hành" | Dừng |
| 9 | Lỗi (toast) | HTTP lỗi khi phát hành hàng loạt | Đối tượng lỗi hiển thị trực tiếp (xem E5) | Đóng pop-up, bỏ chọn |
| 10 | Lỗi (toast, BE) | Id khách hàng âm | "customerId không hợp lệ" | Dừng |
| 11 | Các pop-up readiness | Như FR-LIST-02 STT 2–10 | — | — |

#### 3.1.4. FR-LIST-04 – Sửa hoá đơn chưa phát hành

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi (validate) | Chưa chọn mẫu số | "Vui lòng chọn mẫu số hóa đơn!" | Chặn |
| 2 | Cảnh báo (pop-up) | Tổng tiền thanh toán = 0 | Tiêu đề "Cảnh báo!": "Hóa đơn chưa có giá trị [Tổng tiền thanh toán]. Bạn có muốn tiếp tục lưu hóa đơn không?" · nút "Quay lại" / "Đồng ý" | Đồng ý → gọi API |
| 3 | Thành công (toast) | Sửa thành công | "Cập nhật hóa đơn thành công" | Đóng modal, tải lại |
| 4 | Lỗi (toast) | ID không khớp | "ID không hợp lệ" | Chặn |
| 5 | Lỗi (toast) | Không tìm thấy hoá đơn | "Không tìm thấy hóa đon" | Chặn |
| 6 | Lỗi (toast) | Khách hàng không tồn tại | "Không tìm thấy thông tin khách hàng" | Chặn |
| 7 | Lỗi (toast) | Ngày hoá đơn tương lai | "Ngày hóa đơn không được lớn hơn ngày hiện tại" | Chặn |
| 8 | Lỗi (toast) | Hoá đơn đã phát hành | "Hóa đơn đã phát hành, không thể sửa thông tin" | Chặn |
| 9 | Cảnh báo (pop-up, dạng ConfirmDialog khác, **không thấy được gọi từ màn này**) | Xác nhận sửa hoá đơn khi tổng tiền = 0 | Tiêu đề "Xác nhận sửa hóa đơn": "Hóa đơn chưa có giá trị [Tổng tiền thanh toán]. Bạn có muốn tiếp tục sửa hóa đơn không?" | Hằng số có trong code, xem Open question |

#### 3.1.5. FR-LIST-05 – Xem hoá đơn (PDF) và xem chi tiết

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Thành công (toast) | Lấy PDF thành công | Tiêu đề "Thông báo": "Gửi dữ liệu thành công" [ASSUMPTION: nội dung `reason` do BE trả] | Mở PDF tab mới |
| 2 | Lỗi (toast) | Hoá đơn thuế không tìm thấy | `reason` do BE trả, mặc định "Không tìm thấy hóa đơn thuế" | Dừng |
| 3 | Lỗi (toast) | Lỗi nghiệp vụ từ API | Mã lỗi `message[0].code` (tiêu đề "Thông báo") | Dừng |
| 4 | Lỗi (toast) | Ikey rỗng | "Ikey không được bỏ trống" | Dừng |
| 5 | Lỗi (toast) | Không tìm thấy hoá đơn | "Không tìm thấy hóa đơn" | Dừng |
| 6 | Lỗi (toast) | Cấu hình tài khoản EI sai | "URL đang bỏ trống" · "URL không hợp lệ" · "Tài khoản không hợp lệ" · "Mật khẩu đang bỏ trống" | Dừng |
| 7 | Thông báo | Xem lỗi PDF lần chuyển sang modal PDF hoá đơn thuế | Modal xem trước PDF (không có chữ cố định) | — |

#### 3.1.6. FR-LIST-06 – Gửi hoá đơn qua email

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Cảnh báo (tooltip) | Email sai định dạng | Giá trị i18n `easyPos.alert.email` (chưa tìm được bản dịch trong file đã đọc) | Viền đỏ, không chặn nút Gửi |
| 2 | Cảnh báo (tooltip) | Quá 5 email | Giá trị i18n `easyPos.alert.maxNumberOfEmail` | Như trên |
| 3 | Cảnh báo (tooltip) | Email trùng | Giá trị i18n `easyPos.alert.duplicatedEmail` | Như trên |
| 4 | Thành công (toast) | Gửi thành công | "Gửi dữ liệu thành công" | — |
| 5 | Lỗi (toast) | Thiếu id/ikey/email | "Không tìm thấy id đơn hàng" · "Ikey hóa đơn không được bỏ trống" · "Email không được để trống" | — |
| 6 | Lỗi (toast) | Không tìm thấy hoá đơn | "Không tìm thấy hóa đơn" | — |
| 7 | Lỗi (toast) | Email trùng (BE) | "Không được nhập trùng email" | — |
| 8 | Lỗi (toast) | Email sai (BE) | "Email không hợp lệ" | — |
| 9 | Lỗi (toast) | Quá 5 email (BE) | "Số lượng mail tối đa" | — |
| 10 | Lỗi (toast) | MOBI email sai | "Email đăng nhập không hợp lệ" | — |
| 11 | Lỗi (toast) | VTE gửi thất bại | "Gửi dữ liệu thất bại" | — |

#### 3.1.7. FR-LIST-07 – Đổi mẫu số hoá đơn hàng loạt

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Thông báo (modal) | Mở modal | Tiêu đề "Cập nhật mẫu số hóa đơn": "Cập nhật lại mẫu số hóa đơn cho tất cả hóa đơn được chọn (n hóa đơn)." | — |
| 2 | Lỗi (validate) | Chưa chọn mẫu số | "Vui lòng chọn mẫu số hóa đơn!" (viền đỏ) | Chặn |
| 3 | Thành công (toast) | Cập nhật thành công | Nội dung BE trả; mặc định "Cập nhật mẫu số hóa đơn thành công!" | Đóng modal, tải lại |
| 4 | Thành công (toast) | Đổi + phát hành 1 hoá đơn | "Gửi dữ liệu thành công!" | Tải lại |
| 5 | Lỗi (toast) | Mẫu số rỗng | "Mẫu số hóa đơn không được để trống" | Modal vẫn mở |
| 6 | Lỗi (toast) | Danh sách rỗng khi không chọn tất cả | "Danh sách hóa đơn không được để trống" | Như trên |
| 7 | Lỗi (toast) | Lỗi khác | `reason` / `message[0].message` / `title` / "Đã có lỗi xảy ra" | Như trên |
| 8 | Thông báo (modal) | Kết quả khi có `countAll` | Modal "Kết quả xử lý" như FR-LIST-03 STT 4 | Đóng → tải lại |

#### 3.1.8. FR-LIST-08 – Xuất Excel

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Cảnh báo (toast) | Danh sách rỗng | "Không có dữ liệu để xuất excel" | Dừng |
| 2 | Thành công (toast) | Nhận file ngay | Tiêu đề "Xuất file": "Xuất file Excel thành công" | Tải file về |
| 3 | Thông báo (modal) | BE xử lý nền | Tiêu đề "Xuất File": "Hệ thống đang xử lý xuất file, bạn vui lòng chờ trong giây lát." · "Sau khi xử lý xong bạn có thể tải file bằng cách vào: tài khoản → lịch sử đồng bộ hoặc Xem tại đây tại phần thông báo." | Đóng modal tuỳ ý |
| 4 | Cảnh báo (toast) | Phản hồi lạ | "Định dạng phản hồi không mong đợi" | Dừng |
| 5 | Lỗi (toast) | Lỗi HTTP (gồm cả lỗi "tiến trình khác đang xử lý") | "Có lỗi xảy ra khi xuất Excel" | Dừng |
| 6 | Lỗi (toast, BE) | Tiến trình khác đang chạy | "Có tiến trình khác đang được xử lý." (có thể không hiển thị do FE thay) | — |
| 7 | Lỗi (toast, hàm cũ) | > 2.500 hoá đơn | "Vui lòng xuất excel với tổng số hoá đơn không vượt quá 2500" | Không còn đường vào từ UI |
| 8 | Lỗi (toast, hàm cũ) | Lỗi xuất | "Có lỗi xảy ra lúc yêu cầu xuất excel khách hàng/nhà cung cấp!!" (câu sai ngữ cảnh) | Không còn đường vào từ UI |
| 9 | Thành công (toast, hàm cũ) | Xuất xong | "Yêu cầu xuất file Excel thành công " | Không còn đường vào từ UI |

#### 3.1.9. FR-LIST-09 – Xem lỗi phát hành & hướng dẫn khắc phục

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Hướng dẫn (tour) | Lần đầu thấy biểu tượng cảnh báo | Tiêu đề "Hướng dẫn": "Nhấn vào để xem chi tiết lỗi và hướng dẫn khắc phục (nếu có)" · nút "Đóng" | Ghi cờ đã xem |
| 2 | Cảnh báo (tooltip) | Rê chuột biểu tượng cảnh báo | Nội dung lỗi (chuỗi hoặc `message` trong JSON) | — |
| 3 | Thông báo (modal) | Nhấn biểu tượng có `actionKey` | Tiêu đề "Thông báo lỗi" + nội dung lỗi/`solution` + nút "Hướng dẫn sửa lỗi" [ASSUMPTION: tiêu đề nút lấy từ `easyPos.invoice.fixError`] | Mở nơi khắc phục |

#### 3.1.10. FR-LIST-10 – Toast/Pop-up dùng chung (interceptor)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi (toast) | `status=false` ở HTTP 200 / HTTP lỗi | `message[0].message` hoặc mã thô | — |
| 2 | Lỗi (toast) | Mất mạng | "Mất kết nối internet, vui lòng kiểm tra lại đường truyền và thử lại sau." | — |
| 3 | Lỗi (toast) | HTTP 429 | "Bạn đang thực hiện quá nhiều yêu cầu trong thời gian ngắn. Vui lòng thử lại sau." | — |
| 4 | Lỗi (pop-up) | Token hết hạn | Tiêu đề "Đăng nhập thất bại": "Phiên đăng nhập của quý khách đã hết hạn…" | Đăng nhập lại |
| 5 | Lỗi (pop-up) | Hết hạn dùng thử | "Thời hạn dùng thử của phần mềm ĐÃ HẾT HẠN…" | Chặn |
| 6 | Lỗi (pop-up) | Tài khoản khoá/hết hạn | "Tài khoản của bạn đã bị khóa hoặc hết hạn phần mềm…" | Chặn |

### 3.2. Phần B — Màn Hóa đơn EasyInvoice (/invoice-ei)

#### 3.2.1. FR-EI-01 – Truy cập màn, tra cứu, lọc, cấu hình cột

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Thông tin (dòng bảng) | Danh sách rỗng (kể cả khi BE trả `status=false`) | "Không có dữ liệu" | — |
| 2 | Lỗi (không hiện toast) | Khoảng ngày > 12 tháng và > 365 ngày | (BE) "Chỉ được chọn tối đa 12 tháng (từ ngày đầu tháng đến ngày cuối tháng) hoặc tối đa 365 ngày." | Danh sách giữ nguyên dữ liệu cũ |
| 3 | Lỗi (không hiện toast) | Thiếu từ ngày hoặc đến ngày | (BE) "Thời gian không để trống" | Như trên |
| 4 | Lỗi (không hiện toast) | Ngày không đúng định dạng BE | (BE) "Thời gian không hợp lệ" | Như trên |
| 5 | Lỗi (không hiện toast) | Từ ngày > đến ngày | (BE) "Thời gian từ ngày đến ngày không hợp lệ" | Như trên |
| 6 | Lỗi (không hiện toast) | Lỗi hệ thống/mạng khác khi tải danh sách | Không hiển thị gì (nếu là lỗi chưa bắt: BE "Lỗi hệ thống") | Như trên |
| 7 | Tooltip (rê chuột icon thao tác) | Rê chuột vào icon trên dòng | "Phát hành" · "Sửa" · "Xem hóa đơn" · "Gửi" | — |
| 8 | Tooltip (ô Tên khách hàng) | Rê chuột vào tên khách hàng | Nguyên tên khách hàng | — |
| 9 | Điều hướng (không thông báo) | Vào thẳng URL khi không có quyền `1803` | Không có nội dung | Chuyển về trang chủ |

#### 3.2.2. FR-EI-02 – Xem chi tiết hoá đơn

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Pop-up (modal thông tin) | Bấm dòng hoá đơn | Tiêu đề "Chi tiết hóa đơn - {{code}}" + nhãn trạng thái (ví dụ "Đã phát hành"/"Không xác định") | Mở modal chỉ xem |
| 2 | Thông tin (dòng bảng) | Hoá đơn không có dòng hàng | "Không có dữ liệu" | — |
| 3 | Lỗi (không hiện toast) | Không tìm thấy hoá đơn theo id/công ty | (BE) "Không tìm thấy hóa đon" (HTTP 500; câu gốc có lỗi chính tả "đon") | Modal hiển thị "--" |

#### 3.2.3. FR-EI-03 – Xem hoá đơn (PDF)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Thành công (toast) | Lấy PDF thành công | Tiêu đề "Thông báo": "Gửi dữ liệu thành công" | Mở PDF ở tab mới |
| 2 | Lỗi (không hiện toast) | ikey rỗng | (BE) "EasyInvoice: null" — câu gốc "Ikey không được bỏ trống" viết cứng nên dự kiến không dịch được **[ASSUMPTION]** | Không mở PDF |
| 3 | Lỗi (không hiện toast) | Không tìm thấy hoá đơn trong bảng hoá đơn EasyInvoice | (BE) "EasyInvoice: null" — câu gốc "Không tìm thấy hóa đơn" **[ASSUMPTION]** | Như trên |
| 4 | Lỗi (không hiện toast) | Chưa cấu hình/URL cấu hình EasyInvoice trống hoặc sai | (BE) "EasyInvoice: null" — câu gốc "URL đang bỏ trống" / "URL không hợp lệ" **[ASSUMPTION]** | Như trên |
| 5 | Lỗi (không hiện toast) | Thiếu tài khoản/mật khẩu EasyInvoice | (BE) "Lỗi hệ thống" (câu gốc "Tài khoản không hợp lệ" / "Mật khẩu đang bỏ trống" nhưng là ngoại lệ chung nên BE trả "Lỗi hệ thống") **[ASSUMPTION]** | Như trên |
| 6 | Lỗi (không hiện toast) | Không kết nối được EasyInvoice | (BE) "EasyInvoice: null" — câu gốc "Không thể xem do kết nối đến hệ thống hóa đơn thất bại" **[ASSUMPTION]** | Như trên |
| 7 | Lỗi (không hiện toast) | EasyInvoice trả trạng thái khác 200 / thân rỗng | (BE) "Lỗi hệ thống" — câu gốc "Trạng thái trả về không thành công" / "Kết quả trả về đang bỏ trống" **[ASSUMPTION]** | Như trên |
| 8 | Lỗi (không hiện toast) | Lỗi trả về từ dịch vụ ngoài NGP/VTE/MOBI | Không liệt kê được — nằm trong thư viện tích hợp chưa đọc | — |

#### 3.2.4. FR-EI-04 – Phát hành 1 hoá đơn

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Xác nhận (pop-up) | Bấm icon "Phát hành" | Tiêu đề "Phát hành hóa đơn": "Bạn có chắc chắn muốn phát hành hóa đơn này không?" · nút "Hủy bỏ" / "Phát hành" | "Phát hành" → gọi API; "Hủy bỏ" → đóng |
| 2 | Thành công (toast) | BE trả `status=true` | "Gửi dữ liệu thành công" (không tiêu đề; nội dung = `reason` BE trả, đã dịch từ mã SUCCESS_SEND_DETAIL) | Đóng pop-up, tải lại danh sách |
| 3 | Thành công giả (toast) | Hoá đơn bị BE loại (mẫu số/trạng thái) hoặc không tìm thấy trong bảng hoá đơn EasyPOS | Cũng "Gửi dữ liệu thành công" | Danh sách tải lại, hoá đơn vẫn "chưa phát hành" |
| 4 | Lỗi nội bộ (không hiện) | Mẫu số trống | (lưu vào hoá đơn) "Mẫu số hóa đơn để trống, cập nhật lại mẫu số để phát hành hóa đơn" | Không thông báo |
| 5 | Lỗi nội bộ (không hiện) | Mẫu số khác năm hiện tại (không phải VTE) | (lưu vào hoá đơn) "Mẫu số hóa đơn khác năm hiện tại, cập nhật lại mẫu số để phát hành hóa đơn" | Không thông báo |
| 6 | Lỗi nội bộ (không hiện) | Kết quả CQT khác trống/0 | "Trạng thái hóa đơn không hợp lệ" (ghi chú trong kết quả BE — câu viết cứng, không có trong bản dịch) | Không thông báo |
| 7 | Lỗi nội bộ (không hiện) | Loại tác vụ không xác định | (BE) "Loại nhật ký không được để trống" | Không thông báo (bị nuốt) |
| 8 | Lỗi (toast chung) | Lỗi mạng, quá nhiều yêu cầu, phiên hết hạn, lỗi hệ thống | Xem FR-EI-08 | — |

#### 3.2.5. FR-EI-05 – Sửa hoá đơn

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Cảnh báo (validate) | Bấm "Cập nhật" khi chưa chọn mẫu số | "Vui lòng chọn mẫu số hóa đơn!" (dưới ô chọn, ô đỏ; không toast) | Chặn gửi |
| 2 | Cảnh báo (pop-up) | Tổng tiền thanh toán = 0 | Tiêu đề "Cảnh báo!": "Hóa đơn chưa có giá trị [Tổng tiền thanh toán]. Bạn có muốn tiếp tục lưu hóa đơn không?" · nút "Quay lại" / "Đồng ý" (chữ viết cứng trong giao diện, không qua i18n) | "Đồng ý" → gọi API; "Quay lại" → đóng pop-up |
| 3 | Thành công (toast) | Cập nhật thành công | "Cập nhật hóa đơn thành công" (không tiêu đề) | Đóng modal, tải lại danh sách |
| 4 | Lỗi (toast, BE 400) | `id` URL khác `id` trong dữ liệu gửi | "ID không hợp lệ" | Dừng |
| 5 | Lỗi (toast, BE 400) | Không tìm thấy hoá đơn cùng id/công ty | "Không tìm thấy hóa đon" (câu gốc lỗi chính tả "đon") | Dừng |
| 6 | Lỗi (toast, BE 500) | Dịch vụ hoá đơn cho biết hoá đơn đã tồn tại/phát hành | "Hóa đơn đã phát hành, không thể sửa thông tin" | Dừng |
| 7 | Lỗi (toast, BE 400) | Khách hàng không tồn tại/đã ngừng | "Không tìm thấy thông tin khách hàng" | Dừng |
| 8 | Lỗi (toast, BE 400) | Ngày hoá đơn > hiện tại | "Ngày hóa đơn không được lớn hơn ngày hiện tại" | Dừng |
| 9 | Lỗi (không hiện toast) | Tải chi tiết hoá đơn trước khi mở modal lỗi | (BE) "Không tìm thấy hóa đon" | Không mở modal |
| 10 | Lỗi (toast chung) | Lỗi mạng, quá nhiều yêu cầu, phiên hết hạn… | Xem FR-EI-08 | — |

#### 3.2.6. FR-EI-06 – Gửi hoá đơn qua email

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Pop-up (modal nhập) | Bấm icon "Gửi" | Tiêu đề "Gửi mail"; ô "Email"; nút "Hủy bỏ"/"Gửi" | — |
| 2 | Thành công (toast) | Gửi thành công | "Gửi dữ liệu thành công" (không tiêu đề; = `message[0].message`) | — |
| 3 | Lỗi (toast, BE 400) | Email rỗng/thiếu | "Email không được để trống" | Không gửi |
| 4 | Lỗi (toast, BE 400) | Thiếu id hoá đơn trong request | "Không tìm thấy id đơn hàng" (câu gốc dùng chung với đơn hàng) | Không gửi |
| 5 | Lỗi (toast, BE 400) | Thiếu ikey | "Ikey hóa đơn không được bỏ trống" | Không gửi |
| 6 | Lỗi (toast, BE 400) | Email trùng nhau | "Không được nhập trùng email" | Không gửi |
| 7 | Lỗi (toast, BE 500) | Email sai định dạng | "EasyInvoice: Email không hợp lệ" | Không gửi |
| 8 | Lỗi (toast, BE 400) | Hơn 5 email | "Số lượng mail tối đa" | Không gửi |
| 9 | Lỗi (toast, BE 500) | Không tìm thấy hoá đơn theo id ở bảng hoá đơn EasyPOS | "EasyInvoice: null" — câu gốc "Không tìm thấy hóa đơn" viết cứng **[ASSUMPTION]** | Không gửi |
| 10 | Lỗi (toast, BE 500) | Chưa cấu hình/URL EasyInvoice sai | "EasyInvoice: null" — câu gốc "URL đang bỏ trống" / "URL không hợp lệ" **[ASSUMPTION]** | Không gửi |
| 11 | Lỗi (toast, BE) | Thiếu tài khoản/mật khẩu EasyInvoice | "Lỗi hệ thống" — câu gốc "Tài khoản không hợp lệ" / "Mật khẩu đang bỏ trống" **[ASSUMPTION]** | Không gửi |
| 12 | Lỗi (toast, BE 500) | Gửi đến EasyInvoice thất bại | "EasyInvoice: null" — câu gốc "Gửi mail đến hệ thống hóa đơn thất bại" **[ASSUMPTION]** | Có thể đã gửi một phần |
| 13 | Lỗi (toast, BE 500) | EasyInvoice trả trạng thái khác 200 / thân rỗng | "EasyInvoice: null" — câu gốc "Trạng thái trả về không thành công" / "Kết quả trả về đang bỏ trống" **[ASSUMPTION]** | Như trên |
| 14 | Lỗi (toast, BE 500) | EasyInvoice báo lỗi phía máy trạm/hệ thống | "EasyInvoice: null" — câu gốc "Lỗi từ máy trạm" / "Lỗi hệ thống" **[ASSUMPTION]** | Như trên |
| 15 | Lỗi (toast chung) | Lỗi mạng, quá nhiều yêu cầu, phiên hết hạn… | Xem FR-EI-08 | — |

> Dòng 4, 5 chỉ phát sinh nếu FE gửi thiếu `invoiceId`/`ikey`; từ màn này gần như không xảy ra.

#### 3.2.7. FR-EI-07 – Lấy dữ liệu hoá đơn từ EasyInvoice

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Pop-up (modal) | Bấm "Lấy dữ liệu hóa đơn" | Tiêu đề "Lấy dữ liệu hóa đơn" | Mở modal |
| 2 | Lỗi (toast) | Bấm "Tìm kiếm" khi chưa có mẫu số | "Mẫu số ký hiệu không được bỏ trống" (không tiêu đề) | Dừng |
| 3 | Thông tin (dòng bảng) | Kết quả tìm rỗng | "Không có dữ liệu" | — |
| 4 | Tooltip | Rê chuột icon chưa đồng bộ | "Đồng bộ dữ liệu" | — |
| 5 | Tooltip | Rê chuột icon đã đồng bộ | "Đã đồng bộ dữ liệu" | — |
| 6 | Thành công (toast) | BE nhận yêu cầu đồng bộ | "Gửi yêu cầu đồng bộ thành công" (không tiêu đề; lấy `message[0].message`) | Đóng modal, tải lại danh sách ngoài |
| 7 | Thành công (không hiện) | Tìm dữ liệu từ EasyInvoice thành công | (BE) "Lấy dữ liệu thành công" — FE không hiển thị | — |
| 8 | Lỗi (toast, BE 400) | Thiếu URL/tài khoản/mật khẩu EasyInvoice | "Thông tin cấu hình EasyInvoice không hợp lệ" | Dừng |
| 9 | Lỗi (toast, BE 500) | EasyInvoice trả lỗi HTTP khi tìm | "Lỗi" (mã ERROR; nội dung lỗi gốc của EasyInvoice bị bỏ — **[ASSUMPTION]** suy ra từ code) | Dừng |
| 10 | Lỗi (toast, BE) | Không kết nối được EasyInvoice (hết thời gian chờ…) | "Lỗi hệ thống" (HTTP 417) **[ASSUMPTION]** | Dừng |
| 11 | Lỗi (toast, BE 400) | Chọn tất cả nhưng thiếu bộ lọc gốc | "Request lấy danh sách trống" | Dừng (gần như không xảy ra từ UI) |
| 12 | Lỗi (toast, BE 400) | Chọn tất cả nhưng tổng số trang < 1 | "Tổng số trang không hợp lệ" | Dừng (gần như không xảy ra từ UI) |
| 13 | Lỗi (toast, BE 400) | Chọn từng dòng nhưng danh sách rỗng | "Danh sách dữ liệu đồng bộ trống" | Dừng (nút "Đồng bộ" đã khoá nên gần như không xảy ra) |
| 14 | Lỗi (toast, BE 400) | Thiếu `comId` | "Id công ty không được bỏ trống" | Dừng (gần như không xảy ra) |
| 15 | Lỗi (pop-up chung, BE 500) | `comId` không thuộc công ty/chi nhánh của người dùng | Pop-up "Đăng nhập thất bại": "Công ty không tồn tại, vui lòng kiểm tra lại tài khoản đăng nhập" (mã `COMPANY_NOT_EXISTS_CODE`, FR-EI-08) | Đăng xuất |
| 16 | Lỗi (không hiện) | Hoá đơn không có dòng hàng khi lưu nền | "Danh sách sản phẩm rỗng" | Hoá đơn bị bỏ qua, không báo |
| 17 | Lỗi (không hiện) | Lỗi khi lưu nền (toàn bộ) | Chỉ ghi log phía BE | Không báo; không có nội dung hiển thị |
| 18 | Lỗi (không hiện toast) | Không tải được danh sách mẫu số | Không có | Ô mẫu số trống |
| 19 | Chữ chết (không hiển thị) | — | "Số hoá đơn được xử lý:" · "Số hoá đơn đã đồng bộ thành công:" · "Số hoá đơn đã đồng bộ không thành công:" · "Ghi chú" | Không có luồng hiển thị (mã chết) |
| 20 | Lỗi (toast chung) | Mạng, 429, phiên hết hạn… | Xem FR-EI-08 | — |

#### 3.2.8. FR-EI-08 – Toast/Pop-up dùng chung (interceptor)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi (toast) | `status=false` ở HTTP 200 / HTTP lỗi (không phải GET) | Tiêu đề "Thông báo": `message[0].message` hoặc mã thô | — |
| 2 | Lỗi (toast) | Mất mạng | "Mất kết nối internet, vui lòng kiểm tra lại đường truyền và thử lại sau." | — |
| 3 | Lỗi (toast) | HTTP 429 | "Bạn đang thực hiện quá nhiều yêu cầu trong thời gian ngắn. Vui lòng thử lại sau." | Chỉ 1 toast cùng lúc |
| 4 | Lỗi (pop-up) | Token hết hạn | Tiêu đề "Đăng nhập thất bại": "Phiên đăng nhập của quý khách đã hết hạn. Quý khách vui lòng đăng nhập lại để tiếp tục sử dụng phần mềm." · nút "Đồng ý" | Đăng xuất, về `/login` |
| 5 | Lỗi (pop-up) | Hết hạn dùng thử | Tiêu đề "Tài khoản hết hạn": "Thời hạn dùng thử của phần mềm ĐÃ HẾT HẠN. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." · nút "Đồng ý" | Đăng xuất |
| 6 | Lỗi (pop-up) | Tài khoản khoá/hết hạn | Tiêu đề "Tài khoản hết hạn": "Tài khoản của bạn đã bị khóa hoặc hết hạn phần mềm. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." · nút "Đồng ý" | Đăng xuất |
| 7 | Lỗi (pop-up) | Chưa thanh toán phí / không có gói | Tiêu đề "Đăng nhập thất bại": "Tài khoản của bạn đã bị khóa do chưa thanh toán phí phần mềm. Để tiếp tục sử dụng, vui lòng liên hệ 190056565 để được hỗ trợ thanh toán. Xin cảm ơn!" · nút "Đồng ý" | Đăng xuất |
| 8 | Lỗi (pop-up) | Công ty/tài khoản/nhân viên không tồn tại | Tiêu đề "Đăng nhập thất bại": "Công ty không tồn tại, vui lòng kiểm tra lại tài khoản đăng nhập" · nút "Đồng ý" | Đăng xuất |
| 9 | Lỗi (toast HTML) | `CANCEL_BILL_CHECK_INVOICE_UNAUTHORIZED` | "Thông tin tài khoản kết nối hóa đơn không hợp lệ. Vui lòng cập nhật để tiếp tục hủy đơn hàng. Tại đây" (tiêu đề "Thông báo", có liên kết) | Liên kết sang Cấu hình hoá đơn |
| 10 | Thông báo (BE, mã chưa dịch ở FE) | `status=false` kèm câu BE | Mã thô nếu BE chưa dịch — các mã của màn này đều đã có bản dịch (xem bảng từng FR) | — |

### 3.3. Phần C — Màn Hóa đơn sàn TMĐT

#### 3.3.1. FR-ECOM-01 – Tra cứu, lọc, chọn hoá đơn, banner cảnh báo

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Cảnh báo (banner) | Có hoá đơn chưa phát hành và hoá đơn lỗi | "{dates} có tổng {n} hóa đơn chưa phát hành và {m} hóa đơn lỗi" (dates: "Ngày dd/MM/yyyy" hoặc "Ngày dd/MM/yyyy và ngày dd/MM/yyyy") | Nhấn banner → lọc tab chưa phát hành theo ngày |
| 2 | Cảnh báo (banner) | Chỉ có hoá đơn lỗi | "{dates} có {m} hóa đơn lỗi" | như trên |
| 3 | Cảnh báo (banner) | Chỉ có hoá đơn chưa phát hành | "{dates} có tổng {n} hóa đơn chưa phát hành" | như trên |
| 4 | Tooltip | Rê chuột vào biểu tượng cảnh báo trên dòng | Nội dung lỗi phát hành của hoá đơn (do BE ghi) | — |
| 5 | Lỗi (không hiện toast) | Tải danh sách / banner / chi tiết lỗi (GET) | Không có nội dung hiển thị | Màn hình giữ dữ liệu cũ |
| 6 | Pop-up cảnh báo cấu hình hoá đơn | Mở trang, cửa hàng đủ điều kiện kiểm tra (FR-ECOM-10) | Xem FR-ECOM-10 | — |

#### 3.3.2. FR-ECOM-02 – Xem chi tiết, xem PDF, gửi mail

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Toast thành công (tiêu đề "Thông báo") | Mở PDF thành công (mỗi lần mở) | "Gửi dữ liệu thành công" (BE trả sai ngữ cảnh) | Mở PDF |
| 2 | Toast AI | Mở PDF lỗi | Nội dung lỗi BE (mặc định "Lỗi" nếu BE không trả nội dung); mã lỗi gắn kèm `INVOICE_ECOMMERCE_VIEW_PDF_ERROR` | Nút "Hỏi trợ lý AI" |
| 3 | Lỗi BE (toast interceptor) | Mở PDF khi hoá đơn thiếu `ikey` / không tìm thấy hoá đơn | "EasyInvoice: Ikey không được bỏ trống" / "EasyInvoice: Không tìm thấy hóa đơn" — GET nên **không** hiện toast tự động, chỉ có Toast AI ở dòng 2 | — |
| 4 | Tooltip (viền đỏ) | Email sai định dạng | "Email không hợp lệ" | Viền đỏ ô nhập |
| 5 | Tooltip (viền đỏ) | Nhập quá 5 email | "Chỉ được tối đa 5 email" | Viền đỏ ô nhập |
| 6 | Tooltip (viền đỏ) | Nhập trùng email | "Không được nhập trùng email" | Viền đỏ ô nhập |
| 7 | Toast thành công | Gửi mail thành công | "Gửi dữ liệu thành công" (từ `message[0].message` BE) | Đóng modal |
| 8 | Toast lỗi BE (400) | Gửi mail trùng email (BE) | "Không được nhập trùng email" | Modal giữ nguyên |
| 9 | Toast lỗi BE (500) | Gửi mail email sai định dạng (EasyInvoice/MOBI) | "EasyInvoice: Email không hợp lệ" | — |
| 10 | Toast lỗi BE (400) | Gửi quá 5 email (BE) | "Chỉ được nhập tối đa 5 email" | — |
| 11 | Toast lỗi BE (500) | Không tìm thấy hoá đơn | "EasyInvoice: Không tìm thấy hóa đơn" | — |
| 12 | Toast lỗi BE (500) | Thiếu cấu hình kết nối hoá đơn | "EasyInvoice: URL đang bỏ trống" / "EasyInvoice: URL không hợp lệ" | — |
| 13 | Toast lỗi BE (417) | Thiếu tài khoản/mật khẩu kết nối hoá đơn, hoặc lỗi khi gọi nhà cung cấp | "EXCEPTION_ERROR" (mã thô — thông điệp cụ thể "Tài khoản không hợp lệ"/"Mật khẩu đang bỏ trống" bị mất vì ngoại lệ chung) | — |
| 14 | Toast lỗi BE (400) | Thiếu dữ liệu bắt buộc trong yêu cầu gửi mail (id hoá đơn, ikey, email) | Chuỗi JSON thô dạng `{"code": "INVOICE_IKEY_NOT_NULL","message": "Ikey hóa đơn không được bỏ trống"}` / "Email không được bỏ trống" [ASSUMPTION: FE không chặn trước nên có thể hiển thị cả chuỗi JSON] | — |

#### 3.3.3. FR-ECOM-03 – Phát hành hoá đơn (1 và hàng loạt)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Pop-up thông báo | Cấu hình ecommerce = "Token – Mới tạo lập" và hoá đơn trạng thái 0 | Tiêu đề "Thông báo": "Quý khách vui lòng lên hóa đơn phát hành hóa đơn để ký gửi thông điệp!" — nút "Hủy" | Đóng, không phát hành |
| 2 | Pop-up xác nhận | Có hoá đơn ngày tạo lập < hôm nay | Tiêu đề "Thông báo": "Tồn tại hóa đơn có ngày tạo lập nhỏ hơn ngày hiện tại. Bạn có muốn chuyển những hóa đơn này về ngày hiện tại không?" — nút "Đồng ý" | Đồng ý → chuyển ngày về hiện tại và tiếp tục |
| 3 | Pop-up xác nhận | Phát hành 1 hoá đơn | Tiêu đề "Phát hành hóa đơn": "Bạn có chắc chắn muốn phát hành hóa đơn này không?" — nút "Phát hành" | Xác nhận → gọi phát hành |
| 4 | Pop-up xác nhận | Phát hành nhiều hoá đơn | Tiêu đề "Phát hành hóa đơn": "Bạn có chắc chắn muốn phát hành những hóa đơn này không?" — nút "Phát hành" | Xác nhận → gọi phát hành |
| 5 | Toast AI | Chưa chọn hoá đơn khi nhấn "Phát hành" | "Vui lòng chọn hóa đơn để phát hành" (mã `INVOICE_ECOMMERCE_SELECTION_REQUIRED`) | — |
| 6 | Toast cảnh báo | Ký token, chọn nhiều hơn 20 hoá đơn | "Vui lòng chọn tối đa 20 hóa đơn để phát hành" | — |
| 7 | Toast AI | Ký token, thiếu chứng thư số / plugin | "Vui lòng cài đặt chứng thư số trước khi phát hành hóa đơn!" | — |
| 8 | Toast thành công | Ký token thành công | "Phát hành hóa đơn thành công" | Tải lại danh sách |
| 9 | Toast thành công | Phát hành 1 hoá đơn (phản hồi `status=true`) | Nội dung = lý do BE trả: "SUCCESS" (mã thô — BE trả mã `SUCCESS` làm lý do, không có bản dịch) | Tải lại danh sách |
| 10 | Modal kết quả | Phát hành hàng loạt xong | Tiêu đề "Kết quả xử lý"; "Số chứng từ được xử lý: {n}", "Số chứng từ xử lý thành công: {n}", "Số chứng từ xử lý không thành công: {n}"; bảng cột Stt, Ngày hóa đơn, Mẫu số hóa đơn, Số hóa đơn, Mã cơ quan thuế, Kết quả CQT, Ghi chú; nút "Thoát" | Đóng modal, tải lại danh sách |
| 11 | Ghi chú dòng lỗi | Hoá đơn đã có kết quả CQT khác 0 | "Trạng thái hóa đơn không hợp lệ" | Dòng nằm trong bảng lỗi |
| 12 | Toast lỗi (interceptor) + Toast AI | BE trả lỗi HTTP khi phát hành | Nội dung lỗi BE (mặc định "Lỗi" nếu rỗng) — **hiện 2 toast** | — |
| 13 | Lỗi BE (417) | BE không tìm thấy danh sách hoá đơn cần phát hành hoặc lỗi hệ thống | "EXCEPTION_ERROR" (mã thô) [ASSUMPTION: theo xử lý ngoại lệ chung của module] | — |

#### 3.3.4. FR-ECOM-04 – Xoá hoá đơn chưa phát hành

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Pop-up xác nhận | Hoá đơn trạng thái rỗng | Tiêu đề "Xóa hóa đơn": "Bạn có chắc chắn muốn xóa hóa đơn này không?" — nút "Xóa hóa đơn" | Xác nhận → gọi xoá |
| 2 | Pop-up xác nhận | Hoá đơn trạng thái 0 (mới tạo lập) | Tiêu đề "Xóa hóa đơn": "Bạn có chắc chắn muốn xóa hóa đơn này không?  Hành động này không thể hoàn tác." — nút "Xóa hóa đơn" | Xác nhận → gọi xoá |
| 3 | Toast thành công | Xoá hoá đơn chưa phát hành thành công | "Xóa hóa đơn thành công" | Tải lại danh sách |
| 4 | Toast thành công | Xoá hoá đơn mới tạo lập (EI) thành công | "Xoá hoá đơn mới tạo lập thành công" | Tạo tác vụ xoá; tải lại danh sách |
| 5 | Toast lỗi BE (404) | Hoá đơn không tồn tại | "Hoá đơn không tồn tại" | — |
| 6 | Toast lỗi BE (404) | Hoá đơn không được phép xoá | "Hóa đơn không được xóa" | — |
| 7 | Toast lỗi BE (417/500) | Xoá dữ liệu / tạo tác vụ thất bại | "Failed to delete invoice and related data" / "Failed to create remove unsigned invoice task" [ASSUMPTION: cách trả HTTP chưa xác minh] | — |

#### 3.3.5. FR-ECOM-05 – Xuất Excel

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Toast lỗi BE (400) | Xuất "Hóa đơn" hoặc "Chi tiết hoá đơn" nhưng BE không có dữ liệu | "Không tìm thấy dữ liệu" | Không tải file |
| 2 | Toast lỗi (interceptor) | Mất mạng / bị chặn quá nhiều yêu cầu | Xem FR-ECOM-10 | — |
| 3 | Không có thông báo | Xuất thành công | — | Tải file |

#### 3.3.6. FR-ECOM-06 – Sửa hoá đơn sàn

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Toast lỗi (tiêu đề "Thông báo") | Hoá đơn một thuế nhưng sản phẩm có thuế suất khác nhau | "Thuế sản phẩm không hợp lệ" | Dừng |
| 2 | Toast lỗi | Mã số thuế quá 14 ký tự | "Mã số thuế tối đa là 14 ký tự" | Dừng |
| 3 | Toast lỗi | Có mã số thuế nhưng thiếu địa chỉ | "Địa chỉ không được để trống" | Dừng |
| 4 | Toast lỗi | Thiếu ngày tạo hoá đơn | "Ngày tạo hóa đơn được để trống" (nguyên văn nguồn, thiếu chữ "không") | Dừng |
| 5 | Toast lỗi | Thiếu phương thức thanh toán | "Phương thức thanh toán không được để trống" | Dừng |
| 6 | Toast lỗi | Không có sản phẩm | "Phải có ít nhất 1 sản phẩm trong hóa đơn" | Dừng |
| 7 | Toast lỗi | Thiếu tên sản phẩm | "Tên sản phẩm không được để trống" | Dừng |
| 8 | Toast lỗi | Thiếu tính chất sản phẩm | "Tính chất sản phẩm không được để trống" | Dừng |
| 9 | Toast lỗi | Thiếu số lượng | "Số lượng sản phẩm không được để trống." | Dừng |
| 10 | Toast lỗi | Thiếu đơn giá | "Đơn giá sản phẩm không được để trống." | Dừng |
| 11 | Toast lỗi | Loại hoá đơn ≠ bán hàng và thiếu thuế sản phẩm | "Thuế sản phẩm không được để trống" | Dừng |
| 12 | Toast lỗi | Xoá dòng sản phẩm cuối cùng | "Không thể xóa sản phẩm cuối cùng" | Không xoá |
| 13 | Pop-up xác nhận | Xoá một dòng sản phẩm | Tiêu đề "Cảnh báo xóa sản phẩm": "Bạn có chắc muốn xóa sản phẩm này?" — nút "Xác nhận", "Hủy bỏ" | Xác nhận → xoá dòng |
| 14 | Pop-up xác nhận | Tổng tiền thanh toán = 0 | Tiêu đề "Xác nhận sửa hoá đơn": "Hóa đơn chưa có giá trị [Tổng tiền thanh toán]. Bạn có muốn tiếp tục sửa hóa đơn không?" | Xác nhận → tiếp tục lưu |
| 15 | Pop-up xác nhận | Có thêm sản phẩm mới vào hoá đơn | Tiêu đề "Xác nhận sửa hoá đơn": "Bạn đã thực hiện thay đổi sản phẩm trong đơn hàng. Vui lòng kiểm tra lại thông tin sản phẩm và giá trị đơn hàng trước khi xác nhận để đảm bảo tính chính xác." + ghi chú "Lưu ý: Bạn sẽ chịu trách nhiệm với cơ quan thuế về các thay đổi này." | Xác nhận → tiếp tục lưu |
| 16 | Toast thành công | Cập nhật thành công | "Lưu dữ liệu thành công!" (lý do do BE trả) | Quay lại danh sách |
| 17 | Pop-up cảnh báo | Rời trang khi dữ liệu đã thay đổi | Tiêu đề "Cảnh báo": "Dữ liệu đã bị thay đổi, bạn có muốn lưu lại?" — nút "Hủy bỏ", "Đồng ý" | Đồng ý → lưu; Hủy bỏ → vẫn rời trang |
| 18 | Toast lỗi BE (400, mã thô) | Hoá đơn một thuế nhưng thuế sản phẩm khác nhau (BE) | "Thuế sản phẩm không hợp lệ" (mã = chính câu này; trả HTTP 404 theo xử lý ngoại lệ của module) | — |
| 19 | Toast lỗi BE (404) | Không tìm thấy hoá đơn | "Hoá đơn không tồn tại" | — |

#### 3.3.7. FR-ECOM-07 – Xuất hoá đơn từ đơn hàng sàn

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Toast lỗi (tiêu đề "Thông báo") | Thiếu tên người mua và tên đơn vị | "Tên người mua hoặc tên đơn vị không được để trống" | Không gửi |
| 2 | Toast lỗi | Có mã số thuế nhưng thiếu địa chỉ | "Địa chỉ không được để trống" | như trên |
| 3 | Toast lỗi | Thiếu ngày tạo hoá đơn | "Ngày tạo hóa đơn được để trống" (nguyên văn nguồn, thiếu chữ "không") | như trên |
| 4 | Toast lỗi | Thiếu phương thức thanh toán | "Phương thức thanh toán không được để trống" | như trên |
| 5 | Toast lỗi | Không có sản phẩm | "Phải có ít nhất 1 sản phẩm trong hóa đơn" | như trên |
| 6 | Toast lỗi | Thiếu tên sản phẩm | "Tên sản phẩm không được để trống" | như trên |
| 7 | Toast lỗi | Thiếu tính chất sản phẩm | "Tính chất sản phẩm không được để trống" | như trên |
| 8 | Toast lỗi | Thiếu số lượng | "Số lượng sản phẩm không được để trống." | như trên |
| 9 | Toast lỗi | Thiếu đơn giá | "Đơn giá sản phẩm không được để trống." | như trên |
| 10 | Toast lỗi | Loại hoá đơn GTGT nhiều thuế, thiếu thuế sản phẩm | "Thuế sản phẩm không được để trống" | như trên |
| 11 | Toast lỗi | Mã số thuế quá 14 ký tự | "Mã số thuế tối đa là 14 ký tự" | như trên |
| 12 | Toast lỗi | Xoá dòng sản phẩm cuối cùng | "Không thể xóa sản phẩm cuối cùng" | Không xoá |
| 13 | Pop-up xác nhận | Xoá một dòng sản phẩm (web) | Tiêu đề "Cảnh báo xóa sản phẩm": "Bạn có chắc muốn xóa sản phẩm này?" — nút "Xác nhận", "Hủy bỏ" | Xác nhận → xoá dòng |
| 14 | Pop-up xác nhận (mobile) | Xoá sản phẩm trên mobile | `Bạn có muốn xoá sản phẩm "<tên sản phẩm>" không?` — nút "Hủy", "Xóa" (hard-code) | Xác nhận → xoá dòng |
| 15 | Modal thông báo (hard-code) | Cấu hình gian hàng không đặt "không hỏi lại"; đơn có sản phẩm chưa ghép cặp (đơn không từ hoá đơn) | Tiêu đề "Thông báo": "Hóa đơn có chứa Sản phẩm chưa được ghép cặp"; bảng sản phẩm; chữ đỏ "Nếu tiếp tục xuất hóa đơn thì các sản phẩm chưa được ghép cặp sẽ được lấy theo sàn"; nút "Đi đến ghép cặp" / "Tiếp tục xuất hóa đơn" | "Đi đến ghép cặp" → đóng modal và chuyển màn ghép cặp sản phẩm; "Tiếp tục xuất hóa đơn" → gửi xuất |
| 16 | Modal thông báo (hard-code) | Như trên, đơn lấy sản phẩm theo sàn | Tiêu đề "Thông báo": "Sản phẩm đang được lấy theo sàn" — nút "Hủy" / "Tiếp tục" | "Tiếp tục" → gửi xuất |
| 17 | Modal thông báo (hard-code) | Như trên, đơn lấy sản phẩm theo danh mục POS | Tiêu đề "Thông báo": "Sản phẩm đang được lấy theo danh mục POS" — nút "Hủy" / "Tiếp tục" | "Tiếp tục" → gửi xuất |
| 18 | Pop-up xác nhận | Tổng tiền thanh toán = 0 | Tiêu đề "Xác nhận xuất hóa đơn": "Hóa đơn chưa có giá trị [Tổng tiền thanh toán]. Bạn có muốn tiếp tục xuất hóa đơn không?" | Xác nhận → tiếp tục |
| 19 | Pop-up xác nhận | Tổng tiền hoá đơn lệch tổng tiền đơn hàng gốc | Tiêu đề "Xác nhận xuất hóa đơn": "Vui lòng kiểm tra lại chi tiết tiền thanh toán." | Xác nhận → tiếp tục |
| 20 | Pop-up xác nhận | Có sản phẩm thêm thủ công | Tiêu đề "Xác nhận xuất hóa đơn": "Bạn đã thực hiện thay đổi sản phẩm trong đơn hàng. Vui lòng kiểm tra lại thông tin sản phẩm và giá trị đơn hàng trước khi xác nhận để đảm bảo tính chính xác." + ghi chú "Bạn sẽ chịu trách nhiệm với cơ quan thuế về các thay đổi này." | Xác nhận → tiếp tục |
| 21 | Toast thành công | Xuất hoá đơn thành công | "Xuất hóa đơn thành công." (tiêu đề "Thông báo") | Đóng modal, tải lại danh sách đơn |
| 22 | Toast AI + toast interceptor | BE trả `status=false` | Nội dung lỗi BE (hiện 2 toast) | Modal giữ nguyên |
| 23 | Toast AI | BE trả lỗi HTTP | Nội dung lỗi BE; mặc định "Lỗi" | Modal giữ nguyên |
| 24 | Lỗi BE (400) | Tên sản phẩm chứa emoji | "Tên sản phẩm có chứa emoji không được hỗ trợ khi phát hành hóa đơn. Vui lòng xóa emoji khỏi tên sản phẩm rồi thử lại." | — |
| 25 | Lỗi BE (400) | Hoá đơn gốc chưa hợp lệ khi tạo hoá đơn điều chỉnh (đơn trả hàng) | "Hóa đơn gốc phải hợp lệ trước khi tạo hóa đơn điều chỉnh" | — |
| 26 | Lỗi BE (400) | Đơn đang được xử lý phát hành (khoá 30 giây) | "Đơn hàng đang được xử lý phát hành hóa đơn, vui lòng đợi giây lát." | — |
| 27 | Lỗi BE (400) | Đơn đã có hoá đơn | "Hóa đơn đã tồn tại" | — |
| 28 | Lỗi BE (400) | Thiếu người mua và tên đơn vị | "Tên đơn vị hoặc người mua không để trống" | — |
| 29 | Lỗi BE (404) | Không tìm thấy / khách hàng ngừng hoạt động | "Không tìm thấy thông tin người mua" | — |
| 30 | Lỗi BE (400) | Có mã số thuế, thiếu địa chỉ người mua | "Địa chỉ người mua không để trống" | — |
| 31 | Lỗi BE (400) | Cửa hàng chưa kết nối hoá đơn điện tử (không có mẫu số) | "Vui lòng kết nối HDDT để thực hiện tác vụ" | — |
| 32 | Lỗi BE (417) | Không tìm thấy đơn hàng; trạng thái đơn hàng không hợp lệ | "EXCEPTION_ERROR" (mã thô; thông điệp cụ thể "Trạng thái đơn hàng không hợp lệ, stauts: …" bị mất vì ngoại lệ chung) | — |
| 33 | Lỗi BE (400) | Thiếu mã đơn hàng / FKey trong yêu cầu | "Danh sách Code đơn hàng trống" / "FKey không để trống" [ASSUMPTION: có thể hiển thị cả chuỗi JSON thô nếu FE không chặn trước] | — |

#### 3.3.8. FR-ECOM-08 – Gửi thông báo sai sót hoá đơn

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Toast lỗi | Chưa có thời gian | "Thời gian không để trống" | Không gửi |
| 2 | Toast lỗi | Chưa chọn tỉnh/thành | "Tỉnh/thành không để trống" | Không gửi |
| 3 | Toast lỗi | Tỉnh/thành không thuộc danh sách | "Tỉnh/thành không hợp lệ" | Không gửi |
| 4 | Toast lỗi | Chưa nhập lý do | "Nội dung lý do không để trống" | Không gửi |
| 5 | Toast thành công | Gửi thành công | "Gửi thông báo sai sót thành công" | Modal đã đóng |
| 6 | Toast lỗi BE (400) | BE: tỉnh/thành không hợp lệ | "Tỉnh/thành không hợp lệ" | — |
| 7 | Toast lỗi BE (400) | BE: ngày tạo lập sai định dạng | "Thời gian không hợp lệ" | — |
| 8 | Toast lỗi BE (404, mã thô) | BE: số đơn hàng không khớp | "BILLS_INVALID" (mã thô — BE truyền ngược tham số nên chữ "Danh sách đơn hàng không hợp lệ" không được hiển thị) | — |
| 9 | Toast lỗi BE (404) | BE: đơn chưa có hoá đơn | "Hoá đơn không tồn tại" | — |
| 10 | Toast lỗi BE (400) | BE: không có hoá đơn nào đã phát hành và hợp lệ | "Trạng thái hóa đơn không hợp lệ" | — |
| 11 | Toast lỗi (interceptor, HTTP 200 `status=false`) | BE: tạo tác vụ thất bại | "Gửi dữ liệu thất bại" | — |
| 12 | Toast lỗi BE (400) | BE: thiếu dữ liệu bắt buộc (id công ty, id đơn, tỉnh, ngày tạo lập, lý do, phương thức thanh toán) | Các câu: "Id công ty không để trống", "ID đơn hàng trống", "Tỉnh/thành không để trống", "Ngày tạo lập không để trống", "Nội dung lý do không để trống", "Hình thức thanh toán không được bỏ trống" — [ASSUMPTION: có thể hiển thị cả chuỗi JSON thô `{"code": …,"message": …}`; "Hình thức thanh toán" bắt buộc ở BE nhưng modal FE không có ô này — cần xác minh FE có gửi hay không] | — |

#### 3.3.9. FR-ECOM-09 – Cấu hình phát hành hoá đơn của gian hàng

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Toast cảnh báo | Chọn giờ phát hành trùng giờ của cửa hàng | "Không được trùng với thời gian phát hành hóa đơn" | [ASSUMPTION: bỏ giờ vừa chọn] |
| 2 | Toast cảnh báo | Chưa chọn trạng thái đơn tạo hoá đơn | "Vui lòng chọn trạng thái đơn hàng tạo hóa đơn" | Không lưu |
| 3 | Toast cảnh báo | Tự động theo giờ nhưng chưa chọn giờ | "Lỗi thời gian tự động tạo hóa đơn" | Không lưu |
| 4 | Toast cảnh báo | Loại hình phát hành theo giờ nhưng chưa chọn giờ | "Lỗi thời gian phát hành hóa đơn" | Không lưu |
| 5 | Toast cảnh báo | Giờ phát hành trùng giờ tự động tạo | "Lỗi thời gian phát hành hóa đơn trùng thời gian tự động tạo hóa đơn" | Không lưu |
| 6 | Toast cảnh báo | Chưa chọn loại hình hoá đơn | "Vui lòng chọn loại hình hóa đơn" | Không lưu |
| 7 | Toast cảnh báo | Hoá đơn một thuế thiếu thuế suất | "Thuế xuất không được để trống" (nguyên văn nguồn, sai chính tả) | Không lưu |
| 8 | Toast cảnh báo | Chưa chọn đơn giá | "Vui lòng chọn đơn giá" | Không lưu |
| 9 | Toast cảnh báo | Chưa chọn khách hàng | "Vui lòng chọn khách hàng" | Không lưu |
| 10 | Toast cảnh báo | Chưa chọn hình thức thanh toán | "Vui lòng chọn hình thức thanh toán" | Không lưu |
| 11 | Toast cảnh báo | Chọn "khác" nhưng chưa nhập | "Vui lòng nhập hình thức thanh toán khác" | Không lưu |
| 12 | Toast cảnh báo | Chưa chọn loại chiết khấu | "Loại chiết khấu không được để trống" | Không lưu |
| 13 | Toast cảnh báo | Chưa nhập giá trị chiết khấu sản phẩm | "Giá trị chiết khấu sản phẩm không được để trống" | Không lưu |
| 14 | Toast cảnh báo | Chưa nhập phí vận chuyển | "Phí vận chuyển không được để trống" | Không lưu |
| 15 | Toast cảnh báo (màn cha) | Tự động tạo ≠ Thủ công, hoá đơn một thuế, chưa chọn công thức đơn giá | "Không thể chọn tạo đơn hàng tự động. Để tạo đơn hàng, Đơn giá sản phẩm trước thuế vui lòng chọn tính toán theo công thức để đảm bảo hóa đơn chính xác!" | Không lưu |
| 16 | Toast cảnh báo (màn cha) | Tự động tạo ≠ Thủ công, hoá đơn nhiều thuế | "Không thể chọn tạo đơn hàng tự động do chưa có thông tin thuế của sản phẩm!" | Không lưu |
| 17 | Toast cảnh báo (màn cha) | Tắt cả hai thuộc tính tên sản phẩm | "Vui lòng chọn ít nhất 1 trong 2 thuộc tính tên sản phẩm (Tên sản phẩm chính hoặc Tên biến thể)" | Không lưu |
| 18 | Toast thành công | Lưu thành công | Nội dung `message[0].message` do BE trả — **không tra được nguyên văn** (chưa đọc BE lưu cấu hình) | — |
| 19 | Pop-up cảnh báo | Chuyển tab / rời màn khi đã đổi dữ liệu | Tiêu đề "Cảnh báo": "Dữ liệu đã bị thay đổi, bạn có muốn lưu lại?" — nút "Hủy bỏ", "Đồng ý" | Đồng ý → lưu |
| 20 | Toast lỗi (interceptor) | BE từ chối lưu | Nội dung lỗi BE — **không tra được nguyên văn** (chưa đọc BE lưu cấu hình) | — |

#### 3.3.10. FR-ECOM-10 – Toast/Pop-up dùng chung (cảnh báo cấu hình hoá đơn, interceptor, toast AI)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Pop-up cảnh báo | Có cảnh báo cấu hình hoá đơn | Tiêu đề "Cảnh báo cấu hình hóa đơn"; lưu ý "Vui lòng xử lý toàn bộ cảnh báo trong vòng 12 giờ. Nếu quá thời hạn, hệ thống sẽ tự động khóa tính năng tạo đơn hàng." hoặc "Lưu ý: Quý khách cần xử lý toàn bộ cảnh báo trước {time} ngày {date} để đảm bảo tính năng tạo đơn hàng không bị gián đoạn. Sau thời hạn trên, hệ thống sẽ tự động khóa tính năng này."; nút "Để sau", "Kiểm tra lại" (khi có cảnh báo cấu hình → chuyển màn cấu hình ecommerce), "Xác nhận" | Đóng / chuyển màn |
| 2 | Cảnh báo (mục trong pop-up) | Tài khoản kết nối hoá đơn sai/hết hiệu lực | "Tài khoản kết nối hóa đơn không đúng" — "Tài khoản kết nối hóa đơn chưa hợp lệ hoặc đã hết hiệu lực. Bạn cập nhật lại thông tin kết nối để tiếp tục phát hành hóa đơn và đồng bộ trạng thái hóa đơn." — nút "Cập nhật ngay" | Chuyển màn cấu hình hoá đơn |
| 3 | Cảnh báo (mục) | Loại hình phát hành không hỗ trợ khi ký token | "Loại hình phát hành hóa đơn không được hỗ trợ" — "Loại hình phát hành hóa đơn {method} không được hỗ trợ khi chọn ký token trên hệ thống hóa đơn. Bạn cần cập nhật lại Loại hình phát hành hóa đơn hoặc chọn lại loại ký trên trang hóa đơn EasyInvoice" — nút "Cập nhật loại hình" | Chuyển màn cấu hình ecommerce |
| 4 | Cảnh báo (mục) | Chứng thư số không hợp lệ | "Chứng thư số không hợp lệ" — "Chứng thư số không hợp lệ, bạn cần đăng ký lại hoặc chọn chứng thư số hợp lệ trên trang EasyInvoice" — nút "Mở EasyInvoice" | Mở EasyInvoice ở tab mới |
| 5 | Cảnh báo (mục) | Chứng thư số hết hạn | "Chứng thư số hết hạn" (tiêu đề và mô tả cùng chữ) | — |
| 6 | Cảnh báo (mục) | Lỗi chứng thư số khác | Tiêu đề = thông điệp lỗi do dịch vụ hoá đơn trả (không cố định) | — |
| 7 | Cảnh báo (mục) | Lỗi mẫu số | Tiêu đề = thông điệp lỗi do dịch vụ trả; "Cập nhật mẫu số hoá đơn đang dùng." — nút "Cập nhật mẫu số" | Chuyển màn cấu hình |
| 8 | Cảnh báo (mục) | Hết số lượng hoá đơn | "Gói hóa đơn đã hết số lượng" — "Gia hạn gói để tiếp tục phát hành hóa đơn." | — |
| 9 | Cảnh báo (mục) | Cấu hình thiếu / bị chặn | "Cấu hình hóa đơn chưa đầy đủ hoặc đã bị chặn phát hành hóa đơn" — "Cấu hình hóa đơn chưa đầy đủ hoặc đã bị chặn phát hành hóa đơn, vui lòng kiểm tra và cập nhật lại thông tin." | — |
| 10 | Toast lỗi | Mất mạng khi POST/PUT/DELETE/PATCH | "Mất kết nối internet, vui lòng kiểm tra lại đường truyền và thử lại sau." | — |
| 11 | Toast lỗi | HTTP 429 | "Bạn đang thực hiện quá nhiều yêu cầu trong thời gian ngắn. Vui lòng thử lại sau." | Chỉ hiện một toast |
| 12 | Toast lỗi có liên kết | Lỗi `CANCEL_BILL_CHECK_INVOICE_UNAUTHORIZED` | "Thông tin tài khoản kết nối hóa đơn không hợp lệ. Vui lòng cập nhật để tiếp tục hủy đơn hàng." + liên kết "Tại đây" | Chuyển cấu hình |
| 13 | Pop-up | Phiên đăng nhập hết hạn | Tiêu đề "Đăng nhập thất bại": "Phiên đăng nhập của quý khách đã hết hạn. Quý khách vui lòng đăng nhập lại để tiếp tục sử dụng phần mềm." | Về màn đăng nhập |
| 14 | Pop-up | Dùng thử hết hạn | "Thời hạn dùng thử của phần mềm ĐÃ HẾT HẠN. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." | — |
| 15 | Pop-up | Tài khoản bị khoá / hết hạn | "Tài khoản của bạn đã bị khóa hoặc hết hạn phần mềm. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." | — |
| 16 | Pop-up | Chưa thanh toán phí | "Tài khoản của bạn đã bị khóa do chưa thanh toán phí phần mềm. Để tiếp tục sử dụng, vui lòng liên hệ 190056565 để được hỗ trợ thanh toán. Xin cảm ơn!" | — |
| 17 | Pop-up | Công ty bị xoá | "Công ty không tồn tại, vui lòng kiểm tra lại tài khoản đăng nhập" | — |
| 18 | Toast lỗi | Gói dịch vụ không hỗ trợ sàn TMĐT | "Chức năng liên quan đến sàn TMĐT không được hỗ trợ trong gói dịch vụ hiện tại của bạn. Vui lòng nâng cấp gói để sử dụng." | — |
| 19 | Toast lỗi (interceptor) | Mọi lỗi POST/PUT/DELETE khác | Tiêu đề "Thông báo"; nội dung = thông điệp BE hoặc mã thô | — |
| 20 | Toast AI | Lỗi được màn bắt riêng (xem các FR) | Nội dung lỗi; nút "Hỏi trợ lý AI" | Mở chatbot kèm mã lỗi |
| 21 | Toast lỗi kết nối gian hàng | Gian hàng hết hạn kết nối | "Gian hàng {{ shopName }} đang hết hạn kết nối, vui lòng kết nối lại." | [ASSUMPTION: chỉ đọc nguồn chuỗi; chưa xác định có hiện ở các màn hoá đơn sàn] |

### 3.4. Phần D — Màn Cấu hình hóa đơn

#### 3.4.1. FR-CFG-01 – Khung màn hình & điều hướng tab

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-E | Đổi tab khi cờ cần cấu hình bật | Vui lòng cấu hình thông tin hóa đơn! | Giữ nguyên tab |
| 2 | Toast-E | Rời route khi cờ bật | Vui lòng cấu hình thông tin hóa đơn! | Chặn rời |
| 3 | Popup (đã comment, không chạy) | Đổi tab khi dữ liệu thay đổi | Tiêu đề "Dữ liệu thay đổi"; "Dữ liệu đã bị thay đổi, bạn có muốn lưu lại?"; nút "Cập nhật" | Không chạy - chỉ ghi nhận |

#### 3.4.2. FR-CFG-02 – Kết nối tài khoản HĐĐT (EI/NGP/VTE/MOBI)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-E | Chưa chọn hệ thống | Vui lòng chọn hệ thống hóa đơn! | Không gọi BE |
| 2 | Toast-E | Thiếu đường dẫn (non-VTE) | Vui lòng nhập đường dẫn! | Không gọi BE |
| 3 | Toast-E | Thiếu tài khoản | Vui lòng nhập tài khoản! | Không gọi BE |
| 4 | Toast-E | Thiếu mật khẩu | Vui lòng nhập mật khẩu! | Không gọi BE |
| 5 | Toast-S | Kết nối thành công | Cập nhật thông tin thành công! | Trạng thái Đăng nhập thành công |
| 6 | Toast-E (interceptor) | BE lỗi URL | Đường dẫn không đúng định dạng. | loginStatus = thất bại |
| 7 | Toast-E (interceptor) | BE sai tên miền hệ thống | Cấu hình đến hệ thống Hóa đơn điện tử không chính xác (sai hệ thống) | loginStatus = thất bại |
| 8 | Toast-E (interceptor) | Đăng nhập nhà cung cấp lỗi / VTE lấy token lỗi | Đăng nhập hệ thống hóa đơn điện tử thất bại | loginStatus = thất bại |
| 9 | Toast-E (interceptor) | EI/NGP trả thông điệp thô | `{thông điệp của nhà cung cấp}` | loginStatus = thất bại |
| 10 | Toast-E (interceptor) | Công ty không tồn tại | Công ty không tồn tại | - |
| 11 | Popup | Tài khoản mới kết nối | Xem FR-CFG-06 | Reset cấu hình |

#### 3.4.3. FR-CFG-03 – Huỷ liên kết tài khoản HĐĐT

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Popup | Bấm Xóa liên kết | Thông báo / Bạn có chắc chắn muốn hủy liên kết hóa đơn? / Hủy - Xóa | Xóa: gọi BE |
| 2 | Toast-S | Huỷ thành công | Cập nhật thông tin thành công! | Làm sạch form |
| 3 | Toast-E (interceptor) | Công ty không tồn tại | Công ty không tồn tại | - |

#### 3.4.4. FR-CFG-04 – Cấu hình thông tin hoá đơn

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-E (có tiêu đề Thông báo) | Chọn mẫu số không hợp lệ | Mẫu số không hợp lệ. Vui lòng cập nhật Cấu hình hóa đơn điện tử | Xoá lựa chọn |
| 2 | Inline | Ký hiệu trống (VTE) | Ký hiệu không được bỏ trống | Chặn lưu |
| 3 | Inline | Mẫu số trống | Mẫu số ký hiệu không được bỏ trống | Chặn lưu |
| 4 | Inline | Loại hình hoá đơn trống | Loại hình hoá đơn không được bỏ trống | Chặn lưu |
| 5 | Inline | VAT trống | Giá trị phần trăm thuế GTGT không được bỏ trống | Chặn lưu |
| 6 | Inline | VAT không tìm thấy | Giá trị không hợp lệ | - |
| 7 | Inline | Phát hành trống | Loại hình phát hành hóa đơn không được bỏ trống | Chặn lưu |
| 8 | Inline | Thời gian trống | Thời gian không để trống | Chặn lưu |
| 9 | Popup | Click loại hình phát hành bị khoá | Thông báo / Loại hình phát hành hóa đơn không được phép sửa. Vui lòng liên hệ hỗ trợ / nút "Xác nhận" (ẩn "Hủy") | Đóng |
| 10 | Toast-E | Hủy khi cờ bắt buộc bật | Vui lòng cấu hình thông tin hóa đơn! | Không thoát chế độ sửa |
| 11 | Toast-S | Lưu thành công | Cập nhật thông tin thành công! | Tắt cờ bắt buộc |
| 12 | Toast-E (interceptor) | BE: VAT trống | Thuế xuất không được để trống | - |
| 13 | Toast-E (interceptor) | BE: thời gian trống | Thời gian phát hành hoá đơn không được để trống | - |
| 14 | Toast-E (interceptor) | BE: ký hiệu trống | Kí hiệu hoá đơn không được để trống | - |
| 15 | Toast-E (interceptor) | BE: loại hình phát hành null | Loại hình phát hành hoá đơn không được để trống | - |
| 16 | Toast-E (interceptor) | BE: loại hình hoá đơn null | Loại hình hoá đơn không được để trống | - |
| 17 | Toast-E (interceptor) | BE: gas sai khung giờ | (mã thô - chưa tra) | - |

#### 3.4.5. FR-CFG-05 – Cập nhật đường dẫn hoá đơn

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Popup | Bấm Cập nhật đường dẫn | Nhập đường dẫn hóa đơn điện tử | Mở modal |
| 2 | Inline | URL sai | Định dạng đường dẫn không hợp lệ | Vô hiệu nút Cập nhật |

#### 3.4.6. FR-CFG-06 – Modal nhắc cấu hình sau khi kết nối

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Popup | Kết nối tài khoản mới thành công | Thông báo kết nối thành công. / Kết nối tài khoản hóa đơn điện tử thành công. Vui lòng cập nhật và kiểm tra lại cấu hình thông tin hóa đơn bên dưới để đảm bảo quá trình phát hành không bị lỗi. / Cấu hình ngay | Cuộn và bật sửa panel 2 |

#### 3.4.7. FR-CFG-07 – Mã Cơ quan Thuế cấp

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-S | Đã có mã | Đã có mã cơ quan thuế cấp! | Cập nhật ô mã |
| 2 | Toast-W | Chưa có mã | Chưa có mã cơ quan thuế cấp | - |

#### 3.4.8. FR-CFG-08 – Cấu hình bán hàng

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-E | Prefix cân sai định dạng khi lưu | Vui lòng nhập prefix cân điện tử gồm đúng 2 ký tự số | Mở lại modal cân |
| 2 | Toast-E (tiêu đề Thông báo) | Prefix cân trong modal không đủ 2 số | Prefix cân điện tử phải gồm đúng 2 ký tự số | Giữ modal |
| 3 | Toast-E | Chưa chọn loại hình giảm giá | Loại hình giảm giá không được bỏ trống | Chặn lưu |
| 4 | Toast-E + Inline | Tiền tố mã đơn trống | Tiền tố không được bỏ trống | Chặn lưu |
| 5 | Toast-E | Nhập/dán tiền tố ký tự không hợp lệ | Tiền tố chỉ được chứa chữ cái, số | Loại ký tự |
| 6 | Toast-E | Tiền tố quá dài | Tiền tố không được vượt quá 30 ký tự | Cắt |
| 7 | Toast-E | Giá xăng không hợp lệ | Cấu hình giá xăng không hợp lệ | Chặn lưu |
| 8 | Toast-E | Giá tiền trùng | Giá tiền không được trùng! | Chặn lưu |
| 9 | Toast-E | Số lít trùng | Lít không được trùng! | Chặn lưu |
| 10 | Toast-W | Hệ số mã ngẫu nhiên ngoài 6-12 (khi lưu hoặc rời ô) | Vui lòng nhập số trong khoảng 6 đến 12 | Chặn lưu |
| 11 | Toast-E (tiêu đề Thông báo) | Tên HTTT trống | Tên phương thức thanh toán không được để trống! | Chặn lưu |
| 12 | Toast-E (tiêu đề Thông báo) | Tên HTTT trùng | Tên phương thức thanh toán không được trùng nhau! | Chặn lưu |
| 13 | Popup | Bật cân điện tử | Cấu hình cân điện tử (modal, nút Hủy / Lưu cấu hình) | Nhập prefix |
| 14 | Toast-S | Lưu thành công | Thông điệp BE `message[0].message` hoặc "Cập nhật cấu hình bán hàng thành công!" | Thoát chế độ sửa |
| 15 | Toast-E (interceptor) | BE: SP đặc trưng trong kho | Không được phép cập nhật cấu hình do đang tồn tại sản phẩm đặc trưng trong kho | - |
| 16 | Toast-E (interceptor) | BE: PTTT chỉ cho gas | Chức năng này chỉ áp dụng cho loại hình kinh doanh xăng dầu | - |
| 17 | Toast-E (interceptor) | BE: PTTT không tìm thấy | Không tìm thấy phương thức thanh toán | - |
| 18 | Toast-E (interceptor) | BE: loại chiết khấu sai | Cấu hình loại chiết khấu không hợp lệ | - |
| 19 | Toast-E (interceptor) | BE: tiền tố mã cân > 10 ký tự | Tiền tố mã cân không hợp lệ (tối đa 10 ký tự) | - |

#### 3.4.9. FR-CFG-09 – Cấu hình sản phẩm

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Inline + Toast-E | EAN13 tiền tố có chữ | Tiền tố mã vạch của kiểu EAN13 chỉ được nhập số. | Chặn lưu |
| 2 | Inline + Toast-E | Tiền tố ký tự đặc biệt | Tiền tố mã vạch chỉ được nhập chữ và số. | Chặn lưu |
| 3 | Inline + Toast-E | Tiền tố trống | Tiền tố mã vạch không được để trống | Chặn lưu |
| 4 | Inline + Toast-E | Tiền tố > 6 | Tiền tố mã vạch tối đa 6 ký tự. | Chặn lưu |
| 5 | Inline + Toast-E | Độ dài trống | Độ dài mã vạch không được để trống | Chặn lưu |
| 6 | Inline + Toast-E | Độ dài ngoài 5-50 | Độ dài mã vạch phải nhập số từ 5 đến 50. | Chặn lưu |
| 7 | Inline + Toast-E | Độ dài ≤ tiền tố | Độ dài barcode phải lớn hơn số ký tự của tiền tố ít nhất 1 ký tự | Chặn lưu |
| 8 | Toast-S | Lưu thành công | `message[0].message` hoặc "Cập nhật cấu hình sản phẩm thành công!" | Thoát sửa |
| 9 | Toast-E | HTTP lỗi | Cập nhật cấu hình sản phẩm thất bại! | + toast interceptor (kép) |
| 10 | Toast-E | status=false có message | `message[0].message` | - |
| 11 | Toast-E (interceptor) | BE: SP đặc trưng trong kho | Không được phép cập nhật cấu hình do đang tồn tại sản phẩm đặc trưng trong kho | - |
| 12 | Toast-E (interceptor) | BE: tiền tố > 6 | Tiền tố mã vạch không hợp lệ (tối đa 6 ký tự) | - |
| 13 | Toast-E (interceptor) | BE: độ dài sai | Độ dài mã vạch không hợp lệ (5 - 50 ký tự) | - |
| 14 | Toast-E (interceptor) | BE: loại mã vạch sai | Loại mã vạch không hợp lệ | - |

#### 3.4.10. FR-CFG-10 – Cấu hình khách hàng

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-S | Lưu thành công | `message[0].message` hoặc "Lưu cấu hình thành công" | Thoát sửa |
| 2 | Toast-E | Lỗi khi gọi | Lỗi lưu cấu hình | - |

#### 3.4.11. FR-CFG-11 – Cấu hình thông báo

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Inline | Email > 255 | Email không được vượt quá {{length}} ký tự | Không thêm |
| 2 | Inline | Sai định dạng | Email không đúng định dạng | Không thêm |
| 3 | Inline | Trùng | Email này đã được thêm | Không thêm |
| 4 | Inline | Danh sách rỗng | Chưa thêm email. Thông báo này sẽ không được gửi qua email. | - |
| 5 | Popup | Xoá email | Xóa địa chỉ email / Bạn có chắc chắn muốn xóa thông báo tới email: {{email}}? Thao tác này không thể khôi phục. / Hủy bỏ - Xóa | Xóa: loại email |
| 6 | Toast-E | Khi lưu có email sai định dạng | Có {{count}} email không đúng định dạng! | Huỷ lưu |
| 7 | Toast-S | Lưu thành công | Cập nhật cấu hình thành công | - |
| 8 | Toast-E | Lưu thất bại | Cập nhật cấu hình thất bại (kèm "." + lý do nếu có) | - |

#### 3.4.12. FR-CFG-12 – Cấu hình HKD

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-S | Lưu thành công | Cập nhật cấu hình thành công | - |
| 2 | Toast-E (interceptor) | Loại doanh thu rỗng/sai | Thông tin loại doanh thu không được bỏ trống hoặc không hợp lệ | - |
| 3 | Toast-E (interceptor) | Lỗi lưu cấu hình | Lưu cấu hình lỗi | - |

#### 3.4.13. FR-CFG-13 – Kết nối CSDL Dược Quốc gia (nhà thuốc)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Inline | Thiếu tài khoản | Vui lòng nhập tên đăng nhập! | Chặn |
| 2 | Inline | Thiếu mật khẩu | Vui lòng nhập mật khẩu! | Chặn |
| 3 | Inline | Thiếu loại cơ sở | Vui lòng chọn loại cơ sở! | Chặn |
| 4 | Toast-S | Kết nối thành công | Kết nối tài khoản CSDL Dược thành công! | Badge "Đã kết nối" + mở modal |
| 5 | Popup | Sau kết nối | Kết nối thành công / Tài khoản đã kết nối với Cơ sở dữ liệu Dược Quốc gia. Để bắt đầu liên thông, thực hiện theo 3 bước: (1) Cập nhật / tạo mới sản phẩm theo dữ liệu thuốc từ CSDL Dược; (2) Liên thông tồn đầu kỳ tại Quản lý xuất nhập kho; (3) Các phiếu nhập / xuất sau đó tự liên thông theo cấu hình. Lưu ý: Sản phẩm chưa cập nhật sẽ chưa thể liên thông. / Để sau - Cập nhật sản phẩm ngay | Điều hướng |
| 6 | Toast-S | Lưu tự động đồng bộ | Cập nhật cấu hình tự động đồng bộ thành công! | - |
| 7 | Toast-E (interceptor) | Kết nối lỗi đăng nhập | Xác thực tài khoản không thành công! Vui lòng cập nhật lại thông tin tài khoản kết nối (bản dịch module pharma; bản libs: "Kết nối thất bại với hệ thống dược quốc gia") | Badge "Kết nối thất bại" |
| 8 | Toast-E (interceptor) | Không phải ngành nhà thuốc | Loại hình kinh doanh không hợp lệ | - |
| 9 | Toast-E (interceptor) | Loại cơ sở sai | loại cơ sở không hợp lệ | - |
| 10 | Toast-E (interceptor) | Tài khoản đã gắn công ty khác | Tài khoản đã được kết nối và đang ở trạng thái hoạt động | - |
| 11 | Toast-E (interceptor) | Validate BE thiếu username/password/loại cơ sở | Tên đăng nhập không được để trống / Mật khẩu không được để trống / Loại cơ sở không được để trống | - |
| 12 | Toast-E (interceptor) | Số GCN > 200 | Số giấy chứng nhận không được phép vượt quá 200 kí tự | - |
| 13 | Toast-E (interceptor) | Chưa có cấu hình khi lưu auto-sync | (mã thô / không tra thấy - có thể NPE ở BE) | - |

#### 3.4.14. FR-CFG-14 – Kết nối ngân hàng / cổng thanh toán (BIDV, TCB, VCB)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-E | Đổi loại BIDV khi HKD đang tích hợp | Bạn phải huỷ kết nối Hộ Kinh Doanh trước | Chặn thao tác |
| 2 | Toast-E | Tắt hết cổng / cập nhật không có cổng | Bạn phải chọn ít nhất 1 cổng thanh toán | Chặn |
| 3 | Toast-W | Huỷ khi mặc định là BIDV | Hình thức thanh toán mặc định hiện tại đang là BIDV, bạn vui lòng chọn lại hình thức khác trước khi huỷ | Chặn |
| 4 | Toast-W | Huỷ khi mặc định là cổng thanh toán (BIDV/TCB/VCB) | Hình thức thanh toán mặc định hiện tại đang là cổng thanh toán, bạn vui lòng chọn lại hình thức khác trước khi huỷ | Chặn |
| 5 | Popup | Huỷ liên kết | Cảnh báo / Bạn có muốn huỷ liên kết với ngân hàng này không? / Hủy - Đồng ý | Đồng ý: gọi huỷ, reload sau 2 giây |
| 6 | Popup | TCB đã kết nối, bấm huỷ | Huỷ liên kết TechComBank / Bạn vui lòng lên ứng dụng Techcombank để hủy kết nối / HƯỚNG DẪN HỦY KẾT NỐI / Xác nhận | Đóng |
| 7 | Popup | QR xác thực | Quét mã Qr code xác thực tài khoản (+ hướng dẫn VCB/TCB, đếm ngược, XÁC THỰC NGAY) | Mở ảnh QR phóng to khi bấm |
| 8 | Toast-S | BIDV kết nối xong | Kết nối đã được thiết lập thành công | Reload sau 2 giây |
| 9 | Toast-S | BIDV cập nhật xong | Cập nhật thành công | Reload sau 2 giây |
| 10 | Toast-S | MQTT TCB/VCB thành công | `{lý do/thông điệp từ MQTT}`, ví dụ "Tích hợp cửa hàng {tên} với TCB thành công" / "Tích hợp thành công tài khoản {tên} với Techcombank" | Nạp lại owner info, làm mới thông báo |
| 11 | Toast-E | MQTT REJECT/EXPIRED | `{lý do}`, ví dụ "Tích hợp cửa hàng {tên} bị từ chối: {lý do}" hoặc "Hết hạn yêu cầu tích hợp" | Trạng thái chưa kết nối |
| 12 | Toast-E | VCB form sai | `{tên trường} chưa chính xác hoặc đang bị thiếu` (Kênh kết nối / Số điện thoại / Tên Tài Khoản / Số tài khoản / Thông tin thiết bị) | Chặn |
| 13 | Toast-E | VCB form sai (chung) | Vui lòng điền đầy đủ thông tin bắt buộc | Chặn |
| 14 | Toast-E | VCB lỗi kết nối | Có lỗi khi kết nối Vietcombank | - |
| 15 | Toast-E | Mã xác thực VCB sai/hết hạn | Mã xác thực không hợp lệ hoặc đã hết hạn | - |
| 16 | Toast-E | Không có URL xác thực | Không tìm thấy đường dẫn xác thực | - |
| 17 | Toast-S | Bật/tắt tích hợp | `{reason từ BE}` (BE trả "Cập nhật thành công!") | - |
| 18 | Inline BIDV HKD | Chủ tài khoản | Chủ tài khoản là bắt buộc / Chủ tài khoản không hợp lệ | Chặn |
| 19 | Inline BIDV HKD | CCCD | Căn cước công dân là bắt buộc / Căn cước công dân không hợp lệ / Căn cước công dân không được vượt quá 50 ký tự! | Chặn |
| 20 | Inline BIDV HKD | Số điện thoại | Số điện thoại là bắt buộc / Số điện thoại Không hợp lệ / Số điện thoại không được vượt quá 50 ký tự! | Chặn |
| 21 | Inline BIDV HKD | Số tài khoản | Số tài khoản là bắt buộc / Số tài khoản không được vượt quá 10 ký tự! | Chặn |
| 22 | Inline BIDV DN | Id dịch vụ / mã dịch vụ | Id dịch vụ ... bắt buộc / Id dịch vụ không được vượt quá 10 ký tự! / Mã dịch vụ không được vượt quá 250 ký tự! (hiện ở ô chủ tài khoản) | Chặn |
| 23 | Inline TCB | Tên cửa hàng | Tên cửa hàng là bắt buộc / Tên cửa hàng không hợp lệ | Chặn |
| 24 | Inline TCB | Hộ kinh doanh | Hộ kinh doanh là bắt buộc / Hộ kinh doanh Không hợp lệ / Hộ kinh doanh không được vượt quá 50 ký tự! | Chặn |
| 25 | Inline TCB | Chủ tài khoản | Chủ tài khoản là bắt buộc / Chủ tài khoản không được vượt quá 10 ký tự! | Chặn |
| 26 | Inline TCB | CCCD | Căn cước công dân là bắt buộc / ... không hợp lệ / ... không được vượt quá 12 ký tự! | Chặn |
| 27 | Inline VCB | Các trường | Kênh liên kết là bắt buộc; Chủ tài khoản là bắt buộc / không hợp lệ; Số điện thoại là bắt buộc / Số điện thoại phải có 10 chữ số; Số tài khoản là bắt buộc / Số tài khoản không được vượt quá 30 ký tự | Chặn |
| 28 | Toast-E (interceptor) | BIDV: danh sách cổng trống | Danh sách cổng thanh toán không được để trống | - |
| 29 | Toast-E (interceptor) | BIDV thiếu loại tài khoản | Loại tài khoản không được bỏ trống | - |
| 30 | Toast-E (interceptor) | BIDV thiếu STK/Tên/CCCD/SĐT | Số tài khoản không được bỏ trống / Tên chủ tài khoản không được bỏ trống / CCCD không được bỏ trống / Số điện thoại không được bỏ trống | - |
| 31 | Toast-E (interceptor) | BIDV DN thiếu ID/mã dịch vụ/chủ TK | ID dịch vụ không được để trống / Mã dịch vụ không được để trống / Chủ tài khoản không được để trống | - |
| 32 | Toast-E (interceptor) | Gọi BIDV lỗi | Có lỗi xảy ra khi gọi tới hệ thống BIDV (hoặc mô tả lỗi của BIDV) | - |
| 33 | Toast-E (interceptor) | BIDV: STK đã liên kết (mã 182) | Số tài  khoản đã  tồn tại liên kết dịch vụ tại BIDV. Vui  lòng liên hệ  ngân  hàng  để được hỗ trợ. | - |
| 34 | Toast-E (interceptor) | Huỷ BIDV khi chưa liên kết | Vui lòng liên kết tài khoản BIDV trước khi thực hiện tác vụ | - |
| 35 | Toast-E (interceptor) | Huỷ TCB/VCB khi chưa có thông tin | không tìm thấy thông tin tích hợp | - |
| 36 | Toast-E (interceptor) | TCB đăng ký: validate BE | Vui lòng nhập tên cửa hàng / Tên cửa hàng chỉ chứa tối đa 255 ký tự / Vui lòng nhập mã khách hàng / CustomerName tối đa 255 ký tự / Vui lòng nhập số căn cước / NationalIdNo chỉ chứa số (tối đa 20) / Vui lòng nhập tên công ty / Tên công ty chỉ chứa tối đa 255 ký tự | - |
| 37 | Toast-E (interceptor) | VCB đăng ký: validate BE | Channel Id không được bỏ trống / Channel id không quá 10 ký tự (code giới hạn 15) / Số điện thoại không được bỏ trống / Số điện thoại không quá 10 ký tự / Tên khách hàng không được bỏ trống / Tên khách hàng không quá 200 ký tự / Số tài khoản không đươc để trống / Số tài khoản không dài quá 30 ký tự | - |
| 38 | Toast-E (interceptor) | TCB đăng ký: BankHub lỗi | Gọi API BankHub thất bại: {thông điệp} / Response từ  BankHub không hợp lệ | - |
| 39 | Toast-E (interceptor) | VCB: yêu cầu đang xử lý | Yêu cầu đang được xử lý. | - |
| 40 | Toast-E (interceptor) | VCB huỷ thất bại | Hủy kết nối thất bại! | - |
| 41 | Toast-E (interceptor) | Công ty không tồn tại (TCB) | (RuntimeException "Không tìm thấy công ty với comId = {id}" - không qua dịch, có thể ra 500) | - |

#### 3.4.15. FR-CFG-15 – Xác nhận OTP (BIDV)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-E | Nhập < 6 số | Vui lòng nhập đầy đủ mã xác nhận | Chặn |
| 2 | Toast-S | Gửi lại OTP thành công | `{reason}` - BE trả "Gửi mã OTP thành công!" | Đặt lại đếm 60 giây |
| 3 | Toast-E | Xác nhận thất bại | Đăng ký thất bại | Đóng modal (+ toast kép với interceptor) |
| 4 | Toast-E (interceptor) | OTP sai/hết hạn | Mã xác minh không chính xác hoặc đã hết hạn | - |

#### 3.4.16. FR-CFG-16 – Thông tin cửa hàng

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-E (Thông báo) | Mã cơ sở y tế trống | Mã cơ sở y tế không được để trống | Chặn |
| 2 | Toast-E (Thông báo) | Tên cửa hàng trống | Tên cửa hàng không được bỏ trống | Chặn |
| 3 | Toast-E (Thông báo) | MST trống | Mã số thuế không được bỏ trống | Chặn |
| 4 | Toast-E (Thông báo) | Tài khoản trống | Tài khoản không được bỏ trống | Chặn |
| 5 | Toast-E (Thông báo) | SĐT trống (nhà thuốc) | Số điện thoại không được để trống | Chặn |
| 6 | Toast-E (Thông báo) | Họ tên trống | Họ tên người liên hệ không được bỏ trống | Chặn |
| 7 | Toast-E (Thông báo) | Mã địa điểm > 5 | Mã địa điểm kinh doanh không được quá 5 ký tự | Chặn |
| 8 | Toast-E (Thông báo) | Tên cửa hàng > 255 | Tên cửa hàng không được quá 255 ký tự | Chặn |
| 9 | Toast-E (Thông báo) | Họ tên > 100 | Họ và tên không được quá 100 ký tự | Chặn |
| 10 | Toast-E (Thông báo) | Địa chỉ > 255 | Địa chỉ không được quá 255 ký tự | Chặn |
| 11 | Toast-E (Thông báo) | Email > 100 | Email không được quá 100 ký tự | Chặn |
| 12 | Toast-E (Thông báo) | Tên ngân hàng > 400 | Tên ngân hàng không được quá 400 ký tự | Chặn |
| 13 | Toast-E (Thông báo) | Số TK > 30 | Số tài khoản không được quá 30 ký tự | Chặn |
| 14 | Toast-E (Thông báo) | Số TK không có chữ số | Số tài khoản phải chứa ít nhất một chữ số | Chặn |
| 15 | Toast-E (Thông báo) | Tên người thụ hưởng > 50 | Tên người thụ hưởng không được quá 50 ký tự | Chặn |
| 16 | Toast-E (Thông báo) | Mã CSKCB > 50 | Mã cơ sở khám chữa bệnh không được quá 50 ký tự | Chặn |
| 17 | Toast-S | Lưu thành công | `{reason từ BE}` | Thoát sửa |
| 18 | Toast-E (interceptor) | BE: mã CSKCB | Mã cơ sở khám chữa bệnh không được vượt quá 50 kí tự | - |
| 19 | Toast-E (interceptor) | BE: công ty/ người dùng | Công ty không hợp lệ / Tài khoản không tồn tại / Id công ty không được bỏ trống | - |
| 20 | Toast-E (interceptor) | BE: sửa MST/username | Không được phép sửa mã số thuế / Không được phép sửa tên đăng nhập | - |
| 21 | Toast-E (interceptor) | BE: ngân hàng thiếu/thừa | Tên tài khoản và số tài khoản ngân hàng phải để trống khi không chọn ngân hàng / Tên tài khoản và số tài khoản ngân hàng không được để trống khi đã chọn ngân hàng | - |
| 22 | Toast-E (interceptor) | BE: tên cửa hàng/MST/tài khoản/họ tên | Không để trống tên công ty / Không để trống mã số thuế công ty / Tên đăng nhập không được bỏ trống / Họ tên người liên hệ không được bỏ trống | - |
| 23 | Toast-E (interceptor) | BE: email | Email không được vượt 100 ký tự. / Email không hợp lệ | - |
| 24 | Toast-E (interceptor) | BE: biển số / mã địa điểm | Biển số xe không hợp lệ / Mã địa điểm kinh doanh không được vượt quá 5 ký tự | - |

#### 3.4.17. FR-CFG-17 – Định dạng số

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-E (Thông báo) | Dấu ngăn cách trống | Dấu ngăn cách không được để trống | Chặn |
| 2 | Toast-E (Thông báo) | Số chữ số thập phân trống | Số chữ số phần thập phân không được để trống | Chặn |
| 3 | Toast-S | Lưu thành công | `{reason từ BE}` | Thoát sửa |
| 4 | Toast-E | Lưu thất bại | `message[0].message` | - |
| 5 | Toast-E (interceptor) | BE: dấu ngăn cách sai | Dấu ngăn cách không hợp lệ | - |
| 6 | Toast-E (interceptor) | BE: số thập phân sai | Cấu hình số lượng số thập phân không hợp lệ | - |
| 7 | Toast-E (interceptor) | BE: trường null | Định dạng số không được bỏ trống | - |

#### 3.4.18. FR-CFG-18 – Kết nối Cơ quan Thuế

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Inline | Thiếu tên đăng nhập | Tên đăng nhập không được để trống! | Chặn |
| 2 | Inline | Thiếu mật khẩu | Mật khẩu không được để trống! | Chặn |
| 3 | Toast-S | Gửi yêu cầu thành công | Gửi yêu cầu kết nối thành công! | Badge "Đang chờ xác minh" |
| 4 | Toast-S | WebSocket: xác minh OK | Xác minh thành công | Badge thành công |
| 5 | Toast-E | WebSocket: xác minh lỗi | Xác minh thất bại | Badge thất bại |
| 6 | Toast-S | Lưu tự động đồng bộ | Cập nhật cấu hình tự động đồng bộ hóa đơn thành công. | - |
| 7 | Toast-E | Lưu đồng bộ thất bại (status 0) | Không lưu được cấu hình tự động đồng bộ. Vui lòng thử lại. | - |

BE tích hợp thuế (easypos-tax-integration) chưa đọc → lỗi BE không liệt kê.

#### 3.4.19. FR-CFG-19 – Các khối phụ theo ngành

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Popup (gas) | Đổi người dùng mặc định | Xác nhận / Tất cả dữ liệu về cấu hình {TK/CD} sẽ bị xoá và không thể khôi phục. Bạn có chắc chắn? / Hủy - Xác nhận | Xác nhận: xoá cấu hình cũ |
| 2 | Toast-S (gas) | Lưu nhân viên | `{reason}` | - |
| 3 | Toast-E (Thông báo, vàng) | Mã config trống | Mã config sản phẩm là bắt buộc. | Chặn |
| 4 | Toast-E (Thông báo, vàng) | Tên hiển thị trống/ > 400 | Tên hiển thị là bắt buộc. | Chặn |
| 5 | Toast-E (Thông báo, vàng) | Kiểu dữ liệu trống | Kiểu dữ liệu là bắt buộc. | Chặn |
| 6 | Toast-E (Thông báo, vàng) | Combobox thiếu giá trị | Giá trị dữ liệu là bắt buộc khi chọn kiểu dữ liệu là Combobox. | Chặn |
| 7 | Toast-E (Thông báo, vàng) | Dữ liệu tính toán có ký tự | Dữ liệu tính toán không được chứa ký tự. | Chặn |
| 8 | Toast-E (Thông báo, vàng) | Lên hoá đơn trùng | Cấu hình lên hóa đơn không được trùng nhau. | Chặn |
| 9 | Toast-E (Thông báo, vàng) | Tiền công + GTGT nhiều thuế | Tiền công theo từng sản phẩm không áp dụng loại hình hóa đơn GTGT nhiều thuế | Chặn; cũng hiện khi tick ô tiền công |
| 10 | Toast-E (Thông báo, vàng) | Thêm dòng quá giới hạn | Sản phẩm không được quá 5 dòng | Chặn (điều kiện `> 5` cho phép 6 dòng - xem mục 6) |
| 11 | Toast-E (Thông báo, vàng) | Công thức vượt số SP | Số công thức không được nhiều hơn số sản phẩm | Chặn |
| 12 | Popup (vàng) | Xoá dòng | Xác nhận xóa dòng / Bạn có chắc chắn muốn xóa hàng này không? / Hủy - Xác nhận | Xác nhận: xoá |
| 13 | Toast-S (vàng) | Lưu thành công | `{reason}` | - |
| 14 | Toast-W (khách sạn) | Làm tròn theo ngày chưa có thời gian | Vui lòng nhập thời gian làm tròn | Chặn |
| 15 | Toast-S (khách sạn) | Lưu thành công | `{reason}` - BE: "Lưu thông tin cấu hình thành công" | - |
| 16 | Toast-E (interceptor, khách sạn) | BE lỗi | Lưu cấu hình lỗi | - |
| 17 | Toast-S (điều chỉnh phát hành) | Lưu thành công | `{reason}` - BE: "Lưu thông tin cấu hình thành công" | - |
| 18 | Toast-E (điều chỉnh phát hành) | Lưu thất bại | `message[0].message` | - |

#### 3.4.20. FR-CFG-20 – Toast/Pop-up dùng chung (interceptor)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-E | Lỗi BE (không GET) | `{message[0].message hoặc mã lỗi}` (tiêu đề "Thông báo") | - |
| 2 | Toast-E | HTTP 200, status=false | như trên | - |
| 3 | Toast-E | Mất mạng | `error.noInternet` [nguyên văn chưa tra] | - |
| 4 | Toast-E | HTTP 429 | `error.spam` [nguyên văn chưa tra] | - |
| 5 | Popup | Token hết hạn | Đăng nhập thất bại / Phiên đăng nhập của quý khách đã hết hạn. Quý khách vui lòng đăng nhập lại để tiếp tục sử dụng phần mềm. | Về đăng nhập |
| 6 | Popup | Hết hạn dùng thử | Tài khoản hết hạn / Thời hạn dùng thử của phần mềm ĐÃ HẾT HẠN. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm. | - |
| 7 | Popup | Tài khoản khoá/hết hạn | Tài khoản hết hạn / Tài khoản của bạn đã bị khóa hoặc hết hạn phần mềm. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm. | - |
| 8 | Popup | Chưa thanh toán | Tài khoản của bạn đã bị khóa do chưa thanh toán phí phần mềm. Để tiếp tục sử dụng, vui lòng liên hệ 190056565 để được hỗ trợ thanh toán. Xin cảm ơn! | - |
| 9 | Popup | Công ty bị xoá | Công ty không tồn tại, vui lòng kiểm tra lại tài khoản đăng nhập | - |
| 10 | Toast-E (có link "Tại đây") | Huỷ đơn khi HĐĐT sai tài khoản | Thông tin tài khoản kết nối hóa đơn không hợp lệ. Vui lòng cập nhật để tiếp tục hủy đơn hàng. + link "Tại đây" tới màn Cấu hình hoá đơn | Điều hướng |
| 11 | Toast-E (400 từ kiểm tra cấu hình) | `INVOICE_CONNECTION_INCOMPLETE` | Thông tin kết nối Hóa đơn điện tử chưa đầy đủ ({0}). Vui lòng kiểm tra lại cấu hình. | Dùng ở màn bán hàng |
| 12 | Toast-E (400 từ kiểm tra cấu hình) | `INVOICE_CONFIG_MISSING` | Vui lòng hoàn thiện cấu hình thông tin hóa đơn ({0}) trước khi thực hiện thanh toán. | Dùng ở màn bán hàng |

(Tiêu đề popup 6-9 có thể khác; chỉ tiêu đề của dòng 5 và 6/7 "Tài khoản hết hạn" được tra - các dòng còn lại [ASSUMPTION].)

### 3.5. Phần E — Màn Hóa đơn từ thuế (EB HUB / Tổng cục Thuế)

#### 3.5.1. FR-TAX-01 – Danh sách hoá đơn thuế, tìm kiếm, bộ lọc, cấu hình cột, khoá tính năng

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Pop-up (cảnh báo) | Cả hai tính năng hoá đơn thuế bị khoá | Tiêu đề "Thông báo": "Chức năng hiện tại đang tạm khóa." | Chặn vào màn |
| 2 | Pop-up (thông tin) | Tính năng bật và có thông điệp cấu hình từ xa | Nội dung do cấu hình từ xa quy định (chưa xác định được); ô "Không hiển thị lại trong hôm nay" | Hiện tối đa 1 lần/ngày nếu tích ô |
| 3 | Thông tin (dòng bảng) | Danh sách rỗng | "Không có dữ liệu" | — |
| 4 | Lỗi (không hiện toast) | Lỗi tải danh sách (GET) | (không hiển thị) | Giữ nguyên màn |

#### 3.5.2. FR-TAX-02 – Đồng bộ hoá đơn từ thuế

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Cảnh báo (toast) | Từ ngày lớn hơn Đến ngày | "Thời gian đồng bộ không hợp lệ!" | Không gửi yêu cầu |
| 2 | Cảnh báo (toast) | Số ngày vượt 31 (HĐ điện tử) / 10 (máy tính tiền) | "Thời gian đồng bộ không được vượt quá {{ value }} ngày!" | Không gửi yêu cầu |
| 3 | Thành công (toast) | Tạo tiến trình thành công | "Gửi yêu cầu đồng bộ thành công!" | Đóng modal, tải lại danh sách |
| 4 | Thông tin (trong modal) | Luôn hiện | "Vui lòng truy cập Đồng bộ hóa đơn từ thuế để theo dõi tiến trình đồng bộ." | Liên kết sang Lịch sử đồng bộ |
| 5 | Cảnh báo (trong modal) | Chọn loại "Hóa đơn từ máy tính tiền" | "Lưu ý: Theo quy định của cơ quan Thuế, hóa đơn khởi tạo từ máy tính tiền chỉ hỗ trợ đồng bộ trong vòng 10 ngày." | — |
| 6 | Xác nhận (trong modal) | Chế độ tạo lại tiến trình | "Bạn có muốn tạo lại tiến tính đồng bộ từ ngày {{ fromDate }} đến ngày {{ toDate }}?" (sai chính tả "tiến tính") | Bấm "Đồng bộ" để gửi |
| 7 | Lỗi (toast BE) | Chưa có tài khoản thuế (`MISSING_TAX_ACCOUNT`) | "Không tìm thấy thông tin tài khoản kết nối hệ thống Thuế" | — |
| 8 | Lỗi (toast BE) | Tài khoản chưa xác minh (`ACCOUNT_NOT_VERIFIED`) | "Tài khoản hệ thống Thuế của bạn chưa được xác minh, vui lòng kiểm tra lại" | — |
| 9 | Lỗi (toast BE) | EB HUB lỗi (`CREATE_INVOICE_TAX_SYNC_PROCESS_FAILED`, HTTP 500) | "Không thể tạo tiến trình đồng bộ lúc này, vui lòng thử lại sau" | — |
| 10 | Lỗi (toast BE) | Không lấy được token EB HUB (`GET_EB_TAX_HUB_TOKEN_ERROR`) | "Không thể kết nối tới hệ thống EB HUB" | — |
| 11 | Lỗi (toast BE) | Thiếu/không hợp lệ trường bắt buộc (hiếm gặp vì FE điền sẵn) | `FROM_DATE_NOT_NULL`: "Điều kiện tìm kiếm thiếu thông tin Từ ngày" · `TO_DATE_NOT_NULL`: "Điều kiện tìm kiếm thiếu thông tin Đến ngày" · `INVOICE_TYPE_NOT_NULL`: "Loại hóa đơn đồng bộ không được để trống" · `INVOICE_TYPE_INVALID`: "Loại hóa đơn đồng bộ không hợp lệ" · `INVOICE_DIRECTION_NOT_NULL`: "Loại hình đồng bộ hóa đơn (Mua vào/Bán ra) không được để trống" · `INVOICE_DIRECTION_INVALID`: "Loại hình đồng bộ hóa đơn (Mua vào/Bán ra) không hợp lệ." | — |

#### 3.5.3. FR-TAX-03 – Lịch sử đồng bộ và hủy tiến trình

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Pop-up xác nhận | Bấm "Hủy tiến trình" | Tiêu đề "Hủy tiến trình đồng bộ": "Bạn có chắc chắn muốn hủy tiến trình đồng bộ hóa đơn từ thuế?"; nút "Hủy bỏ" / "Xác nhận" | Xác nhận → gửi yêu cầu hủy |
| 2 | Thành công (toast) | Gửi yêu cầu hủy thành công | "Đã gửi yêu cầu hủy tiến trình đồng bộ!" | Tải lại danh sách |
| 3 | Lỗi (toast BE) | Chưa có tài khoản thuế | "Không tìm thấy thông tin tài khoản kết nối hệ thống Thuế" | — |
| 4 | Lỗi (toast BE) | Tài khoản chưa xác minh | "Tài khoản hệ thống Thuế của bạn chưa được xác minh, vui lòng kiểm tra lại" | — |
| 5 | Lỗi (toast BE) | EB HUB không hủy được (`CANCEL_INVOICE_TAX_SYNC_PROCESS_FAILED`) | "Hủy tiến trình đồng bộ thất bại" | — |
| 6 | Tooltip | Rê chuột vào biểu tượng cảnh báo trên dòng | Nội dung lỗi của tiến trình (có thể là văn bản lỗi thô của hệ thống hoặc "Dữ liệu trả về rỗng") | — |
| 7 | Thông tin (dòng bảng) | Danh sách rỗng | "Không có dữ liệu" | — |
| 8 | Lỗi (không hiện toast) | Lỗi tải danh sách (GET) / BE lỗi cập nhật trạng thái từ EB HUB | (không hiển thị) | Giữ nguyên |

#### 3.5.4. FR-TAX-04 – Xem hoá đơn dạng PDF và xuất PDF

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Thông tin (trong modal) | Đang tải gói hoá đơn | "Đang tải hóa đơn" | — |
| 2 | Lỗi (trong modal) | Không tải/giải nén được | "Không tải được hóa đơn!" | Ngưng loading |
| 3 | Lỗi (toast) | Từ `/invoice`, phản hồi không có dữ liệu | `reason` do BE trả hoặc "Không tìm thấy hóa đơn thuế" | Không mở modal |
| 4 | Lỗi (không hiện gì) | Từ `/invoice`, BE ném lỗi `NOT_FOUND_TAX_INVOICE` ("Không tìm thấy hoá đơn") / `BILL_ID_ERROR` ("Mã hóa đơn không hợp lệ.") | (không hiển thị — GET) | Không phản hồi người dùng |
| 5 | Lỗi (không hiện gì) | Xuất PDF thất bại | (không hiển thị) | Ghi console |

#### 3.5.5. FR-TAX-05 – Tạo phiếu nhập kho từ hoá đơn mua vào

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Thông tin (khung) | Luôn hiện | "Để tạo phiếu nhập hàng, vui lòng kiểm tra và chọn đúng Nhà cung cấp, hàng hóa theo hóa đơn. Nếu chưa có trong hệ thống, bạn có thể tạo mới. Lưu ý hàng hóa cần có đơn vị tính giống với hóa đơn từ thuế." | — |
| 2 | Lỗi (toast BE) | Không có chi tiết hoá đơn (`NOT_FOUND_TAX_CHILDREN_INVOICE`) | "Không tìm thấy sản phẩm trong hoá đơn đồng bộ" | Kèm toast #3 |
| 3 | Lỗi (toast FE) | Cùng điều kiện #2 | "Không tìm thấy hóa đơn con!" | — |
| 4 | Lỗi (toast BE) | Không tìm thấy hoá đơn (`NOT_FOUND_TAX_INVOICE`) | "Không tìm thấy hoá đơn" | — |
| 5 | Lỗi (không hiện gì) | Lỗi tải chi tiết khác (GET lỗi mạng, …) | (không hiển thị) | Màn trống |
| 6 | Cảnh báo (toast) | Bấm "Nhập kho" khi chưa có NCC khớp | "Không có nhà cung cấp trùng với nhà cung cấp từ thuế. Vui lòng chọn lại nhà cung cấp hoặc thêm mới!" | Không gửi |
| 7 | Cảnh báo (toast) | Chưa chọn kho | "Vui lòng chọn kho!" | Không gửi |
| 8 | Cảnh báo (toast) | Không còn sản phẩm | "Không có sản phẩm nào để nhập kho!" | Không gửi |
| 9 | Cảnh báo (toast) | Có sản phẩm chưa bật lô/theo dõi tồn kho | "Sản phẩm chưa bật sử dụng lô hàng hoặc theo dõi tồn kho." | Không gửi |
| 10 | Cảnh báo (toast) | Có sản phẩm không thuộc kho đã chọn | "Có sản phẩm không thuộc kho {{ name }}, vui lòng chọn kho hoặc sản phẩm khác." | Không gửi |
| 11 | Cảnh báo (toast) | Có sản phẩm lệch ĐVT hoặc không có ĐVT | "Có sản phẩm không trùng đơn vị tính từ thuế hoặc sản phẩm không có đơn vị tính." | Không gửi |
| 12 | Cảnh báo (toast) | Sản phẩm dùng lô nhưng chưa chọn lô | "Vui lòng chọn lô cho sản phẩm sử dụng lô!" | Không gửi |
| 13 | Cảnh báo (tooltip dòng) | Sản phẩm không thuộc kho đã chọn | "Sản phẩm không thuộc kho {{ name }}, vui lòng chọn kho hoặc sản phẩm khác." (đã gặp biến thể hiển thị "Sản phẩm sản phẩm không thuộc kho …" ở dòng — Open questions #22) | Vô hiệu nút "Nhập kho" |
| 14 | Cảnh báo (tooltip dòng) | ĐVT không trùng ĐVT từ thuế | "Đơn vị tính không trùng với đơn vị tính từ thuế." | Vô hiệu nút "Nhập kho" |
| 15 | Cảnh báo (tooltip dòng) | Sản phẩm không có ĐVT | "Sản phẩm không có đơn vị tính" | Vô hiệu nút "Nhập kho" |
| 16 | Cảnh báo (tooltip dòng, BE) | Không thấy sản phẩm tương ứng (`WARN_PRODUCT_NOT_FOUND`) | "Không thấy mặt hàng tương ứng và ĐVT không trùng với ĐVT từ thuế" | Vô hiệu nút "Nhập kho" |
| 17 | Cảnh báo (tooltip dòng, BE) | Lệch ĐVT (`WARN_UNIT_MISMATCH`) | "ĐVT không trùng với ĐVT từ thuế" | Vô hiệu nút "Nhập kho" |
| 18 | Thông tin (dòng bảng) | Không có dòng sản phẩm | "Chưa có sản phẩm nào." | — |
| 19 | Thông tin (nhãn) | Gợi ý trong dòng | "Tên sp từ thuế: {{ value }}" · "Đvt từ thuế: {{ value }}" · "Không tìn thấy sản phẩm tương ứng" (sai chính tả "tìn") | — |
| 20 | Cảnh báo (trong modal tạo sản phẩm) | Đơn vị tính từ thuế chưa có trong hệ thống | "Đơn vị tính {{ name }} không tồn tại trong hệ thống. Vui lòng thêm mới đơn vị tính!" | Gợi ý thêm đơn vị tính |
| 21 | Pop-up xác nhận | Số lượng dòng ≤ 0 | Tiêu đề "Xóa sản phẩm": "Bạn chắc chắn muốn xóa sản phẩm {{ name }} khỏi danh sách sản phẩm nhập kho?"; nút "Hủy" / "Xóa" | Xóa → bỏ dòng; đóng → số lượng về 1 |
| 22 | Cảnh báo (toast) | Sản phẩm là đơn vị tính chuyển đổi, không bật được theo dõi tồn kho | Tiêu đề "Thông báo": "Sản phẩm là đơn vị tính chuyển đổi không thể bật tồn kho" | Không bật |
| 23 | Pop-up | Sản phẩm cần bật theo dõi tồn kho | Modal "Thêm thông tin tồn kho" (tên sản phẩm, Theo dõi hàng tồn kho, giá nhập, số lượng; nút "Không lưu"/"Lưu"); thành công hiện toast nội dung BE (**[ASSUMPTION]** theo phản hồi API cập nhật sản phẩm) | Cập nhật sản phẩm |
| 24 | Cảnh báo (toast) | Thêm phụ thu nhưng thiếu sản phẩm phụ thu mặc định | "Không tìm thấy sản phẩm phụ thu!" | Không mở danh sách |
| 25 | Thông tin (dòng bảng) | Danh sách phụ thu rỗng | "Không có dữ liệu" | — |
| 26 | Pop-up | Bấm "Nhập kho" khi hợp lệ | Modal "Xác nhận thanh toán": "Số tiền cần thanh toán", "Phương thức thanh toán:", "Trả nhà cung cấp", "Ghi nợ" | Xem #27–31 |
| 27 | Cảnh báo (toast) | Chưa có phương thức thanh toán nào để chọn | "Vui lòng thêm phương thức thanh toán" | Không xác nhận |
| 28 | Cảnh báo (toast + dòng) | Chọn "Khác" nhưng chưa nhập hình thức thanh toán | "Vui lòng nhập hình thức thanh toán!" (cả toast và dòng lỗi dưới ô nhập) | Không xác nhận |
| 29 | Cảnh báo (toast + dòng) | Số tiền trả nhỏ hơn số tiền cần thanh toán (khi không ghi nợ) | "Số tiền trả phải lớn hơn hặc bằng số tiền cần thanh toán!" (sai chính tả "hặc") | Không xác nhận |
| 30 | Cảnh báo (toast) | Loại hình xăng dầu, chọn "Khác" chưa nhập hình thức thanh toán | "Vui lòng nhập hình thức thanh toán!" (cùng nội dung #28) | Không xác nhận |
| 31 | Pop-up | Thêm phương thức thanh toán mới | Modal tạo/sửa phương thức thanh toán dùng chung (không liệt kê chi tiết) | — |
| 32 | Thành công (toast) | Tạo phiếu nhập kho thành công | "Nhập kho thành công!" | Đóng modal, về danh sách |
| 33 | Lỗi (toast FE) | Tạo phiếu thất bại | "Nhập kho thất bại. Vui lòng thử lại sau!" (hiện thêm sau toast lỗi BE) | Giữ modal; chờ ~3 giây mới bấm lại |
| 34 | Lỗi (toast BE) | Hoá đơn không tồn tại khi tạo phiếu (`NOT_FOUND_TAX_INVOICE`) | "Không tìm thấy hoá đơn" | — |
| 35 | Lỗi (toast BE) | Không tạo được phiếu (`RS_INOUT_WARD_COULD_NOT_CREATE`) | "Không thể tạo được phiếu nhập kho" | — |
| 36 | Lỗi (toast BE) | Gọi POS BE không có dữ liệu (`ERROR_CALL_BACKEND`) | `ERROR_CALL_BACKEND` (mã thô, không có bản dịch) | — |
| 37 | Lỗi (toast BE) | Hai sản phẩm thuế trùng ghép cặp (`DUPLICATE_PRODUCT_MAPPING_FROM_TAX`) | "Các sản phẩm từ thuế có trùng tên, đơn vị tính và mã sản phẩm không thể ghép cặp với 2 sản phẩm khác nhau trong POS" | — |
| 38 | Lỗi (toast BE) | Thiếu/không hợp lệ dữ liệu phiếu nhập (kiểm tra bean của dịch vụ thuế) | `COMPANY_ID_NOT_NULL`: "Id công ty không được bỏ trống" · `RS_INOUT_WARD_TYPE_NOT_NULL`: "Loại giao dịch không để trống" · `RS_INOUT_WARD_TYPE_INVALID`: "Loại giao dịch không hợp lệ" · `RS_INOUT_WARD_QUANTITY_NOT_NULL`/`_INVALID`: "Tổng số lượng không để trống" (hai mã cùng nội dung) · `RS_INOUT_WARD_AMOUNT_NOT_NULL`: "Tổng tiền hàng không để trống" · `RS_INOUT_WARD_PAID_AMOUNT_NOT_NULL`: "Số tiền đã trả không được để trống" · `RS_INOUT_WARD_DEBT_NOT_NULL`: "Tổng tiền nợ không được để trống" · `RS_INOUT_WARD_DISCOUNT_AMOUNT_NOT_NULL`: "Tổng tiền chiết khấu không để trống" · `RS_INOUT_WARD_COST_AMOUNT_NOT_NULL`: "Tổng tiền chi phí phát sinh không để trống" · `RS_INOUT_WARD_TOTAL_AMOUNT_NOT_NULL`: "Tổng tiền thanh toán không để trống" · `RS_INOUT_WARD_DETAIL_NOT_EMPTY`: "Chi tiết nhập kho không để trống" · `RS_INOUT_WARD_PAYMENT_METHOD_NOT_BLANK`: "Hình thức thanh toán không để trống" · `RS_INOUT_WARD_DETAIL_POSITION_NOT_EMPTY`: "Số thứ tự sản phẩm không để trống" · `RS_INOUT_WARD_DETAIL_POSITION_INVALID_EMPTY`: "Số thứ tự sản phẩm không hợp lệ" · `RS_INOUT_WARD_DETAIL_AMOUNT_NOT_NULL`: "Thành tiền sản phẩm không để trống" · `RS_INOUT_WARD_DETAIL_TOTAL_AMOUNT_NOT_NULL`: "Tổng tiền thanh toán cho sản phẩm không để trống" · `PRODUCT_NAME_MUST_NOT_EMPTY`: "Tên sản phẩm không được để trống" · `PRODUCT_CODE_NOT_NULL`: "Mã sản phẩm không được để trống" · `PRODUCT_ID_NOT_NULL`: "ID sản phẩm không được để trống" · `PPU_ID_NOT_NULL`: "ID đơn vị tính không được để trống" · `PPU_ID_INVALID`: "ID đơn vị tính không hợp lệ" · `UNIT_ID_NOT_NULL`: "ID đơn vị tính không được để trống" · `QUANTITY_NOT_NULL`: "Số lượng không được để trống" · `QUANTITY_INVALID`: "Số lượng phải lớn hơn 0" · `UNIT_PRICE_NOT_NULL`: "Đơn giá không được để trống" · `TAX_INVOICE_ID_NOT_NULL`: "ID hóa đơn thuế không được để trống" | Thường bị FE chặn trước; chỉ gặp khi dữ liệu gửi lên thiếu |
| 39 | Lỗi (toast BE) | Lỗi nghiệp vụ của POS khi tạo phiếu nhập (tồn kho, lô, …) | Nội dung do POS BE trả về qua dịch vụ thuế (chưa liệt kê — xem SRS Nhập kho) | — |

#### 3.5.6. FR-TAX-06 – Tạo đơn hàng từ hoá đơn bán ra

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Thông tin (khung) | Luôn hiện | "Để tạo đơn hàng, vui lòng kiểm tra và chọn đúng khách hàng, hàng hóa theo hóa đơn. Nếu chưa có trong hệ thống, bạn có thể tạo mới. Lưu ý hàng hóa cần có đơn vị tính giống với hóa đơn từ thuế." | — |
| 2 | Lỗi (toast BE + FE) | Không có chi tiết hoá đơn (`NOT_FOUND_TAX_CHILDREN_INVOICE`) | "Không tìm thấy sản phẩm trong hoá đơn đồng bộ" và "Không tìm thấy hóa đơn con!" | Về danh sách |
| 3 | Lỗi (toast BE) | Không tìm thấy hoá đơn | "Không tìm thấy hoá đơn" | — |
| 4 | Lỗi (toast) | Không lấy được thông tin sản phẩm khi chọn/ghép | "Không lấy được thông tin sản phẩm" | — |
| 5 | Cảnh báo (toast) | Bấm "Thanh toán" chưa chọn khách hàng | "Vui lòng chọn khách hàng!" | Không gửi |
| 6 | Cảnh báo (toast) | Có sản phẩm chưa chọn kho | "Có {{ count }} sản phẩm chưa chọn kho!" | Không gửi |
| 7 | Cảnh báo (toast) | Sản phẩm dùng lô chưa chọn lô | "Vui lòng chọn lô cho sản phẩm sử dụng lô!" | Không gửi |
| 8 | Cảnh báo (toast) | Số lượng vượt tồn kho (công ty không cho bán âm kho) | "Số lượng vượt quá tồn kho!" | Không gửi |
| 9 | Cảnh báo (toast) | ĐVT không trùng ĐVT sản phẩm từ thuế | "Đơn vị tính không trùng với đơn vị tính sản phẩm từ thuế!" | Không gửi |
| 10 | Cảnh báo (tooltip dòng) | Dòng chưa chọn kho | "Vui lòng chọn kho!" | — |
| 11 | Cảnh báo (tooltip dòng) | Dòng dùng lô chưa chọn lô | "Vui lòng chọn lô hàng!" | — |
| 12 | Cảnh báo (tooltip dòng) | Dòng vượt tồn kho | "Số lượng vượt quá tồn kho!" | — |
| 13 | Cảnh báo (toast) | Bấm "Chọn lô" khi chưa chọn kho | "Vui lòng chọn kho!" | Không mở chọn lô |
| 14 | Cảnh báo (toast) | Thêm phụ thu nhưng thiếu sản phẩm phụ thu mặc định | "Không tìm thấy sản phẩm phụ thu!" | — |
| 15 | Pop-up xác nhận | Số lượng dòng ≤ 0 | Tiêu đề "Xóa sản phẩm": "Bạn chắc chắn muốn xóa sản phẩm {{ name }} khỏi danh sách sản phẩm đơn hàng?"; nút "Hủy" / "Xóa" | Xóa → bỏ dòng; đóng → số lượng về 1 |
| 16 | Pop-up | Bấm "Thanh toán" hợp lệ | Modal "Xác nhận thanh toán" (chiều bán ra): "Số tiền cần thanh toán", "Phương thức thanh toán:", "Khách trả", "Ghi nợ" | Xem #17–19 |
| 17 | Cảnh báo (toast) | Chưa có phương thức thanh toán nào để chọn | "Vui lòng thêm phương thức thanh toán" | Không xác nhận |
| 18 | Cảnh báo (toast + dòng) | Chọn "Khác" chưa nhập phương thức thanh toán hoá đơn | "Vui lòng nhập hình thức thanh toán!" | Không xác nhận |
| 19 | Cảnh báo (toast + dòng) | Số tiền khách trả nhỏ hơn số cần thanh toán (không ghi nợ) | "Số tiền trả phải lớn hơn hặc bằng số tiền cần thanh toán!" | Không xác nhận |
| 20 | Thành công (toast) | Tạo đơn thành công | Nội dung do BE trả; mặc định "Tạo đơn hàng thành công!" | Đóng modal, về danh sách |
| 21 | Thành công (toast, không dùng) | Hàm "Lưu đơn" (nút đã ẩn) | "Lưu đơn hàng thành công!" | Không đạt tới được từ giao diện |
| 22 | Lỗi (toast BE) | Hoá đơn không phải "Hóa đơn mới" (`TAX_INVOICE_NOT_NEW`) | "Hệ thống chỉ cho phép tạo đơn hàng với trạng thái \"Hóa đơn mới\"" | Ở lại màn |
| 23 | Lỗi (toast BE) | Không tìm thấy hoá đơn (`NOT_FOUND_TAX_INVOICE`) | "Không tìm thấy hoá đơn" | — |
| 24 | Lỗi (toast BE) | Không tạo được đơn (`CREATE_BILL_FROM_INVOICE_FAILED`) | "Không thể tạo được đơn hàng từ hoá đơn đồng bộ từ thuế về" | — |
| 25 | Lỗi (toast BE) | Gọi POS BE không có dữ liệu (`ERROR_CALL_BACKEND`) | `ERROR_CALL_BACKEND` (mã thô) | — |
| 26 | Lỗi (toast BE) | Hai sản phẩm thuế trùng ghép cặp | "Các sản phẩm từ thuế có trùng tên, đơn vị tính và mã sản phẩm không thể ghép cặp với 2 sản phẩm khác nhau trong POS" | — |
| 27 | Lỗi (toast BE) | Kiểm tra dữ liệu đơn hàng của dịch vụ thuế không đạt (hiếm — FE đã chặn) | `TAX_INVOICE_ID_NOT_NULL`: "ID hóa đơn thuế không được để trống" · `BILL_DETAIL_NOT_NULL`: "Danh sách chi tiết hóa đơn không được để trống" · `CUSTOMER_ID_NOT_NULL`: "ID khách hàng không được để trống" · `BILL_DATE_NOT_NULL`: "Ngày hóa đơn không được để trống" · `DELIVERY_TYPE_INVALID`: "Hình thức giao hàng không hợp lệ" · `QUANTITY_PRODUCT_NOT_NULL`: "Số lượng sản phẩm không được để trống" · `QUANTITY_PRODUCT_INVALID`: "Số lượng sản phẩm không hợp lệ" · `TOTAL_PRETAX_NOT_NULL`: "Tổng tiền trước thuế không được để trống" · `TOTAL_PRE_TAX_INVALID`: "Tổng tiền trước thuế không hợp lệ" · `AMOUNT_NOT_NULL`: "Số tiền không được để trống" · `AMOUNT_INVALID`: "Số tiền không hợp lệ" · `AMOUNT_GREATER_THAN_ZERO`: "Số tiền phải lớn hơn 0" · `VAT_RATE_NOT_NULL`: "Thuế suất không được để trống" · `TOTAL_AMOUNT_NOT_NULL`: "Tổng tiền không được để trống" · `BILL_STATUS_IN_VALID`: "Trạng thái của hóa đơn không hợp lệ" · `DESCRIPTION_MAX_LENGTH`: "Ghi chú vượt quá độ dài cho phép" · `BILL_BUYER_NAME_MAX_LENGTH`: "Tên người mua vượt quá độ dài cho phép" · `PAYMENT_METHOD_MAX_LENGTH`: "Phương thức thanh toán vượt quá độ dài cho phép" · `UNIQUE_KEY_NOT_NULL`: "Khóa duy nhất (uniqueKey) không được để trống" · `PRODUCTS_NOT_NULL`: "Danh sách sản phẩm không được để trống" · `PRODUCT_ID_NOT_NULL`: "ID sản phẩm không được để trống" · `PRODUCT_ID_NOT_VALID`: "ID sản phẩm không hợp lệ" · `PPU_ID_NOT_NULL`: "ID đơn vị tính không được để trống" · `PRODUCT_NAME_NOT_NULL`: "Tên sản phẩm không được để trống" · `PRODUCT_NAME_MAX_LENGTH_INVALID`: "Tên sản phẩm vượt quá độ dài cho phép" · `UNIT_PRICE_INVALID`: "Đơn giá không hợp lệ" · `WAREHOUSE_ID_NULL`: "ID kho không được để trống" · `POSITION_ID_INVALID`: "Vị trí không hợp lệ" · `LICENSEPLATES_INVALID`: "Biển số xe không hợp lệ" · `TAXI_ADDRESS_INVALID`: "Địa chỉ taxi không hợp lệ" · `BILL_LICENSE_PLATE_NOT_NULL`: "Biển số xe không được để trống" · `FEATURE_NOT_NULL`: "Tính năng không được để trống" | Không tạo đơn |
| 28 | Lỗi (toast BE) | Lỗi nghiệp vụ của POS khi tạo đơn (tồn kho, lô, …) | Nội dung do POS BE trả về qua dịch vụ thuế (chưa liệt kê — xem SRS Bán hàng) | — |

#### 3.5.7. FR-TAX-07 – Liên kết hoá đơn thuế ↔ phiếu nhập kho / đơn hàng

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi (toast BE) | Thay thế đơn "ĐH từ HĐ bán ra" (`CANNOT_REPLACE_TAX_INTEGRATION`) | "Không thể thay thế hóa đơn được lấy từ cơ quan thuế" | Không thay thế |
| 2 | Lỗi (toast BE) | Trả hàng/điều chỉnh đơn "ĐH từ HĐ bán ra" (`CANNOT_ADJUST_TAX_INTEGRATION`) | "Không thể điều chỉnh hóa đơn được lấy từ cơ quan thuế" | Không thực hiện |
| 3 | Cảnh báo (toast/nhãn) | Huỷ đơn có hoá đơn hợp lệ | "Đơn hàng có hóa đơn hợp lệ, không được phép hủy đơn hàng" | Không huỷ |
| 4 | Thông tin (nhãn) | Nguồn đơn/nguồn hoá đơn | "ĐH từ HĐ bán ra" · "HĐ bán ra" · "HĐ từ POS" · "ĐH từ POS" | — |
| 5 | Lỗi (không hiện) | Gỡ liên kết thất bại sau khi xoá phiếu/đơn | (không hiển thị) | Chỉ ghi log |
| 6 | Lỗi (không hiện) | Không tìm thấy chứng từ để gỡ (`RS_INOUT_WARD_NOT_FOUND_TO_DELETE`, `BILL_NOT_FOUND_TO_DELETE`) | Nội bộ: "Không tìm thấy phiếu nhập xuất kho từ hoá đơn đồng bộ về để xoá" · "Không tìm thấy bill tương ứng để xóa" | Ghi log |

#### 3.5.8. FR-TAX-08 – Kết nối tài khoản Cơ quan Thuế, trạng thái xác minh, tự động đồng bộ

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Cảnh báo (dòng lỗi) | Để trống tên đăng nhập | "Tên đăng nhập không được để trống!" | Không gửi |
| 2 | Cảnh báo (dòng lỗi) | Để trống mật khẩu | "Mật khẩu không được để trống!" | Không gửi |
| 3 | Thành công (toast) | Gửi yêu cầu kết nối thành công | "Gửi yêu cầu kết nối thành công!" | Chuyển nhãn "Đang chờ xác minh" |
| 4 | Thông tin (nhãn) | Trạng thái chờ | "Đang chờ xác minh" | — |
| 5 | Thành công (toast, WebSocket) | EB HUB xác nhận đăng nhập thuế thành công | "Xác minh thành công" | Hiện khối tự động đồng bộ |
| 6 | Lỗi (toast, WebSocket) | Đăng nhập thuế thất bại | "Xác minh thất bại" | Cho nhập lại |
| 7 | Thành công (toast) | Lưu cấu hình tự động đồng bộ | "Cập nhật cấu hình tự động đồng bộ hóa đơn thành công." | — |
| 8 | Lỗi (toast) | Lưu cấu hình tự động đồng bộ không thành công | "Không lưu được cấu hình tự động đồng bộ. Vui lòng thử lại." | Hoàn lại công tắc |
| 9 | Lỗi (toast BE) | Không kết nối được EB HUB (`GET_EB_TAX_HUB_TOKEN_ERROR`) | "Không thể kết nối tới hệ thống EB HUB" | — |
| 10 | Lỗi (toast BE) | EB HUB từ chối đăng nhập (`LOGIN_TAX_HUB_FAILED`) | "Đăng nhập hệ thống Thuế thất bại" | — |
| 11 | Lỗi (toast BE) | Kiểm tra dữ liệu tài khoản (hiếm — FE đã chặn trống) | `USERNAME_TAX_ACCOUNT_NOT_NULL`: "Tên đăng nhập hệ thống Thuế không được để trống" · `USERNAME_TAX_ACCOUNT_INVALID_LENGTH`: "Tên đăng nhập hệ thống Thuế không hợp lệ, chỉ chấp nhận độ dài 1 - 50 ký tự" · `PASSWORD_TAX_ACCOUNT_NOT_NULL`: "Mật khẩu đăng nhập hệ thống Thuế không được để trống" · `PASSWORD_TAX_ACCOUNT_INVALID_LENGTH`: "Mật khẩu đăng nhập hệ thống Thuế không hợp lệ, chỉ chấp nhận độ dài 1 - 50 ký tự" | Không lưu |
| 12 | Lỗi (toast BE) | Cập nhật cấu hình đồng bộ thất bại (`UPDATE_INVOICE_TAX_AUTO_SYNC_CONFIG_FAILED`) | "Cập nhật cấu hình đồng bộ hóa đơn thất bại" | — |
| 13 | Lỗi (không hiện gì) | Tải tài khoản hiện có lỗi (GET) | (không hiển thị) | Form trống |
| 14 | Thông tin (nhãn) | Điều kiện tự động đồng bộ | "Cấu hình tự động đồng bộ hóa đơn" · "Tự động đồng bộ hóa đơn mua vào từ Cơ quan Thuế, mỗi 60 phút một lần." | — |
| 15 | Lỗi (toast BE) | Tính năng "Tự động đồng bộ" chưa có API trên nhánh dịch vụ thuế đã đọc (`PUT /v1/integration/tax/sync-process/auto-sync-config`) | Toast lỗi của gateway/BE (404 hoặc mã thô) — **[ASSUMPTION]** nội dung chưa xác định | Công tắc hoàn lại; xem Open questions #1 |

#### 3.5.9. FR-TAX-09 – Callback và xử lý nền của dịch vụ thuế (không có giao diện)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi nội bộ (không hiển thị) | Thiếu chữ ký đối tác (`MISSING_PARTNER_SIGNATURE`) | "Thiếu thông tin chữ ký" | HTTP 401 |
| 2 | Lỗi nội bộ (không hiển thị) | Chữ ký không hợp lệ (`VERIFY_PARTNER_FAILED`) | "Thông tin chữ ký không hợp lệ" | HTTP 401 |
| 3 | Lỗi nội bộ (không hiển thị) | Thiếu mã tác vụ / dữ liệu (`MISSING_TASK_ID`, `MISSING_DATA_BODY`, `INVALID_TASK_ID`) | "Task ID không được để trống" · "Yêu cầu dữ liệu trong 'data' của yêu cầu không được bỏ trống" · "TaskId không hợp lệ" | Báo lỗi cho EB HUB |
| 4 | Lỗi nội bộ (không hiển thị) | Không tìm thấy công ty theo mã tác vụ (`COMPANY_NOT_FOUND_WITH_TASK_ID`) | "Không có thông tin công ty khớp với task ID {0}" | — |
| 5 | Lỗi nội bộ (không hiển thị) | Tác vụ/chi tiết đã xử lý (`TASK_ALREADY_PROCESSED`, `INVOICE_DETAIL_HAS_PROCESSED`) | "Tiến trình này đã được xử lý" · "Thông tin chi tiết của hóa đơn này đã được xử lý" | Bỏ qua |
| 6 | Lỗi nội bộ (không hiển thị) | Chi tiết không khớp hoá đơn nào (`INVALID_INVOICE_DETAIL`); lưu chi tiết lỗi (`SAVE_INVOICE_DETAIL_FAILED`); thiếu file zip (`INVOICE_ZIP_FILE_NULL`); gửi WebSocket lỗi (`SEND_DATA_TO_WEBSOCKET_FAIL`) | "Thông tin sản phẩm hóa đơn không khớp với hóa đơn nào" · "Lưu thông tin chi tiết hóa đơn thất bại" · "Nội dung file ZIP hóa đơn không được để trống" · "Gửi dữ liệu đến WebSocket lỗi" | Ghi log |
| 7 | Lỗi nội bộ (tooltip FR-TAX-03) | Dữ liệu trả về rỗng | "Dữ liệu trả về rỗng" | Tiến trình thất bại |

#### 3.5.10. FR-TAX-10 – Toast/Pop-up dùng chung (interceptor)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi (toast) | `status=false` ở HTTP 200 / HTTP lỗi | Tiêu đề "Thông báo": `message[0].message` hoặc mã thô | — |
| 2 | Lỗi (toast) | Mất mạng | "Mất kết nối internet, vui lòng kiểm tra lại đường truyền và thử lại sau." | — |
| 3 | Lỗi (toast) | HTTP 429 | "Bạn đang thực hiện quá nhiều yêu cầu trong thời gian ngắn. Vui lòng thử lại sau." | — |
| 4 | Lỗi (pop-up) | Token hết hạn | Tiêu đề "Đăng nhập thất bại": "Phiên đăng nhập của quý khách đã hết hạn. Quý khách vui lòng đăng nhập lại để tiếp tục sử dụng phần mềm." | Đăng nhập lại |
| 5 | Lỗi (pop-up) | Hết hạn dùng thử | "Thời hạn dùng thử của phần mềm ĐÃ HẾT HẠN. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." | Chặn |
| 6 | Lỗi (pop-up) | Tài khoản khoá/hết hạn | "Tài khoản của bạn đã bị khóa hoặc hết hạn phần mềm. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." | Chặn |
| 7 | Lỗi (pop-up) | Chưa thanh toán | "Tài khoản của bạn đã bị khóa do chưa thanh toán phí phần mềm. Để tiếp tục sử dụng, vui lòng liên hệ 190056565 để được hỗ trợ thanh toán. Xin cảm ơn!" | Chặn |
| 8 | Lỗi (pop-up) | Công ty bị xoá | "Công ty không tồn tại, vui lòng kiểm tra lại tài khoản đăng nhập" | Chặn |
| 9 | Lỗi (toast) | Lỗi không dịch được của BE (chưa có bản dịch) | Mã lỗi thô (ví dụ `ERROR_CALL_BACKEND`) | — |
| 10 | Lỗi (toast BE, chung) | Lỗi hệ thống chung của thư viện BE | Tuỳ lỗi: "Yêu cầu không hợp lệ", "Lỗi không xác định", "Dữ liệu không hợp lệ" (nội dung cơ sở của thư viện, **[ASSUMPTION]** có thể hiển thị với mọi API dịch vụ thuế) | — |

---

## 4. Tổng hợp thống kê

| Phần | Chức năng | Số Toast/Popup |
| --- | --- | --- |
| A | FR-LIST-01 – Tra cứu, lọc, chọn hoá đơn, cảnh báo hết hoá đơn | 7 |
| A | FR-LIST-02 – Phát hành 1 hoá đơn | 23 |
| A | FR-LIST-03 – Phát hành hàng loạt | 11 |
| A | FR-LIST-04 – Sửa hoá đơn chưa phát hành | 9 |
| A | FR-LIST-05 – Xem hoá đơn (PDF) và xem chi tiết | 7 |
| A | FR-LIST-06 – Gửi hoá đơn qua email | 11 |
| A | FR-LIST-07 – Đổi mẫu số hoá đơn hàng loạt | 8 |
| A | FR-LIST-08 – Xuất Excel | 9 |
| A | FR-LIST-09 – Xem lỗi phát hành & hướng dẫn khắc phục | 3 |
| A | FR-LIST-10 – Toast/Pop-up dùng chung (interceptor) | 6 |
| **A** | **Cộng phần A** | **94** |
| B | FR-EI-01 – Truy cập màn, tra cứu, lọc, cấu hình cột | 9 |
| B | FR-EI-02 – Xem chi tiết hoá đơn | 3 |
| B | FR-EI-03 – Xem hoá đơn (PDF) | 8 |
| B | FR-EI-04 – Phát hành 1 hoá đơn | 8 |
| B | FR-EI-05 – Sửa hoá đơn | 10 |
| B | FR-EI-06 – Gửi hoá đơn qua email | 15 |
| B | FR-EI-07 – Lấy dữ liệu hoá đơn từ EasyInvoice | 20 |
| B | FR-EI-08 – Toast/Pop-up dùng chung (interceptor) | 10 |
| **B** | **Cộng phần B** | **83** |
| C | FR-ECOM-01 – Tra cứu, lọc, chọn hoá đơn, banner cảnh báo | 6 |
| C | FR-ECOM-02 – Xem chi tiết, xem PDF, gửi mail | 14 |
| C | FR-ECOM-03 – Phát hành hoá đơn (1 và hàng loạt) | 13 |
| C | FR-ECOM-04 – Xoá hoá đơn chưa phát hành | 7 |
| C | FR-ECOM-05 – Xuất Excel | 3 |
| C | FR-ECOM-06 – Sửa hoá đơn sàn | 19 |
| C | FR-ECOM-07 – Xuất hoá đơn từ đơn hàng sàn | 33 |
| C | FR-ECOM-08 – Gửi thông báo sai sót hoá đơn | 12 |
| C | FR-ECOM-09 – Cấu hình phát hành hoá đơn của gian hàng | 20 |
| C | FR-ECOM-10 – Toast/Pop-up dùng chung (cảnh báo cấu hình hoá đơn, interceptor, toast AI) | 21 |
| **C** | **Cộng phần C** | **148** |
| D | FR-CFG-01 – Khung màn hình & điều hướng tab | 3 |
| D | FR-CFG-02 – Kết nối tài khoản HĐĐT (EI/NGP/VTE/MOBI) | 11 |
| D | FR-CFG-03 – Huỷ liên kết tài khoản HĐĐT | 3 |
| D | FR-CFG-04 – Cấu hình thông tin hoá đơn | 17 |
| D | FR-CFG-05 – Cập nhật đường dẫn hoá đơn | 2 |
| D | FR-CFG-06 – Modal nhắc cấu hình sau khi kết nối | 1 |
| D | FR-CFG-07 – Mã Cơ quan Thuế cấp | 2 |
| D | FR-CFG-08 – Cấu hình bán hàng | 19 |
| D | FR-CFG-09 – Cấu hình sản phẩm | 14 |
| D | FR-CFG-10 – Cấu hình khách hàng | 2 |
| D | FR-CFG-11 – Cấu hình thông báo | 8 |
| D | FR-CFG-12 – Cấu hình HKD | 3 |
| D | FR-CFG-13 – Kết nối CSDL Dược Quốc gia (nhà thuốc) | 13 |
| D | FR-CFG-14 – Kết nối ngân hàng / cổng thanh toán (BIDV, TCB, VCB) | 41 |
| D | FR-CFG-15 – Xác nhận OTP (BIDV) | 4 |
| D | FR-CFG-16 – Thông tin cửa hàng | 24 |
| D | FR-CFG-17 – Định dạng số | 7 |
| D | FR-CFG-18 – Kết nối Cơ quan Thuế | 7 |
| D | FR-CFG-19 – Các khối phụ theo ngành | 18 |
| D | FR-CFG-20 – Toast/Pop-up dùng chung (interceptor) | 12 |
| **D** | **Cộng phần D** | **211** |
| E | FR-TAX-01 – Danh sách hoá đơn thuế, tìm kiếm, bộ lọc, cấu hình cột, khoá tính năng | 4 |
| E | FR-TAX-02 – Đồng bộ hoá đơn từ thuế | 11 |
| E | FR-TAX-03 – Lịch sử đồng bộ và hủy tiến trình | 8 |
| E | FR-TAX-04 – Xem hoá đơn dạng PDF và xuất PDF | 5 |
| E | FR-TAX-05 – Tạo phiếu nhập kho từ hoá đơn mua vào | 39 |
| E | FR-TAX-06 – Tạo đơn hàng từ hoá đơn bán ra | 28 |
| E | FR-TAX-07 – Liên kết hoá đơn thuế ↔ phiếu nhập kho / đơn hàng | 6 |
| E | FR-TAX-08 – Kết nối tài khoản Cơ quan Thuế, trạng thái xác minh, tự động đồng bộ | 15 |
| E | FR-TAX-09 – Callback và xử lý nền của dịch vụ thuế (không có giao diện) | 7 |
| E | FR-TAX-10 – Toast/Pop-up dùng chung (interceptor) | 10 |
| **E** | **Cộng phần E** | **133** |
| | **TỔNG CỘNG** | **669** |

| Loại | Số lượng |
| --- | --- |
| Lỗi | 375 |
| Cảnh báo | 105 |
| Thành công | 60 |
| Popup xác nhận | 21 |
| Popup khác | 34 |
| Khác (thông tin, tooltip, inline…) | 74 |
| **Tổng** | **669** |

---

## 5. Ghi chú cải tiến

> Danh sách dưới đây là các vấn đề phát hiện khi rà soát, cần Dev/PO xem xét. Câu đề xuất thay thế nằm ở trang `de-xuat-toast-popup-hoa-don.md`.

1. **Toast hiện mã thô hoặc chuỗi kỹ thuật:**
   - Mã thô hiện ra màn hình: `EXCEPTION_ERROR` (C FR-ECOM-02 STT 13, 03 STT 13, 07 STT 32), `SUCCESS` (C FR-ECOM-03 STT 9), `BILLS_INVALID` (C FR-ECOM-08 STT 8, do BE truyền ngược tham số), `ERROR_CALL_BACKEND` (E FR-TAX-05 STT 36, 06 STT 25, 10 STT 9), `message[0].code` (A FR-LIST-05 STT 3).
   - Câu hiện thành "EasyInvoice: null" vì câu viết cứng không qua bản dịch: B FR-EI-03 STT 2–6, FR-EI-06 STT 9–14.
   - Câu tiếng Anh hoặc chuỗi JSON thô:
     - "Failed to delete invoice…" (C FR-ECOM-04 STT 7).
     - JSON lộ "Code", "FKey" (C FR-ECOM-02 STT 14, 07 STT 33, 08 STT 12).
     - Tên trường tiếng Anh "CustomerName", "NationalIdNo", "Channel Id" (D FR-CFG-14 STT 36–37).
     - "API BankHub", "Response" (D FR-CFG-14 STT 38), "comId" (D FR-CFG-14 STT 41).
   - Lộ thuật ngữ nội bộ:
     - "customerId", "Ikey", "URL", "Id công ty", "Request" (A FR-LIST-01 STT 5, 03 STT 10, 05 STT 4/6, 06 STT 5; B FR-EI-07 STT 11/14).
     - "Loại nhật ký" (A FR-LIST-02 STT 22), "EB HUB" (E FR-TAX-02 STT 10, 08 STT 9), "hóa đơn con" (E FR-TAX-05 STT 3).
     - "prefix" (D FR-CFG-08 STT 1–2), "barcode" (D FR-CFG-09 STT 7), "Mã config" (D FR-CFG-19 STT 3).
2. **Câu sai ngữ cảnh:**
   - "Gửi dữ liệu thành công" dùng cho mọi việc và hiện cả khi chỉ mở PDF: A FR-LIST-02 STT 17–18, 05 STT 1, 06 STT 4; B FR-EI-03 STT 1; C FR-ECOM-02 STT 1.
   - "Cập nhật thông tin thành công!" dùng chung cho kết nối, xoá liên kết và lưu cấu hình: D FR-CFG-02/03/04.
   - Tiêu đề "Đăng nhập thất bại" hiện khi người dùng đang dùng phần mềm: A FR-LIST-10 STT 4, B FR-EI-08 STT 7–8.
   - Các câu khác:
     - "Email đăng nhập không hợp lệ" khi gửi mail (A FR-LIST-06 STT 10).
     - Bấm "Trả hàng" nhưng câu báo "điều chỉnh" (E FR-TAX-07 STT 2).
     - "Điều kiện tìm kiếm…" trên màn đồng bộ (E FR-TAX-02 STT 11).
     - "tạo đơn hàng tự động" trong khi đúng là tự động tạo hóa đơn (C FR-ECOM-09 STT 15–16).
3. **Sai chính tả / sai nhãn:**
   - Chính tả: "hóa đon" (A FR-LIST-04 STT 5, B FR-EI-02 STT 3, 05 STT 5/9), "Thuế xuất" (C FR-ECOM-09 STT 7, D FR-CFG-04 STT 12), "được để trống" thiếu "không" (C FR-ECOM-06 STT 4, 07 STT 3), "stauts" (C FR-ECOM-07 STT 32), "tiến tính" (E FR-TAX-02 STT 6), "hặc" (E FR-TAX-05 STT 29, 06 STT 19), "tìn" (E FR-TAX-05 STT 19), "đươc" (D FR-CFG-14 STT 37), "kí tự" (D FR-CFG-13 STT 12), "Sản phẩm sản phẩm" (E FR-TAX-05 STT 13).
   - Nhãn lệch với giao diện:
     - "thuế GTGT" khác nhãn "% VAT" (D FR-CFG-04 STT 5).
     - "loại chiết khấu" khác "Loại hình giảm giá" (D FR-CFG-08 STT 18).
     - "sản phẩm đặc trưng" khác "Hàng đặc thù" (D FR-CFG-08 STT 15, 09 STT 11).
     - "Mẫu số ký hiệu" khác "Mẫu số hóa đơn" (B FR-EI-07 STT 2).
     - "Họ và tên" khác "Họ tên người liên hệ" (D FR-CFG-16 STT 9).
   - Định dạng: viết hoa giữa câu "Không hợp lệ" (D FR-CFG-14 STT 20/24); nút viết in hoa "XÁC THỰC NGAY" (D FR-CFG-14 STT 7); khoảng trắng thừa (D FR-CFG-14 STT 33/38).
4. **Lỗi xảy ra nhưng màn hình không báo gì:**
   - Lỗi khi tải danh sách (GET) không hiện thông báo: A FR-LIST-01 STT 5; B FR-EI-01 STT 2–6, 18; C FR-ECOM-01 STT 5; E FR-TAX-01 STT 4, 03 STT 8, 05 STT 5, 08 STT 13.
   - Mọi lỗi khi xem PDF đều không hiện: B FR-EI-03; E FR-TAX-04 STT 4–5.
   - Toast thành công giả khi BE đã loại hóa đơn: B FR-EI-04 STT 3–7.
   - Bấm "Sửa" không có phản hồi: B FR-EI-05 STT 9.
   - Việc chạy nền không báo khi xong hoặc khi lỗi: A FR-LIST-07 STT 3; B FR-EI-07 STT 16–17.
   - Vào màn khi không có quyền bị chuyển về trang chủ mà không có thông báo: B FR-EI-01 STT 9.
   - Lỗi ở bước xác minh làm nhãn "Đang chờ xác minh" treo mãi: E FR-TAX-09 STT 4.
   - Xuất Excel thành công nhưng không có thông báo: C FR-ECOM-05 STT 3.
5. **Hiện 2 toast cùng lúc** (toast của màn + toast interceptor/Toast AI): C FR-ECOM-03 STT 12, 07 STT 22; D FR-CFG-09 STT 9, 11 STT 8, 15 STT 3, 17 STT 4; E FR-TAX-05 STT 2–3/33, 06 STT 2, 08 STT 8/12.
6. **FE che mất câu BE:** câu "tiến trình khác đang xử lý" bị FE thay bằng câu chung (A FR-LIST-08 STT 5–6); FE hiện nguyên đối tượng lỗi (A FR-LIST-03 STT 9); câu "Lỗi" thay cho nội dung lỗi gốc của EasyInvoice (B FR-EI-07 STT 9); BE đổi lỗi thiếu tài khoản/mật khẩu thành "Lỗi hệ thống" (B FR-EI-03 STT 5/7, 06 STT 11).
7. **Thiếu gợi ý hành động / câu mơ hồ:**
   - "lên hóa đơn phát hành hóa đơn để ký gửi thông điệp" (A FR-LIST-02 STT 11).
   - "Trạng thái hóa đơn không hợp lệ" (A FR-LIST-03 STT 7).
   - "Lỗi thời gian…" (C FR-ECOM-09 STT 3–5).
   - "Thuế sản phẩm không hợp lệ" không nêu quy tắc (C FR-ECOM-06 STT 1).
   - "Hóa đơn không được xóa" gộp nhiều lý do (C FR-ECOM-04 STT 6).
   - "Giá trị không hợp lệ" (D FR-CFG-04 STT 6).
   - "Cấu hình giá xăng không hợp lệ" (D FR-CFG-08 STT 7).
   - "Lỗi lưu cấu hình" (D FR-CFG-10 STT 2).
   - "Số lượng mail tối đa" thiếu con số (A FR-LIST-06 STT 9, B FR-EI-06 STT 8).
8. **Nhãn nút gây hiểu lầm:**
   - Nút "Hủy" đứng cạnh thao tác "hủy liên kết/hủy tiến trình": D FR-CFG-03 STT 1, 14 STT 5; E FR-TAX-03 STT 1.
   - Nút "Hủy bỏ" vẫn cho rời trang: C FR-ECOM-06 STT 17.
   - Nút "Kiểm tra lại" thực chất chuyển sang màn cấu hình: C FR-ECOM-10 STT 1.
   - Nút "Hướng dẫn sửa lỗi" thực chất chuyển sang màn khác: A FR-LIST-09 STT 3.
9. **Quy tắc FE và BE lệch nhau:**
   - Mã cân: FE yêu cầu đúng 2 chữ số, BE cho tối đa 10 ký tự (D FR-CFG-08 STT 2/19).
   - Giới hạn ký tự ngân hàng lệch nhau: kênh liên kết 10/15, chủ tài khoản TCB 10/255, CCCD 50/12/20 (D FR-CFG-14).
   - Ô tên đăng nhập/mật khẩu thuế chưa giới hạn 50 ký tự như BE (E FR-TAX-08 STT 11).
   - Điều kiện `> 5` đang cho phép 6 dòng (D FR-CFG-19 STT 10).
   - Lỗi ID dịch vụ hiện dưới ô Chủ tài khoản (D FR-CFG-14 STT 22).
   - Số tổng đài lệch nhau: FE 190056565, BE 1900565653, banner 19003369 (B FR-EI-08 STT 7, A FR-LIST-01 STT 2).
10. **Luồng gây mất thao tác của người dùng:**
    - Popup "Dữ liệu thay đổi" đang bị comment nên đổi tab là mất dữ liệu chưa lưu (D FR-CFG-01 STT 3).
    - Sai mã OTP thì modal đóng, không bấm "Gửi lại" được (D FR-CFG-15 STT 3–4).
    - Modal Thông báo sai sót đóng trước khi có phản hồi (C FR-ECOM-08 STT 6/7/11).
    - Ô "Ngày tạo lập" chỉ đọc mà vẫn báo trống (C FR-ECOM-08 STT 1).
    - Cùng một cảnh báo hết số hóa đơn hiện 2 lần, ở cả banner và pop-up (A FR-LIST-01 STT 2/7).
