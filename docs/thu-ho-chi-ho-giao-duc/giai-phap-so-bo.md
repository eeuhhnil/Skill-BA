# Giải pháp sơ bộ – Thu QR cho khoản thu hộ, chi hộ không xuất hóa đơn (Web, Mobile)

| | |
|---|---|
| Jira | [EPB-29047](https://jira-sds.softdreams.vn:8080/browse/EPB-29047) |
| Tài liệu tham chiếu | [Luồng bán hàng → Phát hành hóa đơn](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697881), [Luồng chặn tạo đơn, phát hành hóa đơn](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=64527035) |
| Hạn phát hành | Trước 15/01/2027 (PO note trên ticket) |
| Ngày | 29/12/2026 |

## 1. Vấn đề

- Trường học/mầm non dùng EasyPOS thu phí phụ huynh qua QR. Hiện đơn thanh toán xong là tự động tạo + phát hành hóa đơn và tính vào doanh thu.
- Các khoản thu hộ, chi hộ (tiền ăn trả đơn vị nấu ngoài, bảo hiểm, SGK, đồng phục, xe đưa đón…) không phải doanh thu của trường, **không được xuất hóa đơn**, nhưng trường vẫn muốn thu bằng QR và gửi thông báo gạch nợ như các khoản khác.

## 2. Giải pháp

"Thu hộ, chi hộ" là **thuộc tính của sản phẩm/dịch vụ**, không phải một loại đơn riêng. Luồng bán hàng, tạo QR, gạch nợ giữ nguyên; hệ thống chỉ tách dòng thu hộ ra ở 3 chỗ: **hóa đơn, doanh thu, phiếu thu**.

Tiền lệ có sẵn: phụ thu không đẩy lên hóa đơn thì tổng hóa đơn đã khác tổng đơn (mục 3.3 trang Luồng bán hàng) → dev tái dùng cơ chế này.

### 2.1 Khai báo sản phẩm

| Thành phần | Mô tả |
|---|---|
| Loại sản phẩm "Thu hộ, chi hộ" | **Loại sản phẩm mới, chọn từ ngoài**: Danh sách sản phẩm › menu "Thêm sản phẩm" thêm mục "Thu hộ, chi hộ" (như Thành phẩm định mức, Combo) → mở form "Thêm sản phẩm thu hộ, chi hộ". Không cần cấu hình cửa hàng |
| Form "Thêm sản phẩm thu hộ, chi hộ" | Không có tab "Thông tin bổ sung", chỉ một trang thông tin. Ô Loại sản phẩm khóa ở "Thu hộ, chi hộ" (cả thêm và sửa); form Sản phẩm thường không có loại này. Có câu lưu ý "Khoản thu hộ, chi hộ không xuất hóa đơn, không tính doanh thu." Không có giá nhập, nhóm thuế, lô hàng, Imei/Serial; "Là nguyên vật liệu", "Theo dõi hàng tồn kho" tắt và khóa. Giá bán là số tiền chuyển đủ cho bên nhận |
| Danh sách sản phẩm | Cột Loại sản phẩm hiện "Thu hộ, chi hộ" (di chuột xem bên nhận tiền); bộ lọc Loại sản phẩm thêm giá trị này |
| Sản phẩm/dịch vụ › "Bên nhận tiền" | Bắt buộc. **Chọn từ danh bạ**, giống ô Chọn nhà cung cấp ở Nhập kho: loại Nhà cung cấp và Khách hàng và Nhà cung cấp, đang hoạt động, không gồm NCC01 mặc định; tìm theo tên, mã, SĐT, MST; nút "+" mở màn Danh bạ › Khách hàng ở tab mới để tạo nhà cung cấp, form sản phẩm giữ nguyên; quay lại bấm vào ô thì danh sách tải lại. Chưa chọn → không lưu, báo "Vui lòng chọn bên nhận tiền." Sản phẩm gắn với nhà cung cấp trong danh bạ, nhờ đó có sẵn MST để giải trình |
| Thuộc tính đi kèm | Không theo dõi tồn kho, không thuế, không tích điểm, không hoa hồng, không giảm giá (trường chỉ là trung gian, không sở hữu hàng) |
| Nhật ký | Ghi log mỗi lần tạo, đổi bên nhận tiền, ngừng kinh doanh sản phẩm thu hộ: người sửa, thời gian, giá trị cũ/mới |

### 2.2 Luồng thu tiền

1. Tạo đơn như hiện tại, có thể gộp khoản thường và khoản thu hộ, chi hộ trong 1 đơn.
2. Thu tiền như hiện tại (QR, tiền mặt, thẻ, nhiều hình thức, ghi nợ). Mỗi lần thu, tiền được tính cho khoản thu hộ, chi hộ trước, đủ rồi mới tính cho khoản thường.
3. Khi đơn hoàn thành, hệ thống chốt cờ thu hộ, chi hộ vào từng dòng đơn rồi xử lý:

| Việc | Đơn chỉ có khoản thường | Đơn gộp | Đơn chỉ có khoản thu hộ, chi hộ |
|---|---|---|---|
| Hóa đơn | Như hiện tại | Chỉ gồm dòng thường | **Không tạo** (kể cả nháp). Trạng thái hóa đơn sẵn có "Không xuất hóa đơn"; bỏ qua mọi kiểm tra cấu hình hóa đơn |
| Phiếu thu | Phân loại "Bán hàng" | Tách phân loại "Bán hàng" và "Thu hộ, chi hộ" (ghi bên nhận tiền), mỗi hình thức thanh toán một phiếu như hiện tại | Phân loại "Thu hộ, chi hộ" |
| Doanh thu, tờ khai, sổ HKD | Như hiện tại | Chỉ phần khoản thường | Không tính |
| Bill in | Như hiện tại | Dòng thu hộ, chi hộ in thêm "Thu hộ, chi hộ cho {bên nhận}" | Như đơn gộp, không in mã tra cứu hóa đơn |

### 2.3 Quy tắc chính

- **Thời điểm chốt cờ:** lúc đơn hoàn thành (cùng lúc sinh hóa đơn, phiếu thu). Sửa sản phẩm sau đó không làm đổi đơn đã hoàn thành.
- **Giảm giá:** dòng thu hộ, chi hộ không được giảm giá. Chiết khấu tổng đơn, voucher, chương trình khuyến mại chỉ áp vào khoản thường; đơn chỉ có thu hộ, chi hộ thì không áp được.
- **Tiền thu:** mỗi lần thu (bán, gạch nợ QR, thu nợ) tính cho khoản thu hộ, chi hộ trước. Không dùng điểm để trả khoản thu hộ, chi hộ; thẻ khách hàng (số dư nạp) dùng được.
- **Phí dịch vụ thu hộ** (nếu trường thu thêm): tạo thành sản phẩm thường, xuất hóa đơn bình thường.
- **Không đổi loại** qua lại giữa sản phẩm thường và "Thu hộ, chi hộ". Sản phẩm đang bán thường muốn chuyển sang thu hộ thì tạo mới sản phẩm thu hộ, ngừng kinh doanh sản phẩm cũ.
- Sản phẩm thu hộ, chi hộ không xuất hiện ở: thành phần Combo, Thành phẩm định mức, Liệu trình, Sản xuất; bán kèm; bảng giá; chương trình khuyến mại; kho; sàn TMĐT, app giao đồ ăn, QR Order, Zalo OA, TikTok Shop; đồng bộ EasyBooks.

## 3. Phạm vi và ảnh hưởng

| Chức năng | Ảnh hưởng |
|---|---|
| Sản phẩm (Web, Mobile) | Loại sản phẩm mới, form riêng, cột + bộ lọc Loại sản phẩm, ô "Bên nhận tiền", nhật ký; không nhập Excel cho loại này, xuất Excel như sản phẩm thường; cập nhật hàng loạt bỏ qua trường thuế, ngành nghề, tính chất, bán kèm, nguyên vật liệu |
| Combo, Thành phẩm định mức, Liệu trình, Sản xuất, bán kèm, bảng giá, kho | Không chọn được sản phẩm thu hộ, chi hộ |
| Sàn TMĐT, ShopeeFood, BeFood, GrabFood, QR Order, Zalo OA, TikTok Shop, EasyBooks | Không đăng bán, ghép cặp, hiện thực đơn, đồng bộ sản phẩm thu hộ, chi hộ |
| Danh bạ khách hàng / nhà cung cấp | Nhà cung cấp đang là bên nhận tiền thì không xóa, không đổi sang loại Khách hàng, không ngừng hoạt động được |
| Bán hàng: chiết khấu, voucher, chương trình khuyến mại, nhập đơn từ Excel | Không giảm giá dòng thu hộ, chi hộ |
| Thanh toán: QR, nhiều hình thức, điểm, thẻ, ghi nợ, thu nợ | Tiền thu tính cho khoản thu hộ, chi hộ trước; không dùng điểm cho khoản thu hộ, chi hộ |
| Hóa đơn: 5 loại hình phát hành, máy tính tiền, phát hành lại cuối ngày, thuế và giảm trừ thuế của đơn | Chỉ gồm dòng thường; đơn chỉ có thu hộ, chi hộ không xuất hóa đơn |
| Chặn bán, chặn hoàn thành đơn do cấu hình hoặc lỗi hóa đơn | Không áp dụng cho đơn chỉ có thu hộ, chi hộ |
| Bill in, xuất hóa đơn qua QR trên bill | Ẩn mã tra cứu với đơn chỉ có thu hộ, chi hộ; in bên nhận tiền dưới dòng thu hộ, chi hộ |
| Phân loại thu chi, phiếu thu, phiếu chi, sổ quỹ | Hai phân loại hệ thống mới "Thu hộ, chi hộ" và "Chi hoàn tiền thu hộ, chi hộ", tạo sẵn cho mọi cửa hàng |
| Hủy, trả hàng, đổi hàng, thay thế đơn | Đơn không có hóa đơn vẫn hủy, trả được; phiếu chi hoàn tiền tách phân loại; không thay thế đơn chỉ có thu hộ, chi hộ |
| Báo cáo doanh thu các loại, trang chủ, cuối ngày, quản lý ca | Doanh thu loại khoản thu hộ, chi hộ; tiền thu và tiền mặt kết ca giữ đủ |
| **Tờ khai 01/CNKD, 01/TKN-CNKD, Sổ S1a, S2a, khấu trừ doanh thu tính thuế TNCN** | Loại khoản thu hộ, chi hộ — số liệu khai thuế, sót là khách khai thừa thuế |
| Tích điểm, hạng thẻ, hoa hồng nhân viên | Không tính khoản thu hộ, chi hộ |
| Công nợ khách hàng | Giữ khoản thu hộ, chi hộ |
| Mobile, bán offline | Áp dụng như Web |

**Ngoài phạm vi đợt 15/01 (giai đoạn 2):** sổ theo dõi, đối soát thu hộ, chi hộ theo bên nhận tiền; phiếu chi trả tiền thu hộ cho bên nhận.

## 4. Căn cứ pháp lý

Khách không xuất hóa đơn, không tính doanh thu cho khoản thu hộ, chi hộ là được, khi khoản thu đúng bản chất thu hộ, chi hộ.

| Căn cứ | Nội dung |
|---|---|
| NĐ 254/2026/NĐ-CP Điều 7 khoản 8 điểm c | Khoản thu hộ, chi hộ không phải sử dụng hóa đơn điện tử |
| NĐ 181/2025/NĐ-CP Điều 14 khoản 1 điểm b | Giá tính thuế GTGT không gồm các khoản thu hộ, chi hộ |
| CV 4762/CT-CS ngày 29/10/2025 | Khoản thu hộ, chi hộ không tính vào giá tính thuế GTGT, không phải lập hóa đơn |
| NĐ 181/2025/NĐ-CP Điều 4 khoản 7 | Khoản thu hộ, chi hộ của cơ sở dạy học, dạy nghề thuộc đối tượng không chịu thuế GTGT — áp dụng khi khoản đó bị coi là doanh thu của trường (xem dưới) |

**Điều kiện để là thu hộ, chi hộ:** khoản thu không gắn với hàng hóa, dịch vụ cửa hàng tự cung cấp; thu bao nhiêu chuyển trả bên thứ ba bấy nhiêu, không chênh lệch; hóa đơn của bên thứ ba xuất cho người mua (phụ huynh), không xuất cho cửa hàng; có thông báo hoặc thỏa thuận thu hộ từ đầu.

**Không đạt điều kiện** (hóa đơn đầu vào đứng tên trường, có chênh lệch, trường tự nấu ăn, tự tổ chức xe đưa đón): là doanh thu, phải xuất hóa đơn; với cơ sở dạy học dùng thuế suất "Không chịu thuế". Trên EasyPOS khai báo thành sản phẩm thường, không dùng loại "Thu hộ, chi hộ". Cửa hàng tự chịu trách nhiệm phân loại.
