# Danh mục điểm chạm EasyPOS

Dùng để **không sót** khi đánh giá phạm vi ảnh hưởng. Đi hết từng nhóm, mỗi dòng trả lời: *có đụng không → đụng thế nào → nguồn*. Nhóm không đụng thì vẫn ghi "Không đổi" kèm lý do một vế. Quét Confluence (search-method.md) để lấy nguồn, danh mục này chỉ là khung hỏi.

Kiến thức nền từng điểm: `docs/easypos-tong-quan-he-thong.md`.

## 0. Trước tiên — đã có chức năng gần giống chưa?

Lỗi hay gặp nhất: thiết kế cái mới rồi mới phát hiện phần mềm đã có thứ tương tự.
- Tìm theo **bản chất**, không theo tên: "khoản tiền không lên hóa đơn" → Phụ thu; "sản phẩm không tồn kho" → Dịch vụ; "khoản cộng thêm cấp đơn" → Phụ thu, Phí vận chuyển.
- Mở màn **Cài đặt** (B.2.15 trong tổng quan) — nhiều cấu hình nằm đây mà tài liệu nghiệp vụ chính không nhắc.
- Xem dữ liệu khách thật nếu có ảnh (vd danh sách phụ thu có dòng "Phụ thu tiền ăn" → khách đang lách bằng phụ thu → cần hướng dẫn chuyển).
- Kết luận: dùng lại toàn bộ / dùng lại một cơ chế / không dùng — kèm bảng giống/khác.

## 1. Dữ liệu nền

| Điểm chạm | Hỏi |
|---|---|
| Thêm/sửa sản phẩm | Loại sản phẩm mới? Trường nào ẩn/khóa (giá nhập, thuế, lô, IMEI, tồn kho, NVL)? Menu "Thêm sản phẩm ▾" |
| Danh sách sản phẩm | Bộ lọc/cột "Loại sản phẩm" ở **mọi màn** có chọn sản phẩm (bán hàng, nhập kho, khuyến mại, báo cáo…) |
| Nhập/xuất Excel sản phẩm | Mẫu nhập có cột mới không? Có nên **chặn** nhập loại này? Xuất có cột mới? |
| Cập nhật hàng loạt | Thao tác hàng loạt (giá, thuế, nhóm, tồn kho) áp lên loại mới thế nào — bỏ qua hay báo lỗi? |
| Danh bạ KH/NCC | Loại danh bạ: Khách hàng · Nhà cung cấp · Khách hàng và Nhà cung cấp. Xóa / đổi loại / ngừng hoạt động có bị chặn khi đang được tham chiếu? |
| Khuyến mại, voucher, giảm giá | Áp lên loại mới được không? Giảm giá cấp đơn chia xuống dòng thế nào? |
| Thẻ thành viên, điểm | Tích điểm có tính không (từng chế độ tích: theo hóa đơn / theo sản phẩm…)? Dùng điểm/thẻ trả trước thanh toán được không? |
| Hoa hồng nhân viên | Có tính hoa hồng không? |
| Phân quyền | Cần quyền mới hay dùng quyền hiện có? |

## 2. Giao dịch bán

| Điểm chạm | Hỏi |
|---|---|
| Màn bán hàng (Web, Mobile, máy POS, offline) | Chọn từ lưới sản phẩm? Đơn chỉ gồm loại mới có tạo được không? |
| Thanh toán | Nhiều phương thức, khách trả thiếu (ghi nợ), thu nợ nhiều lần — tiền phân bổ vào đâu trước? |
| Phụ thu, phí vận chuyển | Có tương tác/trùng vai trò với khoản mới không? |
| Đơn từ kênh khác | Nhập đơn từ Excel, QR Order, sàn TMĐT, đặt bàn có mang loại mới vào không? |
| Lưu đơn / đơn nháp | Như đơn thường? |
| Bill in, mẫu in | Dòng mới in thế nào, có ghi chú gì cho khách? |
| Thông báo (Zalo/SMS/app) | Thường **như luồng đơn hàng hiện tại** — chỉ ghi khi khác |

## 3. Hậu bán hàng

| Điểm chạm | Hỏi |
|---|---|
| Hủy đơn | Sinh phiếu chi hoàn tiền — phân loại nào? |
| Trả hàng | Điều kiện đơn gốc (vd phải có hóa đơn) có chặn trường hợp mới không? |
| Đổi hàng / thay thế | Đơn mới/đơn cũ không có hóa đơn thì sao? |
| Gộp / tách đơn | Khoản cấp đơn (phụ thu, giảm giá đơn) bị hủy khi gộp/tách — khoản mới có bị không? |

## 4. Tiền và chứng từ

| Điểm chạm | Hỏi |
|---|---|
| Phiếu thu / phiếu chi | Tách phiếu theo gì (phân loại × phương thức × đối tượng)? Mỗi phương thức thanh toán đã sinh phiếu riêng |
| Phân loại thu chi | Cần phân loại hệ thống mới? Tạo cho mọi cửa hàng cũ? Thiếu phân loại thì nghiệp vụ bị chặn |
| Sổ quỹ | Giữ nguyên tiền thực thu/chi? |
| Công nợ | Nợ phải thu gồm cả khoản mới? Thu nợ phân bổ thế nào? |
| Ca / kết ca | Tiền mặt trong ca giữ đúng? "Tổng doanh thu" ca có cộng khoản mới không? |
| Đối soát giao dịch (QR, cổng thanh toán) | Số tiền đối soát = tổng đơn gồm cả khoản mới? |

## 5. Hóa đơn và thuế

| Điểm chạm | Hỏi |
|---|---|
| Tạo / phát hành hóa đơn | Dòng mới lên hóa đơn không? Đơn không còn dòng nào lên hóa đơn → trạng thái "Không xuất hóa đơn" (đã có sẵn) |
| PTTT trên hóa đơn | Còn ý nghĩa khi đơn không xuất hóa đơn? |
| Hóa đơn điều chỉnh / thay thế / hủy | Theo trả hàng, thay thế đơn |
| Tờ khai 01/CNKD, 01/TKN-CNKD | Có cộng vào doanh thu kê khai không? |
| Sổ S1a-HKD, S2a-HKD | Có ghi sổ không? |
| Khấu trừ TNCN | Có tính không? |
| Pháp lý | Văn bản, điều khoản cho phép; điều kiện áp dụng; khách không đáp ứng thì làm sao |

## 6. Báo cáo

Đi **từng báo cáo**, không gộp chung "báo cáo doanh thu": doanh thu (tất cả loại), trang chủ, cuối ngày, ca, lợi nhuận, theo nhân viên, theo hình thức thanh toán, xuất nhập tồn, công nợ, sổ quỹ. Mỗi báo cáo có nguồn số liệu riêng (bảng mục 09 trong tổng quan) — xác định khoản mới có nằm trong nguồn đó không.

## 7. Tích hợp

| Điểm chạm | Hỏi |
|---|---|
| EasyBooks | Đồng bộ danh mục / phiếu thu / chứng từ kho của loại mới không? |
| EasyInvoice, NCC hóa đơn khác | Dữ liệu đẩy sang có thay đổi không? |
| Sàn TMĐT, vận chuyển | Ghép cặp sản phẩm loại mới? |
| HRM | Hoa hồng gửi sang |
| App mobile (EPM) | Cần ticket riêng project EPM? |

## 8. Dữ liệu cũ và triển khai

- Cửa hàng cũ: tạo dữ liệu mặc định (phân loại, cấu hình) cho tất cả?
- Khách đang lách bằng chức năng khác → CSKH hướng dẫn chuyển.
- Hạn phát hành (luật có hiệu lực, cam kết khách).
