# Lộ trình phát triển loại hình Spa · Nail · Salon

> Ngày lập: 30/12/2026 · Nguồn: `docs/salon-toc/uc-salon-toc.md` (UC-01…UC-22), Confluence Tích hợp Zalo OA, Đặt bàn trước F&B, SRS Tính hoa hồng
> Ticket liên quan: [EPB-29889](https://jira-sds.softdreams.vn:8080/browse/EPB-29889) (CSKH P1), [EPB-29894](https://jira-sds.softdreams.vn:8080/browse/EPB-29894) (CSKH P2)

## 1. Đã có — dùng ngay

- Bán dịch vụ, chọn thợ từng dòng, tính hoa hồng sau giảm giá, báo cáo hoa hồng theo thợ (UC-10, 12, 14)
- Gói liệu trình bán theo lượt, trừ lượt (UC-15)
- QR chuyển khoản, doanh thu cuối ngày theo tiền mặt / chuyển khoản, hóa đơn điện tử (UC-18, 19, 20)
- Kho sản phẩm, hóa chất (UC-21)
- Zalo OA: kết nối, chat, gắn khách; POS tự gửi tin theo mẫu (tích điểm, khuyến mại, sinh nhật, đánh giá sau mua) (UC-07, 09)

## 2. Lộ trình — hoàn thành trong Q1/2027

BA đi trước dev 1 tuần: hạng mục dev tháng N thì BA xong giải pháp trước tuần đầu tháng N.

| Tháng (dev) | Chủ đề | Hạng mục | UC |
|---|---|---|---|
| **T1/2027** | Vận hành tiệm | **Lịch hẹn theo thợ** (Web) — làm theo Đặt bàn F&B, đổi bàn thành thợ; khách đến → tạo đơn có sẵn dịch vụ + thợ | UC-17 |
| | | **Thẻ nạp tiền tặng %**, trừ dần khi làm dịch vụ | UC-16 |
| | | **Hoa hồng nhiều thợ trên một dịch vụ** (thợ chính % + thợ phụ cố định) | UC-11 |
| | CSKH qua Zalo | Tin hóa đơn kèm lượt / số dư thẻ còn lại; cảm ơn – đánh giá trong ngày (dev 04–08/01, EPB-29889) | UC-01, 08 |
| **T2/2027** | CSKH theo lịch hẹn | Tin xác nhận lịch hẹn, nhắc trước giờ hẹn; quá giờ: nhắc khách, tự hủy lịch | UC-02, 03, 04 |
| | Giữ chân khách | Nhắc khách lâu chưa quay lại; nhắc gói/thẻ sắp hết lượt, hết hạn; nhắc điểm sắp hết hạn (EPB-29894) | UC-05, 06 |
| | Hoa hồng | Khấu trừ hoa hồng khi khách trả gói đã dùng một phần | UC-13 |
| | | Hoa hồng theo %: thêm lựa chọn cơ sở tính **sau giảm giá + sau thuế** (hiện chỉ chọn trước / sau thuế) | UC-12 mở rộng |
| | Mobile | Lịch hẹn trên app (xem lịch theo thợ, nhận khách) | UC-17 |
| **T3/2027** | Kho & quản trị | Định mức hóa chất, vật tư theo dịch vụ, tự trừ kho khi bán | UC-22 |
| | | Báo cáo lịch hẹn: tỷ lệ khách không đến, lịch kín/trống theo thợ | Đề xuất |
| | Khách tự phục vụ | Khách tự đặt lịch qua Zalo OA / link (cài đặt: thợ làm được dịch vụ nào, chặn lịch từng thợ khi nghỉ, ngày ngừng nhận đặt, tự xác nhận hay duyệt tay); giữ – hủy lịch ngay trong tin nhắn | Mở rộng UC-17, 04 |

## 3. Thứ tự và phụ thuộc

- Lịch hẹn (T1) là nền: tin xác nhận / nhắc lịch, quá giờ, Mobile, báo cáo lịch hẹn, khách tự đặt lịch đều cần có lịch hẹn trước.
- Thẻ nạp tiền (T1) đi trước nhắc thẻ sắp hết (T2); tin hóa đơn T1 nếu chưa có thẻ nạp thì gửi lượt liệu trình trước, số dư thẻ bổ sung khi thẻ xong.
- Tin Zalo đều bổ sung vào luồng "Gửi tin tự động" của Zalo OA Phase 1b, không làm luồng gửi tin mới.
- Rủi ro T3: giữ – hủy lịch trong tin cần Zalo trả phản hồi của khách về POS (chưa có trong Phase 1b) → nếu không kịp, T3 giữ phần khách tự đặt lịch qua link, phần giữ – hủy trong tin lùi sang Q2.
- Khối lượng T1 lớn (4 hạng mục song song) → cần chia đủ squad; Lịch hẹn ưu tiên cao nhất.

## 4. Cần chốt sớm

- ~~Đặt bàn F&B đã lên sản phẩm chưa~~ → đã có, Lịch hẹn dựng trên Đặt bàn (chốt 02/01/2027).
- Thẻ nạp tiền: doanh thu ghi lúc nạp hay lúc trừ; phần tặng có tính hoa hồng không (PO).
- Trả gói đã dùng một phần: khấu trừ hoa hồng theo lượt chưa dùng hay toàn bộ (PO).
