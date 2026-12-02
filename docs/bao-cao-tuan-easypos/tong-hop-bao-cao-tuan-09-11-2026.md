---
title: 'Tổng hợp Báo cáo tuần EasyPOS (09/2026 - 11/2026)'
source: 'Confluence space EP, trang cha "Báo cáo tuần EasyPos" (page 55871471) — page con: 55871476, 55872234, 55873165, 55873565, 55877650, 55878288, 60566387, 60567937, 64520628, 64528481'
date_range: '21/09/2026 - 28/11/2026 (10 tuần)'
note: 'Bản tổng hợp nguyên văn (copy-paste) của các báo cáo tuần kỹ thuật EasyPOS — không phải phân tích/tóm tắt. Mỗi tuần giữ nguyên cấu trúc gốc trên Confluence (Team BA / Team DEV / Tình hình lỗi và yêu cầu hỗ trợ).'
---

# Tổng hợp Báo cáo tuần EasyPOS

*Bản tổng hợp nguyên văn 10 báo cáo tuần, từ 21/09/2026 đến 28/11/2026, lấy từ Confluence space EP (trang cha page 55871471 "Báo cáo tuần EasyPos", chia theo thư mục tháng 2026/09, 2026/10, 2026/11).*

---

## Tuần 21-25/09/2026

### 1. Công việc BA

| Nghiệp vụ | Tình hình hiện tại | Kế hoạch tuần tới |
|---|---|---|
| **Đồng bộ HĐ mua vào từ Thuế tự động** | Đang hoàn thiện nghiệp vụ | Bàn giao Dev |
| **[Ver 1] Cải tiến luồng thao tác bếp** | Đang Design, ảnh hưởng Web & Mobile | Dự kiến T4/T5 đào tạo lại Web/Mobile, sau đó triển khai |
| **Tối ưu tìm kiếm thời gian lấy giao dịch kho** | Chưa start | Bàn giao cho squad |
| **[Ver 2] Cải tiến luồng thao tác bếp** | Chưa start | Nghiên cứu |
| **Tích hợp sản phẩm với icheck** | Trung tiếp nhận lại từ Giang | Bàn giao cho squad |
| **[M] Bổ sung giá bán sau Thuế trên Mobile để in** | Chốt giải pháp sơ bộ | Bàn giao cho squad |
| **[Cập nhật hàng loạt Sản phẩm] Trạng thái Bán trực tiếp của Sản phẩm** | Chưa start | Bàn giao cho squad |
| **Shopee food (3 phần)** | Đang nghiên cứu, chờ API bên SPF | Bàn giao Dev phần 1 - Thiết lập kết nối & Đồng bộ Thực đơn; Nghiên cứu phần 2: Tiếp nhận & Xử lý Đơn hàng |
| **Doanh thu theo ngày: Tiền mặt và chuyển khoản** | Đang nghiên cứu | Bàn giao cho squad |
| **Thay thế điều chỉnh theo Viettel** | Đang nghiên cứu | Bàn giao cho squad |
| **Thêm mã lý do thay thế điều chỉnh** | Đang nghiên cứu | Bàn giao cho squad |

### 2. Team dev

**Team Thông**
- *Kiểm kê kho*: Dev đang triển khai luồng chính. Ưu tiên đảm bảo đúng nghiệp vụ: tạo phiếu kiểm kê, ghi nhận tồn thực tế, tính chênh lệch, cân bằng kho. Theo kế hoạch hiện tại, dự kiến hoàn thành khoảng **10/10**.
- *Số lượng khả dụng Combo*: Dev khoảng **80%**, Test khoảng **50%**. Mốc cần có trên môi trường Dev: **28/9**.
- Kế hoạch tuần tới: Hoàn thiện Kiểm kê kho; Hoàn thiện Dev/Test Số lượng khả dụng Combo; Start: Phân bổ lô, Báo cáo xuất nhập tồn theo lô; Tiếp tục chuẩn bị nghiệp vụ Tính giá xuất kho theo kho.

**Team Thoại**
- *Cấu hình/Admin*: Tiếp tục hoàn thiện các màn hình cấu hình. Một số màn hình đang được tách và chuẩn hóa.
- *API cấu hình*: Tách API cập nhật cấu hình. Bổ sung API lấy cấu hình công ty. Chuẩn hóa giao diện màn hình cấu hình: sản phẩm, bán hàng, hoá đơn.
- *Thông báo*: Thông báo hoá đơn lỗi, chưa phát hành đã xong và chờ mobile.
- *Gateway Hóa đơn*: Đang hoàn thiện luồng xử lý Gateway.
- Kế hoạch tuần tới: Hoàn thiện các phần còn lại của Admin/Cấu hình; Tiếp tục tách và chuẩn hóa API cấu hình; Ưu tiên xử lý phần Thông báo; Tiếp tục các thay đổi liên quan Hóa đơn.

**Team Cương**
- *Nguồn tiền*: Đang hoàn thiện phần Payment History và dữ liệu liên quan.
- *Chương trình khuyến mại*: Đã xong.
- *Đa hình thức thanh toán*: Đã code xong chờ nguồn tiền đẩy là sẽ test.
- *Tối ưu Elasticsearch (ES) & Redis*: Chuyển đổi query xem/tìm kiếm hóa đơn (View/Search) sang ES; Tách key Redis riêng cho hóa đơn.
- Kế hoạch tuần tới: T2 đẩy nguồn tiền; T3 đẩy CTKM.

**Team Hiếu**
- *Đồng bộ sàn thương mại điện tử*: Nghiệp vụ có phạm vi lớn, liên quan: Sản phẩm, Kho, Sản phẩm ghép cặp, Đồng bộ tồn, Đồng bộ dữ liệu giữa hệ thống và sàn. Team đang tập trung xác định phạm vi V1/V2.
  - **V1**: Đồng bộ dữ liệu/tồn từ sàn về hệ thống; Theo dõi số lượng tồn; Xử lý sản phẩm ghép cặp theo phạm vi đã thống nhất.
  - **V2** (dự kiến mở rộng): Đồng bộ từ hệ thống lên sàn; Xử lý nhiều sàn dùng chung nguồn tồn; Xử lý các trường hợp biến động tồn đồng thời.
- Kế hoạch tuần tới: Chốt phạm vi V1; Hoàn thiện tài liệu kỹ thuật; Làm rõ mô hình kho riêng/kho chung; Phối hợp Team Thông về logic tồn kho; Tiếp tục triển khai Combo/sản phẩm ghép cặp; Đánh giá phạm vi và estimate V2 sau khi V1 được chốt.

**Team Lợi**
- Cấu hình bật/tắt popup in hóa đơn khi thực hiện thanh toán.
- Thêm check phân quyền ở đầu API.
- Tối ưu truy vấn cho sổ S2A.
- Đẩy in tạm tính.
- Đẩy cấu hình hiển thị chức năng bằng websocket.
- Kế hoạch tuần tới: Chế độ 1 phòng, nhiều phòng cho khách sạn — tính tiền realtime ở màn Danh sách đơn hàng (90% trên UAT, còn 2 bug FE); Đặt món, đặt bàn cho F&B (phát sinh lỗi khi gộp chung code với "Gộp bàn, chuyển bàn" và "Đặt phòng khách sạn cũ", đang cần check lại kỹ trên UAT); Nhật ký truy cập cho các thao tác nhiều bản ghi — Xóa nhiều, Hủy nhiều, Import (đã xong Sản phẩm, tuần này làm tiếp các phần khác); Refactor deadlock khi tính giá xuất kho (đang test lại); Thêm google analytics vào con pos; Thêm "Hình thức thanh toán cho Doanh thu ngày"; Thêm "Lý do điều chỉnh/Thay thế hóa đơn".

**Mobile**
- Nguồn tiền đang hoàn thiện; Khuyến mại chuẩn bị triển khai; QR Order đã review.
- Kế hoạch tuần tới: Đẩy phần Quản lý nguồn tiền (Thứ 2); Đẩy chương trình Khuyến mại (Thứ 3); Đặt trước của F&B.

### 3. Tình hình lỗi và yêu cầu hỗ trợ

**Defect**
- Tổng số defect trong tháng hiện khoảng **46 lỗi**.
- So với khoảng **64 lỗi của tháng trước**, số lượng đang có xu hướng giảm.
- Tuy nhiên cần tiếp tục phân loại để tránh ghi nhận các yêu cầu sử dụng/tính năng mới chưa quen thành defect.

**Yêu cầu hỗ trợ**
- Tổng yêu cầu hỗ trợ trong tháng hiện khoảng **406 yêu cầu**.
- Số yêu cầu được chuyển thành defect hiện khoảng **16**.

**Định hướng**

Cần phân loại rõ: Lỗi thực tế; Yêu cầu hỗ trợ; Yêu cầu thay đổi; Khách hàng chưa biết/cách sử dụng chức năng mới; Lỗi tái diễn nhiều lần. Đặc biệt cần theo dõi nhóm **lỗi tái diễn/kinh điển** để tìm nguyên nhân và giảm phát sinh lặp lại. Đồng thời cần từng bước đưa yêu cầu hỗ trợ về đúng quy trình Support thay vì để phát sinh rải rác qua các kênh zalo.

---

## Tuần 28/09-03/10/2026

### 1. Team BA

| Người | Công việc tuần này (28/09 - 03/10) | Ghi chú | Kế hoạch tuần tới (12-16/10) | Dự kiến hoàn thành | Ghi chú |
|---|---|---|---|---|---|
| **Huệ Linh** | 1. Đồng bộ hóa đơn mua vào tự động<br>2. Import sản phẩm có biến thể | Đã bàn giao | 1. Giao diện bán hàng màn hình POS | 09/10 | |
| | 3. Quản lý ca - kết ca | Phần này sẽ chưa làm vì có khảo sát 4 KH nhưng KH nào cũng bảo đã dùng riêng rồi không cần đến sửa đổi. Bao giờ có hỗ trợ, kinh doanh ghi nhận yêu cầu từ KH thì làm | 2. Cải tiến tối ưu luồng bán hàng | 16/10 | |
| **Trung** | 1. Tích hợp Icheck | Chiều thứ 7 chốt giải pháp squad | 1. [Performance] Tối ưu hóa cơ chế kiểm tra chứng từ ràng buộc khi xóa Dữ liệu Danh mục (Master Data): Ghi log + Lưu trữ 3 tháng để khôi phục; Có cơ chế xóa mềm | 9/10 | |
| | 2. [M/W] Bổ sung giá bán sau Thuế<br>3. [Cập nhật hàng loạt Sản phẩm] Trạng thái Bán trực tiếp của Sản phẩm | Đã bàn giao | | | |
| **Trang** | 1. In & Bếp [Desktop- Mobile - Tablet] | Sáng thứ 2 bàn giao (Do cần sửa Dược) | 1. Ver 2 In&Bếp | 9/10 | |
| | 2. [Refactor] Tối ưu tìm kiếm các chứng từ HĐ, ĐH và giao dịch Kho | Đã bàn giao | | | |
| **Huyền** | 1. Shopee Food - Thiết lập Kết nối & Đồng bộ Thực đơn | Sáng thứ 7 chốt giải pháp squad | 1. Shopee Food - Tiếp nhận & Xử lý Đơn hàng<br>2. Shopee Food - Ghi nhận Tài chính & Kho | 7/10 / 13/10 | |
| **C Hạnh** | 1. Thay thế điều chỉnh theo Viettel<br>2. Doanh thu ngày: Tiền mặt & Chuyển khoản<br>3. Thêm mã lý do thay thế điều chỉnh | | 1. Mobile - Thêm luồng NFC trước khi vay vốn<br>2. Bổ sung HTTT cho sửa S1A | | |

**Nội dung khác**: BA sẽ phụ trách điều phối demo các nghiệp vụ sắp phát hành cho các bên nội bộ liên quan:
1. BA dùng thử với Tester xem đã đáp ứng đúng mong muốn như tài liệu bàn giao chưa → Góp ý sửa những phần cần sửa
2. PO nghiệm thu với Tester → Góp ý sửa những phần cần sửa
3. Nghiệm thu xong sẽ lên lịch demo
4. Buổi demo thì BA sẽ mô tả câu chuyện nghiệp vụ xong sẽ đến Tester demo. BA phụ trách trả lời những câu hỏi liên quan đến nghiệp vụ và ghi nhận góp ý của các bên trong buổi demo

Lưu ý: chỉ demo khi luồng happy case đã hoàn thành và không còn lỗi logic lỗi luồng nghiêm trọng.

### 2. Team DEV

| Team | Công việc tuần này | Điểm vướng mắc | Kế hoạch tuần tới | Dự kiến hoàn thành | Ghi chú |
|---|---|---|---|---|---|
| **Team Thông** | 1. Kiểm kê kho → Đã hoàn thành dev, test, đã demo kinh doanh<br>2. Số lượng khả dụng của Combo → Đã bàn giao lại team a Hiếu<br>3. Hotfix các lỗi xml hoá đơn liên quan ngày sinh, chất lượng tài sản, mã địa chỉ, tên địa chỉ<br>4. Debt: Chuyển luồng validate phần tạo sản phẩm sang database readOnly → Đã triển khai<br>5. Debt: Sửa lấy giao dịch kho theo productId → Lấy theo các sản phẩm đơn vị tính của sản phẩm → Đang test<br>6. Phân bổ lô khi không thay đổi số lượng tồn → Dev được 70% + Test được 30%<br>7. Báo cáo xuất nhập tồn kho theo lô → Dev được 40% + Test được 20% | Giải trình nếu trễ deadline so với cam kết tuần trước | 1. Kiểm kê kho: review kỹ thuật, tiếp nhận ý kiến phản hồi từ kinh doanh<br>2. Phân bổ lô khi không thay đổi số lượng tồn: Hoàn thành dev + test<br>3. Báo cáo xuất nhập tồn kho theo lô: Hoàn thành dev + Test 80%<br>4. Import sản phẩm biến thể: Phản hồi nghiệp vụ, lên kế hoạch và bắt đầu | | Có lưu ý gì? Đề xuất gì? .......... |
| **Team Thoại** | Chức năng: Làm nốt csdl dược → Sửa tiếp giao diện và một số mục theo yêu cầu sau khi demo; Chức năng gửi thông báo cảnh báo hóa đơn → demo rồi, yêu cầu sửa lại; Tách API cho màn cấu hình (Sản phẩm, Bán hàng, Nhật ký): Huân đang làm; Hóa đơn tự động: Huân đang làm - chậm do cần xác nhận lại với bên EB và đợi bên đó thay đổi API callback, trả thêm thông tin; Hóa đơn thay thế vte: đang test.<br>Tối ưu: Triển khai JumpServer phân quyền truy cập, cấu hình hạ tầng thêm auth service app vào config-server (cần deploy lại một số app để chạy cấu hình mới); Triển khai Gateway lên môi trường thật, đang theo dõi thêm; Chuyển đổi luồng kafka invoice ei, gas: chờ đẩy; Tách luồng kafka vte, ngp: đang test; Lỗi deadlock khi cập nhật hóa đơn xăng dầu dùng VTE: chờ test; Thêm api lấy cấu hình công ty tập trung thông qua account service: đang test; Check lỗi deadlock update notification: đang chờ tester confirm và Cường lab thêm phần SQL migrate data để tối ưu hiệu năng | | Hoàn thành tích hợp CSDL Dược; Hoàn thành nốt chức năng gửi thông báo (fix bug tồn đọng); Hoàn thành chức năng đồng bộ hóa đơn tự động từ cơ quan thuế (Tích hợp EB); Hoàn thành các task debt: chuyển luồng kafka, tối ưu update notification, tối ưu update invoice VTE; Tách API cấu hình cho các màn Sản phẩm, Bán hàng, Nhật ký; Xóa dữ liệu chi nhánh: Mới được bàn giao nghiệp vụ chiều thứ 6, chưa có design; Thêm chức năng hóa đơn điều chỉnh VTE | | |
| **Team Cương** | Chức năng: update hóa đơn nháp với sản phẩm combo - done; chuyển redis con gas - đang test; bàn giao API offline - done; Nghiên cứu đẩy tính tổng màn đơn hàng lên es - done; Nghiên cứu kiến trúc mới cho API tạo đơn; cho phép import sản phẩm có đơn giá = 0 - done; Sửa curl call gateway ai - done; sửa fe be phần in tem nhãn bổ sung tiền sau thuế - đang test; Fix giao diện, chức năng nguồn tiền - done.<br>Tối ưu: nghiên cứu triển khai tối ưu ram db - đang làm; Tối ưu tạo bill - done; Tối ưu luồng import đơn hàng - done | | Lab triển khai tối ưu ram db uat; Lab tính tổng tiền đơn lên es; Tối ưu tìm kiếm quản lý Đơn hàng, Hoá đơn, Giao dịch kho | | |
| **Team Hiếu** | **1. Tổng quan**: Hoàn thành 34 việc. Còn 45 việc đang mở, trong đó 20 việc chờ review.<br>**2. Kết quả chính**: Ghép cặp sản phẩm (TMĐT) — sửa lỗi ghép cặp biến thể không tạo mới ở POS (EPB-21178), tối ưu truy vấn danh sách sản phẩm ghép cặp (EPB-21705), hoàn thành đồng bộ và ghép cặp kho (EPB-20457); Giao diện màn sản phẩm/đồng bộ — sửa xong 16 lỗi về bộ lọc, phân trang, chú thích khi rê chuột, hiển thị bảng (EPB-21674, 21461, 21467, 21492, 21479, 21498, 21552, 21517, 21501, 21547, 21468, 21504, 21745, 21754, 21744, 21771); Hóa đơn — tự gửi lại hóa đơn lỗi hết thời gian chờ (EPB-19407), tối ưu xuất hóa đơn theo lô (EPB-15445), sửa lỗi xuất hàng loạt thiếu chiết khấu (EPB-21100); Hiệu năng — tối ưu luồng lấy đơn hàng xuống dưới 1.000ms (EPB-16396), tối ưu DTO lưu cấu hình TMĐT (EPB-20848); Lỗi PROD — sửa lỗi file xuất báo cáo sai mẫu (EPB-21900); Chatbot — sửa 3 lỗi ở màn Quản lý hỗ trợ (EPB-21627, 21632, 21628); Hỗ trợ khách hàng — mở kết nối GoShip cho 5 MST (EPB-21998, 22000, 22001, 22002, 22003), hỗ trợ chỉnh tồn kho (EPB-21681).<br>**3. Đang triển khai**: 4 lỗi PROD về doanh thu và phí của Shopee/TikTok, đã sửa đang chờ review (EPB-21899, 21941, 21928) và lỗi tồn kho khi ghép cặp (EPB-21886); Hủy ghép cặp (EPB-21514); Ghép sản phẩm sàn với sản phẩm combo (EPB-21881); Xuất hóa đơn điện tử tách theo thành phần combo (EPB-21233); Chức năng chuẩn bị đơn hàng cho shop (EPB-18305); Tối ưu luồng đồng bộ thủ công đơn hàng (EPB-17301); Tìm nguyên nhân bị trùng dữ liệu (EPB-21716, hạn 12/10).<br>**4. Rủi ro/cần hỗ trợ**: 5 việc quá hạn (EPB-21233 hạn 30/09, EPB-21211 hạn 25/09, EPB-21514 hạn 30/09, EPB-21702 hạn 30/09, EPB-21217 hạn 25/09); 20 việc đang dồn ở bước review, cần đẩy nhanh review; 5 lỗi bị mở lại (EPB-20812, 21569, 21638, 21310, 11980 — riêng EPB-11980 MST 12-14 ký tự không phát hành được hóa đơn đã tồn từ lâu); Đang tạm dừng: ZNS (EPB-14740, 14741), trừ tồn combo (EPB-21225), đồng bộ tồn kho (EPB-20125). | Màn bán hàng chọn giao vận chuyển tích hợp với nhiều đơn vị vận chuyển làm tăng logic xử lý không đồng nhất. Ví dụ GoShip sử dụng địa chỉ cấp 3 còn SPX, GHN sử dụng địa chỉ cấp 2. | **5. Kế hoạch tuần tới**: Đóng các lỗi PROD TMĐT và các việc đang review; Xử lý xong 5 việc quá hạn và 5 lỗi bị mở lại; Sửa 8 lỗi ghép cặp mới phát sinh (EPB-21718, 22048, 22039, 22066, 22071, 22059, 21897, 22010) | | |
| **Team Lợi** | Chế độ 1 phòng, nhiều phòng cho khách sạn. Tính tiền realtime ở màn Danh sách đơn hàng → DONE; Đặt món, đặt bàn cho F&B (phát sinh lỗi khi gộp chung code với "Gộp bàn, chuyển bàn" và "Đặt phòng khách sạn cũ") → DONE (đợi đẩy sau phần khách sạn để đảm bảo không lỗi trên production); Nhật ký truy cập cho các thao tác nhiều bản ghi — Xóa nhiều, Hủy nhiều, Import (đã xong Sản phẩm, Đơn hàng); Refactor deadlock khi tính giá xuất kho → DONE; Thêm google analytics vào con pos → DONE; Thêm "Hình thức thanh toán cho Doanh thu ngày" → test xong trên môi trường test → đợi test trên UAT (tính đến t5); Thêm "Lý do điều chỉnh/Thay thế hóa đơn" → đang test (tính đến t5) | | Tiếp nhận, lên kế hoạch cho phần Shopee Food; Nhật ký truy cập cho các thao tác nhiều bản ghi (làm cho phần Kho); Khách sạn: Chức năng Đổi phòng, Ghép đoàn; Tiếp nhận chức năng Bếp mới (nếu được) | | |
| **Mobile** | Release v5.9.4: Thêm mới tính năng quản lý nguồn tiền; Cập nhật tối ưu tốc độ mở app; Thêm mới tính năng cài đặt cho phép thay đổi phông chữ & cỡ chữ; Cập nhật theo dõi log hệ thống; Sửa lỗi voucher khi bán hàng; Sửa 1 số lỗi khác. Sửa lỗi in usb. Thông báo ngoài app → Đang test. CTKM → Chờ release. Offline mode → Đang test | | Hotfix các lỗi quản lý nguồn tiền; Release CTKM; Release thông báo ngoài app | | |

### 3. Tình hình lỗi và yêu cầu hỗ trợ

Lỗi defect: **21 lỗi** (tập trung ngày 28 - 29/09)
- Lỗi Nguồn tiền: 9 lỗi → đã fix
- Lỗi phát hành hóa đơn: sản phẩm đặc trưng (2 lỗi) → đã fix
- Lỗi Chat box (3 lỗi) → đã fix
- Còn lại lỗi không critical

Yêu cầu hỗ trợ: **216 case** tuần qua
- Squad Bán hàng: 73 case
- Squad hậu bán hàng: 23 case
- Squad khách hàng: 32 case
- Squad Sản phẩm: 46 case
- Squad tích hợp: 14 case

Tiêu biểu: Sổ S2A sai số liệu tổng tiền — nguyên nhân lỗi từ tháng 01 đến giờ (không fix được triệt để); Lỗi Bán hàng và báo liên quan đến nguồn tiền; Lỗi phát hành hóa đơn liên quan đến số khung số máy; Lỗi in bill; Lỗi config: mất config quyền hiển thị menu (chưa xác định được nguyên nhân, chỉ hỗ trợ được case khách báo).

Automation testing: UI — thêm chức năng ecommerce và Kho; API — chưa tiếp tục được vì tuần này bận.

---

## Tuần 05/10-09/10/2026

### 1. Team BA

| Người | Công việc tuần này | Ghi chú | Kế hoạch tuần tới | Dự kiến hoàn thành | Ghi chú |
|---|---|---|---|---|---|
| **Trần Hạnh** | Bổ sung hình thức thanh toán cho Doanh thu ngày và sổ S1a; Thêm bước xác thực NFC cho luồng vay vốn TNEX | Đã hoàn thành - Team Lợi / Đã hoàn thành - Team Thoại + mobile | Nghiệp vụ tờ khai năm cho hộ kinh doanh có doanh thu dưới 1 tỷ; Cập nhật lại nhóm ngành nghề tính thuế mới | 17/10 / 14/10 | |
| **Huệ Linh** | Lên kế hoạch sửa đổi giao diện màn bán hàng tablet | Đã xong và đã trao đổi với design. Đợi design tuần sau start | Viết nghiệp vụ check tạo đơn hàng với loại hình nhà thuốc, vận tải và xe, spa và thẩm mỹ, vàng bạc, bán vé | 15/10 | |
| | Viết nghiệp vụ check tạo đơn hàng của tất cả các loại hình kinh doanh | Đã xong phần core + xăng dầu + lưu trú. Đang chờ tester + dev confirm xem còn thiếu case nào không | Làm lại phần voucher (hiện tại đang lỗi chọn auto khách lẻ + chưa có giảm giá tối đa bao nhiêu tiền khi chọn giảm giá theo %) | 17/10 | |
| **Trung** | Tài liệu tích hợp Icheck | Thông - Thứ 3, anh Tùng - Thứ 6 | Nghiệp vụ chi tiết [Performance] Tối ưu hóa cơ chế kiểm tra chứng từ ràng buộc khi xóa Dữ liệu Danh mục | 14/10 | |
| | Kiểm tra lại nghiệp vụ thông báo sau demo; Hỗ trợ bổ sung nghiệp vụ offline mobile | | [Kho] Phân tích & đề xuất giới hạn thời gian lấy/xuất giao dịch kho | 16/10 | |
| | [Performance] Tối ưu hóa cơ chế kiểm tra chứng từ ràng buộc khi xóa Dữ liệu Danh mục (30%) | Đang phân tích và viết giải pháp chi tiết | Tối ưu giao diện tháng 10 | 17/10 | |
| **Huyền** | Phase 1 Liên kết tài khoản và đồng bộ thực đơn ShopeeFood Web + Mobile | Lợi - Thứ 3, a Tùng - Thứ 6 (Done tài liệu nhưng vẫn đang cập nhật design) | Phase 2 ShopeeFood: Tiếp nhận và xử lý đơn hàng | 14/10 | |
| | Tích hợp Giao hàng nhanh (50%) | Hiếu - Thứ 5 | Phase 3 Shopee Food: Ghi nhận Tài chính & Kho | 17/10 | |
| | Tối ưu đồng bộ trạng thái đơn hàng sàn TMĐT | Hiếu - Thứ 6 | | | |
| **Trang** | Tích hợp Giao hàng nhanh (50%) | Hiếu - Thứ 5 | Phase 2 In & Bếp | 17/10 | |
| | Hoàn thành tối ưu luồng bếp Phase 1 | Lợi - Thứ 3; anh Tùng - Thứ 6 | | | |
| **Giang** | Làm rõ hết mã JIRA | Đã kiểm tra 50% | Nghiên cứu cách sử dụng skill AI; [Bán hàng] Sắp xếp danh sách sản phẩm theo số lượng tồn kho | | Không ép deadline, mong muốn cải thiện chất lượng đầu ra tốt, không mong muốn làm nhanh |

**Nội dung khác: Phân công theo dõi deadline**
- flow-debt: Long phụ trách theo dõi
- flow-defect: Vi phụ trách theo dõi
- flow-feature: Em phụ trách theo dõi
- → Anh Quyền theo dõi tất cả

**Và để quản lý deadline cần:**
- Cần biết **ngày bắt đầu / ngày kết thúc** các đầu việc → Báo cáo theo tuần (vào buổi họp thứ 6 hằng tuần) → Đã thực hiện nhưng đang **thiếu ngày bắt đầu / ngày kết thúc**
- Các team báo cáo rõ ràng **% FE/BE/Test** của các đầu việc để theo dõi tiến độ → Báo cáo hằng ngày (sau khi các team daily xong).
  - Đầu ra mong muốn: 1 đầu việc có % hoàn thành hôm qua và hôm nay, rõ ràng là đã code xong chưa, code được bao nhiêu %, test được bao nhiêu %
  - Mục đích và lợi ích của report daily: Giả sử có phát sinh → người phụ trách cần đánh giá lại ưu tiên:
    - Công việc Team BA: Có thể ưu tiên task tối ưu do dự án đang ưu tiên tối ưu hệ thống và có thể các phần thi công đang bị vướng do thiếu tài liệu nghiệp vụ cũ
    - Công việc Squad: Nên ưu tiên task nghiệp vụ do task nghiệp vụ có ngày phát hành hứa với các bên kinh doanh, nếu phát sinh khó khăn làm chậm deadline thì những người phụ trách có thể điều phối thêm thành viên để kịp deadline

### 2. Team DEV

| Team | Công việc tuần này | Điểm vướng mắc | Kế hoạch tuần tới | Dự kiến hoàn thành | Ghi chú |
|---|---|---|---|---|---|
| **Team Thông** | Đã giao tuần trước: Kiểm kê kho — Review kỹ thuật và tiếp nhận chỉnh sửa theo ý kiến phản hồi kinh doanh → 100%; Phân bổ lô khi không thay đổi số lượng tồn → 100% (1/10 - 9/10); Báo cáo xuất nhập tồn kho theo lô → 100% (2/10 - 8/10); Update hàng loạt sản phẩm màn bán hàng → 100% (6/10 - 9/10); Search ELK điều chỉnh api bên phải màn bán hàng + Mobile → 100%.<br>TechDebt: Lên kế hoạch và triển khai chuyển kho sang template project mới (30%); Tối ưu giao dịch kho theo sản phẩm → Done; Tối ưu check sản phẩm đã phát sinh giao dịch kho hay chưa → Done.<br>Tester: các công việc theo task trên; Viết tài liệu hướng dẫn kiểm kê kho; Retest lấy số lượng khả dụng Combo; Test bổ sung giá bán sau thuế tại màn hình sản phẩm (Mobile); Phản hồi nghiệp vụ — Import biến thể, Tích hợp Icheck | | Chuyển kho sang Template Project; Nghiệp vụ Tích hợp Icheck; Import sản phẩm biến thể | | |
| **Team Thoại** | Chức năng: Làm nốt csdl dược → **Done**, chờ đẩy; Chức năng gửi thông báo cảnh báo hóa đơn → **Pending**, chờ BA sửa nghiệp vụ rồi triển khai tiếp; Tách API cho màn cấu hình (Sản phẩm, Bán hàng, Nhật ký): **Pending** do Huân gặp tai nạn, chưa test được, mới có test-case thôi; Hóa đơn tự động: **Pending** do luồng tự động từ EB call sang vẫn lỗi, chưa test được; Hóa đơn thay thế vte: **Done**, đã triển khai **PROD**; Code chức năng trả hàng cho loại hình hóa đơn VTE: 90%; Thêm giao diện quản lý đơn hàng offline màn ADMIN.<br>Tối ưu: Triển khai JumpServer phân quyền truy cập, cấu hình hạ tầng thêm auth service app vào config-server: **Done**, đã triển khai **PROD**; Thêm các metrics gateway theo dõi lưu lượng truy cập, tỉ lệ lỗi, latency, top 10 công ty sử dụng nhiều/chậm; Chuyển đổi luồng thay thế hóa đơn kafka invoice gas: Done → đã triển khai **PROD**; Lỗi deadlock khi cập nhật hóa đơn xăng dầu dùng VTE: **Pending**, chưa đẩy được do DEV merge nhầm vào phần trả hàng VTE và làm dở; Thêm api lấy cấu hình công ty tập trung thông qua account service: **Done TEST** chờ triển khai PROD; Check lỗi deadlock update notification: **Done TEST**, chờ triển khai PROD; Tối ưu lại luồng check trùng, sinh cấu hình mặc định khi đăng ký tài khoản (user-completion): đã đẩy test; Viết testcase auto test cho phần thêm mới khách hàng, tìm kiếm hóa đơn | | Triển khai chức năng CSDL Dược lên PROD; Triển khai chức năng đồng bộ hóa đơn mua vào tự động; Hoàn thành tính năng trả hàng cho hóa đơn VTE; Triển khai các task tối ưu đang chờ đẩy PROD; Chạy sprint tiếp theo của tách domain account với nhóm API về quản lý thông tin Company, Company owner | | |
| **Team Cương** | Chức năng: BE cho bán hàng offline - done; Thêm cột mac cho bảng print_config dùng cho cấu hình in mobile - done; Cấu hình redis cho gas - done; Sửa lại giao diện nguồn tiền - done; Báo cáo tối ưu database - R&D; Triển khai es cho import - đang test | | Triển khai es cho import bill; Triển khai service bill; BE cho bán hàng offline web, admin; Tối ưu tìm kiếm các chứng từ hóa đơn, đơn hàng, kho; Báo cáo kiến trúc mới của đơn hàng; Tích hợp build outbox, rollback check tồn khi bán hàng với service kho | | |
| **Team Hiếu** | Ghép cặp sản phẩm combo (70%): Sửa lỗi ghép cặp combo có sản phẩm tuỳ chọn (EPB-22531); còn tồn 11 case fail, 1 case chưa test trên tổng 43 case. Xuất hoá đơn theo cấu hình combo (70%): Xuất hoá đơn không lấy được số lượng của sản phẩm chính (EPB-22546); còn tồn 14 case chưa test trên tổng 25 case. Đơn vị vận chuyển SPX (50%): sửa UI kết nối tài khoản, giới hạn liên kết 1-1 với chi nhánh/công ty, gạch phân cách tiêu đề/nội dung, sai text validate popup, không hiển thị trường Use Secret (EPB-22575, 22579, 22580, 22582, 22598). Đơn vị vận chuyển GHN (50%): list chi nhánh bị lấp nội dung (EPB-22591) | Màn bán hàng chọn giao vận chuyển tích hợp với nhiều đơn vị vận chuyển làm tăng logic xử lý không đồng nhất. Ví dụ GoShip sử dụng địa chỉ cấp 3 còn SPX, GHN sử dụng địa chỉ cấp 2 | Lên kế hoạch đánh giá hỏi AI lỗi (15/10): Đánh giá domain triển khai bao nhiêu lỗi (12/10); Đánh giá độ phức tạp xử lý lỗi (13/10). Tối ưu triển khai dashboard toàn bộ khách hàng gói TMĐT (12/10). Triển khai production ghép cặp sản phẩm combo (15/10): demo trước triển khai (12/10). Triển khai production đơn vị vận chuyển (13/10): gửi review code (12/10) | | Để đảm bảo tiến độ 13/10 triển khai production, xin OT cho 2 thành viên (1 dev, 1 tester) trong 4 tiếng để hoàn thiện logic xử lý màn bán hàng |
| **Team Lợi** | Tiếp nhận phần Shopee Food; Nhật ký truy cập cho các thao tác nhiều bản ghi — Xóa nhiều, Hủy nhiều, Import (làm cho phần Kho, đã test xong hết các phần, sẵn sàng đẩy); Khách sạn: Chức năng Đổi phòng, Ghép đoàn (done 100%); Thêm pttt cho sổ s1a (dev-test đã xong cho web, đang test nốt cho webview); In tạm tính cho các loại hình (trừ f&b và Bán lẻ) (dev xong, test được 40%); Giao diện bán hàng mới (đang dev 30%, 15/42 checklist, tính đến sáng t6) | | Hoàn thiện phần In tạm tính; Đẩy pttt cho sổ s1a; Hoàn thiện phần giao diện bán hàng mới; Báo test được phần shopee food; Cho start trước phần BE của nghiệp vụ Bếp mới | | |
| **Team Luân** | Nghiên cứu hiện tượng full RAM trên cụm Always On và đề xuất mở rộng giám sát bộ nhớ trong project database-monitor: Đánh giá hiện trạng các memory topics và xác định mắt xích thiếu để tìm nguyên nhân gốc → **Done**; Nghiên cứu cơ chế phân bổ Buffer Pool theo Table/Index & Hiện tượng Plan Cache Bloat → **Done**; Giả lập kịch bản nghẽn RAM và tối ưu script truy vấn Buffer Pool an toàn → **Done**; Tích hợp monitor dữ liệu RAM phân bổ vào Layer 1, Layer 2 và Layer 3 trong project database-monitor → **80%**.<br>Tool Quản lý việc merge PullRequest sử dụng sonar + AI review: Nghiên cứu về verify code, import sonar community và tool check pr → **Done**; Phát triển rules thành bộ skill/hook → **Done**; Tích hợp sonarqube scan theo pullrequest, tham khảo plugin github repo → **60%** | | | | |
| **Mobile** | Build store voucher v2; Offline mode; Sửa các lỗi quản lý nguồn tiền; Thêm phần NFC cho vay vốn TNex; Cập nhật in barcode sản phẩm; Phòng bàn khách sạn; Thêm lý do thay thế điều chỉnh hóa đơn | Voucher v2 trong quá trình release vẫn còn đang lỗi nên cần build lại | Release voucher v2; Build store QR order; Build sửa lỗi in; Start liên kết giao hàng nhanh | | |

### 3. Tình hình lỗi và yêu cầu hỗ trợ

1. Lỗi defect: **15 lỗi/21 lỗi trong tháng 10** (tỉ lệ task Jira: 2.5%)
   - Lỗi defect nghiêm trọng: insert thêm invoice_type ở DB nên khách không login được (1 lỗi) → đã fix; Lỗi chức năng phòng bàn (2 lỗi) → đã fix; Lỗi nguồn tiền (1 lỗi) → đã fix; không sinh task_log cho bill_completion với invoice_completion → đã fix

2. Lỗi support: **171 case/296 case trong tháng**
   - Squad Bán hàng: 35 case
   - Squad Hậu bán hàng: 39 case (lỗi defect: 2 case, tỉ lệ tổng toàn squad: 3,0%)
   - Squad khách hàng: 42 case (lỗi defect: 2 case, tỉ lệ tổng toàn squad: 3,8%)
   - Squad Sản phẩm: 16 case (lỗi defect: 2 case, tỉ lệ tổng toàn squad: 5,4%)
   - Squad tích hợp: 31 case
   - Lỗi defect support: Báo cáo doanh thu liên quan đến nguồn tiền: 14 case; Lỗi sổ S2A: 22 case; Lỗi in bill: 7 case; Lỗi khách login không được báo Loại hình kinh doanh không tồn tại: 6 case → đã fix; không sinh task_log cho bill_completion với invoice_completion → đã fix

3. Auto Test: Automation API Postman — Viết API cho luồng kho. UI: Chức năng Bán hàng cho sản phẩm có lô; Chức năng Khách hàng; Chức năng Sàn TMĐT.

---

## Tuần 12/10-17/10/2026

### 1. Team BA

| Người | Công việc tuần này | Ghi chú | Kế hoạch tuần tới | Dự kiến hoàn thành | Ghi chú |
|---|---|---|---|---|---|
| **Huệ Linh** | Tài liệu check tạo đơn hàng cho các loại hình | Đã hoàn thành - team Cương | Rà soát và tối ưu lại cơ chế Phân quyền & Vai trò người dùng | 21/10 | |
| | Cải tiến lại voucher | Hoàn thành được 50% - team Cương | Cơ chế thêm nhanh số imei/serial (EPB-22743) | 23/10 | |
| **Trung** | [Performance] Tối ưu hóa cơ chế kiểm tra chứng từ ràng buộc khi xóa Dữ liệu Danh mục | Đã hoàn thành - team Cương, Thông, Thoại | Chức năng tính hoa hồng cho nhân viên spa/nail | 23/10 | |
| | Chatbot - Tổng hợp message lỗi TMĐT và sản phẩm cho DXT | Đã hoàn thành - team Hiếu | | | |
| **Huyền** | Phase 2 ShopeeFood: Tiếp nhận và xử lý đơn hàng | Đã hoàn thành được 80% - còn phần cấu hình mai sẽ xong nốt | Phase 3 Shopee Food: Ghi nhận Tài chính & Kho | 23/10 | |
| | | | Phân quyền các chức năng đối tác tích hợp | 30/10 | |
| **Trang** | In bếp phase 2 với phần đặt bàn cải tiến thêm sau hôm demo | Đã hoàn thành - team Lợi | Phase 2 In & Bếp | | Nghỉ 2 hôm 20,21/10 |
| **Hạnh** | Cập nhật lại nhóm ngành nghề tính thuế mới | Đã hoàn thành - Team Lợi | Hoàn thiện Tờ khai thuế năm cho HKD dưới 1 tỷ | 17/10 | |
| | Tờ khai thuế năm cho HKD dưới 1 tỷ | 80% | Bổ sung thêm thông tin cho sổ S1a và S2a theo quy định mới | 22/10 | |
| **Giang** | Làm rõ các mã JIRA | Đã hoàn thành | Tiếp tục kế hoạch như tuần trước | | |
| | Nghiên cứu cách sử dụng skill AI; [Bán hàng] Sắp xếp danh sách sản phẩm theo số lượng tồn kho | Đang thực hiện | | | |

### 2. Team DEV

| Team | Công việc tuần này | Điểm vướng mắc | Kế hoạch tuần tới | Dự kiến hoàn thành | Ghi chú |
|---|---|---|---|---|---|
| **Team Thông** | Setup + Báo cáo performance test api lấy danh sách sản phẩm, phát sinh thêm Task: Tạo Api riêng cho Mobile để theo dõi; 1 task Tối ưu response. Đẩy kiểm kê kho lên Prod + hotfix lỗi kiểm kê kho: cho phép nhập giá âm. Chuyển kho sang template mới (80%): báo test base, luồng phiếu kho. Fixbug FE phân bổ lô phần Biến thể → Done. Fixbug lỗi nhập kho hiển thị sai tên khách hàng → Done. Fixbug báo cáo xuất nhập tồn kho: lỗi sắp xếp theo ngày tạo phiếu → Done. Fixbug api mới danh sách sản phẩm màn bán hàng: lỗi thiếu đơn vị quy đổi và thông tin đánh dấu sản phẩm thuốc → Done. Tích hợp Icheck: BE: 50%, FE: 20%, Mobile: 10% (15/10 - 26/10). Check lại kiểm kê kho trên prod → Đã báo BA mở full các công ty. Viết test-case cho chức năng tích hợp Icheck | | Tích hợp Icheck (26/10); Chuyển kho sang template mới: test, fix bug và triển khai (23/10) → Triển khai phân bổ lô khi không thay đổi số lượng tồn (23/10); Test performance api lấy danh sách sản phẩm (2 đầu api cũ và mới) ở 2 khía cạnh (22/10): theo cơ chế call tuần tự theo page (mong muốn tìm page size lý tưởng nhất) và theo cơ chế call full (mong muốn đánh giá hiệu năng, mức độ ảnh hưởng) | | |
| **Team Thoại** | Chức năng: Triển khai CSDL Dược lên môi trường **PROD**; Chức năng gửi thông báo cảnh báo hóa đơn → **Done test**, dự kiến 17/10 đẩy BE lên trước; Tách API cho màn cấu hình (bắt đầu 14/10): **Đang test**; Hóa đơn tự động: **Pending** do bên EB báo lỗi call sang POS 403 ở luồng callback hóa đơn về, chưa thấy bên EB phản hồi lại; Trả hàng (hóa đơn điều chỉnh) cho VTE (bắt đầu 09/10): **Done test** → **Dự kiến 17/10 đẩy PROD**; Thêm giao diện quản lý đơn hàng offline màn ADMIN: **code 90%, pending** chờ BE bàn giao API; Sửa lại phần phân quyền ADMIN: **dự kiến 17/10 đẩy PROD**; Thêm API quét NFC cho chức năng vay vốn: **code 100%**, đã bàn giao API cho mobile; Thêm luồng tự động check trạng thái hóa đơn cuối ngày cho toàn bộ công ty (bắt đầu 13/10, code xong, đang review, dự kiến 19/10 đẩy PROD); Xóa dữ liệu chi nhánh (bắt đầu từ 09/10): còn màn lịch sử FE chưa xong, còn lại test done.<br>Tối ưu: Lỗi deadlock khi cập nhật hóa đơn xăng dầu dùng VTE: dự kiến đẩy cùng chức năng trả hàng VTE (17/10); Lỗi deadlock update notification và tối ưu truy vấn lấy danh sách thông báo, đếm số lượng thông báo: đã triển khai PROD; Tối ưu lại luồng check trùng, sinh cấu hình mặc định khi đăng ký tài khoản: đã triển khai PROD; Viết testcase auto test cho phần thêm mới khách hàng, tìm kiếm hóa đơn; Thêm cấu hình hỗ trợ lưu log XML hóa đơn với thời gian lâu hơn (6 tháng tới 1 năm): code xong, đang test 82, theo dõi thêm | | Hoàn thành tách API màn cấu hình cho Sản phẩm, Bán Hàng, Nhật ký: Deadline 21/10; Hóa đơn tự động: nếu EB hết lỗi dự kiến 23/10 hoàn thành; Thêm giao diện quản lý đơn hàng offline màn ADMIN: phụ thuộc API backend team Cương; Thêm API quét NFC cho chức năng vay vốn: phụ thuộc tiến độ mobile; Xóa dữ liệu chi nhánh: Deadline 21/10; Chạy Sprint tách domain account: hoàn thành sơ bộ các API độc lập của domain account (khoảng 150 API chắc chắn, hơn 40 API cần xác định lại phạm vi): Deadline 31/10 | | |
| **Team Cương** | Chức năng: Tối ưu lại màn search bán hàng - 50%; API chức năng offline web - 50%; Tích hợp build outbox tại luồng bán hàng và sau bán hàng (70%); Tích hợp luồng xử lý imei_reference (80%); Tích hợp luồng rollback check tồn khi bán hàng (done); Sửa validate giao diện kết nối cổng thanh toán | | Tối ưu lại màn search bán hàng - 50% (05/11); API chức năng offline web - 50% (22/10) | | |
| **Team Hiếu** | Lên kế hoạch đánh giá hỏi AI lỗi (100%): Đánh giá domain triển khai bao nhiêu lỗi; Đánh giá độ phức tạp xử lý lỗi. Tối ưu triển khai dashboard toàn bộ khách hàng gói TMĐT (100%). Triển khai production ghép cặp sản phẩm combo (100%): demo trước triển khai. Triển khai production đơn vị vận chuyển (100%): gửi review code | | Triển khai chatbot hỏi lỗi AI Deadline (31/10); Lên kế hoạch triển khai đơn hoàn cho đơn vị vận chuyển Deadline (19/10); Lên kế hoạch triển khai trừ tồn kho ver 1 Deadline (cần chốt với bên Thông) | | |
| **Team Lợi** | In tạm tính (test 70%); Đẩy pttt cho sổ s1a; Giao diện bán hàng mới (80%, xong theo checklist, cần design lại phần giao diện sp và topping, design xong sẽ sửa tiếp); Shopee food: báo test phần ghép sản phẩm (giả lập connect được, ghép được sản phẩm cơ bản, đăng món lên SPF được); Bếp mới: đã báo test và test màn KVCB, đang dev BE màn Bếp; Xong phần refactor lấy dữ liệu cho tờ khai thuế | | Done test In tạm tính (21/10); Done test Giao diện mới (21/10); ShopeeFood: done phase sản phẩm (20/10), báo test phase đơn hàng (22/10); Bếp mới: báo test màn Bếp, thêm món, hủy món được | | |
| **Team Luân** | Thêm monitor theo dõi phân mảnh dữ liệu (internal, external) → Done; Thêm màn đo capture cho từng query (theo dõi cpu, ram, index, partition đẩy lên ram, data đọc từ disk...) → Done; Đo đạc lab các case nén page, rebuild lại những partition phân mảnh → lên plan triển khai hệ thống thật → 80%; Pipeline jenkins, connect bitbucket mục đích scan sonar với mọi repo bitbucket → Done; Skill/hook tương thích với mọi AI Agents hiện nay với rule code gen hạn chế Sonar Issues nhất có thể với mọi repo → 80%; Lab và upgrade time scan pipelines → Done | | Tìm kiếm công cụ triển khai giám sát Service Map; resource governor với cdc; Kế hoạch triển khai nén partition + rebuild index flag (17/10); Skill/hook (17/10) | | |
| **Mobile** | Build v5.10.1 (Sửa lỗi in Usb, Api sản phẩm cho bán hàng mới); Cập nhật build lại voucher v2; Cập nhật demo offline; Tối ưu hiệu năng thao tác bán hàng; 1 số task nhỏ khác | Do voucher còn nhiều lỗi và đến cuối tuần mới xong nên đẩy release sang đầu tuần sau | Release voucher v2; Release offline mode; Release QR order + thông báo ngoài app; Start liên kết shopee food; Icheck | 19/10, 21/10, 23/10 | |

### 3. Tình hình lỗi và yêu cầu hỗ trợ

1. Lỗi defect: **16 lỗi** (tỉ lệ: 3,9%)
   - Đơn vị vận chuyển (3 lỗi) (task mới)
   - Dược (3 lỗi) (task mới)

2. Lỗi Support: **125 case** (tỉ lệ hoàn thành: 80,6%). Lỗi defect: 4 lỗi (3,2%)
   - Squad Bán hàng: 28 case
   - Squad hậu bán hàng: 35 case
   - Squad Khách hàng: 18 case
   - Squad Sản phẩm: 29 case
   - Squad Tích hợp: 19 case
   - Case support: Số S2A: 26 case; Lỗi hệ thống update Sản phẩm Dược: 1 case; Lỗi lấy danh sách sản phẩm bị thiếu sp (liên quan đến Dược): 2 case; Lỗi sửa tên khách hàng nhưng phiếu xuất nhập kho không cập nhật theo (3 case); Lỗi sai đơn vị tính của sản phẩm

3. Automation Testing
   - Auto API: Đã triển khai auto API và Auto UI cho team test (thứ 4). Thứ 5: Hóa đơn: 2 case; Bán hàng: 1 case
   - Auto UI: Thêm mới khách hàng; Trả hàng

---

## Tuần 19/10-23/10/2026

### 1. Team BA

*(Lưu ý: file nguồn có một hình ảnh đính kèm — `image-2026-10-23_8-34-29.png` — không chuyển được sang văn bản, không nằm trong bản tổng hợp này.)*

| Người | Báo cáo tuần trước | Công việc tuần này | Ghi chú | Kế hoạch tuần tới | Dự kiến hoàn thành | Ghi chú |
|---|---|---|---|---|---|---|
| **Trang** | | Phase 2 In & Bếp | Nghỉ 2 hôm 20,21/10, vẫn dừng ở GPSB | Phase 2 In & Bếp | 31/10 | |
| **Huyền** | | Web - Phase 3 SPF | Lợi - Thứ 3 | Ahamove | 28/10 | Nghỉ 26-27/10 |
| | | Mô tả Màn Tích hợp đối tác (Phân quyền + Chức năng) | Lợi - Thứ 5 | VNPost | 29/10 | |
| | | Hoàn hủy Viettel Post | Hiếu - Thứ 5 | Mobile - 4 ĐVVC (Hoàn thiện nốt); Bổ sung Ahamove + VNPost | 30/10 | |
| | | Mobile - Phase 2 + Phase 3 SPF | a Tùng - Thứ 3 | Báo cáo doanh thu đa chi nhánh | 4/11 | |
| | | Mobile - 4 ĐVVC (Hoàn thiện 80%) | | | | |
| **Trung** | | Tính hoa hồng cho nhân viên | | Tích hợp GS1 | 28/10 | |
| | | Gộp sản phẩm liên quan vào sản phẩm cha ở Màn bán hàng | Thông - Thứ 6 | Tích hợp HRM (Lấy danh sách nhân viên từ HRM về + đẩy hoa hồng từ pos sang HRM) | 31/10 | |
| | | Tối ưu giao diện màn bán hàng | | [Trang chủ] Phân quyền ẩn/hiện doanh thu đối với tài khoản nhân viên | 26/10 | |
| **Giang** | | Sắp xếp sản phẩm theo tồn ở Màn bán hàng | Thông - Thứ 5 | [Cấu hình/Bán hàng] Cho phép KH tự bật chế độ bán nhiều hàng hóa – Dịch vụ vận chuyển (EPM-4161) | 31/10 | |
| **Huệ Linh** | | Thêm nhanh số imei/serial | Thông - Thứ 2 | Tiếp tục làm phần cơ chế phân quyền | 26/10 | |
| | | Import nhập kho thêm thuế + giá | Thông - Thứ 3 | Cải thiện chức năng đồng bộ hóa đơn mua vào | 31/10 | |
| | | Rà soát lại cơ chế phân quyền mới làm được 60%. → Phần này hiện tại nó đang chồng chéo quá nên phân tích lâu | | Rà soát lại lỗi hóa đơn để lên nghiệp vụ | 28/10 | |
| **Chị Hạnh** | | Tờ khai thuế năm cho HKD dưới 1 tỷ; Bổ sung thêm thông tin cho sổ S1a và S2a theo quy định mới | | Tích hợp Momo | Chờ các bên cập nhật thông tin | |

### 2. Team DEV

| Team | Công việc tuần này | Điểm vướng mắc | Kế hoạch tuần tới | Dự kiến hoàn thành | Ghi chú |
|---|---|---|---|---|---|
| **Team Thông** | Chuyển kho sang Template Project (đã chuyển xong, đang đợi server để triển khai); Nghiệp vụ Tích hợp Icheck: test Web (80%) + Mobile (60%), có sửa đổi luồng lưu nhiều sản phẩm khi quét nhanh barcode; Lỗi lệch đơn vị tính sản phẩm: đã viết xong code refactor data; Báo cáo performance test: đã gửi api lấy danh sách sản phẩm màn bán hàng theo cách call tuần tự, còn call lấy hết sản phẩm thì đợi các deploy lại code; Import phiếu kho thêm giảm giá, thuế suất: Test 70%; Fixbug lỗi mất batch_detail (do sản phẩm có lô nhưng Mobile không gửi lên thông tin lô); Fixbug xuất Excel sản phẩm lỗi không xuất theo các điều kiện đã lọc; Fixbug lỗi tìm kiếm tên sản phẩm màn báo cáo; Fixbug tính sai tiền hàng khi phiếu xuất kho có chiết khấu; Sửa UI giá trị nhóm ngành tính thuế trong bộ lọc màn danh sách sản phẩm | | Báo cáo performance test: cho cách thức lấy toàn bộ sản phẩm (28/10); Fix phần dược liên quan đến phiếu kho (deadline dự kiến: 2/11); Làm chức năng thêm nhanh Imei (deadline dự kiến: 30/10); Triển khai kho (27/10); Fixbug, test, triển khai Tích hợp Icheck (27/10); Refactor data lệch đơn vị tính (27/10); Sắp xếp sản phẩm theo số lượng tồn ở màn bán hàng (deadline dự kiến: 29/10) | | |
| **Team Thoại** | Chức năng gửi thông báo cảnh báo hóa đơn → **Pending do sự cố Hóa đơn nên chưa đẩy**; Tách API cho màn cấu hình (bắt đầu 14/10): **DONE test, chờ đẩy PROD**; Hóa đơn tự động (từ 02/10): đã thông luồng DEV, đang chờ lấy dữ liệu test của khách để check thử; Trả hàng (hóa đơn điều chỉnh) cho VTE (bắt đầu 09/10): **Đã triển khai PROD**; Thêm giao diện quản lý đơn hàng offline màn ADMIN: xong code; Sửa lại phần phân quyền ADMIN: **Đã triển khai PROD**; Thêm API quét NFC cho chức năng vay vốn (bắt đầu 12/10): test 80% cho mobile; Thêm luồng tự động check trạng thái hóa đơn cuối ngày: **Đã triển khai PROD**; Xóa dữ liệu chi nhánh (bắt đầu từ 09/10): chờ đẩy PROD; Chạy Sprint tách domain Account (bắt đầu 19/10, deadline 31/10): code 80%, test 20%.<br>Tối ưu: Lỗi deadlock khi cập nhật hóa đơn xăng dầu dùng VTE: đã triển khai PROD (cùng chức năng trả hàng); Viết testcase auto test cho phần thêm mới khách hàng, tìm kiếm hóa đơn: auto giao diện tìm kiếm hóa đơn done, thêm mới KH mới được 50%, hiện đang pending auto để test migrate | | Triển khai chức năng cảnh báo hóa đơn lỗi, chưa phát hành (27/10); Triển khai phần tách API cấu hình (27/10); Triển khai tính năng đồng bộ thuế tự động (30/10); Sửa lỗi phân quyền màn ADMIN (30/10); Sửa giao diện, tối ưu chức năng thống kê cảnh báo hóa đơn màn ADMIN (30/10); Triển khai chức năng vay vốn — API backend (28/10); Triển khai tính năng xóa dữ liệu chi nhánh (27/10); Tiếp tục chạy sprint tách domain account (31/10); Nghiên cứu triển khai tính năng tự động check trạng thái hóa đơn liên tục cho các hóa đơn đã phát hành (31/10) | | |
| **Team Cương** | Triển khai CKTM - done; Triển khai elastic search cho search màn bán hàng, import đơn hàng dự kiến cuối tháng 10 đẩy trước cho import; Nhận bàn giao BE đa hình thức thanh toán a Luân con, fix lỗi nguồn tiền - done; Thêm cột viet qr cho mẫu in mobile - deadline 27/10; Tích hợp build outbox tại luồng bán hàng và sau bán hàng - done; Tích hợp luồng xử lý imei_reference - done; Tích hợp luồng rollback check tồn khi bán hàng - done; Hotfix đẩy ctkm - done; Hotfix trả hàng bị sai số lượng - done; Hotfix sửa số lượng sản phẩm bị hủy khi nhập 0 - done; Fix voucher sai payload value và get sai api khách hàng - done; Fix không hiển thị nhóm sản phẩm - done; Fix validate cho topping bắt buộc - done; Chặn thanh toán và hiển thị cảnh báo khi tài khoản khách thiếu thông tin cấu hình hóa đơn điện tử - deadline 26/10; Offline mode bán hàng/admin — tester bắt đầu test, hiện tại vẫn đúng deadline; Base track loại hình kinh doanh F&B theo kiến trúc mới của API tạo đơn - done | | Triển khai elastic search cho search màn bán hàng, import đơn hàng dự kiến cuối tháng 10 đẩy trước cho import; Fix bug offline; Cải tiến voucher theo nghiệp vụ chị Linh mới nhận được hôm nay | | |
| **Team Hiếu** | Tài liệu lỗi domain TMĐT gửi cho bên DXTech nạp dữ liệu 100%. Kế hoạch triển khai đơn hoàn cho đơn vị vận chuyển Deadline: 20/11 (Màn quản lý vận đơn, Chi tiết vận đơn, Màn quản lý vận đơn hoàn, Chi tiết vận đơn hoàn, Màn xác nhận nhận hàng). Trừ tồn kho ver 1 Deadline: 15/11 (trừ tồn với sản phẩm biến thể, không biến thể, combo; cộng tồn hoàn hàng) | VNPOST chưa cung cấp tài liệu API | Triển khai chatbot hỏi lỗi AI Deadline (31/10); dev màn quản lý vận đơn, chi tiết vận đơn (28/10); dev trừ tồn kho sản phẩm biến thể, không biến thể (28/10); Triển khai kết nối Ahamove (31/10); Triển khai kết nối VNPOST (31/10) | | |
| **Team Lợi** | Done test In tạm tính (21/10) → đúng deadline; Giao diện mới (dự kiến 21/10 xong) → chưa xong do còn sửa thêm design; ShopeeFood: done phase sản phẩm (20/10), báo test phase đơn hàng (22/10) → đúng deadline; Bếp mới: báo test màn Bếp, thêm món, hủy món được → đúng deadline, đã báo test 22/10; Ngành nghề tính thuế mới theo thông tư 50 → done → sang tháng đẩy; Popup cảnh báo khi chưa chọn ngành nghề tính thuế đủ cho all sản phẩm → Done | | Hoàn thiện Giao diện mới; Hoàn thành phase 2 của ShopeeFood (27/10); Bếp mới: done test, chuyển qua test UAT (30/10); Làm phase 3 của ShopeeFood (báo test chiều 29/10); Làm nghiệp vụ tờ khai thuế theo năm (khá phức tạp, dự kiến làm sau phase SPF, chưa đặt deadline) | | |
| **Team Luân** | | | | | |
| **Mobile** | Release V5.10.2 & v5.10.3: Cập nhật và cải tiến tính năng khuyến mại; Bổ sung giá bán sau thuế tại màn hình sản phẩm; Khắc phục lỗi nguồn tiền; Cập nhật giao diện cấu hình tài khoản hóa đơn điện tử; Cập nhật chức năng in mã vạch sản phẩm; Sửa lỗi in tem; Sửa các lỗi khác. Shopee food: V1 sang đầu tuần build test, V2 xong UI. Icheck test done bán hàng, màn sản phẩm nhanh (80%). Tối ưu máy 2 màn hình (Đang test) | | Release Offline mode; Release Qr order, thông báo; Demo tối ưu 2 màn hình | Offline mode 27/10; Tối ưu 2 màn hình 26/10 | |

### 3. Tình hình lỗi và yêu cầu hỗ trợ

- Lỗi defect (12 lỗi) 1.1% toàn task Jira (tuần trước 17 lỗi). Hotfix CTKM 5 lỗi voucher + Lỗi tạo CTKM không áp dụng được cho khách. *(có 1 hình ảnh đính kèm minh họa, không chuyển được sang văn bản)*
- Lỗi support: **140 case** (tỉ lệ hoàn thành 78,8%). Lỗi defect: 3 lỗi (chiếm 2,2%)
  - Squad Bán hàng: 59 case
  - Squad Khách hàng: 27 case
  - Squad Hậu bán hàng: 24 case
  - Squad tích hợp: 18 case
  - Squad Sản phẩm: 17 case
  - Lỗi: Bán hàng nhập số lượng nhỏ hơn 1 (0,5) bị xóa khỏi giỏ hàng (6 case) → đã fix; Bán hàng lệch 1 đồng tiền thuế (5 case) → đã fix; Số S2A (7 case) giảm so với tuần trước (26 case); Không xem được hóa đơn trên mobile (4 case) → đã fix; Mất lô sản phẩm (lỗi tiếp diễn) → đang fix (2 case)
  - Lỗi kinh điển: Bán hàng_Sai số liệu/lệch không khớp (tăng 75%): lệch 1 đồng tiền thuế; Đơn hàng_Không lưu không tạo được (tăng 400%): case hỗ trợ nhờ xóa đơn hàng
- Automation Testing: Đã chạy auto của EASYBOOK — chạy được function "Tạo sản phẩm cho icheck". Kết nối: Bitbucket, Confluence — chạy được 82 case test (pass: 35 case, fail: 26 case, 19 chạy tay), 17 bug note. Test UI và API. Yêu cầu: tài liệu nghiệp vụ phải rõ ràng và chuẩn, code mới được đẩy lên. Bất cập: Setup lâu, nhiều bước và nhiều người xài Claude sẽ hết token nhanh. Ưu điểm: Bắt được bug code và bắt được các case liên quan có thể tester bỏ qua. Có thể triển khai chạy tốt hơn.

---

## Tuần 26/10-31/10/2026

### 1. Team BA

*(Lưu ý: file nguồn có một hình ảnh đính kèm — `image-2026-10-30_13-41-27.png` — không chuyển được sang văn bản.)*

| Người | Công việc tuần này | Ghi chú | Kế hoạch tuần tới | Dự kiến hoàn thành | Ghi chú |
|---|---|---|---|---|---|
| **Trang** | Phase 2 In & Bếp | Nghỉ 1.5 ngày, Chuẩn bị họp chốt luồng với squad | Phase 2 In & Bếp | 06/11 | |
| **Huyền** | (WEB) 4 tài liệu cho 4 ĐVVC | 28/10 | Xanh SM Express | 2/11 | |
| | (WEB) Bổ sung các nghiệp vụ thiếu của Viettel Post (Tạo đơn, hoàn hủy, đối soát) | 29/10 | Be Food | 4/11 | |
| | (MOBILE) 8 tài liệu cho 8 ĐVVC | 30/10 | | | |
| | Báo cáo doanh thu đa chi nhánh | 31/10 | | | |
| **Trung** | Tích hợp GS1 | 28/10 | Tích hợp HRM (Lấy danh sách nhân viên từ HRM về + đẩy hoa hồng từ pos sang HRM) | 04/11 | |
| | Tích hợp HRM (50%) | Đang trao đổi lại với kinh doanh và team HRM | Bổ sung chức năng thêm nhanh từ kho iCheck/GS1 ở màn Nhập kho | 06/11 | |
| | | | Phase 3 Bếp | 13/11 | |
| **Huệ Linh** | Rà soát và tối ưu lại cơ chế phân quyền | 26/10 | Làm lại quản lý ca theo yêu cầu khách hàng | 04/11 | |
| | Cảnh báo hóa đơn, chặn bán hàng thiếu cấu hình, thống kê hóa đơn dashboard | 27/10 | Mô hình hóa luồng tổng quan của pos để các bạn BA mới xem được rõ ràng (nợ task của c Hồng Đồng nên giờ mới start) | 06/11 | |
| | Quản lý theo dõi hóa đơn màn Admin | 29/10 | | | |
| | Sửa lại dashboard màn trang chủ | 30/10 | | | |
| | Nâng cấp chức năng hóa đơn mua vào từ thuế | 31/10 | | | |
| **Chị Hạnh** | [Trang chủ] Phân quyền ẩn/hiện doanh thu đối với tài khoản nhân viên | 26/10 | | | |
| | Momo | Vẫn đang trao đổi | | | |

### 2. Team DEV

| Team | Công việc tuần này | Điểm vướng mắc | Kế hoạch tuần tới | Dự kiến hoàn thành | Ghi chú |
|---|---|---|---|---|---|
| **Team Thông** | Import phiếu kho thêm giảm giá, thuế suất → Done (từ 26/10); Báo cáo performance test api lấy danh sách sản phẩm màn bán hàng (lấy full sản phẩm) → Done; Fix phần dược liên quan đến phiếu kho (từ 28/10) → Dev 80%; Làm chức năng thêm nhanh Imei (từ 27/10) → Dev 100% + test 50% (do dev nghỉ 28/10); Triển khai kho → Đã triển khai production với công ty Test; Fixbug, test, triển khai Tích hợp Icheck → Done; Refactor data lệch đơn vị tính → Chạy được 1/2 lỗi; Sắp xếp sản phẩm theo số lượng tồn ở màn bán hàng (từ 28/10) → Test 60%; Fix lỗi cập nhật không cập nhật update_time (26/10) → Done | | Fix phần dược liên quan đến phiếu kho (deadline dự kiến: 3/11); Tích hợp Gs1 (deadline dự kiến: 6/11); Sửa giao diện màn hình trang chủ (deadline dự kiến: 9/11) | | |
| **Team Thoại** | Chức năng gửi thông báo cảnh báo hóa đơn → **đã triển khai PROD**; Hóa đơn tự động (từ 02/10): đã thông luồng DEV, đang chờ lấy dữ liệu test của khách; Thêm API quét NFC cho chức năng vay vốn (bắt đầu 12/10): **DONE test, chưa đẩy**; Xóa dữ liệu chi nhánh (bắt đầu từ 09/10): **Chờ đẩy PROD** do thay đổi nghiệp vụ một chút, chưa review lại; Chạy Sprint tách domain Account (bắt đầu 19/10, deadline 31/10): code 90%, test 80%, pending do phát sinh công việc Hóa đơn; Thêm tính năng thống kê tình trạng hóa đơn: code xong, đang test dự kiến 31/10 đẩy PROD.<br>Tối ưu: Sửa lại màn cảnh báo hóa đơn ADMIN: code 90% | | Tiếp tục chạy sprint tách domain account; Triển khai tính năng thống kê tình trạng hóa đơn; Triển khai tính năng xóa dữ liệu chi nhánh, API vay vốn; Nghiên cứu tính năng check trạng thái hóa đơn liên tục; Lên kế hoạch gộp service invoice consumer → một đầu mối duy nhất để đảm bảo kiểm soát nghiệp vụ và logic đồng bộ bảng thống kê trạng thái hóa đơn không bị miss case | | |
| **Team Cương** | Fix bug CTKM - done; migrate và cdc bill lên ES đang thực hiện trên môi trường production; tối ưu search check trùng cho import bill đã xong đợi es hoàn thiện là đẩy (đã test trên dev); search bản mới đã xong trên môi trường dev (chưa đẩy được lên prod vì cần thống nhất giao diện của invoice và kho); fix không hiển thị nhóm sản phẩm - done; hotfix validate tồn kho bán hàng - done; Thêm luồng idempotency cho API hủy và thay thế đơn hàng từ invoice; fix bán hàng giảm trừ thuế - done; fix lỗi prod sản phẩm không in mã vạch - done; thêm memory cache xử lý tồn kho sản phẩm với nhiều đơn vị tính - done; thêm save filter gaslog - done; Fix bug offline - BE & FE; Tối ưu sửa lại API tạo đơn, đưa P95 về 500ms - 30/10 báo test | | Tiếp tục fix bug và hoàn thiện offline - dự kiến 05/11 demo; Triển khai tool - 03/11; Làm nghiệp vụ cải tiến voucher; Triển khai tối ưu sửa lại API tạo đơn, đưa P95 về 500ms; Đa hình thức - làm lại theo giao diện mới | | |
| **Team Hiếu** | Triển khai chatbot hỏi lỗi AI domain TMĐT Deadline (31/10); Dev màn quản lý vận đơn, chi tiết vận đơn (28/10) 100%; Dev trừ tồn kho sản phẩm biến thể, không biến thể (28/10) 100%; Triển khai kết nối Ahamove (31/10) — chờ deploy; Triển khai kết nối VNPOST (31/10) — chờ deploy; Triển khai J&T — bắt đầu 27/10, dự kiến 02/11; Triển khai GHTK (31/10) — chờ deploy; Techdebt unique key product_id trong ecommerce.order_financials 100%; Phát sinh tối ưu luồng ghép cặp hình thức tạo mới; Migrate backend JHipster sang template java-boilerplate-sds; Job backfill dữ liệu doanh thu shopee, tiktok; Ghép cặp sản phẩm combo phát sinh sửa màn chi tiết đơn hàng hiển thị theo cấu hình 100% | Nghiệp vụ phát sinh (người gửi, người nhận trả phí); Chưa ký xong hợp đồng VNPOST; Triển khai trừ tồn kho ver 1 đồng bộ kho đang không đẩy được test → vướng chỗ warehouse-model của bên Thông | Kế hoạch triển khai đơn hoàn cho đơn vị vận chuyển Deadline (20/11) → (15/11) do có thể đẩy test full luồng sớm (02/11): Màn quản lý vận đơn hoàn, Chi tiết vận đơn hoàn, Màn xác nhận nhận hàng. Trừ tồn kho ver 1 Deadline (15/11): Dev trừ tồn với sản phẩm combo, Dev cộng tồn hoàn hàng, Test sản phẩm biến thể/không biến thể | | |
| **Team Lợi** | Hoàn thiện Giao diện mới; Hoàn thành phase 2 của ShopeeFood (27/10) → done; Bếp mới: done test, chuyển qua test UAT (30/10) → vẫn còn bug đối với sản phẩm combo; Làm phase 3 của ShopeeFood (báo test chiều 29/10) → done phase 3 | | Đẩy phần ngành nghề tính thuế mới theo thông tư mới; Làm nghiệp vụ Tính hoa hồng cho nhân viên (báo test 4/11); Làm nghiệp vụ tờ khai thuế theo năm (dự kiến báo test 4/11); Tiếp nhận phase 2 của Bếp mới; Refactor lại Tính giá xuất kho | | |
| **Team Luân** | Monitor cdc → 80%; Resource Governor → 50%; Triển khai nén các index bảng bill (ưu tiên rebuild các index tốn ram) → còn 3 index; Triển khai phần kit test | | Hoàn thành Monitor cdc, Resource Governor (3/11); Triển khai nén các index bảng bill_product; Research trace audit hành động crud table, index, data của database | | |
| **Mobile** | v5.10.5: Thêm mới Qr order; Thêm mới chức năng thêm lý do điều chỉnh hóa đơn; Thêm mới chức năng in tạm tính tại màn tạo đơn; Thêm mới chức năng thông báo ngoài app; Cập nhật cấu hình hóa đơn; Cập nhật cho phép chọn loại hình hóa đơn; Sửa lỗi tạo voucher; Sửa lỗi qr code hóa đơn; Shopeefood ver 2 | | Release offline mode; Các đơn vị vận chuyển | 4/11; 15/11 | |

### 3. Tình hình lỗi và yêu cầu hỗ trợ

- Lỗi defect: **16 lỗi defect** (3,5% tổng số issue), trong tháng: **68 lỗi**
  - Squad Bán hàng: Lỗi BE lưu cache khi bán hàng nên sản phẩm còn tồn kho nhưng lại thông báo quá bán vượt quá số lượng tồn → đã fix. Lỗi không trừ đúng tồn kho của sản phẩm khi thanh toán các đơn chưa hoàn thành (EPB-24448) → đang test. Lỗi mobile không in theo máy in cố định (EPB-24497) → đang test
  - Squad Hóa đơn: Lỗi hệ thống khi đồng bộ hóa đơn từ EI về POS trên 2000 hóa đơn; Tra cứu hóa đơn quét QR bị lỗi 404 → đang fix
- Lỗi support: **80 case** (tỉ lệ hoàn thành: 66,3%), trong tháng: **727 case**. Lỗi defect: 4 issue (tỉ lệ: 5%), trong tháng: 17 issue (tỉ lệ: 2,3%)
  - Squad Bán hàng: 20 case
  - Squad Khách hàng: 18 case
  - Squad Hậu bán hàng: 14 case
  - Squad tích hợp: 20 case
  - Squad Sản phẩm: 11 case
  - Lỗi: Số S2A: 8 case; Lỗi lệch tồn: 4 case (nguyên nhân: thanh toán đơn nháp 2 đơn cùng 1 sản phẩm → chỉ trừ 1 tồn 1 đơn) → team Cương đang fix, cuối tuần đẩy; Bán hàng còn số lượng tồn nhưng báo hết số lượng tồn sản phẩm → đã fix; Sàn TMĐT: có đăng ký gói sàn nhưng không liên kết được với sàn; Đồng bộ hóa đơn với EB
  - Lỗi kinh điển: Sàn TMĐT - đồng bộ/tích hợp: 8 case (tăng 300%)
- Automation Testing (xem thêm trang con "Tháng 10" trên Confluence):
  - Auto UI: Squad bán hàng — Bán hàng với hóa đơn một thuế, Bán hàng với cấu hình HĐ nhiều thuế, Bán hàng có phụ thu, Bán hàng biến thể. Squad Hậu bán hàng — Hủy đơn hàng, Thay thế đơn hàng, Trả hàng. Squad Tích hợp — TC Xuất hóa đơn TMĐT. Squad Sản phẩm — Tạo sản phẩm có biến thể
  - Auto Claude: Squad Tích hợp — Tạo đơn hàng với đơn vị vận chuyển Ahamove - Smoke. Squad Sản phẩm — Cập nhật update_time và updater khi native query/bulk update (EPB-24293), Tạo sản phẩm icheck, Sắp xếp danh sách sản phẩm theo số lượng tồn màn bán hàng. Squad Khách hàng/Hóa đơn — Thay thế/Trả hàng VTE. Squad Bán hàng: hết token
  - Auto API: Squad bán hàng — Bán hàng (loại hình vàng bạc), Bán lẻ F&B, Bán hàng chọn PTTT (loại hình F&B). Squad Hóa đơn — Kết nối hóa đơn điện tử, Thêm mới khách hàng. Squad Sản phẩm — Tạo mới sản phẩm thường bật tồn 2 kho, Đơn vị tính + icheck

---

## Tuần 02/11-06/11/2026

### 1. Team BA

*(Lưu ý: file nguồn có một hình ảnh đính kèm — `image-2026-11-6_16-3-8.png` — không chuyển được sang văn bản.)*

| Người | Công việc tuần này | Ghi chú | Kế hoạch tuần tới | Dự kiến hoàn thành | Ghi chú |
|---|---|---|---|---|---|
| **Trần Hạnh** | Ẩn dữ liệu báo cáo/doanh thu màn trang chủ; Quy định lại thời gian phát hành hóa đơn và cập nhật trạng thái hóa đơn | | Momo | Phụ thuộc vào thời gian của bankhub (lùi hạn do UAT của momo gặp lỗi) | |
| **Huệ Linh** | Quản lý ca | 3/11 | Bếp | 11/11 | |
| | Giải pháp sơ bộ phase 3 F&B | 6/11 (tuần này dành 1 ngày 4/11 để học lại nghiệp vụ F&B từ test và xem lại luồng của Kiều Trang bàn giao) | Rà soát lại các nghiệp vụ đã có trên doc/chưa có doc để tổng hợp lại thành 1 tài liệu nghiệp vụ trên confluence: Voucher/CTKM/Khách hàng/Thẻ khách hàng | 14/11 | |
| **Trung** | (M) Bán hàng nhanh - Quét hàng loạt mã vạch | 06/11 | [Trang chủ] Phân quyền ẩn/hiện doanh thu đối với tài khoản nhân viên EPM-4596 / EPB-25277 | 14/11 | |
| | Tích hợp HRM | Mới tiếp nhận tài liệu API | Tích hợp HRM | 11/11 | |
| | Bổ sung Tài liệu nghiệp vụ In tạm tính - In tạm tính tại màn Xem trước Gộp/Ghép đơn | 03/11 | | | |
| **Huyền** | Tiktok: Ghép cặp kho, tự đăng bán sản phẩm, đồng bộ tồn kho 2 chiều; Lazada: Ghép cặp kho, tự đăng bán sản phẩm, đồng bộ tồn kho 2 chiều; Bổ sung thêm nghiệp vụ giao nhiều kiện J&T; Mapping trạng thái quy đổi chung của 8 đvvc | 06/11 | Tích hợp Zalo OA: Kết nối; Thông báo giao dịch (1a: Gửi tin tư vấn miễn phí <48h; 1b: Nâng cấp ZNS trả phí mẫu duyệt sẵn) | 14/11 | |
| | Báo cáo doanh thu đa chi nhánh | 02/11 | | | |

### 2. Team DEV

| Team | Công việc tuần này | Kế hoạch tuần tới |
|---|---|---|
| **Team Thông** | Tích hợp GS1: đã xong dev + test → chờ tài khoản kết nối prod bên Gs1 (bắt đầu 2/11 - 6/11); Màn hình trang chủ: dev + test đã xong → chờ BA review (bắt đầu 2/11 - 5/11); Import sản phẩm biến thể: dev + test 60% → BA thay đổi nghiệp vụ; Xử lý dược liên quan đến phiếu kho → Done; Đo hiệu năng import sản phẩm → đã có báo cáo các phần gây chậm và hướng xử lý; Triển khai và hotfix api search sản phẩm ELK màn bán hàng; Hotfix các lỗi import sản phẩm; Hotfix các lỗi import phiếu kho | Import sản phẩm biến thể; Triển khai GS1 (11/11); Báo cáo lợi nhuận đa chi nhánh (13/11); Kho giai đoạn ver3 (14/11 cho các công ty test); Gom nhóm sản phẩm màn bán hàng (17/11 xong giao diện, sql; 20/11 xong ELK) |
| **Team Thoại** | Thêm API quét NFC cho chức năng vay vốn: **Đã triển khai PROD**; Xóa dữ liệu chi nhánh: **Đã triển khai PROD**; Chạy Sprint tách domain Account: **code 100%**; Thêm tính năng thống kê tình trạng hóa đơn: **Đã triển khai PROD**; Thêm luồng check trạng thái hóa đơn liên tục: đã lên plan, code trước 90%, chờ BA confirm lại một số phần; Tối ưu luồng thay thế hóa đơn, chuyển truy vấn từ ikey sang source_invoice_id: **Đã triển khai PROD**; Tối ưu các màn khách hàng, thông báo, đồng bộ hóa đơn từ EI | Thêm chức năng check trạng thái hóa đơn tự động; Tối ưu API lấy danh sách khách hàng; Tối ưu API search hóa đơn; Thêm GRPC cho các API lấy cấu hình, thông tin công ty từ account-service; Hoàn thành chức năng điều phối message task_log thủ công khi Rabbit, Kafka downtime |
| **Team Cương** | Nghiệp vụ voucher cải tiến; Refactor bill - deadline (09/11); Refactor createMultiBill: lấy mã Viettel trước, ghi DB trong transaction ngắn - báo test; Bỏ đi các API call sang qua vietqr - deadline 09/11; Rà soát các lời gọi API ngoài còn lại trong service transactional; Rà soát listener AFTER_COMMIT gọi TaxInvoiceApiClient - báo test; in Bill đang bị hiển thị ngược Bàn 01 nhưng lại hiện thành 01 Bàn - báo test; Refactor bỏ tải lại dữ liệu khi bỏ thay đổi ở màn gas-configuration; [gas-log] Bỏ call trùng danh sách khách hàng khi mở màn và sau khi xoá nhiều - done | Nghiệp vụ voucher cải tiến; Báo test các phần rà soát lời gọi API ngoài trong service transactional; Import validate trùng code2 |
| **Team Hiếu** | Kế hoạch triển khai đơn hoàn cho đơn vị vận chuyển Deadline (20/11) → (15/11), đã đẩy test full luồng sớm (02/11), note: còn test DH1P 0%; Trừ tồn kho ver 1 Shopee Deadline (15/11), note: đang test nhưng tester nghỉ chưa rõ % tiến độ; Trừ tồn kho ver 1 TikTok, Lazada đang start dựa theo luồng shopee, deadline (25/11); Đăng bán sản phẩm shopee (dev endpoint, luồng call backend→ecommerce, ghép màn, test, triển khai); Tối ưu lại luồng dữ liệu doanh thu cho dashboard (đang review code và self test done); Tối ưu lại các luồng consumer có thread sleep (done, vấn đề khi deploy call API bên thứ 3 nhanh bị rate limit); Tối ưu lại luồng tạo vận đơn bỏ những select thừa (done); Việc tồn tuần trước chưa done — Hỏi ChatBot lỗi | Triển khai đăng bán sản phẩm shopee; Triển khai trừ tồn kho, ghép kho Tiktok, Lazada |
| **Team Lợi** | Làm nghiệp vụ Tính hoa hồng cho nhân viên (báo test 4/11) → đã báo test; Làm nghiệp vụ tờ khai thuế theo năm (dự kiến báo test 4/11) → đã xong API, đang làm giao diện; Phase 1 Bếp mới: đã xong UAT, phần in đợi Luân; Tiếp nhận phase 2 của Bếp mới → chiều nay bắt đầu; Refactor lại Tính giá xuất kho → chưa làm; Refactor lại api Lấy danh sách khu vực → done; Tối ưu giao diện (còn bug khách sạn); In tạm tính cho case gộp đơn → done, sang tuần đẩy; Phần ẩn doanh thu, báo cáo màn trang chủ → done | Báo test tờ khai thuế theo năm (thứ 3); Báo test Phase 2 Bếp mới (thứ 5); Refactor lại Tính giá xuất kho; Refactor lại bảng bill_area_unit; Thêm perfTest vào diag-toolkit |
| **Team Luân** | Tạo account db; Thêm audit database; Quản lý các AgentSql tránh chạy maintenance trùng những job chạy nặng; Tạo tài khoản database cho Kafka Connect; Tìm hiểu và phát triển VM CIC, đưa ra hướng giải quyết và liên hệ đội hệ thống CIC; Fix lỗi không update bài học kit AI auto test; Triển khai rule AI coding CIC; Bắt đầu làm jenkins môi trường test CIC (20%) | Hoàn thành resource governer; Tìm hiểu OpenTelemetry |
| **Mobile** | [5.11.1] - 2026-10-28: Thêm mới Qr order; Thêm mới chức năng thêm lý do điều chỉnh hóa đơn; Thêm mới chức năng in tạm tính tại màn tạo đơn; Cập nhật cấu hình hóa đơn; Cập nhật cho phép chọn loại hình hóa đơn; Sửa lỗi tạo voucher; Sửa lỗi qr code hóa đơn; Hotfix sửa lỗi hóa đơn; Shopee food (phase1,2,3) | Release offline mode; Release Icheck; Release số khung số máy |

### 3. Tình hình lỗi và yêu cầu hỗ trợ

1. Lỗi defect: Tổng **30 lỗi** (chiếm tỉ lệ 3,4%). Lỗi liên quan đến function icheck: 3 lỗi. Lỗi search ELK: 3 lỗi (tìm kiếm sản phẩm không sắp xếp theo bộ lọc, tìm kiếm sản phẩm theo điểm keywords nhưng lại gây bất tiện cho khách) → đã fix. Lỗi import đơn hàng: 3 lỗi (lỗi validate thông tin sản phẩm, không chặn vượt quá số lượng tồn khi thanh toán nhiều đơn hàng nháp với số lượng 1). Lỗi QR code: 2 lỗi. Mobile truyền sai dữ liệu hóa đơn mới tạo lập: 1 lỗi.

2. Lỗi support: Tất cả **202 phiếu** (tỉ lệ hoàn thành: 65,2%). Lỗi defect: 9 issue (tỉ lệ: 4,4%).
   - Squad Bán hàng: 47 case
   - Squad Khách hàng: 54 case
   - Squad Hậu bán hàng: 17 case
   - Squad tích hợp: 40 case
   - Squad Sản phẩm: 49 case
   - Tiêu biểu: Lỗi search sản phẩm ELK (tính năng mới): 8 case → đã fix; Lỗi nhập kho tính sai tiền và sai config số thập phân: 5 case → đã fix; Bán hàng vượt số lượng tồn sản phẩm (lỗi lặp lại tuần trước): 3 case; Bán hàng có CTKM bị lỗi hệ thống: 1 case; Nhập kho hóa đơn đầu vào nhưng không hiển thị thông tin phiếu kho: 18 case; Lệch kho tích hợp easybook và tắt tồn kho của tích hợp sàn → nguyên nhân: bill_product không match với rs_inoutward_detail; Lỗi lệch tồn: do main_quantity xử lý sai ở platform mobile

3. Automation Testing: Auto API — đã triển khai được Production, cải thiện được chức năng của tool. Auto UI. Auto Claude: feedback sử dụng được ghi nhận qua [Google Sheet](https://docs.google.com/spreadsheets/d/1O3VZFxtiZfDtxoQOMJ9ddK8uAWB871GyfJAEepppxoE/edit?gid=0#gid=0):
   - Chưa test được các case liên quan không nằm trong nghiệp vụ
   - Sinh ít testcase
   - Các bug khi verify thì chỉ có một vài bug là bug thật (báo có 12 bug nhưng thực tế verify có 3 bug)
   - Sinh testcase chậm, hỏi các câu hỏi khó hiểu
   - Skill sinh test case vẫn bị rối mặc dù đủ confluence
   - Không tái sử dụng được testcase

---

## Tuần 09/11-14/11/2026

### 1. Team BA

| Người | Công việc tuần này | Ghi chú | Kế hoạch tuần tới | Dự kiến | Ghi chú |
|---|---|---|---|---|---|
| **Huệ Linh** | Phase 3 bếp F&B | 10/11 - Team Lợi | - EPB-24916 [CR] [Offline] Cải tiến luồng bán hàng offline | 16/11 | |
| | Bổ sung tài liệu cũ đã mất: Voucher, CTKM, Khách hàng (Công nợ khách hàng, Danh bạ khách hàng), Tạo đơn hàng, Tạo hóa đơn + phát hành hóa đơn | 13/11 - Xong | - EPB-25449 — CTKM tặng sản phẩm: cho chọn nhanh toàn bộ sản phẩm vào danh sách tặng | 17/11 | |
| | Gom nhóm các tài liệu rải rác trong confluence thành nhóm nghiệp vụ + Làm luồng tổng quan pos | 13/11 - Xong | - EPB-25447 — Voucher: áp dụng phạm vi voucher cho toàn bộ khách hàng, kể cả khách mới tạo ngay trên POS | 18/11 | |
| | | | - EPB-23900 — Theo dõi tổng tiền giảm giá và phí phụ thu trên màn Đơn hàng/Báo cáo doanh thu | 19/11 | |
| | | | - Kết ca / Kết ngày | 20/11 | |
| **Trung** | Thay đổi nghiệp vụ cấu hình máy in dùng chung theo công ty | | - EPB-24275 — [Đơn hàng] Bổ sung cột "Ngày hoàn thành" trên Danh sách đơn hàng | 16/11 | |
| | Bổ sung nghiệp vụ tính hoa hồng nhân viên và tài liệu HRM | | - EPB-22025 — [BA] Hóa đơn: Bấm vào mã đơn hàng để điều hướng nhanh đến đơn hàng tương ứng | 17/11 | |
| | Gửi lỗi module Kho + sản phẩm cho DXT | | - EPB-24569 — [Sản phẩm] Bổ sung search tên ở pop-up thêm hàng loạt sản phẩm | 18/11 | |
| | | | - EPB-21243 — [BA] Hiển thị giá bán trên cột Đơn giá đảm bảo Phiếu Xuất Kho phản ánh đúng giá trị thực tế | 18/11 | |
| **Huyền** | Làm rõ xử lý các nghiệp vụ phát sinh sàn TMĐT | | phase 1b ZBS | 17/11 | |
| | Phase 0 kết nối tài khoản Zalo OA và phase 1a Gửi tin tư vấn | | phase 2 CSKH & Loyalty — Đồng bộ follower, nhắn Broadcast, hiển thị điểm tích lũy/hạng thành viên | 20/11 | |
| **Hạnh** | Cấu hình ngắt kết nối hóa đơn | Đã hoàn thành — cần xem lại phần lưu dữ liệu | | | |
| | Thêm luồng chặn tạo đơn với những thông tin sai từ thành tiền, thuế | Đã hoàn thành | | | |
| | Sửa luồng tạo đơn hàng với hóa đơn VTE | Hoàn thành 80% | | | |

**Note: Bổ sung tài liệu kết nối các thiết bị**

### 2. Team DEV

| Team | Công việc tuần này | Kế hoạch tuần tới |
|---|---|---|
| **Team Thông** | Tách service kho, kho v3: đã migrate xong các api trong phạm vi yêu cầu, test được 50%. Import sản phẩm biến thể → Done. Gom nhóm sản phẩm màn bán hàng (đã xong giao diện + be sql). Call đa luồng, timeout sang Icheck → Done. Triển khai báo cáo màn hình trang chủ → Done. Check lỗi lệch kho đồng bộ từ EasyBook, sàn thương mại điện tử. Luồng thông báo đến khách hàng đến admin → Done. Mô tả message lỗi Product, Warehouse chatbot | Triển khai và theo dõi kho giai đoạn 3; Báo cáo đa chi nhánh (19/11); Sửa lại search ELK (18/11) |
| **Team Thoại** | Thêm luồng call tích hợp lấy cấu hình tài khoản bằng GRPC: code 100%, chưa test; Thêm tính năng thống kê và cảnh báo hóa đơn màn trang chủ + bán hàng: đã triển khai PROD; Thêm luồng check trạng thái hóa đơn liên tục sau khi phát hành thành công: đã triển khai PROD; Thêm tính năng chặn phát hành hóa đơn ở màn danh sách hóa đơn khi chưa có cấu hình kết nối hoặc cấu hình thiếu/chưa hợp lệ: code 100%, đã đẩy test; Tính năng đồng bộ hóa đơn tự động: đã triển khai PROD ẩn.<br>Tối ưu: Sửa lỗi N+1 query thừa trong job chạy phát hành lại hóa đơn lỗi: đã triển khai PROD; Tối ưu API đăng nhập, chuyển sang cache và không verify hash password cho tài khoản tích hợp: code 90%; Tối ưu API search danh sách hóa đơn: code 100%, đang test; Thêm job chạy tự động phát hành hóa đơn mới tạo lập bị miss, tối ưu job chạy tự động phát hành hóa đơn của công ty cấu hình tự động: đã triển khai PROD; Luồng invoice-completion: cho phép tiếp tục chạy các hóa đơn chưa tạo trong batch bill khi bị trùng một phần: đã triển khai PROD | Triển khai account service với API đăng nhập mới, API lấy cấu hình chung với GRPC: Deadline 16/11; Triển khai tính năng chặn phát hành hóa đơn khi thiếu cấu hình: Deadline 16/11; Thêm tính năng chọn lại Mẫu số hóa đơn khi phát hành hóa đơn lỗi thiếu mẫu số: Deadline 20/11; Thêm cấu hình bật tắt kết nối hóa đơn (vẫn giữ thông tin kết nối): 25/11; Thêm chức năng thống kê tình trạng hóa đơn cho Ecommerce: Deadline 20/11 |
| **Team Cương** | Fix prod giao diện bán hàng sau thuế, giao diện cũ, hiển thị ctkm, logic phân chia sản phẩm khi gọi ctkm có nhiều sp (done); Offline: sửa theo nghiệp vụ mới, thêm đơn hàng offline, chỉnh sửa đơn, search, tồn kho, barcode, sao chép (done), thanh toán ghi nợ (đang test); Voucher: cải tiến theo nghiệp vụ mới, cập nhật giao diện, chức năng (đang test); Đa hình thức thanh toán: thêm chức năng dùng đa nguồn tiền, phân chia, validate số tiền (đang đợi be); Lỗi tạo đơn gửi feature = 0 với sản phẩm bán kèm (báo test); Chặn tạo đơn hàng khi sai thông tin thành tiền của sản phẩm; Bỏ discount_condition của API tạo đơn (báo test) | |
| **Team Hiếu** | Kế hoạch triển khai đơn hoàn cho đơn vị vận chuyển Deadline (20/11) → (15/11), test 80% — Ahamove đẩy được cả web cả mobile, các đơn vị còn lại đa số đang test mobile; Trừ tồn kho ver 1 Shopee Deadline (15/11): đang test còn trường hợp đơn hoàn thì cộng tồn; Trừ tồn kho ver 1 TikTok, Lazada đang start dựa theo luồng shopee, Deadline (25/11): dev tiktok 80%, lazada 20%; Đăng bán sản phẩm shopee: dev endpoint 100%, dev luồng call backend→ecommerce 100%, ghép màn 0%, test chức năng 0%, triển khai 0%; Call API sàn TIKTOK bị rate limit nhiều, đang chuyển sang xử lý batch chỗ webhook, dev 100% đang self-testing; ChatbotAI đang làm domain sản phẩm, kho (tester viết tài liệu lỗi deadline 14/11); Raise ticket lý do reject pentest report; Nghiệp vụ phát sinh ghép cặp combo + khuyến mãi; Zalo cần chốt repo, database (cần liên kết tài khoản Zalo OA); Tối ưu câu tra combo ecommerce.variant: lệch kiểu varchar/nvarchar gây scan và bị gọi lặp ở mỗi message tạo hóa đơn; TMĐT rà soát các request đang sử dụng dữ liệu người dùng từ client truyền để truy vấn dữ liệu, deadline 13/11; Sửa lỗi cập nhật tồn kho ETL | Chờ hợp đồng của VNPOST |
| **Team Lợi** | Đẩy SPF; Đẩy In tạm tính cho case gộp đơn; Đẩy phần ẩn doanh thu, báo cáo màn trang chủ; Nghiệp vụ Tính hoa hồng cho nhân viên → done test; Nghiệp vụ tờ khai thuế theo năm → số liệu đã đúng, kết xuất pdf/excel đang test, còn đợi kết xuất xml; Phase 2 Bếp mới (báo test thứ 5) → done; Tối ưu giao diện bán hàng → done; Refactor lại bảng bill_area_unit → done, đẩy sau; Thêm perfTest vào diag-toolkit → đêm qua chạy thử, bị blocking nên tự dừng | Test UAT phần hoa hồng cho nhân viên; Done test Phase2 Bếp mới (hết thứ 4); Nghiệp vụ tờ khai thuế theo năm → hoàn thiện, để lại phần e-commerce; Start Phase 3 Bếp (báo test 25/11); Chạy tiếp perfTest ở diag-toolkit cho luồng tạo đơn |
| **Team Luân** | Hoàn thành monitor resource governer; Thêm Audit Sql; Thêm Quản lý tài khoản Database; Update thêm cho kit auto test: add thêm mongodb + thêm tái sử dụng test case; Check Sonar Scan + tối ưu pipeline lại; Xin quyền + tiếp nhận quyền VM bên CIC để làm jenkins + kit autotest cho CIC → 10% | |
| **Mobile** | V5.11.4: Thêm mới chức năng số khung số máy; Tích hợp Icheck; Cập nhật quét CCCD; Cập nhật tool in version 3; Cập nhật Voice Order; Phân quyền hiển thị doanh thu; Cập nhật VietQR, QR cổng thanh toán mẫu in mobile; Sửa lỗi phòng bàn; Shopee food; Hotfix các lỗi khác | Bật offline mode; Release tối ưu hiệu năng app |

### 3. Tình hình lỗi và yêu cầu hỗ trợ

*(Mục này không có nội dung trong báo cáo tuần này — phần này để trống trên Confluence.)*

---

## Tuần 16/11-20/11/2026

### 1. Team BA

| Người | Công việc tuần này | Ghi chú | Kế hoạch tuần tới | Dự kiến | Ghi chú |
|---|---|---|---|---|---|
| **Huệ Linh** | Quản lý ca - báo cáo kết ca | 17/11 - Team Cương | EPM-4952 Nhận đơn QR Order không tự động chuyển vào màn hình chi tiết đơn/bàn | 25/11 | Phần này phải rà soát lại nghiệp vụ order để làm, vì trước Trang làm phần này |
| | EPB-25447 — Voucher: áp dụng phạm vi voucher cho toàn bộ khách hàng, kể cả khách mới tạo ngay trên POS | 18/11 - Team Cương | EPB-26588 Đơn QR Order chưa tự động bắn lệnh in bếp/bar khi nhận đơn thành công; EPB-20654 từ hỗ trợ | | |
| | EPB-25449 — CTKM tặng sản phẩm: cho chọn nhanh toàn bộ sản phẩm vào danh sách tặng | | EPB-23900 — Theo dõi tổng tiền giảm giá và phí phụ thu trên màn Đơn hàng/Báo cáo doanh thu | 26/11 | |
| | Cải tiến F&B tablet/mobile theo yêu cầu khách hàng: Giao diện bàn đang sử dụng/bàn trống, Hiển thị bàn trong đơn hàng | 19/11 | | | |
| | Nghiệp vụ in F&B: Không tìm thấy máy in thêm hướng dẫn, Xử lý action hủy/tăng giảm số lượng món | 20/11 | Giao diện bán hàng F&B tablet/mobile theo yêu cầu từ KH | | |
| **Huyền** | Tạo đơn hàng trong chat Zalo OA | 18/11 | Viết tài liệu phase 1b gửi tin nhắn ZBS Zalo OA | 26/11 | |
| | GreenEXP | 19/11 | Nghiên cứu phase 3 zalo OA | 28/11 | |
| | Nghiên cứu phase 1b gửi tin nhắn ZBS Zalo OA | 20/11 | | | |
| **Hạnh** | Cập nhật thông tin mẫu số hóa đơn cho hóa đơn | 17/11 | Hoàn thiện Chặn/Cảnh báo tạo đơn hàng khi không đủ điều kiện xuất hóa đơn | 25/11 | |
| | Chặn/Cảnh báo tạo đơn hàng khi không đủ điều kiện xuất hóa đơn | 50% | Note thông tin XML cho tờ khai thuế năm | 24/11 | |
| **Dung** | Đọc và comment xong các luồng nghiệp vụ của EPM-INV-02, EPM-INV-03, EPM-INV-04, EPM-INV-05, EPM-INV-06 | | Tìm hiểu luồng tích hợp chat của Tiktok, đọc API Tiktok | | |
| | Tìm hiểu về API | | | | |

**Note: Bổ sung tài liệu kết nối các thiết bị**

### 2. Team DEV

| Team | Công việc tuần này | Kế hoạch tuần tới |
|---|---|---|
| **Team Thông** | Sửa các lỗi kho cho 14 khách hàng; Sửa lỗi data main_quantity → đã cập nhật; Sửa lỗi inventory_tracking từ Ecommerce → đã cập nhật; Sửa lỗi thiếu bản ghi rs_init → đã cập nhật; Lỗi các công ty thiếu phiếu khởi tạo → đang xử lý (23/11); Tính lại tồn kho cho các công ty lệch kho → đang xử lý (23/11); Rà soát lại các lỗi kho bên đồng bộ tồn từ EasyBook → 8 bugs, trong đó có 6 bugs nghiêm trọng → đã thông báo bên a Hiếu, đang test, dự kiến thứ 2 đẩy production; Báo cáo đa chi nhánh, xuất PDF/Excel, nối API và sửa lỗi phân quyền, lọc ngày, doanh thu và mã lỗi → Done; Thêm check quyền người dùng cho Product, Report → Done; Sửa luồng cân bằng kho theo luồng kho mới → Done; Sửa cập nhật/xóa sản phẩm hàng loạt theo bộ lọc, tìm kiếm ELK và API danh sách sản phẩm → Done; Chỉnh giao diện Trang chủ → Done; Mô tả lỗi và sửa giao diện thông báo lỗi hỏi AI → đã báo test, bên a Hiếu đang yêu cầu đội AI nạp data; Test + viết test-case migration kho trên prod (80%) + Auto test api cho các đầu api migration (30%); Sửa search sản phẩm ELK theo kết quả tìm kiếm bên Sql → Done test | Đề xuất và làm kho sản phẩm chung cho Pos — lấy các sản phẩm đủ tiêu chuẩn từ Pos; Tích hợp bán hàng sản phẩm combo sàn Thương mại điện tử về Pos (24/11 bàn giao squad a Hiếu); Tích hợp đồng bộ thay đổi số lượng tồn kho từ Pos lên sàn Thương mại điện tử (24/11 bàn giao squad a Hiếu); Theo dõi khách hàng được mở phần kho mới |
| **Team Thoại** | Thêm luồng call tích hợp lấy cấu hình tài khoản bằng GRPC: pending do review, refactor lại, mới đẩy test lại, deadline dự kiến 25/11; Triển khai tính năng chặn phát hành hóa đơn khi thiếu cấu hình: Deadline 16/11 — **Đã triển khai PROD**; Thêm tính năng chọn lại Mẫu số hóa đơn khi phát hành hóa đơn lỗi thiếu mẫu số: 20/11 mới chốt nghiệp vụ, deadline dự kiến 27/11; Thêm cấu hình bật tắt kết nối hóa đơn: bắt đầu 20/11, deadline 27/11; Thêm chức năng thống kê tình trạng hóa đơn cho Ecommerce: Deadline 20/11 — **Đã triển khai PROD**; Tích hợp i18n, UI chọn ngôn ngữ và đồng bộ từ điển (Hàn, Nga, Trung): code 100%, đang test lại giao diện, dự kiến 25/11.<br>Tối ưu: Tối ưu API tìm kiếm khách hàng: code 100%, test 80%, deadline dự kiến 25/11; Tối ưu API đăng nhập, chuyển sang cache và không verify hash password cho tài khoản tích hợp: code 100%, test 100%, mới review/refactor lại một lượt nữa nên cần test lại thêm, deadline dự kiến 23/11; Tối ưu API search danh sách hóa đơn: code 100%, done test, dự kiến 25/11, chờ Mobile đẩy cùng và review thêm | Thêm tính năng gửi thông báo cảnh báo tình trạng hóa đơn cho khách dùng hóa đơn Sàn TMDT: Deadline 27/11; Thêm luồng check trạng thái tài khoản đủ điều kiện phát hành hóa đơn và chặn trên FE (có API backend, FE chờ note xong nghiệp vụ): Deadline 27/11; Thêm link sang đơn hàng tương ứng từ màn danh sách hóa đơn: dự kiến 27/11; Thêm popup cảnh báo hết số hóa đơn cho màn bán hàng và ecommerce: pending do chờ chị Hạnh sửa lại giao diện thông báo, dự kiến 25/11 |
| **Team Cương** | Voucher cải tiến bản mới - đang autotest web mobile; Đa hình thức thanh toán - đang autotest; Tối ưu tìm kiếm đơn hàng mssql - tester đang test nốt web, mobile cho các loại hình kinh doanh, done là đẩy; Tìm kiếm đơn hàng với elasticsearch — đợi đẩy bản mysql tối ưu lên trước rồi đồng bộ lại; Update API tạo ctkm cho phép chọn tất cả sản phẩm - báo test; Fix duplicate printer name - done; Cấu hình tập trung in - đã xong api; Prod: fix ctkm khi đẩy code giao diện mới làm lỗi code ctkm, gộp voucher, filter date và validate submit ở bán hàng (done); Quản lý ca làm việc: làm theo nghiệp vụ ca mới, vẽ lại figma, làm lại giao diện, thông báo và luồng hoạt động; Fix bug offline - dự kiến sang tuần demo lại | Cấu hình tập trung in; Cập nhật lại search ES cho phù hợp bản tối ưu mới khi đẩy; Quản lý ca; Bổ sung cột "Ngày hoàn thành" trên Danh sách đơn hàng |
| **Team Hiếu** | Tuần tới demo full luồng dvvc — tester hẹn trước thứ 4 bàn giao đủ hướng dẫn sử dụng cho kinh doanh để thứ 4 demo; Trừ tồn kho sàn đang phối hợp với bên Thông cấp API để khi phát sinh phiếu nhập đúng thông tin giá sản phẩm, khi POS trừ tồn thì phát sự kiện cho ecommerce để đẩy lại sàn; Đẩy sản phẩm sàn Shopee: đang ghép màn FE; Lệch tồn kho ghép cặp với dữ liệu cũ đã gửi danh sách sản phẩm ghép cặp cho bên Thông check; Lệch tồn kho đồng bộ easybook - easypos: dev đang hỗ trợ cân cho khách, chị Hạnh cũng đang phân tích hướng xử lý | Demo đơn vị vận chuyển deadline (25/11); Trừ tồn ghép API với bên Thông lấy thông tin sản phẩm; Ghép màn đẩy sàn deadline (27/11) |
| **Team Lợi** | Test UAT phần hoa hồng cho nhân viên → gần như done; Done test Phase2 Bếp mới (hết thứ 4) → sáng thứ 6 mới xong; Nghiệp vụ tờ khai thuế theo năm → web đã xong, webview còn bug giao diện, vẫn để lại phần gửi TVAN (đợi xml) và phần ecommerce (không đủ căn cứ để tổng hợp dữ liệu); Start Phase 3 Bếp (báo test 25/11) → đã báo test hôm nay; Zalo OA → xong api; Chạy tiếp perfTest ở diag-toolkit cho luồng tạo đơn; Refactor phân quyền api khi request có truyền companyId; Refactor lưu data ở bảng bill_area_unit | Đẩy chức năng Hoa hồng cho nhân viên; Done test Bếp phase3 (thứ 6); Test Bếp trên UAT (start thứ 7); Hoàn thiện phần gửi TVAN sau khi có mẫu xml; Test Zalo OA (bắt đầu sau khi có tài khoản zalo OA của Pos) |
| **Team Luân** | Phát triển thêm Claude Auto Test, nghiên cứu và lập kế hoạch đưa kit test môi trường UAT vào quy trình mới; Nghiên cứu VM .14 CIC để build jenkins và plugin kit auto test hiện tại vào CIC (VM vừa update version nên 18/11 phải xin lại hết mọi thứ cần thiết để build); Phân tích các test case hiện tại được gen ra khi tester report (đang hơi ít test case cho 1 chức năng — rà soát và đưa ra hướng xử lý); Fix các bug còn tồn đọng của các chức năng trước; Mã hóa thông tin sử dụng Always Encryption Sql; Sửa phần in lại, in cung ứng → 80% | Lên kế hoạch và triển khai tối ưu token claude của AI Auto Test; Tiếp nhận và cải thiện bộ kit; Trace số % mỗi tester chạy trên từng tài khoản; Nghiên cứu phần lịch sử in, theo dõi trạng thái in, có cơ chế in lại hoặc tự retry |
| **Mobile** | V5.11.4: Thêm mới chức năng số khung số máy; Tích hợp Icheck; Cập nhật quét CCCD; Cập nhật tool in version 3; Cập nhật Voice Order; Phân quyền hiển thị doanh thu; Cập nhật VietQR, QR cổng thanh toán mẫu in mobile; Sửa lỗi phòng bàn; Shopee food đang test 60%; Gộp tách đơn (đang test 40%); Offline mode (đang đợi BE); Tối ưu app (đang test auto); Sửa lỗi ổn định in (đang dev 80%); Viết auto test app | Release sửa lỗi in; Đơn vị vận chuyển; Release tối ưu app |

### 3. Tình hình lỗi và yêu cầu hỗ trợ

**Lỗi defect:** Tổng: **15 lỗi** (chiếm 2,5%)
- [Dược] Không sinh phiếu khởi tạo kho khi liên kết sản phẩm CSDL Dược với trạng thái bật tồn kho (EPB-26327)
- [FE][Prod] Không hiển thị trường chiết khấu/giảm giá đơn hàng trên màn hình bán hàng mặc dù đã bật cấu hình giảm giá đơn (EPB-26566)
- Lỗi không chọn được nhiều CTKM trong 1 đơn hàng (EPB-26557)

**Hỗ trợ:** Tất cả: **115 phiếu** (tỉ lệ hoàn thành: 72,2%). Lỗi defect: 2 issue (tỉ lệ: 1,7%)
- Squad Bán hàng: 41 case
- Squad Khách hàng: 35 case
- Squad Hậu bán hàng: 5 case
- Squad tích hợp: 15 case
- Squad Sản phẩm: 19 case

Trường hợp hỗ trợ nhiều:
1. Không chọn được CTKM ở sản phẩm thứ 2 (đã fix và đẩy lại prod)
2. Hủy đơn bị đăng xuất tài khoản (đã fix và đẩy lại prod)
3. Không lùi được ngày tạo đơn hàng về quá khứ (đã fix và đẩy lại prod)
4. Chỉnh cấu hình giảm giá nhưng màn bán hàng không ăn theo (đã fix)
5. Tìm kiếm sản phẩm dưới 3 ký tự không ra kết quả (đã fix)
6. Tính giá xuất kho bị nghẽn không xử lý request
7. Tắt tồn kho của sản phẩm theo dõi tồn của ecommerce
8. Lệch tồn với EB, ecommerce

Automation testing: *(không có nội dung chi tiết trong báo cáo tuần này)*

---

## Tuần 23/11-28/11/2026

*(Lưu ý: đây là tuần hiện tại/sắp tới tại thời điểm tổng hợp — template báo cáo đã được tạo trên Confluence nhưng toàn bộ các ô Team BA, Team DEV (Thông/Thoại/Cương/Hiếu/Lợi/Luân/Mobile), và mục 3 "Tình hình lỗi và yêu cầu hỗ trợ" đều còn trống, chưa có nội dung.)*

---

*(Hết bản tổng hợp 10 tuần.)*
