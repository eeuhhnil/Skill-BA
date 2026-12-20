# Use case Salon tóc & mức đáp ứng của EasyPOS

> Nguồn: tổng hợp nhu cầu từ các buổi trao đổi với chủ salon tóc.
> Đối chiếu mức đáp ứng với `docs/easypos-tong-quan-he-thong.md` và `docs/tinh-hoa-hong/srs-tinh-hoa-hong-nhan-vien.md` (ngày 20/12/2026).
> Mức đáp ứng: **✅ Đã có** · **⚠️ Một phần** · **❌ Chưa có** · **❓ Cần xác nhận** (tài liệu chưa đủ để kết luận, cần BA/PO kiểm tra trên sản phẩm).

## 1. Đặc điểm người dùng

| Vai trò | Đặc điểm |
|---|---|
| Chủ salon | Kiêm quản lý, thu ngân. Cần nắm doanh thu và hoa hồng cuối ngày, không có thời gian tính tay |
| Thợ chính | Làm cắt, uốn, nhuộm, hóa chất. Hưởng hoa hồng theo % |
| Thợ phụ | Gội đầu, phụ thợ chính. Hưởng tiền cố định theo lượt |
| Nhân viên thu ngân (kiêm nhiệm) | Không có lễ tân chuyên trách ngồi máy cả ngày, không giỏi công nghệ |
| Khách hàng | Mua gói liệu trình theo lượt hoặc nạp tiền vào thẻ, đặt lịch trước, nhận hóa đơn qua Zalo |

## 2. Danh sách use case

| UC-ID | Nhóm | Tên use case | Actor | Ưu tiên | Đáp ứng |
|---|---|---|---|---|---|
| UC-01 | Zalo | Tự động gửi hóa đơn và chi tiết trừ thẻ qua Zalo khi thanh toán | Hệ thống, Khách hàng | P1 | ⚠️ |
| UC-02 | Zalo | Tự động nhắc lịch hẹn trước giờ hẹn | Hệ thống, Khách hàng | P2 | ❌ |
| UC-03 | Zalo | Nhắc khách lâu chưa quay lại khi gói liệu trình còn lượt | Hệ thống, Chủ salon | P2 | ❌ |
| UC-04 | Zalo | Chăm sóc khách hàng qua Zalo OA (chat, gửi tin) | Chủ salon | P3 | ✅ |
| UC-05 | Hoa hồng | Chọn nhân viên thực hiện cho từng dịch vụ khi bán | Thu ngân | P1 | ✅ |
| UC-06 | Hoa hồng | Thiết lập hoa hồng % cho thợ chính, tiền cố định theo lượt cho thợ phụ | Chủ salon | P1 | ⚠️ |
| UC-07 | Hoa hồng | Tính hoa hồng trên giá trị sau giảm giá, khuyến mại | Hệ thống | P1 | ✅ |
| UC-08 | Hoa hồng | Khấu trừ hoa hồng khi khách trả lại gói liệu trình | Hệ thống, Chủ salon | P2 | ⚠️ |
| UC-09 | Hoa hồng | Xem báo cáo hoa hồng từng nhân viên theo kỳ | Chủ salon | P1 | ✅ |
| UC-10 | Thẻ | Bán và trừ lượt gói liệu trình (gói 10–20 buổi) | Thu ngân | P1 | ✅ |
| UC-11 | Thẻ | Nạp tiền vào thẻ có tặng % giá trị, trừ dần khi làm dịch vụ | Thu ngân, Khách hàng | P1 | ❓ |
| UC-12 | Lịch hẹn | Đặt lịch trước theo thợ, khung giờ; giữ lịch 10–15 phút khi khách đến muộn | Chủ salon, Thu ngân | P2 | ❌ |
| UC-13 | Thanh toán | Hiển thị mã QR chuyển khoản trên phần mềm | Thu ngân | P1 | ✅ |
| UC-14 | Báo cáo | Tổng kết doanh thu cuối ngày, tách tiền mặt và chuyển khoản | Chủ salon | P1 | ✅ |
| UC-15 | Hóa đơn | Xuất hóa đơn điện tử | Thu ngân | P2 | ✅ |
| UC-16 | Kho | Quản lý tồn kho sản phẩm, hóa chất | Chủ salon | P2 | ✅ |
| UC-17 | Kho | Trừ định lượng hóa chất, dầu gội theo lượt dịch vụ | Hệ thống | P3 | ❓ |

Yêu cầu chung (áp cho mọi UC): thao tác bán hàng, chọn thợ, thanh toán phải làm được trong vài bước, chữ to, dễ nhìn, phù hợp người không rành công nghệ.

## 3. Chi tiết use case

### UC-01. Tự động gửi hóa đơn và chi tiết trừ thẻ qua Zalo

- **Khó khăn:** Thu ngân phải chụp màn hình hóa đơn gửi Zalo cho khách thủ công.
- **Điều kiện trước:** Cửa hàng đã kết nối Zalo OA; khách có số điện thoại.
- **Luồng chính:**
  1. Thu ngân hoàn thành và thanh toán đơn.
  2. Hệ thống tự gửi tin Zalo tới số điện thoại khách gồm: dịch vụ đã làm, số tiền, phương thức thanh toán, số lượt/số dư thẻ đã trừ và còn lại.
- **Ngoại lệ:** Khách không có số điện thoại hoặc là khách lẻ → không gửi. Gửi thất bại → ghi nhận trạng thái, cho phép gửi lại.
- **Phần mềm đáp ứng (⚠️):** Đã có kết nối Zalo OA (Phase 0) và chat tư vấn (Phase 1a). Gửi tin tự động khi thanh toán cần tin ZNS (Phase 1b, có tài liệu nghiệp vụ, phải nạp tiền tài khoản ZNS). Nội dung chi tiết trừ lượt/số dư thẻ chưa thấy trong mẫu tin → cần bổ sung mẫu.

### UC-02. Tự động nhắc lịch hẹn

- **Luồng chính:** Trước giờ hẹn 10–15 phút (cửa hàng tự cài), hệ thống gửi tin Zalo nhắc khách: giờ hẹn, thợ, dịch vụ.
- **Ngoại lệ:** Lịch đã hủy hoặc khách đã đến → không gửi.
- **Phần mềm đáp ứng (❌):** Phụ thuộc UC-12 (chưa có lịch hẹn cho salon) và ZNS.

### UC-03. Nhắc khách lâu chưa quay lại khi gói còn lượt

- **Luồng chính:** Chủ salon cài số ngày không quay lại (VD 30 ngày). Hệ thống quét khách có gói liệu trình còn lượt, quá số ngày đó → gửi tin Zalo nhắc số lượt còn lại, hạn dùng.
- **Phần mềm đáp ứng (❌):** Chưa có. Đối thủ (Sapo Hub, Haravan) có remarketing qua ZNS theo phân khúc khách.

### UC-04. Chăm sóc khách hàng qua Zalo OA

- **Phần mềm đáp ứng (✅):** Zalo OA Phase 1a: chat, nhóm chat, nhãn, câu trả lời mẫu; Phase 2 tạo đơn trong chat.

### UC-05. Chọn nhân viên thực hiện khi bán

- **Luồng chính:** Thu ngân chọn dịch vụ → chọn thợ thực hiện cho từng dòng → hệ thống hiện hoa hồng dự kiến → hoàn thành đơn thì ghi nhận hoa hồng.
- **Phần mềm đáp ứng (✅):** SRS Tính hoa hồng FR-04, áp dụng loại hình Nail & Spa. Cần xác nhận salon tóc dùng loại hình nào để bật được chức năng.

### UC-06. Hoa hồng % cho thợ chính, cố định theo lượt cho thợ phụ

- **Nhu cầu:** Thợ phụ (gội đầu) nhận tiền cố định mỗi lượt; thợ chính (hóa chất, cắt) nhận 25–30% giá trị dịch vụ.
- **Phần mềm đáp ứng (⚠️):**
  - Đã có: bảng hoa hồng riêng từng nhân viên, mỗi sản phẩm chọn kiểu Theo phần trăm hoặc Theo giá trị (VNĐ × số lượng) — BR-hoahong-028.
  - Thiếu: báo cáo ghi "mỗi dòng chỉ có một nhân viên". Nếu một dịch vụ có cả thợ chính và thợ phụ cùng làm (VD gói cắt + gội), chưa gắn được 2 người trên một dòng → hoặc tách gội thành dịch vụ riêng, hoặc bổ sung nhiều nhân viên/dòng. Cần BA xác nhận với cấu hình "cách chia khi nhiều người" ở FR-03.

### UC-07. Hoa hồng tính trên giá trị sau giảm giá

- **Phần mềm đáp ứng (✅):** Cấu hình cơ sở doanh thu, mặc định Doanh thu sau giảm giá (BR-hoahong-002), luôn gồm thuế.

### UC-08. Khấu trừ hoa hồng khi khách trả lại gói liệu trình

- **Luồng chính:** Khách trả gói trong kỳ lương → thu ngân làm trả hàng → hệ thống điều chỉnh giảm hoa hồng của nhân viên đã bán gói, hiện trong lịch sử điều chỉnh.
- **Phần mềm đáp ứng (⚠️):** Đã có điều chỉnh giảm theo tỷ lệ số lượng trả (BR-hoahong-034 mục 4). Chưa rõ trường hợp gói đã dùng một phần (VD dùng 4/10 lượt rồi trả): khấu trừ theo lượt chưa dùng hay toàn bộ, và hoa hồng của các lượt đã làm có bị trừ không → cần PO chốt.

### UC-09. Báo cáo hoa hồng nhân viên

- **Phần mềm đáp ứng (✅):** FR-06: xem theo kỳ, chi tiết đến từng đơn, xuất Excel/PDF; nhân viên chỉ xem của mình.

### UC-10. Gói liệu trình theo lượt

- **Luồng chính:** Bán gói (VD 10 buổi gội) → mỗi lần khách đến, chọn gói của khách → trừ 1 lượt → hiện số lượt còn lại.
- **Phần mềm đáp ứng (✅):** Sản phẩm Liệu trình, trừ lượt sử dụng (phân hệ Spa/Salon).

### UC-11. Thẻ nạp tiền có tặng %

- **Luồng chính:** Khách nạp 1.000.000đ, được tặng 10% → số dư thẻ 1.100.000đ → mỗi lần làm dịch vụ trừ dần số dư → hiện số dư còn lại trên hóa đơn.
- **Phần mềm đáp ứng (❓):** Có thẻ thành viên, chính sách thẻ (tích/quy đổi điểm, nâng hạng) và "tiền thẻ" được hoàn khi hủy/trả đơn. Chưa thấy tài liệu về nạp tiền vào thẻ và quy tắc tặng % khi nạp → cần BA kiểm tra trên sản phẩm. Cũng cần chốt: doanh thu ghi nhận lúc nạp hay lúc trừ, phần tặng có tính hoa hồng không.

### UC-12. Đặt lịch trước theo thợ, khung giờ

- **Luồng chính:** Ghi lịch hẹn (khách, dịch vụ, thợ, giờ) → xem lịch theo thợ hoặc theo khung giờ → khách đến thì chuyển lịch thành đơn. Quá giờ hẹn 10–15 phút (cửa hàng tự cài) mà khách chưa đến → lịch tự giải phóng cho khách khác.
- **Ngoại lệ:** Trùng giờ cùng thợ → cảnh báo.
- **Phần mềm đáp ứng (❌):** Chỉ có đặt bàn cho F&B (có cọc, món đặt trước). Chưa có lịch hẹn theo thợ cho salon/spa.

### UC-13. Mã QR chuyển khoản

- **Phần mềm đáp ứng (✅):** QR tĩnh theo tài khoản ngân hàng và QR động theo đơn qua cổng thanh toán (tự nhận kết quả).

### UC-14. Doanh thu cuối ngày theo tiền mặt / chuyển khoản

- **Phần mềm đáp ứng (✅):** Báo cáo doanh thu, quản lý ca; phương thức thanh toán ghi theo từng đơn. Lưu ý: thu/chi/chênh lệch ca chỉ tính tiền mặt.

### UC-15. Xuất hóa đơn điện tử

- **Phần mềm đáp ứng (✅):** Tích hợp EasyInvoice, tạo và phát hành hóa đơn theo cấu hình khi hoàn thành đơn.

### UC-16. Tồn kho sản phẩm, hóa chất

- **Phần mềm đáp ứng (✅):** Phân hệ Kho: nhập, xuất, tồn, kiểm kê.

### UC-17. Trừ định lượng hóa chất theo lượt dịch vụ

- **Nhu cầu:** Mỗi lượt gội trừ VD 20ml dầu gội trong kho.
- **Phần mềm đáp ứng (❓):** Có Sản phẩm sản xuất (nguyên vật liệu, phiếu sản xuất) và sản phẩm liệu trình gắn kho. Chưa rõ dịch vụ có khai báo định mức nguyên vật liệu để tự trừ kho khi bán không → cần BA kiểm tra.

## 4. Tổng hợp khoảng trống

| Mức | Use case | Việc cần làm |
|---|---|---|
| ❌ Chưa có | UC-02, UC-03, UC-12 | Đề xuất tính năng mới: lịch hẹn salon/spa + tin ZNS tự động (nhắc lịch, nhắc quay lại) |
| ⚠️ Một phần | UC-01 | Bổ sung mẫu ZNS hóa đơn có chi tiết trừ lượt/số dư thẻ |
| ⚠️ Một phần | UC-06 | Xác nhận gắn nhiều nhân viên trên một dòng dịch vụ (BA) |
| ⚠️ Một phần | UC-08 | Chốt cách khấu trừ hoa hồng khi trả gói đã dùng một phần (PO) |
| ❓ Cần xác nhận | UC-11, UC-17 | Kiểm tra thẻ nạp tiền tặng % và định mức nguyên vật liệu cho dịch vụ trên sản phẩm (BA) |
