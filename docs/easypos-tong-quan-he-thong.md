# EasyPOS — Kiến thức nền hệ thống

> Dùng làm tài liệu nền để BA/PO đối chiếu khi làm rõ yêu cầu, review ticket, hoặc đánh giá phạm vi ảnh hưởng — tránh suy diễn sai nghiệp vụ thật của hệ thống. Không phải SRS.
>
> Gộp từ 2 nguồn trước đây tách rời (`docs/easypos-tong-quan-he-thong.md` bản cũ + `.claude/skills/po-skill/base-knowledge.md`) thành 1 file duy nhất, ghép 2026-12-17:
> - **Phần A** — tổng quan 13 phân hệ nghiệp vụ + quy tắc quan trọng, nạp từ `Slide_Easypos.pptx`, rà soát 09/12/2026. Dùng khi cần nắm nhanh luồng/quy tắc một nghiệp vụ.
> - **Phần B** — bản đồ 19 tab sidebar → tài liệu Confluence chi tiết (256 trang nghiệp vụ). Dùng khi cần tìm đúng trang Confluence gốc của một tính năng.
> - **Phần C** — cấu trúc cơ sở dữ liệu (bảng, cột khóa ngoại, quan hệ) cho các nhóm nghiệp vụ đã rà. Dùng khi cần đối chiếu impact ở mức dữ liệu.
> - **Phần D** — cách đồng bộ/xác minh lại khi Confluence có trang mới.
>
> Phần B/C là **bản đồ** (tên + link), không phải bản sao nội dung chi tiết — cần chi tiết tính năng nào thì mở link tương ứng, tránh lệch so với nguồn gốc. Một số mục gắn nhãn **⚠️ suy luận** hoặc **"không tìm thấy"** — cần BA/PM xác nhận lại trước khi dùng cho quyết định quan trọng.

---

# Phần A — Tổng quan theo phân hệ nghiệp vụ

## EasyPOS là gì
Phần mềm quản lý bán hàng của Softdreams (cùng hệ sinh thái EasyInvoice — hóa đơn điện tử, EasyBooks — kế toán), chạy Web + App (điện thoại, tablet, máy POS). Dành cho hộ kinh doanh/doanh nghiệp nhiều ngành: bán lẻ, ăn uống, khách sạn, spa, nhà thuốc, xăng dầu...

Điểm cốt lõi: nhân viên chỉ cần bán hàng — mỗi đơn hoàn thành được hệ thống tự ghi vào kho, tiền, hóa đơn điện tử, thuế, báo cáo.

## Căn cứ pháp lý liên quan (rà soát 09/12/2026 — thuế đổi thường xuyên, luôn kiểm tra lại văn bản hiệu lực)
- Nghị quyết 198/2025/QH15 (từ 01/01/2026): bỏ thuế khoán, hộ KD tự kê khai.
- Nghị định 68/2026, sửa bởi 141/2026 (từ 01/01/2026): doanh thu ≤1 tỷ/năm không phải nộp GTGT, TNCN.
- Nghị định 254/2026 (từ 01/07/2026, thay 123/2020 và 70/2025): doanh thu >1 tỷ/năm bắt buộc HĐĐT có mã hoặc từ máy tính tiền.
- Thông tư 152/2025/TT-BTC (từ 01/01/2026): sổ S1a-HKD (hộ không nộp thuế), S2a-HKD (hộ nộp theo % doanh thu). Hộ nộp TNCN trên thu nhập dùng bộ sổ khác (S2b–S2e).
- **Thu hộ, chi hộ** (bổ sung 30/12/2026, EPB-29047): NĐ 254/2026 Điều 7 khoản 8 điểm c — không phải lập HĐĐT cho khoản thu hộ; NĐ 181/2025 Điều 14 khoản 1 điểm b — khoản thu hộ không tính vào giá tính thuế GTGT; CV 4762/CT-CS (29/10/2025) hướng dẫn thêm. Điều kiện: có bên nhận tiền thật, cửa hàng chỉ thu hộ không hưởng chênh lệch. Nếu là doanh thu của cửa hàng (vd trường tự nấu ăn) thì **không** phải thu hộ → bán như sản phẩm thường; dịch vụ giáo dục thuộc diện không chịu thuế GTGT (NĐ 181/2025 Điều 4 khoản 7) nên khai thuế suất KCT.

## 13 phân hệ
**Lõi (11):** 01.Bán hàng · 02.Hậu bán hàng · 03.Sản phẩm · 04.Kho · 05.Khách hàng & NCC · 06.Khuyến mại & Thẻ · 07.Tài chính · 08.Hóa đơn & Thuế · 09.Báo cáo · 12.Quản trị & Cấu hình · 13.Tích hợp & Thiết bị
**Theo loại hình (2):** 10.Bán hàng đa kênh · 11.Theo ngành

Bán hàng là trung tâm — không phân hệ nào đứng một mình. Dòng chảy: Dữ liệu nền (Quản trị/Sản phẩm/KH&NCC/Khuyến mại) → Giao dịch bán (Bán hàng/Đa kênh/Theo ngành) → Sau bán (Hậu bán hàng) → Hệ quả (Kho/Tài chính/Hóa đơn&Thuế) → Tổng hợp (Báo cáo). Tích hợp & Thiết bị xuyên suốt.

## 01. Bán hàng
Luồng: Tạo đơn (SP, khách, voucher/CTKM) → Hoàn thành đơn (kiểm tra khách, ĐVT, lô, tồn, voucher) → Lưu đơn (thanh toán, công nợ, điểm thẻ, serial) → Chứng từ (xuất kho, phiếu thu, công nợ, giá vốn) → Hóa đơn (tạo + phát hành theo cấu hình).
**Quy tắc quan trọng:**
- Quản lý ca: thu/chi/chênh lệch ca chỉ tính từ phiếu thu-chi **tiền mặt**. NV chỉ xem ca mình, chủ xem mọi ca. Đóng ca khi còn bàn/đơn chưa thanh toán → cảnh báo.
- Offline: lưu đơn trên máy, in hóa đơn, tự đồng bộ khi có mạng (trạng thái: chưa đồng bộ/đang đồng bộ/lỗi). Bán bằng giọng nói **không** dùng được khi offline. **2 quầy cùng offline có thể bán vượt tồn** (rủi ro cần biết khi làm rõ yêu cầu liên quan offline).
- Thanh toán: một đơn trả bằng nhiều phương thức; **mỗi phương thức sinh một phiếu thu riêng**. Khách trả thiếu → ghi nợ, thu nợ sau nhiều lần. Điểm và thẻ trả trước là phương thức thanh toán.
- **Phụ thu** (Cài đặt › Cấu hình phụ thu: Mã, Tên, Thuế, Giá trị, Mô tả): khoản cộng thêm **cấp đơn**, không chọn từ lưới sản phẩm, đơn vẫn phải có sản phẩm (tổng số lượng khác 0). Là **doanh thu của cửa hàng** — Kết ca: "Tổng doanh thu = tổng tiền sau chiết khấu + phụ thu + tiền vận chuyển − thuế giảm trừ" (Confluence 50698091). Có thuế. Lên hóa đơn hay không tùy cấu hình (50697881); không lên thì hóa đơn bị trừ phần phụ thu (BR-hoadon-012, 60570607). **Bị hủy khi gộp/tách đơn.**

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
- Trả hàng yêu cầu đơn gốc **có hóa đơn** (BR-ban-hang-08-009) — tính năng nào tạo đơn không xuất hóa đơn phải xử lý riêng nhánh trả hàng. Hủy đơn sinh **phiếu chi hoàn tiền** (05-013).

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
Dùng chung 1 danh bạ, phân biệt theo loại: **Khách hàng · Nhà cung cấp · Khách hàng và Nhà cung cấp** (màn Danh bạ › Khách hàng). Có trạng thái hoạt động/ngừng hoạt động. ⚠️ NCC01 là nhà cung cấp mặc định của hệ thống — loại khỏi danh sách chọn khi cần đối tượng thật (suy luận từ EPB-29047, cần dev xác nhận).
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
- Tích điểm có nhiều chế độ; chế độ **theo hóa đơn** tính trên tổng đơn, **bỏ qua cờ tích điểm của sản phẩm** → muốn loại một khoản khỏi tích điểm phải xử lý ở mọi chế độ, không chỉ cờ sản phẩm.

## 07. Tài chính
Chứng từ phát sinh từ: hoàn thành đơn bán (phiếu thu khi có tiền thực thu; công nợ khi còn nợ) · thu nợ khách (phiếu thu loại Thu nợ) · trả hàng/hủy đơn (phiếu chi) · nhập hàng (phiếu chi; còn nợ → công nợ NCC) · trả nợ NCC (phiếu chi loại Trả nợ).
- Mỗi phiếu thu/chi có **Phân loại**; phân loại hệ thống tạo sẵn cho mọi cửa hàng. Thiếu phân loại cần dùng thì nghiệp vụ bị chặn (BR-congno-008) → thêm phân loại hệ thống mới phải tạo cho cả cửa hàng cũ.
- Sổ quỹ, công nợ, tiền mặt kết ca tính theo tiền thực thu/chi — khác với doanh thu. Khoản không phải doanh thu (thu hộ) vẫn phải vào sổ quỹ và công nợ.

## 08. Hóa đơn & Thuế
Luồng: Đơn hoàn thành → Tạo hóa đơn (từ dữ liệu đơn) → Hàng đợi phát hành (theo phương thức cấu hình) → NCC hóa đơn (EasyInvoice, NGP, Viettel, Mobifone) → Cơ quan thuế. Phương thức phát hành: Tự động · Thủ công · HSM mới tạo lập · Token mới tạo lập · Tự động theo giờ.
Rẽ nhánh: trả hàng → hóa đơn điều chỉnh; phát hành lỗi → ghi log, đơn không đổi.
**Tờ khai thuế:** có kết nối hóa đơn → tính từ hóa đơn; không kết nối → tính từ đơn hàng. Ký gửi: EasyPOS → TVAN → ký số → cơ quan thuế → thông báo trả về.
- Trạng thái hóa đơn của đơn **"Không xuất hóa đơn"** đã có sẵn — dùng lại khi đơn không có dòng nào lên hóa đơn, không tạo trạng thái mới.
- Loại khoản khỏi hóa đơn không đủ: tờ khai/sổ đọc từ đơn hàng khi không kết nối hóa đơn → phải loại cả ở nguồn đơn hàng.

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

## Chức năng dễ nhầm / dễ dùng lại

Trước khi thiết kế cái mới, so với các chức năng sẵn có này (cập nhật dần khi gặp):

| Nhu cầu | Chức năng sẵn có | Dùng lại được không |
|---|---|---|
| Khoản thu không xuất hóa đơn, không tính doanh thu (tiền ăn, BHYT, quỹ lớp thu hộ) | Phụ thu | **Không** — phụ thu là doanh thu, có thuế, cấp đơn, không đứng một mình, mất khi gộp/tách, không có bên nhận. Chỉ dùng lại cơ chế "không đẩy lên hóa đơn". Giải pháp: loại sản phẩm "Thu hộ, chi hộ" (EPB-29047, đang thiết kế) |
| Sản phẩm không theo dõi tồn kho | Tắt "Theo dõi tồn kho" / loại Dịch vụ | Có, nếu chỉ cần không trừ kho |
| Phí cộng thêm cấp đơn có thuế | Phụ thu, Phí vận chuyển | Có |
| Đơn không có hóa đơn | Trạng thái "Không xuất hóa đơn" | Có |

Khách thường **lách** bằng chức năng gần giống (vd danh sách phụ thu có "Phụ thu tiền ăn") — khi lên chức năng đúng, ghi việc CSKH hướng dẫn chuyển.

---

# Phần B — Bản đồ chi tiết: tab sidebar → tài liệu Confluence

> **Mục đích:** để BA/PO quét nhanh khi viết SRS mới hoặc review giải pháp — biết EasyPOS hiện có những màn hình/tính năng nào, từ đó xác định thay đổi có đụng tới module nào đã tồn tại (phục vụ Mục 4 "Nghiệp vụ/hệ thống bị ảnh hưởng" trong SRS, hoặc phần đối chiếu phạm vi ảnh hưởng khi review giải pháp).
>
> **Độ tin cậy:** phân biệt rõ 2 loại:
> - **Khớp trực tiếp** — tên trang Confluence chứa từ khóa trùng với tên tab → gán chắc chắn.
> - **⚠️ Suy luận** — không có từ khóa trùng, xếp theo phán đoán nghiệp vụ dựa trên TÊN trang (chưa đọc nội dung bên trong để xác nhận). Cần BA/PM xác nhận lại trước khi dùng cho quyết định quan trọng (vd viết OQ, đánh giá impact).

**Nguồn:** Confluence space `EP`, 19 tab sidebar do user cung cấp trực tiếp (không suy diễn) + cây trang con của [Tài liệu nghiệp vụ](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697857) (256 trang, lấy qua REST API `cql=ancestor=50697857`) + cây trang con của [Cơ sở dữ liệu](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697854) (105 trang, lấy qua `cql=ancestor=50697854`)
**Đồng bộ lần cuối (bản đồ 19 tab):** 2026-09-29
**Đồng bộ lần cuối (chi tiết bảng Phần C):** 2026-10-05 — fetch trực tiếp 6 trang Confluence (Nhóm 1,2,3,4,5,6,7,8,9,12) + 1 Google Doc riêng về "Kho Tập Trung" (cấu hình mới, xem 3.3.1)
**Quy mô:** 19 tab sidebar · 50 module tài liệu · 256 trang nghiệp vụ · 105 trang cơ sở dữ liệu

## B.1 Sidebar thật của EasyPOS (19 tab, do user xác nhận)

1. Trang chủ
2. Bán hàng
3. Đối soát giao dịch
4. Quản lý sản phẩm
5. Kho
6. Đơn hàng
7. Hóa đơn
8. Chi nhánh
9. Quản lý Voucher
10. Quản lý ca
11. Quản lý khu vực
12. Quản lý thu chi
13. Bếp
14. Danh bạ
15. Quản lý thẻ
16. Cài đặt
17. Báo cáo
18. Sàn TMĐT
19. Tờ khai thuế

*(19 tab sidebar này là menu thật của sản phẩm — không nhầm với 12 mục "LeftRail" từng dùng sai trong một tài liệu design system cũ, đó chỉ là khung UI generic, không phải menu thật.)*

## B.2 Chức năng theo từng tab (256 trang Confluence gán vào 19 tab)

### B.2.1 Bán hàng

⚠️ Toàn bộ mục này là suy luận — không có trang nào tên chứa chữ "Bán hàng" ở cấp module, xếp vì nội dung mô tả các nghiệp vụ xảy ra tại màn bán hàng (bán theo ngành đặc thù, nhập liệu...).

- [Gas (Xăng dầu)](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697874) — bán xăng dầu, kết nối trụ bơm
  - [Cập nhật giá xăng dầu](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698002)
  - [EASYPOS - GAS - MQTT Connection SPECIFICATION](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698008)
  - [Luồng phát hành hóa đơn](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698172)
  - [Thông tin tổng quát](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698019)
- [Loại hình dịch vụ vận chuyển](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50708054) — bán vé, số ghế/giờ khởi hành
  - [Dịch vụ vận chuyển V2](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50708056)
  - [Thêm số ghế, giờ khởi hành cho loại hình dịch vụ vận chuyển](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50708180)
- [Nghiệp vụ Kê đơn (Nhà thuốc)](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697872)
  - [Tài liệu nghiệp vụ Kê đơn - ver 2](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698075)
- [QR đơn hàng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697902) — khách quét QR gọi món/đặt hàng
  - [Tài liệu nghiệp vụ gọi món qua mã QR (Mobile)](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698178)
  - [Tài liệu nghiệp vụ QR Order - ver 1](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697996)
  - [Tài liệu nghiệp vụ QR Order - ver 2](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698189)
- [Tài liệu nghiệp vụ "Kết nối cơ sở dữ liệu dược quốc gia"](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697897) — tra cứu thuốc khi kê đơn
  - [Ver 2](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698048)
- [Voice](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697934) — nhập liệu bằng giọng nói
  - [Chức năng Voice trong bán hàng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697952)

### B.2.2 Đối soát giao dịch

**Không tìm thấy trang nghiệp vụ nào khớp** — đã search trực tiếp trên Confluence (từ khóa "đối soát"/"doi soat" trong space EP) và không ra kết quả liên quan thật sự. Có thể tính năng này gộp trong "Quản lý thu chi" (QUẢN LÝ NGUỒN TIỀN) hoặc chưa có tài liệu nghiệp vụ riêng — **cần hỏi lại BA team**, không suy diễn.

### B.2.3 Quản lý sản phẩm

- [QUẢN LÝ SẢN PHẨM](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697896) *(khớp trực tiếp)*
  - [Bảng giá sản phẩm](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697962)
    - [Import bảng giá của sản phẩm thường](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698259)
  - [Bảo hành](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698226)
  - [Cảnh báo tồn kho](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698068)
  - [Cập nhật sản phẩm hàng loạt](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698236)
  - [Cập nhật sản phẩm theo file import](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698113)
  - [Cấu hình sinh mã barcode tự động cho sản phẩm](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698205)
  - [Combo v1](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698140)
  - [Combo v2](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698093)
  - [IMEI/SERIAL v1](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698082)
  - [Phân tích lựa chọn sản phẩm nhiều đơn vị tính, biến thể màn Bán hàng, Kho](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698194)
  - [Sản phẩm bán kèm](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698032)
  - [Sản phẩm biến thể](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698216)
  - [Sản phẩm dịch vụ](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698166)
    - [Cách tính tiền cho các loại sản phẩm dịch vụ](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698239)
    - [SPDV trên mobile](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698262)
    - [SPDV trên Web](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698253)
  - [Sản phẩm Liệu trình](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698079)
  - [Sản phẩm mặc định](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698112)
  - [Sản phẩm sản xuất](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698144)
    - [SP Sản xuất](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698254)
  - [Sản phẩm Serial/IMEI](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698135)
  - [Số khung số máy](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698116)
  - [SỐ LÔ, HẠN DÙNG](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697944)
    - [Phân bổ số lượng lô](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698238)
    - [Số lô, hạn dùng ver1 - Bình Thanh](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698246)
  - [Sửa luồng Quản lý thành phẩm nguyên vật liệu](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698006)
  - [Tài liệu API: số khung, số máy](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698108)
  - [Tài liệu cho chức năng bảo hành](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697998)
  - [Tài liệu nghiệp vụ ngành nghề tính thuế](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698060)
  - [Thêm ghi chú cho sản phẩm](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698099)
  - [Thêm nhiều hình ảnh cho một sản phẩm trên POS Mobile](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698192)
  - [Tối ưu tìm kiếm sản phẩm màn bán hàng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698162)
  - [Tự động sinh barcode cho sản phẩm](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698064)
- [Tích hợp tra cứu và đồng bộ dữ liệu sản phẩm với iCheck](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50706769) *(khớp trực tiếp — chứa "sản phẩm")*
- [Danh mục](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697877) ⚠️ *(suy luận — danh mục sản phẩm)*
  - [Danh mục theo nghị định 254, TT91](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697963)

### B.2.4 Kho

- [PHÂN HỆ KHO HÀNG](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697883) *(khớp trực tiếp)*
  - [Chuyển kho](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698018)
  - [Kiểm kê kho](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698190)
    - [Dạo vòng quanh đối thủ: Thao tác kiểm kê kho](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50707840)
    - [Thiết kế cơ sở dữ liệu đề xuất](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50707019)
  - [Nhập kho](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698120)
  - [Số dư đầu kỳ](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698095)
  - [Tạo quản lý kho - Mobile](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698044)
  - [Tính giá xuất kho](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698161)
  - [Xuất kho](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697959)
- [Giao dịch kho](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697905) *(khớp trực tiếp — trang trống, chưa có nội dung)*

### B.2.5 Đơn hàng

- [Đơn hàng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697873) *(khớp trực tiếp)*
  - [Gộp tách đơn hàng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698050)
  - [Import đơn hàng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698003)
  - [Thay thế đơn hàng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698175)
    - [Thay thế đơn hàng về 0](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698261)
    - [Thay thế đơn hàng với hóa đơn Viettel](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698251)
  - [Trả hàng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698235)
    - [Trả hàng với hóa đơn VTE](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50703784)

### B.2.6 Hóa đơn

- [Đồng bộ hóa đơn từ thuế](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697908) *(khớp trực tiếp)*
  - [Hóa đơn bán ra](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698124)
    - [Nghiệp vụ](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698242)
  - [Hóa đơn mua vào](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698061)
  - [Tối ưu lại phần mapping tự động](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698092)
- [Tích hợp hóa đơn](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697938) *(khớp trực tiếp)*
  - [Dữ liệu đẩy lên hóa đơn](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698198)
  - [Đồng bộ dữ liệu từ hóa đơn EI về](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698188)
  - [Hóa đơn tạo từ máy tính tiền](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697948)
  - [Mobifone](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698143)
  - [Tài liệu tích hợp EI](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698199)
    - [Các trạng thái hóa đơn](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698255)
  - [Thay đổi theo nghị định 254/TT91](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697986)
    - [Thay thế điều chỉnh hóa đơn gửi thêm mã lý do](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698249)
    - [Thêm 2 giá trị tính thuế là KTPVDC và KTGTT](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698244)
    - [Thêm Đơn vị tiền tệ và tỉ giá khi phát hành hóa đơn](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698245)
    - [Thêm mã nhóm ngành nghề tính thuế cho sản phẩm trong đơn hàng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698252)
  - [Tích hợp hóa đơn Viettel](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698101)
    - [Thêm thông tin địa điểm kinh doanh](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698237)
- [Tích hợp CA](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697900) ⚠️ *(suy luận — chứng thư số để ký hóa đơn điện tử)*
  - [Lưu chứng thư số](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698142)

### B.2.7 Chi nhánh

- [Xóa dữ liệu chi nhánh](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50705483) *(khớp trực tiếp)*

⚠️ Chỉ có 1 trang, thao tác duy nhất "xóa dữ liệu" — có khả năng tab "Chi nhánh" (quản lý/tạo/sửa chi nhánh) chưa có tài liệu nghiệp vụ riêng trong Confluence. Cần hỏi lại BA team.

### B.2.8 Quản lý Voucher

**Không tìm thấy trang nghiệp vụ nào** trong nhánh "Tài liệu nghiệp vụ". Đã search từ khóa "voucher"/"khuyến mãi" toàn space EP và tìm ra 4 trang, nhưng đều là tài liệu **schema cơ sở dữ liệu** (nhánh "Cơ sở dữ liệu", không phải business doc):
- [voucher: Khuyến mãi, chiến dịch khuyến mãi](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698182)
- [voucher_apply: Đối tượng áp dụng các chương trình khuyến mại](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698215)
- [voucher_usage: Nhật ký sử dụng khuyến mãi](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697983)
- [voucher_company: Bảng liên kết các công ty sử dụng khuyến mãi](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698034)

→ Tính năng chắc chắn tồn tại (có bảng DB) nhưng tài liệu đặc tả nghiệp vụ (business spec) không nằm trong "Tài liệu nghiệp vụ" đã crawl — có thể do tên gọi khác (vd "CTKM" — xem repo local `docs/CTKM/`) hoặc chưa viết. **Cần hỏi BA team xác nhận vị trí tài liệu thật.**

### B.2.9 Quản lý ca

**Không tìm thấy trang nghiệp vụ nào khớp rõ ràng.** Search ra "Kết ca" (báo cáo, xem B.2.16 Báo cáo) và "Trung - Quyền mở ca" (trang cá nhân/nháp, chưa rõ có phải business doc chính thức không) — không đủ căn cứ để khẳng định. **Cần hỏi BA team.**

### B.2.10 Quản lý khu vực

- [Loại hình F&B](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697887) *(khớp trực tiếp — qua trang con "Quản lý bàn & khu vực")*
  - [Quản lý bàn & khu vực](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697976)
    - [Nghiệp vụ "Đặt bàn trước"](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698248)
      - [Mô tả API - "Đặt bàn trước"](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698264)
      - [Mô tả CSDL - "Đặt bàn trước"](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698263)
      - [Tài liệu mô tả nghiệp vụ "Đặt bàn trước" - Web](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698265)
    - [Nghiệp vụ "Quản lý thao tác đơn hàng & bàn"](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698250)
      - [Tài liệu nghiệp "Quản lý thao tác bàn & Sơ đồ"](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698266)
- [Phòng bàn](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697876) ⚠️ *(suy luận — phòng khách sạn = 1 dạng khu vực)*
  - [GỘP TÁCH ĐỔI PHÒNG KHÁCH SẠN](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698131)

### B.2.11 Quản lý thu chi

⚠️ Toàn bộ mục này là suy luận — không có trang nào tên chứa "thu chi", xếp theo nghĩa "nguồn tiền" ≈ "thu chi".

- [QUẢN LÝ NGUỒN TIỀN (PT&DV thanh toán)](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697931)
  - [Migrate dữ liệu nguồn tiền](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697975)
  - [Mobile](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698107)
  - [Nhiều hình thức thanh toán](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698152)
    - [HTTT - Web](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698240)
    - [HTTT - Mobile](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698256)
  - [Sửa báo cáo theo nguồn tiền](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697947)
  - [Web](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698229)
- [Tích hợp cổng thanh toán](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697933)
  - [BIDV Doanh nghiệp](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698043)
  - [BIDV Hộ kinh doanh](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698212)
  - [TCB Hộ kinh doanh](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698054)
  - [Tích hợp TCB HKD MOBILE](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698132)
  - [Tích hợp VCB HKD MOBILE](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697994)
  - [VCB Hộ kinh doanh](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698073)
- [Vay vốn](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697923)

### B.2.12 Bếp

- [Bếp](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697884) *(khớp trực tiếp)*
  - [Đặc tả nghiệp vụ "Quản lý chế biến tại Bếp"](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698020)
  - [Nghiệp vụ "In & Bếp"](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50708428)
    - [Tài liệu nghiệp vụ "In & Bếp" - Web](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50708437)
  - [Thông báo chế biến sản xuất](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698096)

### B.2.13 Danh bạ

- [Khách hàng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697903) *(khớp trực tiếp — qua trang con "danh bạ")*
  - [Bổ sung ngày thanh toán nợ vào công nợ](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50703415)
  - [Bổ sung phần danh bạ KH](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698106)
  - [Thêm nhanh khách hàng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698035)
- [Tin nhắn](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697928) ⚠️ *(suy luận — gửi tin cho khách trong danh bạ)*
  - [Gửi tin nhắn qua zalo / sms](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698033)
  - [Hỗ trợ gửi tin nhắn tới khách hàng thông qua mã số thuế / khám phá sản phẩm (admin)](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698165)

### B.2.14 Quản lý thẻ

- [Tài liệu cho chức năng tích điểm](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697880) *(khớp trực tiếp — qua trang con "chính sách thẻ")*
  - [Tài liệu chính sách thẻ](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698009)

### B.2.15 Cài đặt

⚠️ Toàn bộ mục này là suy luận (khu vực cấu hình/tích hợp/quản trị chung, không có trang nào tên chứa "cài đặt").

**Cấu hình & thiết bị:**
- [Cấu hình](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697899)
  - [Cài đặt cấu hình hiển thị chức năng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697956)
  - [Cập nhật - phát hành hóa đơn qua QR bill](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697981)
  - [Cấu hình in mobile](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698111)
  - [Tách API phần cấu hình](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698160)
  - [Tài liệu nghiệp vụ "Cấu hình máy in (Tool in)"](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698027)
- [Thiết bị](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697882)
  - [Cân điện tử](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698087)
  - [Kết nối thiết bị sinh QR động](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698083)
- [Hệ thống đa ngôn ngữ](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697866)
- [Cơ chế Offline mode cho Web](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50704949)
- [Chọn loại hình kinh doanh](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697911)
  - [Chọn loại hình kinh doanh v2](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697967)
  - [Mở rộng loại sản phẩm theo loại hình kinh doanh](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697958)
  - [Tính năng có thể phát triển](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697957)
  - [Tính năng đặc thù](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698081)

**Nhân sự & phân quyền:**
- [Nhân viên](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697916)
  - [Ngừng làm việc nhân viên](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698038)
  - [Phân quyền nhân viên](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698234)
- [Tài khoản](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697906)
  - [Đăng ký dịch vụ](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698052)
    - [TLNV Version 2](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698257)
    - [TTNV Version 1](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698241)
  - [Đăng ký dùng thử](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697960)
  - [Giới hạn tài khoản dùng Sàn TMĐT](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698001)
- [Phân quyền trang quản trị Admin Easypos](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697909)
- [Tách module user](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697894)
- [Bộ mẫu mặc định EasyPOS](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697891)
  - [Phân loại nghiệp vụ](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697969)
  - [Phân quyền](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698180)
  - [Phân quyền trang Admin easypos](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50708166)
- [Tài liệu nghiệp vụ tính hoa hồng cho nhân viên](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697941)
  - [Báo cáo hoa hồng của nhân viên](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698220)
  - [Chỉnh sửa hoa hồng trực tiếp](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698153)
  - [Danh sách bảng hoa hồng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698231)
  - [Thêm mới bảng hoa hồng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698159)

**Tích hợp bên thứ 3:**
- [\[EP-EB\] Tích hợp hệ thống EasyPos và EasyBooks](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697915)
  - [Tài liệu nghiệp vụ nội bộ EasyPos](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698206)
  - [Tài liệu UML mô tả luồng xử lý](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698200)
- [Chatbot: Tài liệu tích hợp chung các bên](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697925)
  - [Cải tiến UIUX cho Chatbot](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698025)
  - [Tài liệu kĩ thuật hướng dẫn tích hợp ChatBot](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698041)
  - [Tài liệu mô tả nghiệp vụ phần Chuyển tiếp lỗi từ Toast message sang Chatbot xử lý](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698097)
  - [Tài liệu mô tả truyền dữ liệu vào Ticket trong Chatbot](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698004)
  - [Tài liệu tích hợp A2A cho Chatbot](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697985)
  - [Tích hợp chuyển tiếp cskh / call support](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698071)
- [Tài liệu phần Call Desktop cho hỗ trợ](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697898)
  - [Tạo tài khoản Call Desktop](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698045)
- [Tích hợp CRM](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697927)
  - [Cập nhật tài khoản](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698145)
  - [Check tồn tại tài khoản](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698230)
  - [Đăng ký tài khoản](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698125)
  - [Gia hạn tài khoản](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698074)
  - [Khóa tài khoản](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698196)
  - [Lấy thông tin gói dịch vụ](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698053)
  - [Tạo gói tài khoản](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697968)
  - [Thay đổi mật khẩu](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698138)
- [Tích hợp Goship](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697935)
  - [Tích hợp vận chuyển GoShip](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698174)
- [Tích hợp Zalo OA](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=60568686) *(khớp trực tiếp)* — chat tư vấn, đồng bộ khách từ biểu mẫu Zalo, nhóm chat
  - [(PHASE 0) WEB - KẾT NỐI ZALO OA](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=60569100) — kết nối/ngắt kết nối Zalo OA (web); con: [Mobile - Kết nối ZALO OA](https://confluence-sds.softdreams.vn:8090/spaces/EP/pages/60569114)
  - [Phase 1a - Tin nhắn, hội thoại thông thường Zalo OA](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=60569572) — chat, nhóm chat, nhãn, câu trả lời mẫu
  - [Phase 1b - Tin nhắn ZBS Zalo OA](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=64527852)
  - [Phase 2: Tạo đơn hàng trong chat Zalo OA](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=64525842)

### B.2.16 Báo cáo

- [Báo cáo tổng hợp](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697869) *(khớp trực tiếp)*
  - [Báo cáo hạn sử dụng lô hàng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698114)
  - [Công nợ](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698228)
  - [Cuối ngày](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698167)
  - [Doanh thu sản phẩm](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698005)
  - [Doanh thu theo HTTT](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697971)
  - [Doanh thu theo nhân viên](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698201)
  - [Doanh thu theo nhân viên và sản phẩm](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698102)
  - [Kết ca](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698091)
  - [Lợi nhuận](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698080)
    - [Lợi nhuận sản phẩm](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698243)
    - [Lợi nhuận tổng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698260)
  - [Menu chức năng báo cáo](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697945)
  - [Thống kê sản phẩm bán chạy](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698211)
    - [top sản phẩm bán chạy](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698247)
  - [Xuất - Nhập - Tồn](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698057)
  - [Xuất nhập tồn theo lô](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698078)

### B.2.17 Sàn TMĐT

- [Sàn TMĐT](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697936) *(khớp trực tiếp)*
  - [(Ver 1) Đồng bộ số lượng tồn kho của sản phẩm đã/chưa đồng bộ sàn POS với sàn TMĐT Shopee](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697946)
  - [(Ver 2) Đồng bộ số lượng tồn kho của sản phẩm từ POS lên sàn Shopee](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50703337)
  - [BÁO CÁO HOÀN HÀNG/HUỶ HÀNG SÀN TMDT](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50705554)
  - [Bổ sung ghép cặp sản phẩm với kho](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698066)
  - [Cấu hình sàn](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698028)
  - [Đa kho sàn TMĐT và EasyPOS](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50704714)
  - [Đồng bộ sản phẩm với sàn TMĐT](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698022)
  - [Ghép cặp sản phẩm combo (POS) với sản phẩm trên sàn TMĐT](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50708085)
  - [Tài liệu nghiệp vụ "Báo cáo & kết xuất dữ liệu Excel"](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697965)
  - [Tài liệu nghiệp vụ "Báo cáo Doanh thu TMĐT"](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697980)
  - [Tài liệu nghiệp vụ Đơn hàng TMĐT](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698209)
  - [Tài liệu nghiệp vụ Hoá đơn TMĐT](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50706487)
  - [Tích hợp Sàn TMĐT (Shopee)](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698149)
  - [Tích hợp Shopee Express](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698017)
    - [Tạo vận đơn hàng loạt SPX](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50707725)
  - [Tự động đăng sản phẩm lên sàn Shopee khi tạo mới sản phẩm từ POS](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698119)
  - [Webhook cho sàn TMĐT](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697966)

### B.2.18 Tờ khai thuế

- [Tờ khai thuế](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697875) *(khớp trực tiếp)*
  - [Cập nhật thông tin cấu hình kê khai thuế](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697961)
  - [Danh mục thuộc tờ khai](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698133)
  - [Kê khai thuế theo TT50](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698173)
  - [Tạo tờ khai 01/TKN-CNKD](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50704646)
    - [Cập nhật lại nhóm ngành nghề tính thuế theo TT50](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50707076)
  - [Thêm thông tin mã địa điểm kinh doanh cho từng chi nhánh](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697988)
  - [Thông báo số tài khoản 01/BK-STK - Thông tư 18/2026/TT-BTC](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698105)
  - [Tờ khai thuế theo TT18 và NĐ68](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698012)
  - [Tự động khấu trừ doanh thu tính thuế thu nhập cá nhân theo quy định](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697970)
- [Tờ khai thuế 01](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697930) *(khớp trực tiếp)*
  - [Mẫu tờ khai 01 cho cá nhân kinh doanh](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698127)
  - [Mẫu XML gửi thuế](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698084)
  - [Tờ khai bổ sung](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698031)
  - [Tờ khai thuế 01 CNKD MB](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698063)
  - [Tờ khai thuế V2](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698183)
- [Lịch sử đăng kí tờ khai 01](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50703570) *(khớp trực tiếp)*
- [Thuế tiêu thụ đặc biệt](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697867) ⚠️ *(suy luận — 1 loại thuế khai qua tờ khai)*
- [Giảm trừ thuế](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697943) ⚠️ *(suy luận)*
- [Tích hợp TVAN](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697917) ⚠️ *(suy luận — kênh truyền nhận dữ liệu thuế điện tử)*
  - [Ký gửi tờ khai thuế 01/CNKD](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698191)
- [Sổ kế toán_Báo cáo thông tư 152](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697901) ⚠️ *(suy luận — sổ kế toán hộ kinh doanh phục vụ khai thuế)*
  - [Sổ S1a_HKD: Khai báo thủ công doanh thu](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698040)
  - [Sổ S1a-HKD](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698223)
  - [Sổ S2a-HKD](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697991)

### B.2.19 Trang chủ

**Không tìm thấy trang nghiệp vụ nào.** Search từ khóa "trang chủ" không ra kết quả liên quan — hợp lý vì đây thường là dashboard tổng hợp (widget số liệu), không có luồng nghiệp vụ riêng để viết SRS.

---

# Phần C — Cơ sở dữ liệu (bảng, cột, quan hệ)

> Nhánh Confluence riêng biệt với Phần B — mô tả cấu trúc bảng dữ liệu (tên cột, kiểu dữ liệu, khóa ngoại, index) chứ không phải luồng nghiệp vụ. Dùng khi cần biết một danh mục/chứng từ có liên kết với những bảng nào (vd phục vụ đánh giá impact khi xóa/sửa danh mục). Chưa quét hết 105 trang — mới xác nhận các bảng liên quan trực tiếp tới nghiệp vụ Sản phẩm/Kho hàng/Khách hàng/Công nợ-Thanh toán (phục vụ EPB-21778).

- [Cơ sở dữ liệu](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697854) *(root, 105 trang con)*
  - [Cấu trúc cơ sở dữ liệu Pos](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697871) — trang tổng quan ⚠️ *(trang hiện đang trống, không có nội dung — kiểm tra 2026-10-05)*
  - [Nhóm 1: Quản lý Công ty & Người dùng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698233)
  - [Nhóm 2: Khách hàng và điểm thẻ](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698104)
  - [Nhóm 3: Sản phẩm & Kho hàng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697953) — cùng trang còn chứa **Nhóm 8: Giao dịch kho** (`rs_inoutward`, `rs_inoutward_detail`, `adjust_inv`) nối tiếp
  - [Nhóm 4: Khu vực & Bàn/Phòng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698015) — cùng trang còn chứa **Nhóm 5: Đặt bàn** và **Nhóm 12: Bếp** nối tiếp
  - [Nhóm 5 (Confluence đặt tên): Công nợ & Thanh toán](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698010) — cùng trang còn chứa **Nhóm 6: Hóa đơn bán hàng** (`bill`, `bill_product`) và **Nhóm 7: Hóa đơn điện tử** (`invoice`, `invoice_ei`) nối tiếp

> ⚠️ Lưu ý đánh số: tiêu đề link Confluence KHÔNG map 1-1 với "Nhóm N" thật bên trong — nhiều logical nhóm (Nhóm 5/6/7/8/12) bị nối chung vào 1 trang vật lý của Nhóm 3/4/5 ở trên. Chi tiết bảng dưới đây lấy theo logical nhóm thật trong nội dung trang, đã fetch trực tiếp 2026-10-05.

## C.1 Nhóm 1: Quản lý Công ty & Người dùng

- **company_owner** — chủ sở hữu/tổ chức cấp trên, sở hữu nhiều `company`. FK: `owner_id` → ep_user.
- **company** — công ty/chi nhánh. FK: `com_owner_id` → company_owner, `business_id` → business (xem Mục C.3).
- **ep_user** — tài khoản người dùng hệ thống.
- **company_user** — trung gian N-N `company` ↔ `ep_user` (nhân viên làm ở công ty nào). FK: `company_id` → company, `user_id` → ep_user.
- **role** — vai trò/nhóm quyền theo công ty. FK: `com_id` → company.
- **permission** — danh sách quyền, cây cha-con (`parent_id` tự tham chiếu).
- **role_permission** — gán quyền cho role (N-N). FK: `role_id` → role, `permission_id` → permission.
- **user_role** — gán role cho user theo từng công ty. FK: `user_id` → ep_user, `role_id` → role, `com_id` → company.
- **otp** — mã OTP xác thực theo username.
- **owner_package / package** — gói dịch vụ đã đăng ký của company_owner. FK: `owned_id` → company_owner, `package_id` → package.
- **owner_device** — thiết bị in/POS của company_owner. FK: `owner_id` → company_owner.

```
company_owner (1)──(N) company
company       (1)──(N) company_user ──(N) ep_user
company       (1)──(N) role
ep_user       (1)──(N) user_role    ──(N) role
role          (1)──(N) role_permission ──(N) permission (permission tự tham chiếu parent_id)
```
Luồng phân quyền: `ep_user` gắn `company` qua `company_user`, được gán `role` theo từng company qua `user_role`, `role` được gán `permission` qua `role_permission`.

## C.2 Nhóm 2: Khách hàng và điểm thẻ

- **customer** — khách hàng (cá nhân/doanh nghiệp, hỗ trợ cả bác sĩ/đơn thuốc cho nghiệp vụ nhà thuốc). FK: `com_id` → company.
- **customer_card** — thẻ thành viên của khách (tối đa 1 thẻ/khách/công ty). FK: `customer_id` → customer, `card_id` → loyalty_card.
- **loyalty_card** — định nghĩa hạng thẻ (Bronze/Silver/Gold...). FK: `com_id` → company.
- **loyalty_card_usage** — lịch sử tích/tiêu điểm. FK: `customer_id` → customer, `card_id` → loyalty_card, `ref_id` → bill.
- **card_policy** — điều kiện tự động nâng hạng thẻ. FK: `com_id` → company.
- **voucher** — chương trình voucher (tạo ở cấp hệ thống).
- **voucher_company** — phân phối voucher tới công ty. FK: `voucher_id` → voucher, `com_id` → company.
- **voucher_apply** — quy tắc áp dụng (giới hạn theo khách hàng/sản phẩm). FK: `voucher_id` → voucher, `customer_id` → customer, `product_product_id` → product_product_unit (Mục C.3).
- **voucher_usage** — lịch sử dùng voucher trong hóa đơn. FK: `voucher_id` → voucher, `bill_id` → bill (Mục C.5), `customer_id` → customer.

```
customer     (1)──(0..1) customer_card ──(N) loyalty_card ──(N) card_policy
voucher      (1)──(N) voucher_company | voucher_apply | voucher_usage
```

## C.3 Nhóm 3: Sản phẩm & Kho hàng + Nhóm 8: Giao dịch kho

**Master data sản phẩm:**
- **product** — danh mục sản phẩm/dịch vụ (hỗ trợ combo, dịch vụ, thuốc, IMEI/Serial). FK: `com_id` → company, `unit_id` → product_unit.
- **product_unit** — đơn vị tính.
- **product_product_unit (PPU)** — bảng **TRUNG TÂM**: đơn vị tính + giá + tồn kho (`on_hand`) của từng sản phẩm, `convert_rate` quy đổi. FK: `product_id` → product, `product_unit_id` → product_unit. ⚠️ Hầu hết bảng giao dịch (`bill_product`, `price_list_product`, `rs_inoutward_detail`, `inventory`...) trỏ qua PPU chứ không trỏ thẳng `product`.
- **product_group / product_product_group** — nhóm sản phẩm dạng cây (`path`, `parent_id`) + gán N-N.
- **attribute / variant** — thuộc tính biến thể (màu/size) + giá trị theo từng sản phẩm.
- **product_imei_serial** — quản lý IMEI/Serial từng đơn vị riêng lẻ. FK: `product_id`, `product_product_unit_id` → PPU, `warehouse_id` → warehouse.
- **product_material** — BOM nguyên liệu sản xuất/pha chế. FK: `product` và `product_material` đều trỏ `product.id`.
- **product_pairing_progress** — tiến trình ghép đôi sản phẩm với hệ thống ngoài (dược quốc gia, sàn TMĐT). Unique theo `com_id`.
- **combo_group / combo_product_product_unit** — nhóm lựa chọn trong combo + sản phẩm có thể chọn. FK: `product_product_unit_id` → PPU, `warehouse_id` → warehouse.
- **product_topping / topping_group / topping_topping_group** — gán topping cho sản phẩm theo nhóm.
- **business / business_type** — danh mục ngành nghề / loại nghiệp vụ kế toán của công ty.
- **treatment_product** — sản phẩm điều trị (phòng khám/spa — liệu trình nhiều buổi). FK: `product_product_unit_id` → PPU, `warehouse_id` → warehouse.

**Kho & tồn kho:**
- **warehouse** — kho hàng của công ty (`is_sellable` = cho phép bán trực tiếp từ kho). FK: `com_id` → company.
- **inventory** — **SNAPSHOT** tồn kho hiện tại theo PPU × kho × lô. FK: `warehouse_id` → warehouse, `product_id` → product, `ppu_id` → PPU, `batch_id` → batches.
- **inventory_log** — nhật ký YÊU CẦU thay đổi tồn kho (`status`: 0=chờ/1=đã xử lý/2=lỗi) — xử lý **bất đồng bộ** để cập nhật `inventory.on_hand`. FK: `ref_bill_id` → bill, `batch_id` → batches.
- **batches / batches_detail** — lô hàng (hạn dùng) + chi tiết PPU thuộc lô.
- **price_list / price_list_product** — bảng giá bán + giá theo từng PPU, có thời gian áp dụng.
- **adjust_inv** — phiếu điều chỉnh tồn kho thủ công. FK: `inv_id` → inventory.
- **rs_inoutward** — **CHỨNG TỪ GỐC** phiếu nhập/xuất/chuyển kho, partition theo quý (`norm_quarter`). FK: `customer_id` → customer, `bill_id` → bill, `supplier_id`.
- **rs_inoutward_detail** — chi tiết dòng sản phẩm trong phiếu, partition theo quý, có `from_warehouse_id`/`to_warehouse_id` riêng cho nghiệp vụ chuyển kho. FK: `rs_inoutward_id` → rs_inoutward, `product_product_unit_id` → PPU, `batch_id` → batches, `from_warehouse_id`/`to_warehouse_id` → warehouse.

```
product (1)──(N) PPU ──┬──(N) inventory
                         ├──(N) bill_product (Mục C.5)
                         ├──(N) price_list_product
                         └──(N) rs_inoutward_detail
product (1)──(N) product_product_group ──(N) product_group (cây)
product (1)──(N) product_material (BOM) | product_topping ──(N) topping_group | variant ──(N) attribute
warehouse (1)──(N) inventory

rs_inoutward (1)──(N) rs_inoutward_detail ──┬── product_product_unit
                                              ├── batches
                                              └── from/to_warehouse_id → warehouse
bill (1)──(N) rs_inoutward (phiếu xuất kho sinh từ hóa đơn bán)
inventory ──(N) adjust_inv (điều chỉnh thủ công)
```

**Luồng tồn kho (theo Confluence, mô hình hiện hữu):** giao dịch ghi vào `inventory_log` (status=chờ) → job nền xử lý → cập nhật `inventory.on_hand` → `PPU.on_hand` đồng bộ lại (denormalized để đọc nhanh).

**Luồng định giá:** tạo hóa đơn → xác định `price_list` đang áp dụng → tra `price_list_product` lấy `unit_price` theo PPU → nếu không có, lấy `product_product_unit.sale_price` mặc định.

### C.3.1 Kho Tập Trung — cấu hình lại (nguồn: Google Doc riêng, KHÔNG phải Confluence)

> Nguồn: [Cấu Trúc Cơ Sở Dữ Liệu Module Kho Tập Trung](https://docs.google.com/document/d/1TnVQ53vCzt2KulypraaUkydjcnympZMM/edit) — user cung cấp trực tiếp 2026-10-05. Mô tả lớp kiến trúc **MỚI** (event-driven: Kafka + Outbox pattern + Redis cache) bổ sung cho quy trình nhập/xuất kho ở trên — **KHÔNG thay thế** `warehouse`, `inventory`, `batches`, `price_list*`, `combo*` đã mô tả ở Mục C.3.

- **rs_inoutward** — chứng từ gốc phiếu nhập/xuất/chuyển kho, sinh ở Bước 2 quy trình Base Core (khớp với bảng Confluence ở trên).
- **rs_inoutward_init** — reference khởi tạo theo từng cặp Sản phẩm × Kho hàng, sinh ở Bước 3. ⚠️ Tên khác với `rs_inoutward_detail` ở Mục C.3 — chưa rõ là đổi tên hay bảng mới chạy song song, **cần xác nhận lại Dev**.
- **inventory_log** — ở đây mô tả thêm vai trò audit log **vĩnh viễn** toàn bộ lịch sử xuất/nhập/sửa tồn, ghi qua Kafka topic `inventory-event` (khác với vai trò "hàng chờ xử lý" ở Mục C.3 — có thể cùng bảng nhưng mở rộng mục đích, cần xác nhận Dev).
- **outbox_event_retry** (SQL Server, hot tier 7 ngày) — outbox pattern đẩy event lên Kafka. Cột chính: `id`, `com_id`, `aggregate_id` (=comId, Kafka key), `topic` (`handler-rs-inout-ward`), `event_type` (ARISE/UPDATE/DELETE), `source_type` (BILL/PRODUCT/PRODUCTION_ORDER), `payload` (JSON), `status` (0=SUCCESS/1=PENDING/2=ERROR), `attempt_count` (max 3), `next_run_at`, `norm_date` (YYYYMMDD, phân vùng).
- **outbox_event_retry** (MongoDB, cold tier — `BaseMongoOutboxEventRetry`) — lưu vĩnh viễn phần outbox quá 7 ngày.

**Redis (không phải bảng SQL):**
- `onhand:{sp}:{kho}` — tồn kho tức thời, < 2ms lookup.
- `state_outbox_handler` — cờ Degraded Mode điều tiết Kafka.
- Idempotency key `RS_INOUT_WARD_{traceId}_{eventId}` — khử trùng lặp 2 lớp.

**Quan hệ & ràng buộc:**
- `rs_inoutward` 1-N `rs_inoutward_init` (1 phiếu → nhiều dòng SP×Kho).
- 5 bước `calculate_onhand → rs_inoutward → rs_inoutward_init → IMEI → mc_receipt/debt` chạy atomic trong 1 database transaction.
- `outbox_event_retry.com_id` tham chiếu ngầm (không phải FK khai báo) tới bảng công ty.
- Nếu event nguồn từ Bill → bỏ qua Bước 5 (`mc_receipt`, `mc_payment`, `debt`) để tránh hạch toán tài chính trùng lặp.

## C.4 Nhóm 4: Khu vực & Bàn/Phòng + Nhóm 5: Đặt bàn + Nhóm 12: Bếp

- **area** — khu vực (tầng/khu) nhà hàng/khách sạn, có cấu hình sức chứa chuẩn/tối đa. FK: `com_id` → company.
- **area_unit** — bàn/phòng/ghế cụ thể trong khu vực. FK: `area_id` → area, `product_product_unit_id` → PPU (tính giá theo giờ, mô hình karaoke/billiard).
- **reservation** — phiếu đặt bàn trước (lưu SĐT/tên người đặt, có thể chưa có `customer_id`). FK: `customer_id` → customer (nếu match).
- **reservation_detail** — chi tiết bàn/phòng cụ thể trong phiếu đặt + giờ check-in/check-out thực tế. FK: `reservation_id` → reservation, `area_unit_id` → area_unit.
- **processing_area** — khu vực chế biến (bếp chính/bar/pha chế). FK: `com_id` → company.
- **processing_area_product** — gán sản phẩm/món cho khu vực chế biến (bỏ qua nếu `processing_area.param_check_all=1`). FK: `processing_area_id` → processing_area, `product_product_unit_id` → PPU.
- **processing_request** — phiếu yêu cầu chế biến (order gửi bếp/bar). FK: `bill_id` → bill (Mục C.5), `area_unit_id` → area_unit.
- **processing_request_detail** — chi tiết từng món trong phiếu chế biến (kèm topping, `ref_id` trỏ món chính). FK: `processing_request_id`, `bill_id`, `area_unit_id`, `product_product_unit_id` → PPU.
- **processing_product** — trạng thái chế biến thực tế theo từng dòng (đang làm/đã xong/đã phục vụ/đã hủy/đã thông báo). FK: `bill_product_id` → bill_product (Mục C.5), `request_detail_id` → processing_request_detail.

```
company (1)──(N) area (1)──(N) area_unit ──┬── product_product_unit (giá theo giờ)
                                              └── reservation_detail ──(N) reservation ──(N) customer

processing_area (1)──(N) processing_area_product ──(1) product_product_unit
bill (1)──(N) processing_request (1)──(N) processing_request_detail
bill_product (1)──(1) processing_product
```

**Luồng đặt bàn:** khách đặt → `reservation` (gắn `customer_id` nếu trùng SĐT) → chọn bàn → `reservation_detail` (`area_unit_id`) → khách đến: cập nhật `check_in` → kết thúc: `check_out` + tính `amount` theo `price_type` → tạo `bill` thanh toán.

**Luồng gọi món & chế biến:** gọi món tại bàn → xác định `processing_area` qua `processing_area_product` → tạo `processing_request` (gắn `bill_id` + `area_unit_id`) → thêm từng món vào `processing_request_detail` → bếp cập nhật `processing_product` theo từng trạng thái (processing/processed/delivered/canceled/notified).

## C.5 Nhóm 9 (Confluence gọi là "Nhóm 5"): Công nợ & Thanh toán + Nhóm 6: Hóa đơn bán hàng + Nhóm 7: Hóa đơn điện tử

**Công nợ & thanh toán:**
- **debt** — công nợ phát sinh từ chứng từ gốc (`bill`, `rs_inoutward`...). FK: `customer_id` → customer.
- **debt_payment** — chi tiết từng lần thanh toán công nợ. FK: `receipt_id` → mc_receipt, `debt_id` → debt, `customer_id` → customer.
- **receivable** — phải thu từ hóa đơn chưa thanh toán đủ. FK: `bill_id` → bill, `customer_id` → customer.
- **payable** — phải trả nhà cung cấp/đối tác. FK: `bill_id` → bill.
- **mc_receipt** — phiếu thu tiền. FK: `bill_id` → bill, `rs_inoutward_id` → rs_inoutward (Mục C.3), `customer_id` → customer.
- **mc_payment** — phiếu chi tiền. FK: `rs_inoutward_id` → rs_inoutward, `bill_id` → bill.
- **payment_history** — lịch sử từng lần thanh toán hóa đơn (tiền thối, công nợ...). FK: `bill_id` → bill.
- **payment_gateway** — cấu hình cổng thanh toán điện tử (VNPay/Momo/ZaloPay). FK: `com_id` → company. ⚠️ Không có cột `payment_source_id` — xem gap note bên dưới.
- **payment_gateway_transaction** — giao dịch qua cổng (tạo QR, callback kết quả). FK: `bill_id` → bill, `payment_history_id` → payment_history.
- **bank_account** — tài khoản ngân hàng nhận chuyển khoản + QR tĩnh. FK: `user_id` → ep_user, `com_id` → company.

**Hóa đơn bán hàng:**
- **bill** — hóa đơn bán hàng, bảng **TRUNG TÂM** của toàn bộ POS, partition theo quý (`norm_quarter`). FK: `area_unit_id` → area_unit, `customer_id` → customer, `reservation_id` → reservation, `owner_id` → company_owner, `sale_person_id` → ep_user.
- **bill_product** — chi tiết dòng sản phẩm trong hóa đơn, partition theo quý. FK: `bill_id` → bill, `product_product_unit_id` → PPU, `warehouse_id` → warehouse, `batch_id` → batches, `voucher_id` → voucher.
- **bill_config** — cấu hình mở rộng JSON đính kèm hóa đơn (đặc thù theo ngành). FK: `bill_id` → bill.
- **bill_return** — liên kết hóa đơn trả hàng với hóa đơn gốc. FK: `bill_id`, `bill_id_return` → bill.
- **merge_split** — lịch sử gộp bàn/tách bàn. FK: `bill_id`, `ref_id` → bill.

**Hóa đơn điện tử:**
- **invoice** — HĐĐT chuẩn mới, liên kết 1-1 với `bill`, partition theo quý. FK: `bill_id` → bill, `customer_id` → customer, `company_id` → company.
- **invoice_product** — chi tiết sản phẩm trên HĐĐT, mirror `bill_product` theo chuẩn HĐĐT. FK: `invoice_id` → invoice, `bill_id` → bill, `product_id` → product.
- **invoice_ei** — HĐĐT hệ thống EI cũ (không partition), chạy song song với `invoice`, cùng liên kết `bill_id` → bill. ⚠️ Chưa đọc chi tiết cột — mở link gốc nếu cần.

```
area_unit (1)──(N) bill (1)──(N) bill_product ──┬── product_product_unit
                                                   ├── warehouse, batches, voucher
reservation (1)──(N) bill ──(N) bill_config | bill_return | merge_split
bill (1)──(N) payment_history ──(1) payment_gateway_transaction ──(N) payment_gateway
bill (1)──(N) mc_receipt (1)──(N) debt_payment ──(N) debt
rs_inoutward (1)──(N) mc_receipt | mc_payment
bill (1)──(N) receivable | payable
bill (1)──(1) invoice ──(N) invoice_product
bill (1)──(1) invoice_ei (hệ thống cũ, chạy song song)
```

**Luồng thanh toán hóa đơn:** khách thanh toán → `payment_history` ghi phương thức + số tiền → nếu qua cổng điện tử: `payment_gateway_transaction` (CREATE_QR) → callback cập nhật `status` → nếu thanh toán thiếu: tạo `debt` + `receivable` → khách trả nợ sau: tạo `mc_receipt` → tạo `debt_payment` liên kết `debt`.

⚠️ **Gap tài liệu phát hiện được:** không tìm thấy trang mô tả cấu trúc bảng riêng cho **`payment_source`** (Nguồn tiền) trong nhánh Cơ sở dữ liệu, dù nghiệp vụ này đã tồn tại thật trên hệ thống (xác nhận qua trang "Migrate dữ liệu nguồn tiền" ở Mục B.2.11) và các bảng `mc_receipt`/`mc_payment`/`payment_history`/`payment_gateway` hiện chỉ có cột `payment_method` (text) chứ chưa thấy cột khóa ngoại `payment_source_id` trong tài liệu — có thể tài liệu DB chưa được cập nhật theo kịp thay đổi thực tế. Cần xác nhận lại với Dev khi cần dùng cho quyết định quan trọng.

---

# Phần D — Cách đồng bộ lại / xác minh thêm

1. **Xác minh các mục ⚠️ suy luận và "không tìm thấy":** cách chắc chắn nhất là mở link Confluence thật và đọc nội dung (hoặc hỏi trực tiếp BA team phụ trách feature đó) — KHÔNG suy đoán thêm từ tên trang.
2. **Đồng bộ khi Confluence có trang mới:** gọi REST API (cần Personal Access Token — Confluence → avatar → Personal Access Tokens; **không lưu token vào file/git**):
   ```
   GET /rest/api/content/search
     ?cql=ancestor=50697857 and type=page
     &expand=ancestors
     &limit=200&start={0,200,400,...}
   Header: Authorization: Bearer <token>
   ```
   Phân trang bằng `start` tới khi `results` rỗng. Dựng cây: cha trực tiếp = phần tử cuối trong `ancestors`.
   Để tìm trang cha/trang con quanh 1 trang đã biết (vd tìm "bản Web" khi tài liệu Mobile chỉ ghi "giống bản Web" không kèm link): `GET /rest/api/content/{id}?expand=ancestors` (tìm cha) hoặc `GET /rest/api/content/{parentId}/child/page?limit=50` (liệt kê các trang con cùng cây).
3. Trang mới → xếp vào 1 trong 19 tab ở Mục B.1; nếu tên không chứa từ khóa trùng tab, đánh dấu ⚠️ *(suy luận)* thay vì mặc định coi là chắc chắn.
4. Cập nhật "Đồng bộ lần cuối" và "Quy mô" ở đầu Phần B, và rà soát Phần A nếu slide nguồn (`Slide_Easypos.pptx`) có bản mới.
