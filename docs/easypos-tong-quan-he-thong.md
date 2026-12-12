# EasyPOS — Tổng quan hệ thống (nạp từ Slide_Easypos.pptx, rà soát 09/12/2026)

> Dùng làm tài liệu nền để BA đối chiếu khi làm rõ yêu cầu / review ticket — tránh suy diễn sai nghiệp vụ thật của hệ thống. Không phải SRS, chỉ là bản đồ tổng thể + quy tắc quan trọng theo từng phân hệ.

## EasyPOS là gì
Phần mềm quản lý bán hàng của Softdreams (cùng hệ sinh thái EasyInvoice — hóa đơn điện tử, EasyBooks — kế toán), chạy Web + App (điện thoại, tablet, máy POS). Dành cho hộ kinh doanh/doanh nghiệp nhiều ngành: bán lẻ, ăn uống, khách sạn, spa, nhà thuốc, xăng dầu...

Điểm cốt lõi: nhân viên chỉ cần bán hàng — mỗi đơn hoàn thành được hệ thống tự ghi vào kho, tiền, hóa đơn điện tử, thuế, báo cáo.

## Căn cứ pháp lý liên quan (rà soát 09/12/2026 — thuế đổi thường xuyên, luôn kiểm tra lại văn bản hiệu lực)
- Nghị quyết 198/2025/QH15 (từ 01/01/2026): bỏ thuế khoán, hộ KD tự kê khai.
- Nghị định 68/2026, sửa bởi 141/2026 (từ 01/01/2026): doanh thu ≤1 tỷ/năm không phải nộp GTGT, TNCN.
- Nghị định 254/2026 (từ 01/07/2026, thay 123/2020 và 70/2025): doanh thu >1 tỷ/năm bắt buộc HĐĐT có mã hoặc từ máy tính tiền.
- Thông tư 152/2025/TT-BTC (từ 01/01/2026): sổ S1a-HKD (hộ không nộp thuế), S2a-HKD (hộ nộp theo % doanh thu). Hộ nộp TNCN trên thu nhập dùng bộ sổ khác (S2b–S2e).

## 13 phân hệ
**Lõi (11):** 01.Bán hàng · 02.Hậu bán hàng · 03.Sản phẩm · 04.Kho · 05.Khách hàng & NCC · 06.Khuyến mại & Thẻ · 07.Tài chính · 08.Hóa đơn & Thuế · 09.Báo cáo · 12.Quản trị & Cấu hình · 13.Tích hợp & Thiết bị
**Theo loại hình (2):** 10.Bán hàng đa kênh · 11.Theo ngành

Bán hàng là trung tâm — không phân hệ nào đứng một mình. Dòng chảy: Dữ liệu nền (Quản trị/Sản phẩm/KH&NCC/Khuyến mại) → Giao dịch bán (Bán hàng/Đa kênh/Theo ngành) → Sau bán (Hậu bán hàng) → Hệ quả (Kho/Tài chính/Hóa đơn&Thuế) → Tổng hợp (Báo cáo). Tích hợp & Thiết bị xuyên suốt.

## 01. Bán hàng
Luồng: Tạo đơn (SP, khách, voucher/CTKM) → Hoàn thành đơn (kiểm tra khách, ĐVT, lô, tồn, voucher) → Lưu đơn (thanh toán, công nợ, điểm thẻ, serial) → Chứng từ (xuất kho, phiếu thu, công nợ, giá vốn) → Hóa đơn (tạo + phát hành theo cấu hình).
**Quy tắc quan trọng:**
- Quản lý ca: thu/chi/chênh lệch ca chỉ tính từ phiếu thu-chi **tiền mặt**. NV chỉ xem ca mình, chủ xem mọi ca. Đóng ca khi còn bàn/đơn chưa thanh toán → cảnh báo.
- Offline: lưu đơn trên máy, in hóa đơn, tự đồng bộ khi có mạng (trạng thái: chưa đồng bộ/đang đồng bộ/lỗi). Bán bằng giọng nói **không** dùng được khi offline. **2 quầy cùng offline có thể bán vượt tồn** (rủi ro cần biết khi làm rõ yêu cầu liên quan offline).

## 02. Hậu bán hàng
Tra cứu đơn, trả hàng, thay thế đơn, gộp/tách đơn.
**Quy tắc quan trọng:**
- Trả hàng và thay thế đều **sinh đơn mới**, đơn cũ không bị xóa. Khách trên đơn trả phải trùng đơn gốc.
- Thay thế về 0 (số lượng + tiền = 0) dùng để xử lý hóa đơn sai sót.
- Gộp/tách chỉ làm với đơn **chưa hoàn thành**; đơn đã hoàn thành phải hủy rồi tạo mới. Gộp/tách làm **mất khuyến mại, giảm giá cấp đơn hàng**.
- So sánh Hủy / Trả hàng / Thay thế khác nhau về kho, tiền, doanh thu — dễ nhầm:
  | | Đơn gốc | Kho | Tiền | Doanh thu |
  |---|---|---|---|---|
  | Hủy | Bị hủy | Nhập kho hủy hàng | Phiếu chi hoàn | Không tính |
  | Trả hàng | Giữ nguyên + thêm đơn trả | Nhập kho trả hàng | Phiếu chi | Trừ âm đơn trả |
  | Thay thế | Bị thay thế + thêm đơn mới | Nhập lại tồn đơn cũ, đơn mới theo luồng lưu đơn | Phiếu chi cho đơn cũ | Tính đơn mới, bỏ đơn cũ |

## 03. Sản phẩm
**Loại sản phẩm:** Biến thể (hệ thống tự sinh tổ hợp từ ĐVT/thuộc tính/phân loại) · Combo (nhóm cố định+tùy chọn, **không có tồn riêng, trừ tồn thành phần**) · Dịch vụ (tính tiền theo thời gian: block/thời gian sử dụng/khung giờ/ngày) · Bán kèm-topping (chọn thêm khi gọi SP chính) · Sản phẩm sản xuất (có NVL, phiếu sản xuất).
**Quy tắc quan trọng:**
- Bật theo dõi tồn kho → bán mới sinh xuất kho.
- Sản phẩm theo lô: bán phải chọn lô; mã lô có thể trùng nhưng **không trùng hạn dùng**.
- **Bật quản lý lô thì tắt IMEI** (không dùng song song). Serial/IMEI chọn ở bán/xuất/chuyển/trả/thay thế.
- Tồn kho theo từng ĐVT của SP; có ĐVT chính + tỷ lệ quy đổi.

## 04. Kho
Luồng nhập: Chọn NCC/hàng/giá (hoặc từ hóa đơn mua vào) → Lưu phiếu nhập (tăng tồn theo kho/lô, serial, giá vốn) → Thanh toán (phiếu chi; còn nợ → công nợ NCC) → Liên thông dược (chỉ nhà thuốc).
Luồng kiểm kê: Lập phiếu (nhập số thực tế, **tồn chưa đổi** — phiếu tạm) → Cân bằng kho (điều chỉnh tồn, phiếu hoàn tất).
**Quy tắc quan trọng:**
- Lưu phiếu kiểm kê **chưa đổi tồn**, chỉ cân bằng mới đổi.
- Sản phẩm Serial/IMEI **không kiểm kê được**.
- Chuyển kho: kho đích chưa có SP vẫn chuyển được nếu SP theo dõi tồn kho.
- Giá vốn: bình quân gia quyền **cuối kỳ**, theo kho, theo kỳ, cho ĐVT chính. Tính lại giá vốn làm thay đổi giá vốn đơn đã bán → đổi lợi nhuận (kể cả tháng trước).
- Không xóa được phiếu sinh từ kiểm kê.

## 05. Khách hàng & NCC
Dùng chung 1 danh bạ, phân biệt theo loại.
**Quy tắc quan trọng:**
- Nợ phải thu / nợ phải trả theo dõi riêng, **không bù trừ**.
- Xóa khách = xóa hẳn; bị chặn khi còn nợ/đơn/hóa đơn chưa phát hành. **Đã kết nối EasyBooks thì có bất kỳ giao dịch nào cũng không xóa được.**

## 06. Khuyến mại & Thẻ thành viên
Voucher (giảm giá trên hóa đơn, tự kết thúc khi hết hạn) · Chương trình khuyến mại (5 hình thức, có bậc điều kiện/lịch/phạm vi khách) · Danh sách thẻ · Chính sách thẻ (điều kiện nâng hạng, tích/quy đổi điểm) · Tích điểm/sử dụng thẻ.
**Quy tắc quan trọng:**
- Voucher kiểm tra lại khi lưu **và** hoàn thành đơn. Khuyến mại tự áp/tự gỡ khi bán, **xét lại khi trả hàng**.
- **Chỉ 1 chính sách thẻ còn hiệu lực**, sửa là ghi đè.
- Lần thanh toán cuối còn nợ thì **không cộng, không trừ điểm**.
- Hủy/trả đơn → hoàn điểm + tiền thẻ. Không dùng thẻ cho khách mặc định.

## 07. Tài chính
Chứng từ phát sinh từ: hoàn thành đơn bán (phiếu thu khi có tiền thực thu; công nợ khi còn nợ) · thu nợ khách (phiếu thu loại Thu nợ) · trả hàng/hủy đơn (phiếu chi) · nhập hàng (phiếu chi; còn nợ → công nợ NCC) · trả nợ NCC (phiếu chi loại Trả nợ).

## 08. Hóa đơn & Thuế
Luồng: Đơn hoàn thành → Tạo hóa đơn (từ dữ liệu đơn) → Hàng đợi phát hành (theo phương thức cấu hình) → NCC hóa đơn (EasyInvoice, NGP, Viettel, Mobifone) → Cơ quan thuế. Phương thức phát hành: Tự động · Thủ công · HSM mới tạo lập · Token mới tạo lập · Tự động theo giờ.
Rẽ nhánh: trả hàng → hóa đơn điều chỉnh; phát hành lỗi → ghi log, đơn không đổi.
**Tờ khai thuế:** có kết nối hóa đơn → tính từ hóa đơn; không kết nối → tính từ đơn hàng. Ký gửi: EasyPOS → TVAN → ký số → cơ quan thuế → thông báo trả về.

## 09. Báo cáo
Mỗi báo cáo có **nguồn số liệu riêng** — quan trọng khi làm rõ yêu cầu báo cáo:
| Báo cáo | Nguồn chính |
|---|---|
| Doanh thu đa chi nhánh | Lịch sử thanh toán và đơn hàng |
| Doanh thu sản phẩm | Đơn hàng hoặc hóa đơn |
| Theo hình thức thanh toán | Lịch sử thanh toán |
| Theo nhân viên | Đơn hàng, theo nhân viên bán |
| Lợi nhuận sản phẩm | Đơn hàng và giá vốn |
| Xuất nhập tồn | Phiếu nhập, xuất kho |
| Công nợ | Công nợ và các lần thanh toán |
| Cuối ngày | Phiếu thu, chi và đơn hàng |
| S1a, S2a | Hóa đơn nếu có kết nối, không thì đơn hàng |

## 10. Bán hàng đa kênh
Kênh: Shopee, TikTok Shop, Lazada, ShopeeFood, đơn vị vận chuyển.
Luồng: Liên kết gian hàng → ghép cặp sản phẩm/kho → đơn đồng bộ về → xử lý/giao hàng → hóa đơn → đơn hoàn thì cộng tồn + tạo đơn trả + hóa đơn điều chỉnh.
**Điều BA cần nhớ: chưa ghép cặp đúng sản phẩm/kho thì tồn kho hai bên lệch nhau.**

## 11. Theo ngành (mỗi ngành thêm gì trên cùng lõi bán hàng)
- **F&B**: khu vực/bàn/phòng, đặt bàn (có cọc, món đặt trước), bếp (gửi món/theo dõi chế biến/in phiếu), QR Order. Luồng: chọn bàn/quét QR → gửi chế biến → chế biến (Bếp/Bar) → thanh toán (hoàn thành đơn, xuất kho, cập nhật phiếu bếp). Chuyển/gộp/tách bàn được; hủy đơn → hủy luôn yêu cầu chế biến.
- **Nhà thuốc**: hồ sơ bệnh nhân, kê đơn, liên thông đơn thuốc quốc gia.
- **Spa/Salon**: gói liệu trình, trừ lượt sử dụng.
- **Bảo hành/sửa chữa**: chính sách, gói, phiếu bảo hành.
- **Xăng dầu**: nhật ký bơm, tạo đơn, hóa đơn theo lô.
- **Vận chuyển**: biển số, điểm đi-đến, số ghế, giờ khởi hành lên hóa đơn.
- **Khách sạn**: đơn nhiều phòng, tính tiền phòng, đổi phòng, ghép đoàn.

## 12. Quản trị & Cấu hình
Thông tin cửa hàng · Loại hình kinh doanh (ẩn/hiện, đặt tên chức năng theo ngành) · Chi nhánh · Nhân viên · Hoa hồng (tính theo bảng riêng từng NV) · Vai trò/phân quyền (dạng cây) · Bảo mật/đăng nhập · Thiết lập in (máy in, mẫu in theo khu vực) · Nhật ký hệ thống · Phân quyền Admin (đội nội bộ).
**Quy tắc quan trọng:**
- Vai trò gán **theo từng chi nhánh**. Vai trò chuẩn không sửa/xóa được; vai trò đang có người dùng không xóa được. **Sửa vai trò → nhân viên phải đăng nhập lại.**
- Ngừng làm việc nhân viên **không xóa dữ liệu** của họ.

## 13. Tích hợp & Thiết bị
EasyBooks (đồng bộ danh mục, chứng từ kho, lấy hóa đơn đầu vào) · HRM (lấy nhân viên, gửi hoa hồng) · Zalo OA/SMS (chat, gửi tin, OTP) · Chatbot (hỏi đáp, giải thích lỗi, tạo ticket) · Cổng thanh toán (QR theo đơn, nhận kết quả) · Chứng thư số (ký) · CRM (khởi tạo/gia hạn/khóa tài khoản) · Cân điện tử (quét tem cân để nhận SP, số lượng).
Dữ liệu đi ra ngoài → luôn phải tính trường hợp kết nối lỗi.
