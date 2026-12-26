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
| UC-02 | Zalo | Gửi tin xác nhận ngay sau khi đặt lịch hẹn | Hệ thống, Khách hàng | P3 | ❌ |
| UC-03 | Zalo | Tự động nhắc lịch hẹn trước giờ hẹn | Hệ thống, Khách hàng | P2 | ❌ |
| UC-04 | Zalo | Nhắc xác nhận & tự hủy lịch hẹn khi khách không đến đúng giờ (10–15 phút) | Hệ thống, Khách hàng, Thu ngân | P2 | ❌ |
| UC-05 | Zalo | Nhắc khách lâu chưa quay lại khi gói liệu trình còn lượt | Hệ thống, Chủ salon | P2 | ❌ |
| UC-06 | Zalo | Nhắc khách khi gói liệu trình/thẻ sắp hết lượt hoặc sắp hết hạn | Hệ thống, Khách hàng | P2 | ❌ |
| UC-07 | Zalo | Nhắc sinh nhật khách hàng kèm ưu đãi | Hệ thống, Chủ salon | P3 | ❌ |
| UC-08 | Zalo | Khảo sát đánh giá sau khi sử dụng dịch vụ | Hệ thống, Khách hàng | P3 | ❌ |
| UC-09 | Zalo | Chăm sóc khách hàng qua Zalo OA (chat, gửi tin) | Chủ salon | P3 | ✅ |
| UC-10 | Hoa hồng | Chọn nhân viên thực hiện cho từng dịch vụ khi bán | Thu ngân | P1 | ✅ |
| UC-11 | Hoa hồng | Thiết lập hoa hồng % cho thợ chính, tiền cố định theo lượt cho thợ phụ | Chủ salon | P1 | ⚠️ |
| UC-12 | Hoa hồng | Tính hoa hồng trên giá trị sau giảm giá, khuyến mại | Hệ thống | P1 | ✅ |
| UC-13 | Hoa hồng | Khấu trừ hoa hồng khi khách trả lại gói liệu trình | Hệ thống, Chủ salon | P2 | ⚠️ |
| UC-14 | Hoa hồng | Xem báo cáo hoa hồng từng nhân viên theo kỳ | Chủ salon | P1 | ✅ |
| UC-15 | Thẻ | Bán và trừ lượt gói liệu trình (gói 10–20 buổi) | Thu ngân | P1 | ✅ |
| UC-16 | Thẻ | Nạp tiền vào thẻ có tặng % giá trị, trừ dần khi làm dịch vụ | Thu ngân, Khách hàng | P1 | ❓ |
| UC-17 | Lịch hẹn | Đặt lịch trước theo thợ, khung giờ; giữ lịch 10–15 phút khi khách đến muộn | Chủ salon, Thu ngân | P2 | ❌ |
| UC-18 | Thanh toán | Hiển thị mã QR chuyển khoản trên phần mềm | Thu ngân | P1 | ✅ |
| UC-19 | Báo cáo | Tổng kết doanh thu cuối ngày, tách tiền mặt và chuyển khoản | Chủ salon | P1 | ✅ |
| UC-20 | Hóa đơn | Xuất hóa đơn điện tử | Thu ngân | P2 | ✅ |
| UC-21 | Kho | Quản lý tồn kho sản phẩm, hóa chất | Chủ salon | P2 | ✅ |
| UC-22 | Kho | Trừ định lượng hóa chất, dầu gội theo lượt dịch vụ | Hệ thống | P3 | ❓ |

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

### UC-02. Gửi tin xác nhận ngay sau khi đặt lịch hẹn

- **Nhu cầu:** Khách đặt lịch xong muốn có tin nhắn xác nhận ngay (giờ hẹn, thợ, dịch vụ) để yên tâm, giảm số cuộc gọi lại xác nhận cho thu ngân.
- **Luồng chính:** Thu ngân/khách tạo lịch hẹn → hệ thống tự gửi tin Zalo xác nhận gồm giờ hẹn, thợ, dịch vụ, địa chỉ salon.
- **Ngoại lệ:** Khách không có số điện thoại/không theo dõi Zalo OA của salon → không gửi, chỉ hiện trên màn hình.
- **Phần mềm đáp ứng (❌):** Phụ thuộc UC-17 (chưa có lịch hẹn salon/spa).

### UC-03. Tự động nhắc lịch hẹn trước giờ hẹn

- **Luồng chính:** Trước giờ hẹn 10–15 phút (cửa hàng tự cài), hệ thống gửi tin Zalo nhắc khách: giờ hẹn, thợ, dịch vụ.
- **Ngoại lệ:** Lịch đã hủy hoặc khách đã đến → không gửi.
- **Phần mềm đáp ứng (❌):** Phụ thuộc UC-17 (chưa có lịch hẹn cho salon) và ZNS.

### UC-04. Nhắc xác nhận & tự hủy lịch hẹn khi khách không đến đúng giờ

- **Khó khăn:** Khách đặt lịch rồi không đến mà không báo, thợ ngồi chờ mất khách khác lẽ ra có thể xếp vào khung giờ đó.
- **Điều kiện trước:** Lịch hẹn ở trạng thái chưa check-in khi đã tới giờ hẹn.
- **Luồng chính:**
  1. Quá giờ hẹn 10–15 phút (cửa hàng tự cấu hình số phút) mà lịch chưa chuyển trạng thái "khách đã đến" → hệ thống tự gửi tin Zalo hỏi khách còn giữ lịch không, kèm lựa chọn Giữ lịch / Hủy lịch.
  2. Khách chọn Giữ lịch → hệ thống gia hạn thêm một khoảng thời gian chờ (cửa hàng tự cấu hình), lịch giữ nguyên.
  3. Khách chọn Hủy, hoặc không phản hồi hết thời gian chờ gia hạn → hệ thống tự động hủy lịch, giải phóng khung giờ cho khách khác, báo cho thợ/chủ salon trên app.
- **Ngoại lệ:** Khách đã check-in trước khi hệ thống gửi tin → không gửi. Cửa hàng tắt tính năng tự hủy → chỉ gửi nhắc, giữ nguyên lịch chờ nhân viên xử lý thủ công.
- **Phần mềm đáp ứng (❌):** Phụ thuộc UC-17 (chưa có lịch hẹn salon/spa) và luồng xác nhận 2 chiều qua Zalo cho lịch hẹn (chưa có).

### UC-05. Nhắc khách lâu chưa quay lại khi gói còn lượt

- **Luồng chính:** Chủ salon cài số ngày không quay lại (VD 30 ngày). Hệ thống quét khách có gói liệu trình còn lượt, quá số ngày đó → gửi tin Zalo nhắc số lượt còn lại, hạn dùng.
- **Phần mềm đáp ứng (❌):** Chưa có. Đối thủ (Sapo Hub, Haravan) có remarketing qua ZNS theo phân khúc khách.

### UC-06. Nhắc khách khi gói liệu trình/thẻ sắp hết lượt hoặc sắp hết hạn

- **Nhu cầu:** Khác UC-05 (nhắc khi lâu không quay lại dù còn lượt) — đây là nhắc chủ động khi *số lượt/số dư sắp cạn* hoặc *gói sắp hết hạn sử dụng*, để khách mua thêm/gia hạn kịp thời.
- **Luồng chính:** Hệ thống quét gói liệu trình/thẻ của khách còn ít lượt (VD còn 1–2 lượt) hoặc sắp tới ngày hết hạn (cửa hàng tự cấu hình số ngày) → gửi tin Zalo nhắc số lượt/số dư còn lại, ngày hết hạn, gợi ý mua thêm.
- **Phần mềm đáp ứng (❌):** Có voucher tự kết thúc khi hết hạn, nhưng chưa thấy nhắc chủ động qua Zalo cho gói liệu trình/thẻ sắp hết lượt hoặc sắp hết hạn.

### UC-07. Nhắc sinh nhật khách hàng kèm ưu đãi

- **Luồng chính:** Đến ngày sinh nhật khách (theo thông tin đã lưu), hệ thống tự gửi tin Zalo chúc mừng kèm mã ưu đãi/voucher áp dụng trong khoảng thời gian nhất định.
- **Ngoại lệ:** Khách chưa khai báo ngày sinh → không gửi.
- **Phần mềm đáp ứng (❌):** Chưa thấy kịch bản gửi tin tự động theo ngày sinh khách hàng trong tài liệu Zalo OA/Voucher hiện có.

### UC-08. Khảo sát đánh giá sau khi sử dụng dịch vụ

- **Nhu cầu:** Chủ salon muốn biết khách có hài lòng với thợ/dịch vụ không để cải thiện chất lượng, khen thưởng thợ.
- **Luồng chính:** Sau khi hoàn thành đơn một khoảng thời gian (VD 1–2 giờ), hệ thống gửi tin Zalo xin đánh giá (số sao, góp ý) cho dịch vụ/thợ vừa thực hiện. Kết quả lưu lại để chủ salon xem.
- **Ngoại lệ:** Khách không phản hồi → không nhắc lại.
- **Phần mềm đáp ứng (❌):** Chưa thấy tính năng khảo sát/đánh giá sau dịch vụ trong tài liệu hiện có.

### UC-09. Chăm sóc khách hàng qua Zalo OA

- **Phần mềm đáp ứng (✅):** Zalo OA Phase 1a: chat, nhóm chat, nhãn, câu trả lời mẫu; Phase 2 tạo đơn trong chat.

### UC-10. Chọn nhân viên thực hiện khi bán

- **Luồng chính:** Thu ngân chọn dịch vụ → chọn thợ thực hiện cho từng dòng → hệ thống hiện hoa hồng dự kiến → hoàn thành đơn thì ghi nhận hoa hồng.
- **Phần mềm đáp ứng (✅):** SRS Tính hoa hồng FR-04, áp dụng loại hình Nail & Spa. Cần xác nhận salon tóc dùng loại hình nào để bật được chức năng.

### UC-11. Hoa hồng % cho thợ chính, cố định theo lượt cho thợ phụ

- **Nhu cầu:** Thợ phụ (gội đầu) nhận tiền cố định mỗi lượt; thợ chính (hóa chất, cắt) nhận 25–30% giá trị dịch vụ.
- **Phần mềm đáp ứng (⚠️):**
  - Đã có: bảng hoa hồng riêng từng nhân viên, mỗi sản phẩm chọn kiểu Theo phần trăm hoặc Theo giá trị (VNĐ × số lượng) — BR-hoahong-028.
  - Thiếu: báo cáo ghi "mỗi dòng chỉ có một nhân viên". Nếu một dịch vụ có cả thợ chính và thợ phụ cùng làm (VD gói cắt + gội), chưa gắn được 2 người trên một dòng → hoặc tách gội thành dịch vụ riêng, hoặc bổ sung nhiều nhân viên/dòng. Cần BA xác nhận với cấu hình "cách chia khi nhiều người" ở FR-03.

### UC-12. Hoa hồng tính trên giá trị sau giảm giá

- **Phần mềm đáp ứng (✅):** Cấu hình cơ sở doanh thu, mặc định Doanh thu sau giảm giá (BR-hoahong-002), luôn gồm thuế.

### UC-13. Khấu trừ hoa hồng khi khách trả lại gói liệu trình

- **Luồng chính:** Khách trả gói trong kỳ lương → thu ngân làm trả hàng → hệ thống điều chỉnh giảm hoa hồng của nhân viên đã bán gói, hiện trong lịch sử điều chỉnh.
- **Phần mềm đáp ứng (⚠️):** Đã có điều chỉnh giảm theo tỷ lệ số lượng trả (BR-hoahong-034 mục 4). Chưa rõ trường hợp gói đã dùng một phần (VD dùng 4/10 lượt rồi trả): khấu trừ theo lượt chưa dùng hay toàn bộ, và hoa hồng của các lượt đã làm có bị trừ không → cần PO chốt.

### UC-14. Báo cáo hoa hồng nhân viên

- **Phần mềm đáp ứng (✅):** FR-06: xem theo kỳ, chi tiết đến từng đơn, xuất Excel/PDF; nhân viên chỉ xem của mình.

### UC-15. Gói liệu trình theo lượt

- **Luồng chính:** Bán gói (VD 10 buổi gội) → mỗi lần khách đến, chọn gói của khách → trừ 1 lượt → hiện số lượt còn lại.
- **Phần mềm đáp ứng (✅):** Sản phẩm Liệu trình, trừ lượt sử dụng (phân hệ Spa/Salon).

### UC-16. Thẻ nạp tiền có tặng %

- **Luồng chính:** Khách nạp 1.000.000đ, được tặng 10% → số dư thẻ 1.100.000đ → mỗi lần làm dịch vụ trừ dần số dư → hiện số dư còn lại trên hóa đơn.
- **Phần mềm đáp ứng (❓):** Có thẻ thành viên, chính sách thẻ (tích/quy đổi điểm, nâng hạng) và "tiền thẻ" được hoàn khi hủy/trả đơn. Chưa thấy tài liệu về nạp tiền vào thẻ và quy tắc tặng % khi nạp → cần BA kiểm tra trên sản phẩm. Cũng cần chốt: doanh thu ghi nhận lúc nạp hay lúc trừ, phần tặng có tính hoa hồng không.

### UC-17. Đặt lịch trước theo thợ, khung giờ

- **Luồng chính:** Ghi lịch hẹn (khách, dịch vụ, thợ, giờ) → xem lịch theo thợ hoặc theo khung giờ → khách đến thì chuyển lịch thành đơn. Quá giờ hẹn mà khách chưa đến → xem UC-04 (nhắc xác nhận & tự hủy qua Zalo).
- **Ngoại lệ:** Trùng giờ cùng thợ → cảnh báo.
- **Phần mềm đáp ứng (❌):** Chỉ có đặt bàn cho F&B (có cọc, món đặt trước). Chưa có lịch hẹn theo thợ cho salon/spa.

### UC-18. Mã QR chuyển khoản

- **Phần mềm đáp ứng (✅):** QR tĩnh theo tài khoản ngân hàng và QR động theo đơn qua cổng thanh toán (tự nhận kết quả).

### UC-19. Doanh thu cuối ngày theo tiền mặt / chuyển khoản

- **Phần mềm đáp ứng (✅):** Báo cáo doanh thu, quản lý ca; phương thức thanh toán ghi theo từng đơn. Lưu ý: thu/chi/chênh lệch ca chỉ tính tiền mặt.

### UC-20. Xuất hóa đơn điện tử

- **Phần mềm đáp ứng (✅):** Tích hợp EasyInvoice, tạo và phát hành hóa đơn theo cấu hình khi hoàn thành đơn.

### UC-21. Tồn kho sản phẩm, hóa chất

- **Phần mềm đáp ứng (✅):** Phân hệ Kho: nhập, xuất, tồn, kiểm kê.

### UC-22. Trừ định lượng hóa chất theo lượt dịch vụ

- **Nhu cầu:** Mỗi lượt gội trừ VD 20ml dầu gội trong kho.
- **Phần mềm đáp ứng (❓):** Có Sản phẩm sản xuất (nguyên vật liệu, phiếu sản xuất) và sản phẩm liệu trình gắn kho. Chưa rõ dịch vụ có khai báo định mức nguyên vật liệu để tự trừ kho khi bán không → cần BA kiểm tra.

## 4. Tổng hợp khoảng trống

| Mức | Use case | Việc cần làm |
|---|---|---|
| ❌ Chưa có | UC-02, UC-03, UC-04, UC-05, UC-06, UC-07, UC-08, UC-17 | Đề xuất tính năng mới: lịch hẹn salon/spa + tin ZNS tự động (xác nhận đặt lịch, nhắc trước giờ hẹn, nhắc & tự hủy khi khách không đến đúng giờ, nhắc quay lại, nhắc gói/thẻ sắp hết lượt/hết hạn, nhắc sinh nhật, khảo sát sau dịch vụ) |
| ⚠️ Một phần | UC-01 | Bổ sung mẫu ZNS hóa đơn có chi tiết trừ lượt/số dư thẻ |
| ⚠️ Một phần | UC-11 | Xác nhận gắn nhiều nhân viên trên một dòng dịch vụ (BA) |
| ⚠️ Một phần | UC-13 | Chốt cách khấu trừ hoa hồng khi trả gói đã dùng một phần (PO) |
| ❓ Cần xác nhận | UC-16, UC-22 | Kiểm tra thẻ nạp tiền tặng % và định mức nguyên vật liệu cho dịch vụ trên sản phẩm (BA) |
