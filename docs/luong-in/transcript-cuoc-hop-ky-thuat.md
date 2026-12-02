# BIÊN BẢN VÀ TRANSCRIPT CHI TIẾT CUỘC HỌP KỸ THUẬT
**Hệ thống:** Phân hệ Bán hàng, Kết nối Thiết bị & Xử lý In ấn (Restaurant POS & Network Integration)  
**Nguồn trích xuất:** Bản ghi âm `New Recording 8.m4a`  

---

## I. THÔNG TIN CHUNG

* **Chủ đề cuộc họp:** Tái hiện, phân tích nguyên nhân và đưa ra phương án xử lý các sự cố kỹ thuật liên quan đến kết nối máy in mạng LAN, tràn bộ nhớ hàng đợi in, bất đồng bộ thao tác món ăn và luồng đơn QR Order.
* **Thành phần tham gia:**
  * **Đội ngũ Phát triển (Dev):** Backend Dev, Mobile App Dev (iOS/Android).
  * **Đội ngũ Kiểm thử (QA/Tester):** Kiểm thử luồng bán hàng, kết nối phần cứng và kiểm thử hiệu năng.
  * **Đội ngũ Nghiệp vụ (BA/PM):** Chuẩn hóa luồng nghiệp vụ và quy trình hỗ trợ khách hàng.

---

## II. NỘI DUNG CHUYỂN THÀNH VĂN BẢN (TRANSCRIPT CHI TIẾT NỘI DUNG GHI ÂM)

### 1. Phân đoạn 1: Sự cố xử lý bất đồng bộ khi Hủy và Thêm món ăn
* **Nội dung trao đổi:**
  * Team kiểm thử tái hiện thao tác trên màn hình bán hàng: khi nhân viên thu ngân thực hiện bấm nút **Trừ món (Hủy món A)** và ngay sau đó bấm **Cộng món (Thêm món B)** diễn ra liên tục, hệ thống gặp hiện tượng dính lệnh/nghẽn sự kiện.
  * Action hủy món chưa kịp hoàn tất xử lý backend thì action thêm món đã gửi tới, dẫn đến việc hệ thống bỏ qua lệnh hủy và chỉ thực hiện duy nhất lệnh thêm món cuối cùng.
  * Khi phiếu hủy đã được in ra máy in bếp/bar, nhân viên bấm nút thông báo cho món mới thêm thì máy in không tiếp nhận lệnh in phiếu chế biến tiếp theo.
  * **Phân tích kỹ thuật:** Mobile App đang gửi API `cancel quantity` đính kèm thừa toàn bộ danh sách các món không bị thay đổi thay vì chỉ gửi danh sách món có biến động.
  * **Phương án thống nhất:** Điều chỉnh lại logic `async queue` ở cả Mobile và Backend để xếp hàng thứ tự các action, đồng thời tối ưu lại payload API gửi lên từ mobile.

### 2. Phân đoạn 2: Sự cố kết nối Máy in mạng LAN & Phân quyền ứng dụng (App Permissions)
* **Nội dung trao đổi:**
  * **Lỗi lệch dải IP:** Nhiều máy in không thể tìm thấy dù cắm chung cùng một Router Wifi tại nhà hàng. Kết quả kiểm tra IP cho thấy thiết bị Mobile nhận dải IP `192.168.50.x` trong khi máy in lại bị cấp dải IP `192.168.1.x` (do Router mạng LAN hoặc thiết bị mạng của quán chia Subnet/VLAN khác nhau).
  * **Mất kết nối máy in đột ngột:** Điện thoại iOS/Android tự động mất kết nối hoặc không quét thấy địa chỉ máy in trong mạng sau một khoảng thời gian hoạt động hoặc khi thêm máy in thứ hai vào hệ thống.
  * **Vấn đề phân quyền (Permissions):** Việc ứng dụng mobile không tìm thấy máy in phần lớn do hệ điều hành iOS/Android chưa được người dùng cấp quyền **Mạng cục bộ (Local Network)** hoặc **Vị trí (Location)** cho ứng dụng POS.
  * **Cách xử lý tạm thời:** Xóa ứng dụng cài đặt lại, sau đó bấm cấp đầy đủ tất cả các quyền hệ thống thì ứng dụng mới quét thấy lại địa chỉ IP máy in.
  * **Phương án thống nhất:** Bổ sung luồng tự động kiểm tra quyền (Permission Checker) trên Mobile App. Nếu phát hiện thiếu quyền Mạng cục bộ/Vị trí khi người dùng bấm tìm máy in, app phải chủ động hiển thị thông báo hướng dẫn người dùng vào Cài đặt để bật quyền.

### 3. Phân đoạn 3: Tràn bộ nhớ máy in & Hiện tượng "In sớ" (Print Queue / Buffer Overflow)
* **Nội dung trao đổi:**
  * Trong quá trình test chịu tải (spam lệnh in hoặc bấm in lại nhiều bản bill/phiếu bếp liên tục), máy in phát sinh hiện tượng **"in sớ"** (in kéo dài một chuỗi ký tự lạ/mã máy in) hoặc in lặp đi lặp lại liên tục nhiều bản hóa đơn không dừng.
  * **Nguyên nhân kỹ thuật:** Bộ nhớ đệm (RAM/Buffer) của máy in bị dồn dập hàng loạt lệnh cũ do phần mềm chưa thực hiện cơ chế giải phóng (`clear buffer`) sau khi lệnh in đã hoàn tất.
  * **Phương án tối ưu:** Chuyển đổi cơ chế gửi lệnh in ở phiên bản mới sang dạng hàng đợi tuần tự (Queue). Mỗi lệnh in sau khi đẩy xuống máy in thành công sẽ được xóa khỏi bộ nhớ đệm.
  * **Yêu cầu Tester lưu ý:** Cần kiểm thử kỹ trường hợp máy in hết giấy hoặc tắt nguồn giữa chừng. Khi đó, hệ thống phải giữ lại danh sách lệnh in chưa hoàn tất trong queue chứ không được xóa nhầm làm mất đơn hàng của bếp.

### 4. Phân đoạn 4: Luồng xử lý đơn hàng QR Order & Giao diện ứng dụng
* **Nội dung trao đổi:**
  * **Trải nghiệm nhận đơn QR:** Khi có thông báo đơn QR Order gửi về ứng dụng, nhân viên bấm nút "Nhận đơn" nhưng app không tự động điều hướng thẳng vào màn hình chi tiết đơn/bàn tương ứng mà bị văng ra ngoài.
  * **In phiếu bếp tự động:** Hiện tại đơn QR Order khi nhận thành công chưa tự động bắn lệnh in xuống máy in bếp/bar.
  * **Giao diện thao tác:** Kích thước nút cộng/trừ (`+` / `-`) số lượng món trên màn hình POS quá nhỏ, gây khó khăn cho nhân viên khi thao tác nhanh trên điện thoại hoặc máy POS cầm tay.
  * **Lỗi chuyển cảnh UI:** Xuất hiện tình trạng đè màn hình/chồng giao diện khi nhân viên lướt chuyển đổi giữa các bàn hoặc các phân hệ.

### 5. Phân đoạn 5: Cấu hình mẫu in Migrate & Đánh giá môi trường phần cứng thực tế
* **Nội dung trao đổi:**
  * **Lỗi Migrate mẫu in:** Danh sách cấu hình mẫu in trên Mobile App bị hệ thống tự động bật (migrate) thừa các loại mẫu in không liên quan (như mẫu in tem nhãn, mẫu in xăng dầu cũ).
  * **Đánh giá môi trường phần cứng (Hardware):**
    * Đội ngũ thực hiện test trực tiếp trên các thiết bị máy POS chuyên dụng chạy Android/iOS (cấu hình phần cứng khiêm tốn: RAM 2GB, giá khoảng 5 triệu đồng).
    * Đội ngũ rút ra bài học: Kiểm thử 1 thiết bị đơn lẻ tại văn phòng luôn cho kết quả mượt mà. Tuy nhiên, khi ra vận hành thực tế tại nhà hàng — nơi có nhiều nhân viên cùng mở app thao tác đồng thời trên 1 bàn và cùng đẩy lệnh về 1 máy in — các sự cố đè sự kiện, nghẽn mạng LAN và xung đột bộ nhớ mới bộc lộ rõ rệt.

---

## III. BẢNG TỔNG HỢP VẤN ĐỀ VÀ PHÂN CÔNG XỬ LÝ (ACTION PLAN)

| STT | Phân loại Module | Tóm tắt Vấn đề Kỹ thuật | Đội ngũ Phụ trách | Hướng Xử lý Kỹ thuật & Nghiệp vụ |
| :--- | :--- | :--- | :--- | :--- |
| **01** | **Backend / Logic** | Lỗi bất đồng bộ (`async queue`) khi Hủy & Thêm món liên tục làm mất lệnh | Backend + Mobile | Sắp xếp lại thứ tự ưu tiên xử lý sự kiện trong Queue; chỉ gửi payload món có thay đổi. |
| **02** | **Mobile / Network** | Lệch dải IP mạng LAN giữa Mobile (`.50.x`) và Máy in (`.1.x`) | Dev Mobile + BA | Thêm thông báo hướng dẫn người dùng kiểm tra dải IP/DHCP trên Router và máy in. |
| **03** | **Mobile / System** | App mất quyền Mạng cục bộ / Vị trí dẫn đến không quét thấy máy in | Dev Mobile | Bổ sung popup kiểm tra và nhắc nhở người dùng cấp quyền hệ thống ngay trong ứng dụng. |
| **04** | **Hardware / Print** | Máy in bị tràn bộ nhớ đệm (Buffer Overflow) gây hiện tượng "in sớ" | Dev Mobile / Embed | Xây dựng hàng đợi in tuần tự và tự động giải phóng bộ nhớ (`clear buffer`) sau khi in xong. |
| **05** | **Mobile / UI-UX** | Bấm nhận đơn QR Order không tự động nhảy vào màn hình chi tiết bàn | Dev Mobile | Fix đường dẫn điều hướng (router/deep link) khi người dùng chạm vào thông báo nhận đơn. |
| **06** | **Backend / Print** | Đơn QR Order chưa tự động bắn lệnh in phiếu chế biến xuống bếp/bar | Dev Backend + BA | Bổ sung logic tự động kích hoạt lệnh in bếp khi trạng thái đơn QR đổi sang "Đã nhận". |
| **07** | **Mobile / UI** | Nút tăng/giảm số lượng món (`+`/`-`) quá nhỏ, lỗi chồng giao diện | Dev Mobile | Phóng to kích thước nút thao tác và fix lỗi chuyển cảnh màn hình trên app. |
| **08** | **System / Config** | Cấu hình mẫu in bị migrate thừa các mẫu tem nhãn, in xăng dầu cũ | Dev Backend | Rà soát script migrate dữ liệu, loại bỏ các config mẫu in không thuộc phân hệ F&B. |
| **09** | **QA / Testing** | Cần môi trường tái lặp lỗi nhiều thiết bị thao tác đồng thời | QA / Tester | Xây dựng kịch bản test nén (stress test) với 3-5 thiết bị POS RAM 2GB cùng gửi lệnh in. |

---

## IV. HƯỚNG DẪN HỖ TRỢ KHÁCH HÀNG TẠI QUÁN (DÀNH CHO BA / CSGT)

1. **Khi máy in không in ra bill / Không tìm thấy máy in trong app:**
   * **Bước 1:** Hướng dẫn thu ngân kiểm tra điện thoại có đang bắt đúng Wifi nội bộ của quán hay không.
   * **Bước 2:** Truy cập *Cài đặt hệ thống trên điện thoại* ➔ Tìm ứng dụng POS ➔ Kiểm tra và bật **cho phép đầy đủ** quyền *Mạng cục bộ (Local Network)* và *Vị trí (Location)*.
   * **Bước 3:** Thử tắt nguồn máy in, đợi 5 giây và bật lại để máy in cập nhật lại địa chỉ IP.

2. **Khi máy in bị "in sớ" (in giấy dài liên tục với ký tự lạ):**
   * **Bước 1:** Tắt công tắc nguồn máy in ngay lập tức để ngắt chuỗi lệnh bị kẹt.
   * **Bước 2:** Mở nắp máy in, kiểm tra và lấy bớt giấy thừa.
   * **Bước 3:** Khởi động lại máy in để bộ nhớ tự giải phóng, sau đó thao tác in lại đơn hàng từ phần mềm.

3. **Khi thao tác Hủy / Thêm món bị chậm hoặc không ra phiếu bếp:**
   * Hướng dẫn nhân viên thao tác chậm lại 1-2 giây giữa các lần bấm Hủy món và Thêm món mới, tránh bấm liên tục nhiều thao tác cùng một lúc trên màn hình POS.
