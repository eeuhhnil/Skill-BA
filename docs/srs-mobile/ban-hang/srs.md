---
feature: ban-hang-mobile-app
title: Nghiệp vụ Bán hàng & Quản lý Bàn — EasyPOS Mobile App
nguon_goc: "Viết lại từ tài liệu reverse-engineer mã nguồn: SRS-EasyPOS-review/srs-ban-hang-mobile-app.html"
ngay_viet: 2026-12-31
trang_thai: draft
version: 1
---

# SRS — Nghiệp vụ Bán hàng & Quản lý Bàn (EasyPOS Mobile App)

> Tài liệu này viết lại theo đúng template SRS công ty từ bản khảo sát mã nguồn app Mobile (Flutter) hiện có. Đã bỏ toàn bộ chi tiết kỹ thuật (tên class, file path, mã API, locale key) — chỉ giữ lại nghiệp vụ để PO/CSKH/QA/Dev cùng đọc hiểu. Mục Toast/Popup được đề xuất lại theo đúng bộ quy tắc đang áp dụng cho các tài liệu Toast/Popup Web (Kho, Sản phẩm, Bán hàng, Đơn hàng, Hóa đơn): không gộp nhiều điều kiện lỗi khác nhau thành một câu chung chung, và lỗi validate 1 trường trên form đang mở thì chuyển thành Inline FE thay vì toast.

## 1. Tổng quan

### 1.1 Mục đích

Đặc tả nghiệp vụ tạo đơn, thanh toán, bán hàng offline, hỗ trợ đa loại hình kinh doanh và quản lý khu vực/bàn/phòng trên EasyPOS Mobile & Tablet App, dùng để PO/BA/QA/CSKH/Dev tra cứu thống nhất điều kiện kiểm tra, phân quyền và toàn bộ nội dung Toast/Popup hiển thị cho người dùng.

### 1.2 Đối tượng sử dụng

| Vai trò | Mục đích sử dụng |
|---|---|
| Thu ngân / Nhân viên bán hàng | Thao tác trực tiếp trên điện thoại/máy tính bảng, kể cả khi mất mạng (chế độ Offline). |
| Quản lý cửa hàng | Phân quyền nhân viên, giám sát huỷ/xoá/trả/thay thế đơn và đồng bộ offline. |
| QA / CSKH | Tra cứu nguyên văn thông báo và điều kiện kích hoạt để kiểm thử/hỗ trợ khách hàng. |

### 1.3 Phạm vi áp dụng

- Nền tảng: ứng dụng chạy trên điện thoại (chuyển màn Chọn sản phẩm ↔ Giỏ hàng) và máy tính bảng (hiển thị song song 2 khung, hỗ trợ màn hình phụ).
- Hỗ trợ cả chế độ **Online** và **Offline** (với các loại hình kinh doanh được phép offline).
- Tiện ích riêng trên Mobile: quét mã vạch, đặt hàng bằng giọng nói, thanh toán nhanh, in trực tiếp/in tạm tính/báo bếp.
- [ASSUMPTION] FR-04 đến FR-08 (Thay thế, Huỷ, Xoá, Gộp/Tách, Trả hàng đơn) thuộc phạm vi SRS "Nghiệp vụ Đơn hàng — Mobile App" riêng, không lặp lại ở tài liệu này; mã FR ở đây giữ nguyên theo bộ mã dùng chung toàn bộ mobile app để tiện tham chiếu chéo.

### 1.4 Luồng chính trên App

```mermaid
flowchart LR
    A[Mở màn Bán hàng] --> B[Tạo đơn hàng
theo loại hình kinh doanh]
    B --> C[Thanh toán / Lưu tạm]
    C --> D[Hậu xử lý: trừ kho,
báo bếp, in, đồng bộ màn phụ]
    B -.offline.-> E[Lưu đơn Offline]
    E -.có mạng lại.-> C
    C --> F[Đơn chưa hoàn thành]
    C --> G[Đơn đã hoàn thành]
    F --> H[Gộp / Tách đơn]
    F --> I[Huỷ đơn]
    G --> J[Thay thế đơn]
    G --> K[Trả hàng]
```

## 2. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích |
|---|---|---|---|
| US-01 | Thu ngân | Tạo đơn nhanh trên điện thoại/máy tính bảng (chạm, quét mã vạch, giọng nói, thanh toán nhanh) đúng quy tắc của từng loại hình kinh doanh. | Phục vụ khách nhanh tại quầy/bàn, giảm thao tác lặp. |
| US-02 | Thu ngân | Bán hàng liên tục kể cả khi mất mạng, được cảnh báo khi bộ nhớ máy thấp và tự động đồng bộ khi có mạng lại. | Không gián đoạn bán hàng tại điểm bán. |
| US-03 | Thu ngân | Nhận thông báo tiếng Việt rõ ràng ngay trên app (tồn kho, lô, IMEI, cấu hình hoá đơn điện tử, hạn mức QR, chênh lệch thuế) trước khi gửi lên hệ thống. | Tự sửa ngay lỗi nhập liệu mà không mất dữ liệu giỏ hàng. |
| US-04 | Quản lý cửa hàng | Quản lý khu vực, bàn/phòng, nhận đặt chỗ và gọi món qua QR. | Sắp xếp phục vụ khách hợp lý, giảm sai sót ghi order. |

## 3. Danh sách các chức năng

| FR-ID | Tên chức năng | Mức độ hỗ trợ trên Mobile |
|---|---|---|
| FR-01 | Tạo đơn hàng (CORE), Thanh toán & Bán hàng Offline | Hỗ trợ đầy đủ |
| FR-02 | Tạo đơn theo loại hình kinh doanh đặc thù (36 loại hình) | Hỗ trợ đầy đủ, riêng Spa/Salon/Phòng khám/Fitness dùng chung giao diện mặc định, chưa có màn hình liệu trình riêng |
| FR-03 | Đơn giao hàng (đơn vị vận chuyển, vận đơn, đơn hoàn) | Đã tích hợp trực tiếp các hãng vận chuyển |
| FR-09 | Quản lý Khu vực, Bàn/Phòng, Gọi món QR & Đặt chỗ | Hỗ trợ đầy đủ |

*(FR-04 – FR-08: Thay thế / Huỷ / Xoá / Gộp-Tách / Trả hàng đơn — xem SRS "Nghiệp vụ Đơn hàng — Mobile App".)*

## 4.1. FR-01 – Tạo đơn hàng (CORE), Thanh toán & Bán hàng Offline

### 4.1.1 Bảng UI

| Khu vực | Thành phần | Mô tả |
|---|---|---|
| Màn Bán hàng | Body động theo loại hình kinh doanh | Điện thoại chuyển qua lại giữa màn Chọn sản phẩm và Giỏ hàng; máy tính bảng hiển thị 2 khung song song. |
| Header | Tìm kiếm, quét mã vạch, đặt hàng bằng giọng nói, lọc | Lọc theo nhóm sản phẩm, kho, bảng giá, khách hàng, ngày đơn, lý do thay thế hoá đơn. Chuông Bếp chỉ hiện khi đã bật Bếp và có quyền. |
| Khối hình thức bán | Tại chỗ / Mang về / Giao hàng | Chỉ hiện khi công ty bật tính năng kiểu giao đơn. |
| Giỏ hàng | Danh sách dòng sản phẩm | Sản phẩm chính, topping, combo, lô, IMEI/Serial, thuế, chiết khấu dòng/đơn, khuyến mại/voucher, phụ thu, ghi chú — *xem chi tiết validate ở mục 4.1.4*. |
| Thanh nút chính | Nút hành động chính, thay đổi theo ngữ cảnh | Mặc định: *Lưu đơn / Thanh toán*; khi bật Bếp: *Thanh toán / Thông báo bếp*; đang gộp đơn: *Quay lại / Gộp đơn*; đang thay thế: *Quay lại / Thay thế* (kèm lựa chọn "Thay thế về 0"); đang trả hàng: *Quay lại / Thanh toán*. Ẩn nút Thanh toán nếu không có quyền thanh toán. |
| Màn Thanh toán | Tiền khách đưa, Thẻ, Điểm, Ghi nợ, Nguồn tiền, Đa phương thức | Hỗ trợ tự điền tiền khách đưa; công tắc Đa phương thức cho phép chia tiền cho nhiều hình thức. |
| Màn QR Thanh toán | Mã QR | Tạo đơn ở trạng thái chờ thanh toán, hiển thị mã QR và tự nhận biết khi thanh toán xong. |

### 4.1.2 Luồng xử lý

**Main flow — Tạo đơn và thanh toán:**
1. Mở màn Bán hàng. Nếu cửa hàng đang cấu hình dở hoá đơn điện tử mà còn thiếu trường bắt buộc, hệ thống gợi ý cấu hình ngay (BR-banhang-007).
2. Chọn sản phẩm (chạm, quét mã vạch, hoặc đọc giọng nói), chọn lô/IMEI/topping/combo, chọn khách hàng, áp khuyến mại/phụ thu/thuế.
3. Bấm **Thanh toán**: hệ thống kiểm tra các điều kiện nghiệp vụ liên quan (giỏ hàng, bàn, tồn kho, lô/IMEI, khuyến mại hết hạn, cấu hình hoá đơn điện tử, chênh lệch thuế — chi tiết BR-banhang-001 đến BR-banhang-018).
4. Mở màn Thanh toán: chọn phương thức thanh toán và nguồn tiền, xác nhận.
5. Hoàn tất: cập nhật tồn kho, gửi báo bếp (nếu có), in hoá đơn/tem/phiếu bếp theo cấu hình, đồng bộ sang màn hình phụ nếu có.

**Alternative flows:**
- **3a. Lưu tạm:** không mở màn Thanh toán, không kiểm tra cấu hình hoá đơn điện tử, lưu đơn ở trạng thái "chưa hoàn thành". Vẫn bị chặn nếu chênh lệch thuế VAT (BR-banhang-008).
- **3b. In tạm tính:** nếu đơn chưa có thay đổi thì in lại không lưu; có thay đổi thì lưu rồi in. Không gửi báo bếp.
- **3c. Thanh toán nhanh:** thanh toán ngay tại màn Chọn sản phẩm, vẫn chạy đủ các kiểm tra như ở giỏ hàng.
- **3d. Báo bếp & Huỷ món:** hệ thống tự tính phần chênh lệch (món thêm → phiếu chế biến, món bớt → phiếu huỷ). Huỷ/giảm món đã gửi bếp có thể yêu cầu mã PIN quản lý (BR-banhang-013).
- **3e. Quét mã vạch & Đặt hàng giọng nói:** mã vạch khớp tự tăng số lượng/mở chọn lô/topping; không tìm thấy sản phẩm thì gợi ý tạo sản phẩm mới (nếu được cấu hình) hoặc báo không tìm thấy.
- **3f. Bán hàng Offline:** tự chuyển hình thức Giao hàng về Mang về; khoá đổi bảng giá/kho; khách hàng lấy từ dữ liệu đã lưu máy; đơn lưu cục bộ và tự động đồng bộ khi có mạng lại (BR-banhang-001, chi tiết đồng bộ xem 4.1 mục "Bán hàng Offline" bên dưới).

**Bán hàng Offline (tổng quan):** Chỉ áp dụng cho nhóm loại hình Bán lẻ, Xăng dầu và Khác — nhóm Ăn uống, Lưu trú, Vận chuyển không hỗ trợ offline. Hệ thống tự phát hiện mất mạng (cả khi mạng vật lý còn nhưng không gọi được máy chủ) và chuyển sang chế độ Offline, cảnh báo khi bộ nhớ máy thấp, chặn tạo đơn mới khi bộ nhớ ở mức nguy kịch. Đơn offline lưu tạm trên máy tối đa 72 giờ hoặc 500 đơn mỗi cửa hàng; khi có mạng lại, hệ thống tự đẩy khách hàng trước, đơn hàng sau, theo từng đợt, và tự rà soát lại các đơn gửi dở để tránh tạo trùng.

### 4.1.3 Quy tắc nghiệp vụ (BR)

| Mã BR | Quy tắc |
|---|---|
| BR-banhang-001 | Khi đang Offline: chặn tạo đơn nếu loại hình kinh doanh không được phép bán offline, hoặc bộ nhớ máy ở mức nguy kịch; mức thấp thì chỉ cảnh báo. |
| BR-banhang-002 | Khi sửa đơn và bấm Thanh toán: hệ thống tự kiểm tra lại hiệu lực khuyến mại hiện có; khuyến mại không còn hợp lệ sẽ tự gỡ và dừng lại để thu ngân kiểm tra. |
| BR-banhang-003 | Hình thức bán Tại chỗ bắt buộc phải chọn bàn; giỏ hàng không được để trống. |
| BR-banhang-004 | Sản phẩm quản lý lô bắt buộc chọn ít nhất 1 lô; sản phẩm quản lý IMEI/Serial bắt buộc chọn mã trước khi gửi đơn. |
| BR-banhang-005 | Đơn có tổng tiền bằng 0 (trừ phòng khách sạn) phải xác nhận trước khi tiếp tục. |
| BR-banhang-006 | Trước khi mở màn thanh toán, hệ thống tự gỡ mọi khuyến mại/voucher đã hết hạn và tính lại tiền, có cảnh báo cho thu ngân. |
| BR-banhang-007 | Nếu cửa hàng đã cấu hình hoá đơn điện tử nhưng còn thiếu thông tin kết nối/thông tin hoá đơn, hoặc thiếu mã Cơ quan Thuế bắt buộc, hệ thống chặn Thanh toán (không chặn Lưu tạm). Cửa hàng chưa từng cấu hình hoá đơn điện tử thì không bị chặn. |
| BR-banhang-008 | Chênh lệch tiền thuế đơn hàng so với tổng thuế các dòng sản phẩm khác 0 sẽ chặn cả Lưu đơn lẫn Thanh toán, trừ khi chênh lệch chỉ 1đ (hệ thống tự điều chỉnh). |
| BR-banhang-009 | Khi sản phẩm có theo dõi tồn kho và không cho bán âm: vượt tồn kho hoặc tồn theo lô sẽ bị ép về mức tối đa và báo lỗi. |
| BR-banhang-010 | Bắt buộc chọn phương thức thanh toán hợp lệ trước khi hoàn tất; khách lẻ và nhà cung cấp mặc định không được phép ghi nợ. |
| BR-banhang-011 | Hạn mức thanh toán qua mã QR (cổng thanh toán và VietQR): tối thiểu 2.000đ, tối đa 500.000.000đ; vượt hạn mức VietQR thì ưu tiên chuyển sang Chuyển khoản thường nếu có. |
| BR-banhang-012 | Khi hệ thống báo thiếu thông tin người mua: nếu đang là khách lẻ thì yêu cầu chọn khách hàng; nếu đã có khách hàng thì yêu cầu bổ sung thông tin người mua. |
| BR-banhang-013 | Chi nhánh có bật Bếp và bật xác thực bằng mã PIN: huỷ hoặc giảm món đã gửi bếp bắt buộc nhập mã PIN quản lý 6 số. Chỉ đổi giá hoặc kiểu giao đơn thì không yêu cầu mã PIN. |
| BR-banhang-014 | Thanh toán cần quyền hoàn tất đơn (ẩn nút nếu không có quyền); sửa đơn giá cần quyền riêng; tạo sản phẩm mới ngay trên đơn cần quyền thêm sản phẩm. |
| BR-banhang-015 | Loại hình Xăng dầu (khi công ty bật yêu cầu): phải khai đủ địa chỉ/mã địa điểm/tỉnh-phường kinh doanh trước khi thanh toán; Lưu đơn không bị chặn. |
| BR-banhang-016 | Món bếp báo hết sẽ bị làm mờ, không thêm được vào giỏ và không sao chép được đơn có chứa món đó. |
| BR-banhang-017 | Chống thao tác trùng lặp: Lưu tạm / Thanh toán / Thanh toán nhanh / In tạm tính dùng chung một khoá chặn bấm liên tiếp. |
| BR-banhang-018 | Thời gian chờ ghi đơn mặc định 20 giây (có thể cấu hình tăng thêm nhưng không giảm). |

### 4.1.4 Đề xuất nội dung Toast/Popup — FR-01

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất |
|---|---|---|---|
| 1 | Bán tại chỗ chưa chọn bàn | "Vui lòng chọn bàn cho đơn ăn tại bàn." | **Inline FE** — báo lỗi ngay dưới khu vực chọn bàn khi bấm Thanh toán, bỏ toast. |
| 2 | Giỏ hàng rỗng | "Danh sách sản phẩm không được để trống" | Giữ toast: "Giỏ hàng **chưa có sản phẩm nào**." — đây là trạng thái cả giỏ hàng rỗng, không map vào 1 ô. |
| 3 | Sản phẩm quản lý lô chưa chọn lô | "Sản phẩm "@productName" chưa chọn lô" | **Inline FE** — báo ngay dưới ô chọn lô của dòng sản phẩm đó. |
| 4 | Sản phẩm quản lý IMEI chưa chọn mã | "Vui lòng chọn mã số Serial/IMEI cho sản phẩm "@productName"" | **Inline FE** — ngay dưới ô chọn IMEI/Serial của dòng. |
| 5 | Màn chọn IMEI bấm xác nhận khi rỗng | "Vui lòng chọn IMEI/Serial" | **Inline FE** — cùng ô với STT 4. |
| 6 | Tổng tiền đơn = 0đ, bấm Lưu/Thanh toán | "Đơn hàng chưa có giá trị. Bạn có muốn tiếp tục?" | Giữ popup xác nhận — đây là bước xác nhận cố ý, không phải lỗi. |
| 7 | Khuyến mại tự động hết hạn trước khi thanh toán | "Khuyến mại @names đã hết hạn và đã được gỡ khỏi đơn hàng." | Giữ toast — hệ thống tự hành động, cần báo cho thu ngân biết, không map vào 1 ô nhập. |
| 8 | Chênh lệch thuế VAT khác 0, chặn Lưu/Thanh toán | "Chênh lệch tiền thuế đơn hàng và tổng thuế sản phẩm là @differenceđ. Vui lòng chỉnh sửa lại tiền thuế của sản phẩm để khớp với thuế đơn hàng." | Giữ nguyên câu gốc (đã rõ ràng, có hướng dẫn cụ thể), chỉ thêm in đậm: "...là **@differenceđ**. Vui lòng **chỉnh sửa lại tiền thuế của sản phẩm**..." — lỗi chéo nhiều dòng, không map 1 ô. |
| 9 | Sửa tay Tổng VAT chênh ≤ 1đ | "...Hệ thống sẽ tự động điều chỉnh tiền chênh lệch vào tiền thuế của sản phẩm cuối cùng." | Giữ popup xác nhận — đã rõ, chỉ thêm in đậm phần tự động điều chỉnh. |
| 10 | Thiếu trường cấu hình hoá đơn điện tử | "Không thể tạo đơn hàng vì thiếu @fields. Vui lòng vào Cấu hình hoá đơn điện tử để bổ sung." (nút Cấu hình ngay / Quay lại) | Giữ popup — đã đúng chuẩn: nêu đúng trường thiếu + nút điều hướng thẳng tới chỗ xử lý. |
| 11 | Ký hiệu máy tính tiền thiếu mã Cơ quan Thuế | "Không thể tạo đơn hàng vì chưa có mã Cơ quan Thuế. Vui lòng vào Cấu hình hoá đơn điện tử để bổ sung." | Giữ popup — tương tự STT 10. |
| 12 | Hệ thống báo thiếu thông tin người mua | "Bổ sung thông tin người mua" + nội dung theo phản hồi hệ thống | Giữ popup có nút "Bổ sung" — đã đúng mô hình. |
| 13 | Bấm thoát khi đang tạo đơn dở | "Xác nhận dừng tạo đơn hàng? Thông tin đơn hàng sẽ không được lưu..." | Giữ popup xác nhận. |
| 14 | Tạo/Lưu/Cập nhật đơn thành công | "Tạo đơn hàng thành công" / "Lưu đơn hàng thành công" / "Cập nhật đơn hàng thành công" | Giữ toast thành công, đã đủ ngắn gọn. |
| 15 | Số lô không đủ tồn kho | "@productName: Số lô @lotNo không đủ số lượng tồn kho." | **Inline FE** — ngay dưới ô chọn lô của dòng. |
| 16 | Bán vượt tồn kho | "Sản phẩm <tên> xuất quá số lượng tồn (<tồn> <đvt>)" | **Inline FE** — ngay dưới ô số lượng của dòng sản phẩm. |
| 17 | Tồn kho dưới định mức tối thiểu (chỉ cảnh báo, không chặn) | "Sản phẩm <tên> có hạn mức tồn dưới <min>" | Giữ toast — cảnh báo thông tin thêm, không chặn thao tác nên không cần đổi sang Inline. |
| 18 | Chưa chọn nhóm topping bắt buộc | "Bạn chưa chọn nhóm bán kèm bắt buộc!" | **Inline FE** — ngay khu vực chọn topping của dòng sản phẩm, bỏ dấu chấm than. |
| 19 | Sản phẩm/Combo chưa có lô hàng trong kho | "Sản phẩm chưa có lô hàng. Vui lòng nhập kho trước khi bán" | Giữ toast — đây là tình trạng chưa nhập kho (việc khác màn hình), không phải lỗi chọn trên form này. |
| 20 | Combo dưới số lượng tối thiểu / vượt tối đa | "Số lượng sản phẩm của @name tối thiểu là @quantity" / "...tối đa được chọn là @quantity" | **Inline FE** — ngay ô số lượng của combo; tách rõ 2 câu riêng (tối thiểu / tối đa), không gộp. |
| 21 | (a) Chưa chọn kho khi sản phẩm nhiều kho | "Vui lòng chọn kho" | **Inline FE** — ngay ô chọn kho của dòng. |
| 21b | (b) Sản phẩm vượt số lượng tặng tối đa | "Sản phẩm '@productName' vượt quá số lượng tặng cho phép!" | **Inline FE** — ngay ô số lượng quà tặng. *(Tách khỏi STT 21 gốc — 2 điều kiện khác nhau không nên chung 1 dòng.)* |
| 22 | Chưa chọn sản phẩm khuyến mại | "Bạn chưa chọn sản phẩm khuyến mại" | **Inline FE** — ngay khu vực chọn sản phẩm khuyến mại. |
| 23 | Đổi sang loại khuyến mại khác trên cùng đơn | "...ấn tiếp tục đơn hàng sẽ tự động huỷ chương trình khuyến mại trước đó. Bạn có muốn tiếp tục?" | Giữ popup xác nhận. |
| 24 | Khuyến mại thay đổi khi sửa đơn | "Khuyến mại đã thay đổi, một số ưu đãi không còn hợp lệ" | Giữ toast — dữ liệu thay đổi từ nơi khác, không phải lỗi nhập liệu. |
| 25 | Quy đổi điểm khi thẻ chưa có chính sách | "Thẻ [@cardName] không tồn tại chính sách. Bạn có chắc chắn muốn quy đổi điểm không?" | Giữ popup xác nhận. |
| 26 | Tiền quy đổi điểm ≤ 0 | "Số tiền quy đổi phải lớn hơn 0" | **Inline FE** — ngay ô nhập số tiền quy đổi. |
| 27 | Giỏ có món vừa bị bếp báo hết | "Món @products vừa báo hết, vui lòng kiểm tra lại giỏ hàng trước khi thông báo bếp." | Giữ toast — cập nhật thời gian thực từ Bếp, không phải lỗi nhập liệu. |
| 28 | Huỷ món thành công (không xác định món) | "Huỷ món thành công." | Giữ toast thành công. |
| 29 | Chưa chọn phương thức thanh toán | "Vui lòng chọn phương thức thanh toán" | **Inline FE** — ngay khu vực chọn phương thức thanh toán. |
| 30 | Khách lẻ / nhà cung cấp mặc định ghi nợ | "Khách lẻ không được ghi nợ. Vui lòng nhập đủ số tiền thanh toán." / "Nhà cung cấp mặc định không được phép ghi nợ" | **Inline FE** — ngay ô số tiền thanh toán, giữ đúng câu gốc cho từng trường hợp. |
| 31 | Ghi đè lịch sử thanh toán cũ | "Sau khi xác nhận, tất cả lịch sử thanh toán trước đó sẽ mất, hệ thống sẽ ghi nhận thông tin thanh toán mới." | Giữ popup xác nhận — cảnh báo mất dữ liệu, cần xác nhận rõ ràng. |
| 32 | Hạn mức Cổng thanh toán/VietQR (dưới 2.000đ hoặc trên 500 triệu) | "Giá trị đơn hàng tối thiểu là 2.000 VND" / "...tối đa là 500.000.000 VND" | **Inline FE** — ngay ô số tiền thanh toán qua QR. |
| 33 | Thao tác không hỗ trợ khi Offline | "Chức năng không khả dụng trong chế độ ngoại tuyến" | Giữ toast — trạng thái hệ thống (mất mạng), không phải lỗi nhập liệu. |
| 34 | Bộ nhớ máy nguy kịch/thấp khi Offline | Popup chặn (nguy kịch) / Toast cảnh báo (thấp) | Giữ như đề xuất — trạng thái thiết bị, cần cảnh báo rõ ràng. |
| 35 | Quyền Micro/Nhận dạng giọng nói bị từ chối | "Tính năng này cần quyền @permission... Vui lòng bật quyền trong Cài đặt rồi quay lại." (nút Mở cài đặt) | Giữ popup — đúng mô hình, có nút điều hướng. |
| 36 | Micro chưa sẵn sàng / chưa nói / không tìm thấy sản phẩm (giọng nói) | "Micro chưa sẵn sàng lắng nghe" / "Hãy bật micro và nói gì đó" / "Không có sản phẩm nào" | Giữ toast — trạng thái thao tác giọng nói theo thời gian thực, bỏ "Hãy" theo chuẩn giọng văn, đổi thành "Vui lòng nói thử lại." |
| 37 | Thuế sản phẩm nhập nhỏ hơn 0 | "Thuế sản phẩm phải lớn hơn 0" | **Inline FE** — ngay ô nhập thuế của dòng sản phẩm. |
| 38a | Xoá dòng tách dịch vụ khi chỉ còn 1 dòng | "Phải có ít nhất 1 sản phẩm" | **Inline FE** — ngay khu vực dòng dịch vụ đang tách. |
| 38b | Số lượng lô dưới mức tối thiểu | "Số lượng lô tối thiểu của @productName là @quantity" | **Inline FE** — ngay ô số lượng lô. *(Tách khỏi STT 38 gốc.)* |
| 39 | Thu hồi khuyến mại cấp sản phẩm | "Đơn hàng không còn đủ điều kiện khuyến mại" | Giữ toast — hệ thống tự thu hồi do thay đổi số lượng, không phải lỗi nhập liệu. |
| 40 | Huỷ món / Thông báo bếp / Hoàn thành món thành công | "Huỷ @quantity @productName thành công." / "Thông báo bếp thành công" / các thông báo chế biến xong | Giữ toast thành công. |
| 41 | Mất mạng trong màn Bán hàng / bộ nhớ dưới 100MB | "Hệ thống tạm thời mất kết nối. Bạn vẫn có thể bán hàng" / cảnh báo bộ nhớ | Giữ toast — trạng thái hệ thống/thiết bị. |
| 42 | Bộ nhớ thiết bị dưới 20MB (chặn lưu đơn offline) | "Bộ nhớ thiết bị không đủ..." | Giữ popup chặn — bảo vệ dữ liệu, cần hiển thị rõ ràng và chặn hành động. |
| 43 | Mất mạng / lỗi hệ thống khi đang bán | "Mất kết nối mạng" / "Hệ thống đang gặp sự cố!" — vẫn cho tiếp tục bán | Giữ popup (đã có nút Đóng/Bán hàng). |
| 44 | Banner & kết quả đồng bộ Offline | "Chế độ ngoại tuyến - @count đơn cần đồng bộ" ... | Giữ banner trạng thái, không phải lỗi. |
| 45 | Đồng bộ thất bại / mã lỗi đồng bộ | "Đồng bộ thất bại: @error" ... | Giữ toast — kết quả thao tác hệ thống nền. |
| 46 | Ghi chú QR Offline / hướng dẫn chuyển khoản thủ công khi mất mạng | Ghi chú hiển thị cố định trên màn QR | Giữ nguyên — đây là hướng dẫn hiển thị, không phải thông báo lỗi. |
| 47 | Thêm sản phẩm đang báo hết | "Không thể thêm @productName do món đang hết." | Giữ toast — trạng thái tồn món theo thời gian thực từ Bếp, không phải lỗi nhập liệu. |
| 48 | Sao chép đơn có món đang hết | "Không thể sao chép đơn do món @products đang hết." | Giữ toast — tương tự STT 47. |
| 49 | Xăng dầu thiếu địa điểm kinh doanh | "Khách hàng cần cấu hình Mã địa điểm kinh doanh và Địa chỉ kinh doanh" (nút Cấu hình ngay) | Giữ popup — đã có nút điều hướng đúng chuẩn. |
| 50 | Sai mã PIN quản lý / bị khoá | "Mã PIN không đúng. Còn @count lần thử." / "Đã nhập sai mã PIN 5 lần. Vui lòng thử lại sau @time." | **Inline FE** — ngay dưới ô nhập mã PIN trong sheet xác thực. |
| 51a | Đa phương thức: chưa chọn phương thức nào | "Vui lòng chọn ít nhất một phương thức thanh toán" | **Inline FE** — ngay khu vực chọn phương thức. |
| 51b | Đa phương thức: số tiền một dòng ≤ 0 | "Số tiền của mỗi phương thức phải lớn hơn 0" | **Inline FE** — ngay ô số tiền của dòng đó. *(Tách khỏi STT 51 gốc.)* |
| 51c | Đa phương thức: thiếu nguồn tiền | "Vui lòng chọn nguồn tiền cho từng phương thức" | **Inline FE** — ngay ô chọn nguồn tiền của dòng. |
| 52a | Đa phương thức: các dòng khác vượt tổng tiền cần thu | "Chỉ Tiền mặt được nhập vượt số tiền cần thanh toán..." | **Inline FE** — ngay dòng vi phạm. |
| 52b | Đa phương thức: dòng QR dưới/trên hạn mức | "Số tiền thanh toán qua VietQR/Cổng thanh toán tối thiểu/tối đa là..." | **Inline FE** — ngay ô số tiền dòng QR. *(Tách khỏi STT 52 gốc.)* |
| 53 | Xăng dầu/Taxi kiểu cũ chưa chọn hình thức thanh toán | "Hình thức thanh toán không được để trống!" | **Inline FE** — ngay ô chọn/nhập hình thức thanh toán, bỏ dấu chấm than. |
| 54 | In chốt đồ khi chưa gửi bếp món nào | "Vui lòng chọn ít nhất 1 sản phẩm để chốt đồ." | Giữ toast — điều kiện nghiệp vụ của thao tác in, không map 1 ô nhập cụ thể. |
| 55 | Xoá giỏ hàng ở màn chọn sản phẩm | "Xoá giỏ hàng? Tất cả sản phẩm đã chọn sẽ bị xoá khỏi giỏ hàng." | Giữ popup xác nhận. |
| 56 | Thoát đơn đã in tạm tính còn thay đổi chưa lưu | "Bỏ thay đổi? Bạn có thay đổi chưa lưu..." | Giữ popup xác nhận. |
| 57 | Kết quả huỷ cả đơn | "Huỷ đơn hàng thành công!" / "Huỷ đơn không thành công. Vui lòng thử lại." | Giữ toast, bỏ dấu chấm than ở câu thành công. |
| 58 | Nhận phòng khách sạn thành công | "Nhận phòng thành công" | Giữ toast thành công. |

## 4.2. FR-02 – Tạo đơn theo loại hình kinh doanh đặc thù

### 4.2.1 Tổng quan 36 loại hình kinh doanh

App gom 36 loại hình kinh doanh vào 4 nhóm hiển thị (Ăn uống - giải trí; Bán buôn - bán lẻ; Lưu trú - làm đẹp; Khác), mỗi nhóm có quy tắc tạo đơn và bật/tắt tính năng (Offline, Gọi món QR, Gộp/Tách đơn) khác nhau theo bảng sau.

| Nhóm loại hình | Ví dụ | Offline | Gọi món QR | Gộp/Tách đơn |
|---|---|---|---|---|
| Lưu trú (Khách sạn, Karaoke, Bi-a, Homestay) | — | Không | Không | Không |
| Ăn uống có Bếp (Nhà hàng, Cafe, Quán ăn, Bakery, Fast food...) | — | Không | Có (một số loại hình) | Có |
| Bán buôn/bán lẻ thông thường | Tạp hoá, Thời trang, Điện máy, Mẹ & bé... | Có | Không | Không |
| Đặc thù riêng | Xăng dầu, Vàng bạc, Vé & thẻ dịch vụ, Bán xe, Nhà thuốc, Taxi | Tuỳ loại (xem BR bên dưới) | Không | Không |
| Làm đẹp/Dịch vụ sức khoẻ (Spa, Salon, Phòng khám, Fitness) | — | Không | Không | Không |

[ASSUMPTION] Spa, Hair Salon, Phòng khám, Fitness hiện dùng chung giao diện bán hàng mặc định (chưa có màn hình đặc thù cho liệu trình/buổi dịch vụ) — nêu rõ trong Điểm cần xác minh.

### 4.2.2 Quy tắc riêng theo loại hình (BR)

| Mã BR | Loại hình | Quy tắc |
|---|---|---|
| BR-banhang-101 | Lưu trú (Khách sạn, Karaoke, Bi-a, Homestay) | Nút chính đổi thành Nhận phòng/Trả phòng. Đơn giá phòng khoá khi phòng đã được nhận/đặt trước, chỉ sửa được khi phòng còn trống. Hệ thống tự tính tiền theo 4 kiểu giá (theo ngày, theo block giờ, theo khung giờ, theo thời gian sử dụng bậc thang) và tự tách dòng nếu phòng có giá ngày lễ/cuối tuần khác ngày thường. |
| BR-banhang-102 | Xăng dầu | Bán theo Tiền hoặc theo Lít; có thể lấy số liệu từ nhật ký bơm. Thanh toán trực tiếp, không qua màn thanh toán chung; ẩn hình thức Điểm và Thẻ khách hàng. |
| BR-banhang-103 | Taxi (kiểu cũ) | Dùng chung cơ chế với Xăng dầu nhưng số lượng luôn là 1; có thêm biển số xe và điểm đón/điểm đến. |
| BR-banhang-104 | Nhà thuốc | Bật "Bán thuốc theo đơn" sẽ tra cứu đơn thuốc và thay toàn bộ giỏ hàng bằng danh sách thuốc trong đơn; thuốc chưa có trong danh mục cửa hàng sẽ hiển thị mờ kèm ghi chú "Chưa có sản phẩm trong danh sách" để thu ngân chọn lại thuốc thay thế. |
| BR-banhang-105 | Vàng bạc | Tính thành tiền theo công thức công xá cấu hình riêng theo công ty (đơn giá, số lượng, công thức cộng/trừ/nhân/chia tuỳ thuộc tính sản phẩm). |
| BR-banhang-106 | Vé & thẻ dịch vụ | Luồng tạo đơn đơn giản hoá: bỏ qua kiểm tra bán xe/lô/IMEI, bỏ qua cảnh báo đơn 0đ, gửi thẳng lên hệ thống mà không qua màn thanh toán; có luồng in vé riêng. |
| BR-banhang-107 | Bán xe (áp dụng cho mọi loại hình có bật tính năng) | Mỗi xe là một dòng hàng riêng; bắt buộc nhập số khung, số máy và chọn khách hàng thật (không dùng khách lẻ) trước khi gửi đơn. Xe đã qua sử dụng bắt buộc thêm thông tin năm sản xuất, nhãn hiệu, biển số... |
| BR-banhang-108 | Vận chuyển đặc thù (hàng hoá cần khai báo vận chuyển, áp dụng mọi loại hình) | Khi thêm sản phẩm thuộc nhóm này, bắt buộc nhập biển số và điểm đón/điểm trả trước khi tiếp tục chọn combo/topping. |
| BR-banhang-109 | Có bật thuế tiêu thụ đặc biệt | Cho nhập tên và tỷ lệ thuế riêng; tự tính và cộng/trừ vào tổng tiền đơn theo cấu hình "đã bao gồm thuế" hay chưa. |

### 4.2.3 Đề xuất nội dung Toast/Popup — FR-02

| STT | Loại hình | Điều kiện kích hoạt | Đề xuất |
|---|---|---|---|
| 1 | Lưu trú | Trả phòng khi phòng chưa nhận | **Inline FE** — ngay khu vực trạng thái phòng, bỏ toast. |
| 2 | Lưu trú / Dịch vụ theo giờ | Giờ trả ≤ giờ nhận hoặc giờ bắt đầu ≥ giờ kết thúc | **Inline FE** — ngay ô chọn giờ trả/kết thúc. |
| 3 | Dịch vụ theo giờ | Chưa chọn thời gian sử dụng để tính giá | **Inline FE** — ngay ô chọn thời gian sử dụng. |
| 4 | Lưu trú | Nhận phòng thành công | Giữ toast thành công. |
| 5 | Lưu trú | Chuyển sang đơn phòng khác trên sơ đồ | Giữ popup xác nhận. |
| 6 | Xăng dầu / Taxi | Chưa chọn hình thức thanh toán | **Inline FE** — dùng chung với STT 53 ở FR-01. |
| 7 | Bán xe | Chưa chọn khách hàng (đang là khách lẻ) | **Inline FE** — ngay khu vực chọn khách hàng. |
| 8 | Bán xe | Thiếu số khung/số máy hoặc chưa đủ thông tin xe | **Inline FE** — ngay ô tương ứng trong form thông tin xe. |
| 9 | Bán xe | Sai định dạng form thông tin xe (năm sản xuất, số chữ số) | **Inline FE** — ngay từng ô trong form thông tin xe. |
| 10 | Nhà thuốc | Tắt công tắc "Bán thuốc theo đơn" | Giữ toast cảnh báo — nêu đúng hệ quả (không gửi dữ liệu dược quốc gia), không phải lỗi nhập liệu. |
| 11 | Nhà thuốc | Thay thế đơn thuốc hiện tại bằng đơn thuốc khác | Giữ popup xác nhận. |
| 12 | Nhà thuốc | Xoá dòng thuốc cuối cùng của đơn thuốc | Giữ popup xác nhận. |
| 13 | Xăng dầu | Thiếu cấu hình địa điểm kinh doanh khi thanh toán | Giữ popup — đã có nút "Cấu hình ngay" điều hướng đúng chỗ, dùng chung với BR-banhang-015. |

## 4.3. FR-03 – Đơn giao hàng (đơn vị vận chuyển, vận đơn, đơn hoàn)

### 4.3.1 Phạm vi

Bán hàng có tích hợp trực tiếp các hãng vận chuyển: nhập người gửi/người nhận, khối lượng kiện hàng, chọn hãng và tạo vận đơn ngay khi tạo đơn; theo dõi vận đơn ở chi tiết đơn; quản lý vận đơn và đơn hoàn ở màn riêng. Việc kết nối tài khoản hãng và cấu hình loại phí/thời điểm tạo hoá đơn thực hiện ở màn Thiết lập vận chuyển (ngoài phạm vi tài liệu này).

### 4.3.2 Luồng xử lý

**Main flow:**
1. Chọn kiểu giao đơn "Vận chuyển".
2. Nhập/chọn người gửi (địa chỉ lấy hàng đã lưu), người nhận (theo sổ địa chỉ khách hàng hoặc nhập mới) và khối lượng/kích thước kiện hàng.
3. Hệ thống báo giá các hãng đã kết nối, chia theo nhóm Tiêu chuẩn/Tiết kiệm/Nhanh.
4. Chọn hãng, tuỳ chỉnh thêm (người trả cước, thu hộ COD, bảo hiểm...), xác nhận.
5. Gửi vận đơn cho hãng (kể cả khi lưu tạm đơn); hãng chỉ chính thức tạo vận đơn khi đơn hoàn tất.

**Alternative flows:**
- **2a. Đổi thông tin sau khi đã chọn hãng** (người gửi/nhận, khối lượng, dòng hàng, tiền hàng): hệ thống tự bỏ hãng đã chọn, yêu cầu chọn lại.
- **4a. Hãng từ chối vận đơn của đơn đã lưu:** khoá kiểu "Vận chuyển", chỉ cho gửi lại vận đơn của chính đơn đó.
- **4b. Sửa đơn đã có vận đơn:** nếu không đổi thông tin giao hàng thì giữ nguyên vận đơn cũ; nếu đổi thì phải chọn lại hãng (vận đơn cũ bị huỷ và tạo lại).

**Exception flow:**
- **2b. Hãng không báo giá được / kiện hàng vượt giới hạn hãng:** hiển thị "Không khả dụng" kèm lý do, xếp cuối danh sách, không chặn chọn hãng khác.

### 4.3.3 Quy tắc nghiệp vụ (BR)

| Mã BR | Quy tắc |
|---|---|
| BR-banhang-201 | Kiểu giao đơn gồm: Mặc định, Ăn tại bàn (bắt buộc chọn bàn), Mang về, Vận chuyển. Lựa chọn được hệ thống nhớ theo từng người dùng cho lần tạo đơn sau. |
| BR-banhang-202 | Khi chuyển sang chế độ Offline, đơn đang chọn Vận chuyển tự động chuyển về Mang về (không hỗ trợ giao hàng offline). |
| BR-banhang-203 | Khối lượng kiện hàng (trọng lượng, dài, rộng, cao) là bắt buộc và phải lớn hơn 0 trước khi báo giá hoặc gửi vận đơn. |
| BR-banhang-204 | Bắt buộc chọn hãng vận chuyển trước khi lưu/thanh toán đơn "Vận chuyển" — trừ khi cửa hàng tắt tính năng bán hàng qua đơn vị vận chuyển, hoặc đang ở luồng thay thế/gộp/trả hàng/gọi món QR. |
| BR-banhang-205 | Phí vận chuyển chỉ cộng vào tiền khách trả khi cấu hình "tính phí thành một dòng hàng hoá" và khách là người trả cước. |
| BR-banhang-206 | Đơn đã chọn hãng vận chuyển: không thực hiện được Thay thế, Trả hàng, Gộp, Tách; chỉ huỷ được khi vận đơn còn cho phép huỷ. |
| BR-banhang-207 | Xác nhận nhận hàng hoàn: số lượng nhập kho mặc định bằng số lượng nhận; phần chênh lệch (hàng lỗi/hỏng) bắt buộc nhập lý do, và sẽ được cộng tồn kho kèm chứng từ điều chỉnh tương ứng. |

### 4.3.4 Hạn mức theo từng hãng vận chuyển

| Hãng | Hạn mức chính |
|---|---|
| Shopee Express | Kiện ≤ 17kg, mỗi chiều ≤ 60cm, tổng 3 chiều ≤ 180cm; thu hộ ≤ 20 triệu đồng; bảo hiểm ≤ 20 triệu đồng (gói Hoả tốc ≤ 3 triệu đồng, không hỗ trợ thu hộ). |
| Giao Hàng Nhanh | Kiện ≤ 50kg, mỗi chiều ≤ 200cm; thu hộ ≤ 50 triệu đồng; bảo hiểm ≤ 5 triệu đồng; từ 20kg phải khai khối lượng từng sản phẩm. |
| Giao Hàng Tiết Kiệm | Thu hộ 10 nghìn – 20 triệu đồng; bảo hiểm ≤ 20 triệu đồng; đơn trên 3 triệu đồng bắt buộc mua bảo hiểm. |
| Viettel Post | Cho xem hàng trước khi nhận bắt buộc phải có thu hộ. |
| Vietnam Post | Kiện ≤ 100kg, mỗi chiều ≤ 200cm; thu hộ ≤ 50 triệu đồng; bảo hiểm ≤ 100 triệu đồng. |
| J&T Express | 10g – 999kg; thu hộ và khai giá ≤ 30 triệu đồng; lưu kho tối đa 7 ngày. |
| Ahamove | Thu hộ ≤ 10 triệu đồng. |

### 4.3.5 Đề xuất nội dung Toast/Popup — FR-03

| STT | Điều kiện kích hoạt | Đề xuất |
|---|---|---|
| 1 | Chạm "Vận chuyển" khi đang Offline | Giữ toast — trạng thái hệ thống (mất mạng), không phải lỗi nhập liệu. |
| 2 | Chọn hãng khi thiếu người gửi/người nhận/khối lượng | **Inline FE** — báo lỗi ngay dưới từng mục còn thiếu (người gửi / người nhận / khối lượng), bỏ toast gộp chung. |
| 3 | Sheet khối lượng bỏ trống ô bắt buộc | **Inline FE** — ngay dưới ô (trọng lượng/dài/rộng/cao) còn trống. |
| 4 | Giỏ hàng đổi sau khi đã chọn hãng | Giữ toast — thông báo hệ quả tự động (hãng bị gỡ), không phải lỗi nhập liệu. |
| 5 | Lưu/thanh toán khi chưa chọn hãng | **Inline FE** — ngay khu vực chọn hãng vận chuyển. |
| 6 | Sửa đơn có vận đơn, đã đổi giao hàng, chưa chọn lại hãng | **Inline FE** — ngay khu vực chọn hãng vận chuyển. |
| 7 | Thiếu khối lượng/kích thước khi gửi vận đơn | **Inline FE** — ngay ô kích thước/khối lượng còn thiếu. |
| 8 | Gửi vận đơn khi không có mạng | Giữ toast — trạng thái hệ thống, không phải lỗi nhập liệu. |
| 9 | Đơn đã lưu nhưng chưa gửi được sang hãng | Giữ popup — nêu rõ nguyên nhân + hướng dẫn chọn lại hãng để gửi lại, đã đúng chuẩn. |
| 10 | Mua bảo hiểm khi đang cấu hình tạo hoá đơn sau khi giao thành công | Giữ popup — đây là xung đột cấu hình hệ thống, cần điều hướng tới mục cấu hình, không map 1 ô trên form hiện tại. |
| 11 | Viettel Post cho xem hàng mà không thu hộ | **Inline FE** — ngay ô tuỳ chọn "Cho xem hàng". |
| 12 | Thiếu khối lượng một số sản phẩm | **Inline FE** — ngay ô khối lượng sản phẩm còn thiếu. |
| 13 | Tổng khối lượng sản phẩm lệch kiện hàng khai báo | **Inline FE** — ngay khu vực khối lượng kiện hàng, nêu rõ số liệu lệch. |
| 14–15 | Số tiền vượt/dưới hạn mức hãng (thu hộ, bảo hiểm...) | **Inline FE** — ngay ô số tiền tương ứng, nêu rõ hạn mức. |
| 16 | Giao hàng tiết kiệm khai giá trên 3 triệu đồng | Giữ toast cảnh báo — thông tin thêm về phí bảo hiểm, không chặn thao tác. |
| 17 | Thay thế đơn đã chọn hãng | Giữ popup — nêu đúng lý do chặn (đã có vận đơn), đã rõ. |
| 18 | Trả hàng đơn đã chọn hãng | Giữ popup — hướng dẫn đúng nơi xử lý (mục Đơn hoàn vận chuyển), đã rõ. |
| 19 | Gộp/tách đơn đã chọn hãng | Giữ toast — business rule chặn hành động do đã gắn vận đơn. |
| 20 | Bấm "Hoàn thành" đơn giao qua hãng | Giữ popup xác nhận — nêu rõ hệ quả (tạo hoá đơn ngay). |
| 21 | Đơn hoàn có hoá đơn chưa hợp lệ | Giữ toast — trạng thái hoá đơn điện tử ở hệ thống khác, không phải lỗi nhập liệu tại đây. |
| 22 | Xác nhận hàng hoàn thiếu lý do hàng lỗi/hỏng | **Inline FE** — ngay ô nhập lý do. |
| 23–25 | Xác nhận hàng hoàn / yêu cầu chuyển hoàn / giao lại thành công | Giữ toast thành công. |

## 4.9. FR-09 – Quản lý Khu vực, Bàn/Phòng, Gọi món QR & Đặt chỗ

### 4.9.1 Bảng UI theo loại hình kinh doanh

| Loại hình | Tên gọi hiển thị | Đặc thù |
|---|---|---|
| Ăn uống / Mặc định | Quản lý bàn, Khu vực, Bàn | Cho phép tạo nhiều đơn song song trên 1 bàn; hỗ trợ Gọi món QR và Đặt bàn. |
| Lưu trú (Khách sạn, Karaoke, Bi-a, Homestay) | Danh sách phòng/bàn, Hạng phòng, Phòng | Có bảng giá riêng theo 4 kiểu tính giá; không cho tạo thêm đơn mới trên cùng phòng. |
| Xăng dầu | Quản lý trụ/vòi bơm | Mỗi vòi bơm gắn với 1 sản phẩm và tên thiết bị. |
| Bãi xe / Vé | Quản lý chỗ đỗ xe | Thao tác tương tự Ăn uống/Mặc định. |

### 4.9.2 Luồng xử lý

**Main flow — Chạm bàn trống để tạo đơn:**
1. Mở sơ đồ Khu vực & Bàn, xem số bàn còn trống/đang dùng.
2. Chạm vào bàn trống → mở thẳng màn Tạo đơn.
3. Tạo đơn như FR-01.

**Alternative flows:**
- **2a. Chạm vào bàn đang có đơn:** mở danh sách đơn tại bàn để chọn sửa đơn có sẵn, hoặc tạo thêm đơn mới trên cùng bàn (trừ loại hình Lưu trú).
- **2b. Chế độ Sửa bàn:** bàn đang có đơn thì không cho sửa; bàn trống thì mở form sửa thông tin bàn/phòng.
- **Chuyển bàn:** chọn 1 bàn đích khác (trống hoặc đang có đơn). Bàn đích trống thì chuyển ngay; bàn đích có đơn khác thì hỏi xác nhận gộp đơn.
- **Gộp bàn:** chọn nhiều bàn trống, gộp thành một vị trí phục vụ chung, tự động chuyển đơn sang "Ăn tại bàn" và lưu ngay.
- **Ghép đơn:** gộp nhiều đơn đang phục vụ (tại bàn hoặc mang về/giao hàng) thành một đơn, phải chọn thêm ít nhất 1 đơn; hệ thống cảnh báo sẽ huỷ giảm giá/phụ thu/khuyến mại đang áp dụng.
- **Gọi món qua QR:** khách quét mã QR tại bàn để gọi món; nhân viên nhận đơn gọi món (tạo/cập nhật đơn tạm) hoặc từ chối kèm lý do.
- **Đặt bàn/Đặt phòng:** quản lý theo các trạng thái Chờ xử lý → Xác nhận khách đến → Chọn bàn/phòng cho khách, hoặc Huỷ đặt chỗ.

**Exception flow:**
- Thêm/Sửa/Xoá khu vực, bàn bị chặn khi đang Offline (nêu rõ lý do mất mạng/hệ thống).
- Đổi giờ nhận/trả phòng trùng lịch phòng đã đặt: hệ thống tự bỏ chọn phòng và cảnh báo chọn phòng khác hoặc đổi thời gian.

### 4.9.3 Quy tắc nghiệp vụ & phân quyền (BR)

| Mã BR | Quy tắc |
|---|---|
| BR-banhang-301 | Thao tác chạm bàn, bật chế độ Sửa, Thêm/Sửa/Xoá Khu vực và Bàn/Phòng đều yêu cầu đúng quyền tương ứng của nhân viên. |
| BR-banhang-302 | Thêm/Sửa/Xoá Đặt bàn, Đặt phòng yêu cầu quyền riêng theo từng thao tác (xem, tạo, xác nhận, huỷ, xoá). |
| BR-banhang-303 | Tên Khu vực và Tên Bàn/Phòng bắt buộc nhập, tối đa 50 ký tự. Bàn đang có đơn không được chỉnh sửa thông tin. |
| BR-banhang-304 | Thiết lập giá Phòng/Hạng phòng: mỗi điều kiện giá phải có ít nhất 1 mức giá hợp lệ; điều kiện ngày đặc biệt không được trùng nhau; các khung giờ không được giao nhau. |
| BR-banhang-305 | Chuyển bàn/Gộp bàn/Ghép đơn: đơn đã bị gộp hoặc bị tách trước đó thì không ghép/tách tiếp được nữa. Thao tác này yêu cầu đơn đã được lưu (nếu đơn còn thay đổi chưa lưu, hệ thống nhắc lưu trước). |

### 4.9.4 Đề xuất nội dung Toast/Popup — FR-09

| STT | Nhóm | Điều kiện kích hoạt | Đề xuất |
|---|---|---|---|
| 1 | Khu vực/Bàn | Thiếu quyền thao tác | Giữ toast — lỗi phân quyền, không phải lỗi nhập liệu. |
| 2 | Khu vực/Bàn | Thêm/Sửa/Xoá khi đang Offline | Giữ popup — trạng thái hệ thống (mất mạng/lỗi máy chủ), đã có nút hành động rõ ràng. |
| 3 | Khu vực/Bàn/Đặt chỗ | Thoát khi có thay đổi chưa lưu | Giữ popup xác nhận. |
| 4 | Khu vực/Bàn | Chạm bàn đang có đơn ở chế độ Sửa | Giữ toast — thông báo trạng thái bàn, không phải lỗi nhập liệu. |
| 5 | Khu vực/Bàn | Xoá Khu vực/Bàn/Phòng | Giữ popup xác nhận. |
| 6 | Khu vực/Bàn | Bàn có đơn offline chưa đồng bộ | Giữ nhãn trạng thái trên thẻ bàn, không phải toast. |
| 7 | Gọi món QR | Nhận đơn/Xác nhận phục vụ thành công | Giữ toast thành công. |
| 8 | Gọi món QR | Từ chối/Huỷ đơn gọi món | Giữ popup chọn lý do. |
| 9 | Giá phòng | Điều kiện giá chưa chọn thứ/ngày hoặc trùng | **Inline FE** — ngay khu vực điều kiện giá tương ứng. |
| 10 | Giá phòng | Điều kiện giá chưa thiết lập giá | **Inline FE** — ngay khu vực điều kiện giá. |
| 11 | Giá phòng | Bật giá bao gồm thuế nhưng thiếu giá sau thuế | **Inline FE** — ngay ô giá sau thuế tương ứng (theo ngày/block/thời gian sử dụng). |
| 12 | Giá phòng | Thiếu thời gian hoặc giá Block | **Inline FE** — ngay ô thời gian/giá Block. |
| 13 | Giá phòng | Lỗi giá theo thời gian sử dụng (trống/không tăng dần) | **Inline FE** — ngay bảng giá theo thời gian sử dụng. |
| 14 | Giá phòng | Lỗi khung giờ (trống/trùng/giao nhau) | **Inline FE** — ngay khung giờ bị lỗi. |
| 15 | Đặt bàn F&B | Số lượng người ≤ 0 hoặc để trống | **Inline FE** — ngay ô số lượng người. |
| 16 | Đặt bàn F&B | Huỷ/Xoá lịch hẹn | Giữ popup xác nhận. |
| 17 | Đặt phòng | Xoá lịch đặt phòng/xoá 1 phòng | Giữ popup xác nhận. |
| 18 | Đặt phòng | Đổi giờ làm trùng lịch phòng đã đặt | Giữ toast — xung đột dữ liệu với lịch khác, không map 1 ô đơn lẻ, đã có hướng dẫn rõ (chọn phòng khác hoặc đổi giờ). |
| 19 | Đặt phòng | Xoá lịch đặt khi dữ liệu tham chiếu bị thiếu | Giữ toast hệ thống — lỗi dữ liệu ẩn, hướng dẫn tải lại trang thay vì câu kỹ thuật "reservation id là null". |
| 20–21 | Bàn | Kết quả chuyển bàn (thành công/thất bại) | Giữ toast. |
| 22 | Bàn | Chuyển tới bàn đang có đơn | Giữ popup xác nhận gộp đơn. |
| 23 | Bàn | Gộp bàn và lưu đơn thành công | Giữ toast thành công. |
| 24 | Ghép đơn | Bấm Đồng ý khi chưa chọn thêm đơn | **Inline FE** — ngay danh sách chọn đơn. |
| 25 | Ghép đơn | Trước khi ghép các đơn đã chọn | Giữ popup xác nhận — nêu rõ hệ quả (huỷ giảm giá/phụ thu/khuyến mại). |
| 26 | Thao tác đơn | Chọn thao tác khi đơn còn thay đổi chưa lưu | Giữ popup xác nhận. |
| 27 | Bàn | Mở đơn của bàn thất bại, không có nội dung lỗi cụ thể từ hệ thống | Giữ toast hệ thống chung — không có thông tin cụ thể hơn để hiển thị. |
| 28 | Gọi món QR | Có yêu cầu gọi món mới | Giữ toast thông báo thời gian thực. |

## 5. Luồng ảnh hưởng (Mobile App)

| Phân hệ | Tác động |
|---|---|
| Tồn kho & Khu vực (cache cục bộ trên máy) | Sau khi tạo/thay thế đơn, hệ thống cập nhật tồn kho cục bộ ngay trên máy để tính đúng cho các dòng tiếp theo; sau khi huỷ đơn đã hoàn thành, dữ liệu tồn kho và khu vực được đánh dấu cần tải lại. |
| Offline & Đồng bộ | Toàn bộ đơn tạo khi mất mạng được lưu cục bộ và tự động đồng bộ 2 bước (khách hàng trước, đơn hàng sau) khi có mạng lại; có cơ chế đối soát để tránh tạo trùng. |
| Bếp (KDS) & In ấn | Mọi thay đổi món (thêm/huỷ) được tính chênh lệch để gửi đúng phiếu chế biến/phiếu huỷ; in tạm tính chỉ in phần thay đổi mới. |
| Màn hình phụ | Đồng bộ giỏ hàng, thông tin khách hàng và mã thanh toán QR theo thời gian thực cho màn hình quay ra phía khách. |
| Báo cáo doanh thu | Mọi thay đổi đơn hàng (tạo, huỷ, thay thế) đều kích hoạt cập nhật lại số liệu báo cáo liên quan. |

## Điểm cần xác minh

| Câu hỏi | Người trả lời |
|---|---|
| Spa/Salon/Phòng khám/Fitness có kế hoạch màn hình liệu trình riêng trên Mobile hay tiếp tục dùng giao diện bán hàng mặc định? | PO |
| STT 21 và STT 38 ở mục Toast/Popup FR-01 trong tài liệu gốc gộp 2 điều kiện khác nhau vào 1 dòng — đã tách lại trong tài liệu này, cần Dev xác nhận có đúng 2 điều kiện độc lập như đã suy luận không. | Dev Mobile |

## Lịch sử thay đổi

| Ngày | Người viết | Mô tả |
|---|---|---|
| 2026-12-31 | Claude (fork, theo yêu cầu PO) | Viết lại toàn bộ từ tài liệu reverse-engineer mã nguồn (`srs-ban-hang-mobile-app.html`) sang đúng template SRS công ty; bỏ phụ lục kỹ thuật (API, class, file path); đề xuất lại toàn bộ nội dung Toast/Popup theo quy tắc không gộp nhiều lỗi khác nhau thành 1 câu chung và áp dụng Inline FE cho lỗi validate 1 trường trên form. |
