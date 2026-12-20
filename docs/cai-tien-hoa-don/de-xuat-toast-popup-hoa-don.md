# Đề xuất nội dung Toast/Popup — Nghiệp vụ nhóm màn Hóa đơn

## Lịch sử thay đổi tài liệu

| Ngày | Vị trí | Người viết | Mô tả |
| --- | --- | --- | --- |
| 20/12/2026 | Toàn bộ | BA | Khởi tạo — đề xuất câu mới cho toàn bộ 669 toast/popup của 5 màn Hóa đơn (A–E), nguồn `srs-toast-popup-hoa-don.md` |

**Mục tiêu:** Một thông báo tốt trả lời ngắn gọn 3 câu hỏi: (1) Chuyện gì vừa xảy ra — bằng ngôn ngữ người dùng, không phải mã lỗi kỹ thuật; (2) Vì sao (nếu biết) — nêu đúng nguyên nhân nghiệp vụ; (3) Giờ phải làm gì — hướng dẫn hành động cụ thể, ngắn gọn.

**Nguyên tắc đề xuất ở đây** (cùng bộ chuẩn với trang "Đề xuất nội dung Toast/Popup — Nghiệp vụ Sản phẩm & Nguyên vật liệu"):

* **Người đọc:** chủ hộ kinh doanh ngoài 40 tuổi, không quen dùng máy tính, chỉ liếc toast 1–3 giây. Đọc lướt một lần phải hiểu ngay (1) việc gì không thực hiện được và (2) cần làm gì. Không dùng thuật ngữ kỹ thuật (id, ikey, request, URL, token, EB HUB, interceptor, mã thô…). Được dùng thuật ngữ nghiệp vụ hóa đơn người dùng thấy trên màn: mẫu số, ký hiệu, cơ quan thuế, chứng thư số, phát hành, hóa đơn điện tử, EasyInvoice, tài khoản kết nối hóa đơn.
* **Giọng văn trang trọng, lịch sự, dễ hiểu:** lỗi chặn thao tác "**Không thể [làm việc] [đối tượng]** do [nguyên nhân]."; lỗi hệ thống "**[Việc] không thành công**. Vui lòng **thử lại** hoặc liên hệ tổng đài."; quy tắc dữ liệu "**[Trường] không được vượt quá N ký tự**."; thiếu dữ liệu "Vui lòng **nhập/chọn [trường]**."; thành công "**[Việc] [đối tượng] thành công**.". Dùng "Vui lòng"; không dùng "Hãy", "bạn", dấu chấm than, mẫu "Chưa [làm] được…", khẩu ngữ. Không đổ lỗi cho người dùng.
* **Không bịa hoặc che nguyên nhân:** chỉ nêu nguyên nhân có trong SRS; chỗ thiếu dữ liệu ghi **[cần Dev bổ sung…]**, **[cần Dev trả thêm…]** hoặc **[cần xác nhận…]**.
* **Hướng dẫn cụ thể, không thừa:** không "Vui lòng kiểm tra lại" chung chung; câu quy tắc đã tự nói cách sửa thì không thêm "Vui lòng".
* **Độ dài** (đếm theo tiếng, không tính placeholder): toast lỗi/cảnh báo 8–12, tối đa 15; toast thành công 3–6, tối đa 8; nội dung popup/banner tối đa 25; nhãn nút tối đa 5. Cần giải thích dài hơn thì nâng thành popup.
* **In đậm** lý do và hướng dẫn (trọn cụm); không in đậm vế "Không thể…"/"… không thành công"; tối đa 2 cụm/câu.
* **Ưu tiên giữ câu gốc:** câu gốc rõ, đúng, đủ ngắn thì giữ nguyên chữ, chỉ thêm in đậm/bỏ dấu "!" (ghi "giữ nguyên câu gốc"). Chỉ viết lại khi có lỗi thật: mã thô, sai nghĩa, mơ hồ, thiếu hướng dẫn, sai chính tả, lộ thuật ngữ kỹ thuật, quá dài, có "bạn"/"!".
* **Câu do hệ thống ngoài trả động** (EasyInvoice, NGP/VTE/MOBI, ngân hàng, sàn, BE): giữ 1 dòng, ghi "Giữ câu do [nguồn] trả về" + **[cần Dev liệt kê… và dịch mã thô]**, kèm câu dự phòng khi gặp mã thô.
* **Số tổng đài:** popup có "liên hệ tổng đài" ghi kèm số tổng đài (toast tự tắt nhanh thì không bắt buộc). **[cần PO chốt 1 số: 19003369 / 190056565 / 1900565653 đang lệch nhau]**
* **Câu dùng chung:** các tình huống lặp lại dùng đúng một mẫu câu ở cả 5 màn (bảng dưới). Pop-up "Cảnh báo cấu hình hóa đơn" chuẩn hoá ở Phần A FR-LIST-02 STT 2–10; toast/pop-up interceptor chuẩn hoá ở Phần A FR-LIST-10 và Phần B FR-EI-08 STT 7–9; các phần khác chỉ trỏ về.
* **Nâng cấp Toast → Popup có nút hành động:** chỉ khi hệ thống đã có sẵn tính năng giải quyết đúng nhu cầu (mở Cấu hình hóa đơn, Mở EasyInvoice, Gia hạn, Sửa hóa đơn, Thêm nhà cung cấp…). Các khối này nằm cuối mỗi FR có áp dụng.

### Câu dùng chung

| Tình huống | Câu dùng chung |
| --- | --- |
| Hết phiên đăng nhập | "**Phiên đăng nhập đã hết hạn**. Vui lòng **đăng nhập lại**." |
| Thiếu quyền | "**Tài khoản chưa có quyền thao tác này**. Vui lòng **liên hệ chủ cửa hàng**." |
| Lỗi hệ thống / mã thô không dịch được | "**Hệ thống đang gặp sự cố**. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| Việc cụ thể thất bại không rõ lý do | "[Việc] không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| Mất mạng | "**Mất kết nối internet**. Vui lòng **kiểm tra đường truyền và thử lại**." |
| Thao tác quá nhiều (HTTP 429) | "**Thao tác quá nhiều lần liên tiếp**. Vui lòng **thử lại sau ít phút**." |
| Không tìm thấy bản ghi | "Không tìm thấy [đối tượng]. Vui lòng **tải lại trang**." |
| Không kết nối được nhà cung cấp hóa đơn | "Không thể kết nối hệ thống hóa đơn điện tử. Vui lòng **thử lại sau**." |
| Tài khoản kết nối hóa đơn sai/hết hiệu lực | "**Tài khoản kết nối hóa đơn không hợp lệ**. Vui lòng **cập nhật cấu hình**." |
| Email sai định dạng | "**Email không hợp lệ**. Vui lòng **nhập theo mẫu ten@gmail.com**." |

---

## Phần A — Màn Danh sách hóa đơn

### FR-LIST-01 — Tra cứu, lọc, chọn hóa đơn, cảnh báo hết hóa đơn

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Cảnh báo (banner) | Số hóa đơn còn lại thấp | Tiêu đề "Cảnh báo hết hóa đơn": "Quý khách còn {{count}} hóa đơn cho mẫu {{pattern}}, vui lòng gia hạn sớm!" · nút "Gia hạn ngay" | Tiêu đề "Cảnh báo hết hóa đơn": "Mẫu {{pattern}} **chỉ còn {{count}} hóa đơn**. Vui lòng **gia hạn sớm**." · nút "Gia hạn ngay" |
| 2 | Cảnh báo (banner) | Đã hết số hóa đơn | "Số lượng hóa đơn mẫu {{pattern}} đã hết, hóa đơn mới sẽ bị lỗi khi phát hành. Vui lòng gia hạn ngay!" · "Đã hết số lượng hóa đơn, không thể phát hành hóa đơn mới" · "Số lượng hóa đơn của quý khách đã hết" · "Vui lòng liên hệ 19003369 để được hỗ trợ" | "Mẫu {{pattern}} **đã hết số lượng hóa đơn**. Vui lòng **gia hạn để tiếp tục phát hành**." · "Không thể phát hành hóa đơn mới do **đã hết số lượng hóa đơn**." · "**Số lượng hóa đơn đã hết**." · "Vui lòng **liên hệ 19003369** để được hỗ trợ." (giữ nguyên câu gốc) **[cần xác nhận 4 câu hiện cùng lúc hay theo từng trường hợp — nếu cùng lúc thì chỉ giữ câu 1 và câu 4]** |
| 3 | Cảnh báo (banner) | Có hóa đơn chưa phát hành/lỗi theo ngày | "{{dates}} có tổng {{unissuedCount}} hóa đơn chưa phát hành và {{errorCount}} hóa đơn lỗi" / "{{dates}} có {{errorCount}} hóa đơn lỗi" / "{{dates}} có tổng {{unissuedCount}} hóa đơn chưa phát hành" | "{{dates}} có tổng **{{unissuedCount}} hóa đơn chưa phát hành** và **{{errorCount}} hóa đơn lỗi**." / "{{dates}} có **{{errorCount}} hóa đơn lỗi**." / "{{dates}} có tổng **{{unissuedCount}} hóa đơn chưa phát hành**." (giữ nguyên câu gốc) + thêm cuối banner "**Nhấn để xem**." (banner đã nhấn được để lọc hóa đơn theo ngày) |
| 4 | Thông tin (dòng bảng) | Danh sách rỗng | "Không tìm thấy dữ liệu" | Giữ nguyên. |
| 5 | Lỗi (không hiện toast) | Khoảng ngày vượt giới hạn / id khách hàng âm / lỗi mạng khi GET | (BE) "Chỉ được chọn tối đa 12 tháng (từ ngày đầu tháng đến ngày cuối tháng) hoặc tối đa 365 ngày." · "customerId không hợp lệ" — FE không hiển thị | "**Chỉ được chọn tối đa 12 tháng hoặc 365 ngày**." · "Thao tác không thành công. Vui lòng **tải lại trang**." (lỗi xảy ra khi lọc/phát hành, người dùng không chọn khách hàng — tránh để người dùng đi sửa khách hàng) · "**Mất kết nối internet**. Vui lòng **kiểm tra đường truyền và thử lại**." **[cần Dev bổ sung hiển thị — hiện danh sách không tải được nhưng màn hình không báo gì]** |
| 6 | Tooltip | Rê chuột vào biểu tượng cảnh báo trên dòng | Nội dung lỗi phát hành của hóa đơn | Giữ nguyên (hiển thị dữ liệu lỗi phát hành, câu chuẩn hoá ở FR-LIST-09 STT 2). |
| 7 | Cảnh báo (pop-up readiness, mới) | Mở màn Hóa đơn khi bộ nhớ đệm readiness đã có và chứa cảnh báo | Tiêu đề "Cảnh báo cấu hình hóa đơn" + các mục cảnh báo như FR-LIST-02 STT 2–10 + nút "Để sau" | Dùng chung câu với FR-LIST-02 STT 2–10 · nút "Để sau" (giữ nguyên). **[cần xác nhận PO: mục "hết số lượng hóa đơn" trùng với banner STT 2 — người dùng thấy 2 lần cùng một cảnh báo]** |

### FR-LIST-02 — Phát hành 1 hóa đơn

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Cảnh báo (pop-up) | Chưa cấu hình hóa đơn điện tử | Tiêu đề "Cảnh báo": "Bạn chưa cấu hình hóa đơn điện tử. Vui lòng cấu hình hệ thống để tiếp tục phát hành hóa đơn." · nút "Cấu hình" / "Đóng" | Tiêu đề "Cảnh báo": "Không thể phát hành hóa đơn do **chưa cấu hình hóa đơn điện tử**. Vui lòng **nhấn Cấu hình để thiết lập**." · nút "Cấu hình" / "Đóng" |
| 2 | Cảnh báo (pop-up readiness) | Tài khoản kết nối hóa đơn không hợp lệ | Tiêu đề pop-up "Cảnh báo cấu hình hóa đơn"; mục: "Tài khoản kết nối hóa đơn không đúng" — "Tài khoản kết nối hóa đơn chưa hợp lệ hoặc đã hết hiệu lực. Bạn cập nhật lại thông tin kết nối để tiếp tục phát hành hóa đơn và đồng bộ trạng thái hóa đơn." · nút "Cập nhật ngay" | Tiêu đề pop-up "Cảnh báo cấu hình hóa đơn"; mục: "Tài khoản kết nối hóa đơn không hợp lệ" — "Vui lòng **cập nhật thông tin kết nối để tiếp tục phát hành hóa đơn**." · nút "Cập nhật ngay" |
| 3 | Cảnh báo (pop-up readiness) | Loại ký HSM không được phép | "Loại hình phát hành hóa đơn không được hỗ trợ" — "Loại hình phát hành hóa đơn {{method}} không được hỗ trợ khi chọn ký token trên hệ thống hóa đơn. Bạn cần cập nhật lại Loại hình phát hành hóa đơn hoặc chọn lại loại ký trên trang hóa đơn EasyInvoice" · nút "Cập nhật loại hình" | "Loại hình phát hành hóa đơn không được hỗ trợ" (giữ nguyên) — "Loại hình {{method}} **không dùng được khi ký bằng USB Token**. Vui lòng **đổi loại hình phát hành**." (nút dẫn tới Cấu hình hóa đơn nên câu chỉ hướng dẫn một nơi) · nút "Cập nhật loại hình" |
| 4 | Cảnh báo (pop-up readiness) | Chưa có chứng thư số | "Chứng thư số không hợp lệ" — "Chứng thư số không hợp lệ, bạn cần đăng ký lại hoặc chọn chứng thư số hợp lệ trên trang EasyInvoice" · nút "Mở EasyInvoice" | "Chứng thư số không hợp lệ" (giữ nguyên) — "Vui lòng **đăng ký lại hoặc chọn chứng thư số hợp lệ trên EasyInvoice**." · nút "Mở EasyInvoice" |
| 5 | Cảnh báo (pop-up readiness) | Chứng thư số hết hạn | "Chứng thư số hết hạn" — (mô tả như STT 4) · nút "Mở EasyInvoice" | "Chứng thư số đã hết hạn" — mô tả dùng chung câu với STT 4 · nút "Mở EasyInvoice" |
| 6 | Cảnh báo (pop-up readiness) | Lỗi chứng thư khác | Tiêu đề = thông điệp lỗi do EasyInvoice trả — (mô tả như STT 4) | Giữ tiêu đề do EasyInvoice trả về. **[cần Dev liệt kê các câu EasyInvoice trả và dịch mã thô]**; mã thô/không dịch được thì tiêu đề dự phòng "Chứng thư số không hợp lệ" — mô tả dùng chung câu với STT 4 · nút "Mở EasyInvoice" |
| 7 | Cảnh báo (pop-up readiness) | Lỗi mẫu số đang dùng | Tiêu đề = "{{message}}" do dịch vụ trả; mô tả "Cập nhật mẫu số hóa đơn đang dùng." · nút "Cập nhật mẫu số" | Giữ tiêu đề "{{message}}" do dịch vụ hóa đơn trả về. **[cần Dev liệt kê các câu dịch vụ trả và dịch mã thô]**; mã thô thì tiêu đề dự phòng "Mẫu số hóa đơn đang dùng không hợp lệ" — mô tả "Vui lòng **cập nhật mẫu số hóa đơn đang dùng**." · nút "Cập nhật mẫu số" |
| 8 | Cảnh báo (pop-up readiness) | Hết số lượng hóa đơn của mẫu đang dùng | "Gói hóa đơn đã hết số lượng" — "Gia hạn gói để tiếp tục phát hành hóa đơn." | "Gói hóa đơn đã hết số lượng" (giữ nguyên) — "Vui lòng **gia hạn gói để tiếp tục phát hành hóa đơn**." · bổ sung nút "Gia hạn ngay", xem cuối mục FR-LIST-02. |
| 9 | Cảnh báo (pop-up readiness) | Bị chặn bán hàng nhưng không rõ lý do cụ thể | "Cấu hình hóa đơn chưa đầy đủ hoặc đã bị chặn phát hành hóa đơn" — "Cấu hình hóa đơn chưa đầy đủ hoặc đã bị chặn phát hành hóa đơn, vui lòng kiểm tra và cập nhật lại thông tin." | "Cấu hình chưa đầy đủ hoặc bị chặn phát hành" (rút gọn tiêu đề) — "Vui lòng **cập nhật tại Cấu hình hóa đơn hoặc liên hệ tổng đài**." · bổ sung nút "Cập nhật ngay", xem cuối mục FR-LIST-02. **[cần Dev trả thêm lý do chặn cụ thể nếu có]** |
| 10 | Cảnh báo (chân pop-up readiness) | Pop-up có thời hạn khóa | "Lưu ý: Quý khách cần xử lý toàn bộ cảnh báo trước {{time}} ngày {{date}} để đảm bảo tính năng tạo đơn hàng không bị gián đoạn. Sau thời hạn trên, hệ thống sẽ tự động khóa tính năng này." (khi không có hạn: "Vui lòng xử lý toàn bộ cảnh báo trong vòng 12 giờ. Nếu quá thời hạn, hệ thống sẽ tự động khóa tính năng tạo đơn hàng.") | "Lưu ý: Vui lòng **xử lý toàn bộ cảnh báo trước {{time}} ngày {{date}}**. Sau thời hạn này, hệ thống sẽ **khóa tính năng tạo đơn hàng**." (khi không có hạn: "Vui lòng **xử lý toàn bộ cảnh báo trong vòng 12 giờ**. Sau thời hạn này, hệ thống sẽ **khóa tính năng tạo đơn hàng**." **[cần Dev hiện giờ/ngày hết hạn cụ thể như câu có hạn — người dùng không biết 12 giờ tính từ lúc nào]**) · nút "Để sau" và các nút theo ngữ cảnh giữ nguyên |
| 11 | Cảnh báo (pop-up) | Loại hình phát hành = Token mới tạo lập, status = 0 | Tiêu đề "Thông báo": "Quý khách vui lòng lên hóa đơn phát hành hóa đơn để ký gửi thông điệp!" · nút "Hủy" | Chuyển thành popup có nút hành động, xem cuối mục FR-LIST-02. |
| 12 | Cảnh báo (pop-up xác nhận) | Ngày phát sinh < hôm nay | Tiêu đề "Thông báo": "Tồn tại hóa đơn có ngày tạo lập nhỏ hơn ngày hiện tại. Bạn có muốn chuyển những hóa đơn này về ngày hiện tại không?" · nút "Đồng ý" | Tiêu đề "Thông báo": "Hóa đơn **lập trước ngày hôm nay**. Khi phát hành, ngày hóa đơn sẽ **chuyển về ngày hôm nay**." · nút "Đóng" / "Đồng ý" (bổ sung nút "Đóng" để người dùng có thể dừng) |
| 13 | Xác nhận (pop-up) | Phát hành 1 hóa đơn | Tiêu đề "Phát hành hóa đơn": "Bạn có chắc chắn muốn phát hành hóa đơn này không?" · nút "Phát hành" | Tiêu đề "Phát hành hóa đơn": "Xác nhận **phát hành hóa đơn này**?" · nút "Phát hành" |
| 14 | Cảnh báo (pop-up) | Mẫu số trống | Tiêu đề "Mẫu số hóa đơn không hợp lệ": "Mẫu số hóa đơn đang để trống vui lòng cập nhật lại mẫu số để phát hành" | Tiêu đề "Mẫu số hóa đơn không hợp lệ": "**Mẫu số hóa đơn đang để trống**. Vui lòng **chọn mẫu số để phát hành**." |
| 15 | Cảnh báo (pop-up) | Mẫu số khác năm hiện tại | Tiêu đề "Mẫu số hóa đơn không hợp lệ": "Mẫu số hóa đơn chọn khác năm hiện tại vui lòng cập nhật lại mẫu số để phát hành" | Tiêu đề "Mẫu số hóa đơn không hợp lệ": "**Mẫu số hóa đơn không thuộc năm hiện tại**. Vui lòng **chọn mẫu số của năm hiện tại**." |
| 16 | Lỗi (validate trong pop-up chọn mẫu số) | Gửi khi chưa chọn mẫu số | Ô chọn đổi viền đỏ (không có toast); nội dung validate trong modal Sửa là "Vui lòng chọn mẫu số hóa đơn!" | "Vui lòng **chọn mẫu số hóa đơn**." **[cần Dev bổ sung hiển thị dòng chữ dưới ô chọn — hiện chỉ có viền đỏ]** |
| 17 | Thành công (toast) | Đổi mẫu số + phát hành 1 hóa đơn thành công | "Gửi dữ liệu thành công!" | "Đã gửi, **chờ cơ quan thuế xử lý**." (toast thành công chỉ nghĩa là đã nhận yêu cầu — BR-hoa-don-02-005) |
| 18 | Thành công (toast) | Phát hành 1 hóa đơn thành công | Nội dung do BE trả (`reason`) — theo đoán từ code là "Gửi dữ liệu thành công" [ASSUMPTION: cần Test chốt câu thật] | Dùng chung câu với STT 17. **[cần Dev cố định câu ở FE thay vì hiện `reason` BE trả]** |
| 19 | Lỗi (toast) | Không cài chứng thư số (Token) | "Vui lòng cài đặt chứng thư số trước khi phát hành hóa đơn!" (tiêu đề "Thông báo") | "Vui lòng **cài đặt chứng thư số** trước khi phát hành hóa đơn." (giữ nguyên câu gốc, bỏ dấu chấm than) |
| 20 | Lỗi (toast) | Token: chọn quá 20 hóa đơn | "Vui lòng chọn tối đa 20 hóa đơn để phát hành" (tiêu đề "Thông báo") | "Vui lòng **chọn tối đa 20 hóa đơn** để phát hành." (giữ nguyên câu gốc) |
| 21 | Thành công (toast) | Token: ký và gửi xong | "Phát hành hóa đơn thành công" | "Phát hành hóa đơn thành công." (giữ nguyên câu gốc) |
| 22 | Lỗi (toast, từ BE) | Task type không xác định được (trạng thái/loại hình không khớp) | "Loại nhật ký không được để trống" | "Phát hành hóa đơn không thành công. Vui lòng **tải lại trang và thử lại**." **[cần Dev xác nhận nguyên nhân cụ thể: trạng thái hóa đơn hay loại hình phát hành không khớp, để nêu lý do]** |
| 23 | Lỗi (toast, từ BE) | Lỗi kết nối nhà cung cấp hóa đơn | Nội dung do nhà cung cấp/BE trả (không liệt kê hết ở đây); nếu chưa dịch sẽ hiện mã thô | Giữ câu do nhà cung cấp hóa đơn trả về. **[cần Dev liệt kê các câu nhà cung cấp trả và dịch mã thô]**; mã thô/không dịch được thì dùng câu dự phòng: "Không thể kết nối hệ thống hóa đơn điện tử. Vui lòng **thử lại sau**." |

*Ghi chú chuẩn hoá pop-up "Cảnh báo cấu hình hóa đơn" (STT 2–10, dùng chung cho FR-LIST-01 STT 7, FR-LIST-03 STT 11 và các phần B–E):*
* *Tiêu đề pop-up giữ "Cảnh báo cấu hình hóa đơn".*
* *Mỗi mục gồm: tiêu đề mục = **lý do** (ngắn, không "bạn"); mô tả = **hướng dẫn** bắt đầu bằng "Vui lòng…" (không lặp lại lý do); nút xử lý ≤ 5 chữ.*
* *Mục có tiêu đề do EasyInvoice/dịch vụ trả động (STT 6, 7) dùng tiêu đề dự phòng khi gặp mã thô.*
* *Chân pop-up (STT 10) giữ cùng một câu ở mọi màn; nút "Để sau" giữ nguyên.*

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-LIST-02)

**STT 8 — Gói hóa đơn đã hết số lượng (mục trong pop-up readiness chưa có nút xử lý)**

* Tiêu đề mục: "Gói hóa đơn đã hết số lượng"
* Nội dung: "Vui lòng **gia hạn gói để tiếp tục phát hành hóa đơn**."
* Nút hành động: **"Gia hạn ngay"** (mở modal thông tin gói dịch vụ — như nút "Gia hạn ngay" ở banner FR-LIST-01 STT 1 và actionKey PACKAGE_INFO ở FR-LIST-09)
* Nút phụ: "Để sau" (nút chung của pop-up)

*Ghi chú: Không thêm tính năng mới — dùng lại modal thông tin gói đã có trên màn.*

**STT 9 — Cấu hình hóa đơn chưa đầy đủ hoặc bị chặn (mục chưa có nút xử lý)**

* Tiêu đề mục: "Cấu hình hóa đơn chưa đầy đủ hoặc đã bị chặn phát hành hóa đơn"
* Nội dung: "Vui lòng **cập nhật tại Cấu hình hóa đơn hoặc liên hệ tổng đài**."
* Nút hành động: **"Cập nhật ngay"** (chuyển màn Cấu hình hóa đơn — như nút ở STT 2)
* Nút phụ: "Để sau" (nút chung của pop-up)

*Ghi chú: Nếu Dev trả được lý do chặn cụ thể thì thay tiêu đề mục bằng lý do đó.*

**STT 11 — Hóa đơn ký token cần ký gửi ở nơi khác**

* Tiêu đề: "Thông báo"
* Nội dung: "Hóa đơn **cần ký số trước khi gửi cơ quan thuế**. Vui lòng **phát hành hóa đơn trên EasyInvoice**." **[cần xác nhận "lên hóa đơn" trong câu gốc là trang EasyInvoice hay màn Hóa đơn EasyInvoice]**
* Nút hành động: **"Mở EasyInvoice"** (mở EasyInvoice ở tab mới — như nút ở STT 4)
* Nút phụ: "Đóng" (thay cho "Hủy")

*Ghi chú: Nếu nơi ký gửi là màn Hóa đơn EasyInvoice trong EasyPOS thì nút hành động đổi thành "Mở hóa đơn EasyInvoice" (chuyển màn /invoice-ei). Chưa xác nhận được thì giữ nội dung trên, chỉ có nút "Đóng".*

### FR-LIST-03 — Phát hành hàng loạt

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Lỗi (toast) | Bấm Phát hành khi chưa chọn | "Vui lòng chọn hóa đơn để phát hành" (tiêu đề "Thông báo") | "Vui lòng **chọn hóa đơn** để phát hành." (giữ nguyên câu gốc) |
| 2 | Cảnh báo (pop-up) | Có hóa đơn ngày < hôm nay | "Tồn tại hóa đơn có ngày tạo lập nhỏ hơn ngày hiện tại. Bạn có muốn chuyển những hóa đơn này về ngày hiện tại không?" | "Một số hóa đơn **lập trước ngày hôm nay**. Khi phát hành, ngày hóa đơn sẽ **chuyển về ngày hôm nay**." · nút "Đóng" / "Đồng ý" |
| 3 | Xác nhận (pop-up) | Phát hành hàng loạt | Tiêu đề "Phát hành hóa đơn": "Bạn có chắc chắn muốn phát hành những hóa đơn này không?" · nút "Phát hành" | Tiêu đề "Phát hành hóa đơn": "Xác nhận **phát hành các hóa đơn đã chọn**?" · nút "Phát hành" |
| 4 | Thông báo (modal) | Có kết quả xử lý | Tiêu đề "Kết quả xử lý": "Số chứng từ được xử lý: {n}" · "Số chứng từ xử lý thành công: {n}" · "Số chứng từ xử lý không thành công: {n}" | Tiêu đề "Kết quả xử lý": "Tổng số hóa đơn: {n}" · "Đã gửi phát hành: {n}" · "Không thành công: {n}" |
| 5 | Lỗi (dòng trong modal) | Mẫu số trống | "Mẫu số hóa đơn để trống, cập nhật lại mẫu số để phát hành hóa đơn" | "**Mẫu số hóa đơn đang để trống**. Vui lòng **cập nhật mẫu số**." |
| 6 | Lỗi (dòng trong modal) | Mẫu số khác năm | "Mẫu số hóa đơn khác năm hiện tại, cập nhật lại mẫu số để phát hành hóa đơn" | "**Mẫu số hóa đơn khác năm hiện tại**. Vui lòng **cập nhật mẫu số**." |
| 7 | Lỗi (dòng trong modal) | Hóa đơn có kết quả CQT | "Trạng thái hóa đơn không hợp lệ" | "Không thể phát hành do **hóa đơn đã gửi cơ quan thuế**." |
| 8 | Lỗi (toast) | Token: > 20 hóa đơn | "Vui lòng chọn tối đa 20 hóa đơn để phát hành" | Dùng chung câu với FR-LIST-02 STT 20. |
| 9 | Lỗi (toast) | HTTP lỗi khi phát hành hàng loạt | Đối tượng lỗi hiển thị trực tiếp (xem E5) | "Phát hành không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." **[cần Dev sửa: hiện câu BE trả như interceptor, chỉ dùng câu này khi không có câu]** |
| 10 | Lỗi (toast, BE) | Id khách hàng âm | "customerId không hợp lệ" | "Thao tác không thành công. Vui lòng **tải lại trang**." (lỗi xảy ra khi lọc/phát hành, người dùng không chọn khách hàng — tránh để người dùng đi sửa khách hàng) |
| 11 | Các pop-up readiness | Như FR-LIST-02 STT 2–10 | — | Dùng chung câu với FR-LIST-02 STT 2–10. |

### FR-LIST-04 — Sửa hóa đơn chưa phát hành

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Lỗi (validate) | Chưa chọn mẫu số | "Vui lòng chọn mẫu số hóa đơn!" | "Vui lòng **chọn mẫu số hóa đơn**." |
| 2 | Cảnh báo (pop-up) | Tổng tiền thanh toán = 0 | Tiêu đề "Cảnh báo!": "Hóa đơn chưa có giá trị [Tổng tiền thanh toán]. Bạn có muốn tiếp tục lưu hóa đơn không?" · nút "Quay lại" / "Đồng ý" | Tiêu đề "Cảnh báo": "**Tổng tiền thanh toán của hóa đơn đang bằng 0**. Vui lòng xác nhận **lưu hóa đơn với giá trị 0**." · nút "Quay lại" / "Đồng ý" |
| 3 | Thành công (toast) | Sửa thành công | "Cập nhật hóa đơn thành công" | "Cập nhật hóa đơn thành công." (giữ nguyên câu gốc) |
| 4 | Lỗi (toast) | ID không khớp | "ID không hợp lệ" | "Không thể lưu hóa đơn. Vui lòng **tải lại trang và mở lại hóa đơn**." |
| 5 | Lỗi (toast) | Không tìm thấy hóa đơn | "Không tìm thấy hóa đon" | "Không tìm thấy hóa đơn. Vui lòng **tải lại trang**." |
| 6 | Lỗi (toast) | Khách hàng không tồn tại | "Không tìm thấy thông tin khách hàng" | "Không tìm thấy khách hàng. Vui lòng **chọn khách hàng khác**." |
| 7 | Lỗi (toast) | Ngày hóa đơn tương lai | "Ngày hóa đơn không được lớn hơn ngày hiện tại" | "Ngày hóa đơn **không được lớn hơn ngày hiện tại**." (giữ nguyên câu gốc) |
| 8 | Lỗi (toast) | Hóa đơn đã phát hành | "Hóa đơn đã phát hành, không thể sửa thông tin" | "Không thể sửa hóa đơn do **hóa đơn đã được phát hành**." |
| 9 | Cảnh báo (pop-up, không thấy được gọi từ màn này) | Xác nhận sửa hóa đơn khi tổng tiền = 0 | Tiêu đề "Xác nhận sửa hóa đơn": "Hóa đơn chưa có giá trị [Tổng tiền thanh toán]. Bạn có muốn tiếp tục sửa hóa đơn không?" | Không chạy — không đề xuất. (Nếu Dev dùng lại thì dùng chung câu với STT 2.) |

### FR-LIST-05 — Xem hóa đơn (PDF) và xem chi tiết

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Thành công (toast) | Lấy PDF thành công | Tiêu đề "Thông báo": "Gửi dữ liệu thành công" [ASSUMPTION: nội dung `reason` do BE trả] | — (không hiển thị câu cho người dùng): PDF đã mở ở tab mới, không cần toast. **[cần xác nhận PO bỏ toast]**; nếu vẫn giữ thì dùng "Mở hóa đơn thành công." |
| 2 | Lỗi (toast) | Hóa đơn thuế không tìm thấy | `reason` do BE trả, mặc định "Không tìm thấy hóa đơn thuế" | Giữ câu do BE trả về. **[cần Dev liệt kê các câu BE trả và dịch mã thô]**; câu mặc định: "Không tìm thấy hóa đơn thuế. Vui lòng **tải lại trang**." |
| 3 | Lỗi (toast) | Lỗi nghiệp vụ từ API | Mã lỗi `message[0].code` (tiêu đề "Thông báo") | "Mở hóa đơn không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." **[cần Dev hiện câu đã dịch `message[0].message` thay vì mã `code`; chỉ dùng câu này khi không có câu dịch]** |
| 4 | Lỗi (toast) | Ikey rỗng | "Ikey không được bỏ trống" | Dùng chung câu với STT 3. **[cần Dev xác nhận khi nào hóa đơn thiếu mã tra cứu để nêu lý do]** |
| 5 | Lỗi (toast) | Không tìm thấy hóa đơn | "Không tìm thấy hóa đơn" | "Không tìm thấy hóa đơn. Vui lòng **tải lại trang**." |
| 6 | Lỗi (toast) | Cấu hình tài khoản EI sai | "URL đang bỏ trống" · "URL không hợp lệ" · "Tài khoản không hợp lệ" · "Mật khẩu đang bỏ trống" | Chuyển thành popup, xem cuối mục FR-LIST-05. |
| 7 | Thông báo | Xem lỗi PDF lần chuyển sang modal PDF hóa đơn thuế | Modal xem trước PDF (không có chữ cố định) | Giữ nguyên. |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-LIST-05)

**STT 6 — Tài khoản kết nối hóa đơn sai/thiếu (URL, tài khoản, mật khẩu)**

* Tiêu đề: "Thông báo"
* Nội dung: "Không thể mở hóa đơn do **tài khoản kết nối hóa đơn không hợp lệ**. Vui lòng **cập nhật tại Cấu hình hóa đơn**."
* Nút hành động: **"Cập nhật ngay"** (chuyển màn Cấu hình hóa đơn — như nút ở FR-LIST-02 STT 2)
* Nút phụ: "Đóng"

*Ghi chú: Gộp cả 4 câu "URL đang bỏ trống", "URL không hợp lệ", "Tài khoản không hợp lệ", "Mật khẩu đang bỏ trống" vào một popup — người dùng không cần biết URL. Người dùng không có quyền vào Cấu hình hóa đơn thì ẩn nút hành động và dùng toast "**Tài khoản kết nối hóa đơn không hợp lệ**. Vui lòng **cập nhật cấu hình**."*

### FR-LIST-06 — Gửi hóa đơn qua email

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Cảnh báo (tooltip) | Email sai định dạng | Giá trị i18n `easyPos.alert.email` (chưa tìm được bản dịch trong file đã đọc) | "**Email không hợp lệ**. Vui lòng **nhập theo mẫu ten@gmail.com**." **[cần Dev bổ sung bản dịch; nút Gửi nên bị khóa khi còn lỗi]** |
| 2 | Cảnh báo (tooltip) | Quá 5 email | Giá trị i18n `easyPos.alert.maxNumberOfEmail` | "**Chỉ được nhập tối đa 5 email**." **[cần Dev bổ sung bản dịch]** |
| 3 | Cảnh báo (tooltip) | Email trùng | Giá trị i18n `easyPos.alert.duplicatedEmail` | "**Email không được trùng nhau**. Vui lòng **xoá email bị trùng**." **[cần Dev bổ sung bản dịch]** |
| 4 | Thành công (toast) | Gửi thành công | "Gửi dữ liệu thành công" | "Gửi hóa đơn qua email thành công." |
| 5 | Lỗi (toast) | Thiếu id/ikey/email | "Không tìm thấy id đơn hàng" · "Ikey hóa đơn không được bỏ trống" · "Email không được để trống" | "Không tìm thấy hóa đơn. Vui lòng **tải lại trang**." (dùng chung câu với STT 6) · "Gửi email không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." · "**Email** không được để trống." |
| 6 | Lỗi (toast) | Không tìm thấy hóa đơn | "Không tìm thấy hóa đơn" | "Không tìm thấy hóa đơn. Vui lòng **tải lại trang**." |
| 7 | Lỗi (toast) | Email trùng (BE) | "Không được nhập trùng email" | Dùng chung câu với STT 3. |
| 8 | Lỗi (toast) | Email sai (BE) | "Email không hợp lệ" | Dùng chung câu với STT 1. |
| 9 | Lỗi (toast) | Quá 5 email (BE) | "Số lượng mail tối đa" | Dùng chung câu với STT 2. |
| 10 | Lỗi (toast) | MOBI email sai | "Email đăng nhập không hợp lệ" | Dùng chung câu với STT 1. |
| 11 | Lỗi (toast) | VTE gửi thất bại | "Gửi dữ liệu thất bại" | "Gửi email không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." **[cần Dev trả thêm email gửi không thành công]** |

### FR-LIST-07 — Đổi mẫu số hóa đơn hàng loạt

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Thông báo (modal) | Mở modal | Tiêu đề "Cập nhật mẫu số hóa đơn": "Cập nhật lại mẫu số hóa đơn cho tất cả hóa đơn được chọn (n hóa đơn)." | Tiêu đề "Cập nhật mẫu số hóa đơn": "Cập nhật lại mẫu số hóa đơn cho tất cả hóa đơn được chọn (**n hóa đơn**)." (giữ nguyên câu gốc) |
| 2 | Lỗi (validate) | Chưa chọn mẫu số | "Vui lòng chọn mẫu số hóa đơn!" (viền đỏ) | Dùng chung câu với FR-LIST-04 STT 1. |
| 3 | Thành công (toast) | Cập nhật thành công | Nội dung BE trả; mặc định "Cập nhật mẫu số hóa đơn thành công!" | "**Đang cập nhật mẫu số**, vui lòng chờ." **[cần Dev bổ sung thông báo khi xử lý nền xong hoặc lỗi — hiện người dùng không biết kết quả]** |
| 4 | Thành công (toast) | Đổi + phát hành 1 hóa đơn | "Gửi dữ liệu thành công!" | Dùng chung câu với FR-LIST-02 STT 17. |
| 5 | Lỗi (toast) | Mẫu số rỗng | "Mẫu số hóa đơn không được để trống" | "**Mẫu số hóa đơn** không được để trống." (giữ nguyên câu gốc) |
| 6 | Lỗi (toast) | Danh sách rỗng khi không chọn tất cả | "Danh sách hóa đơn không được để trống" | "Vui lòng **chọn hóa đơn cần cập nhật mẫu số**." |
| 7 | Lỗi (toast) | Lỗi khác | `reason` / `message[0].message` / `title` / "Đã có lỗi xảy ra" | Giữ câu do BE trả về. **[cần Dev liệt kê các câu BE trả và dịch mã thô]**; câu mặc định thay "Đã có lỗi xảy ra": "Cập nhật không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 8 | Thông báo (modal) | Kết quả khi có `countAll` | Modal "Kết quả xử lý" như FR-LIST-03 STT 4 | Dùng chung câu với FR-LIST-03 STT 4. |

### FR-LIST-08 — Xuất Excel

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Cảnh báo (toast) | Danh sách rỗng | "Không có dữ liệu để xuất excel" | "**Không có hóa đơn để xuất Excel**. Vui lòng **thay đổi bộ lọc**." |
| 2 | Thành công (toast) | Nhận file ngay | Tiêu đề "Xuất file": "Xuất file Excel thành công" | Tiêu đề "Xuất file": "Xuất file Excel thành công." (giữ nguyên câu gốc) |
| 3 | Thông báo (modal) | BE xử lý nền | Tiêu đề "Xuất File": "Hệ thống đang xử lý xuất file, bạn vui lòng chờ trong giây lát." · "Sau khi xử lý xong bạn có thể tải file bằng cách vào: tài khoản → lịch sử đồng bộ hoặc Xem tại đây tại phần thông báo." | Tiêu đề "Xuất File": "Hệ thống **đang xử lý xuất file**." · "Khi hoàn tất, vui lòng **tải file tại mục Thông báo**." |
| 4 | Cảnh báo (toast) | Phản hồi lạ | "Định dạng phản hồi không mong đợi" | "Xuất file Excel không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 5 | Lỗi (toast) | Lỗi HTTP (gồm cả lỗi "tiến trình khác đang xử lý") | "Có lỗi xảy ra khi xuất Excel" | Dùng chung câu với STT 4. **[cần Dev hiện câu STT 6 khi BE báo đang có tiến trình khác]** |
| 6 | Lỗi (toast, BE) | Tiến trình khác đang chạy | "Có tiến trình khác đang được xử lý." (có thể không hiển thị do FE thay) | "Đang có **yêu cầu xuất file khác**. Vui lòng **thử lại sau 30 giây**." |
| 7 | Lỗi (toast, hàm cũ) | > 2.500 hóa đơn | "Vui lòng xuất excel với tổng số hoá đơn không vượt quá 2500" | Không chạy — không đề xuất. |
| 8 | Lỗi (toast, hàm cũ) | Lỗi xuất | "Có lỗi xảy ra lúc yêu cầu xuất excel khách hàng/nhà cung cấp!!" (câu sai ngữ cảnh) | Không chạy — không đề xuất. |
| 9 | Thành công (toast, hàm cũ) | Xuất xong | "Yêu cầu xuất file Excel thành công " | Không chạy — không đề xuất. |

### FR-LIST-09 — Xem lỗi phát hành & hướng dẫn khắc phục

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Hướng dẫn (tour) | Lần đầu thấy biểu tượng cảnh báo | Tiêu đề "Hướng dẫn": "Nhấn vào để xem chi tiết lỗi và hướng dẫn khắc phục (nếu có)" · nút "Đóng" | Tiêu đề "Hướng dẫn": "**Nhấn vào** để xem chi tiết lỗi và hướng dẫn khắc phục (nếu có)." · nút "Đóng" (giữ nguyên câu gốc) |
| 2 | Cảnh báo (tooltip) | Rê chuột biểu tượng cảnh báo | Nội dung lỗi (chuỗi hoặc `message` trong JSON) | Giữ câu do dịch vụ hóa đơn ghi về. **[cần Dev liệt kê các câu lỗi phát hành và dịch mã thô]**; mã thô/không dịch được thì dùng: "Phát hành không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 3 | Thông báo (modal) | Nhấn biểu tượng có `actionKey` | Tiêu đề "Thông báo lỗi" + nội dung lỗi/`solution` + nút "Hướng dẫn sửa lỗi" [ASSUMPTION: tiêu đề nút lấy từ `easyPos.invoice.fixError`] | Tiêu đề "Thông báo lỗi" (giữ nguyên) + nội dung giữ câu do dịch vụ hóa đơn trả về (như STT 2) · nút đặt theo nơi đến: INVOICE_CONFIG "Mở Cấu hình hóa đơn" · CUSTOMER "Sửa khách hàng" · PUBLISH_INVOICE "Phát hành lại" · PACKAGE_INFO "Gia hạn ngay" **[cần xác nhận đổi nhãn nút "Hướng dẫn sửa lỗi" — nút thực tế chuyển màn chứ không mở hướng dẫn]** |

### FR-LIST-10 — Toast/Pop-up dùng chung (interceptor)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Lỗi (toast) | `status=false` ở HTTP 200 / HTTP lỗi | `message[0].message` hoặc mã thô | Giữ câu do BE trả về. **[cần Dev liệt kê các câu BE trả và dịch mã thô]**; mã chưa có bản dịch thì không hiện mã thô mà dùng câu dự phòng: "**Hệ thống đang gặp sự cố**. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 2 | Lỗi (toast) | Mất mạng | "Mất kết nối internet, vui lòng kiểm tra lại đường truyền và thử lại sau." | "**Mất kết nối internet**. Vui lòng **kiểm tra đường truyền và thử lại**." |
| 3 | Lỗi (toast) | HTTP 429 | "Bạn đang thực hiện quá nhiều yêu cầu trong thời gian ngắn. Vui lòng thử lại sau." | "**Thao tác quá nhiều lần liên tiếp**. Vui lòng **thử lại sau ít phút**." |
| 4 | Lỗi (pop-up) | Token hết hạn | Tiêu đề "Đăng nhập thất bại": "Phiên đăng nhập của quý khách đã hết hạn…" | Tiêu đề "Thông báo": "**Phiên đăng nhập đã hết hạn**. Vui lòng **đăng nhập lại**." · nút "Đăng nhập lại" **[cần xác nhận nhãn nút hiện tại]** |
| 5 | Lỗi (pop-up) | Hết hạn dùng thử | "Thời hạn dùng thử của phần mềm ĐÃ HẾT HẠN…" | "**Thời hạn dùng thử phần mềm đã hết**. Vui lòng **thanh toán hoặc gia hạn để tiếp tục sử dụng**." · bổ sung nút "Gia hạn ngay", xem cuối mục FR-LIST-10. |
| 6 | Lỗi (pop-up) | Tài khoản khóa/hết hạn | "Tài khoản của bạn đã bị khóa hoặc hết hạn phần mềm…" | "**Tài khoản đã bị khóa hoặc hết hạn sử dụng phần mềm**. Vui lòng **thanh toán hoặc gia hạn để tiếp tục sử dụng**." · bổ sung nút "Gia hạn ngay", xem cuối mục FR-LIST-10. **[cần Dev tách 2 trường hợp "bị khóa" và "hết hạn" để nêu đúng lý do]** |

*Ghi chú chuẩn hoá toast dùng chung (dùng cho B FR-EI-08, C FR-ECOM-10, D FR-CFG-20, E FR-TAX-10): tiêu đề toast luôn "Thông báo"; STT 1 không bao giờ hiện mã thô; STT 2, 3, 4 dùng đúng câu chung của bộ chuẩn; STT 5, 6 giữ cùng câu ở mọi màn.*

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-LIST-10)

**STT 5 & 6 — Hết hạn dùng thử / tài khoản hết hạn phần mềm**

* Tiêu đề: "Thông báo"
* Nội dung: như cột đề xuất STT 5 / STT 6.
* Nút hành động: **"Gia hạn ngay"** (mở modal thông tin gói dịch vụ — như nút "Gia hạn ngay" ở banner FR-LIST-01 STT 1)
* Nút phụ: "Đóng"

*Ghi chú: [cần xác nhận modal thông tin gói mở được khi tài khoản đã hết hạn/bị chặn]. Trường hợp "tài khoản bị khóa" (không phải hết hạn) thì ẩn nút "Gia hạn ngay", nội dung đổi thành "**Tài khoản đã bị khóa**. Vui lòng **liên hệ tổng đài**."*

---

## Phần B — Màn Hóa đơn EasyInvoice

### FR-EI-01 — Truy cập màn, tra cứu, lọc, cấu hình cột

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Thông tin (dòng bảng) | Danh sách rỗng (kể cả khi BE trả `status=false`) | "Không có dữ liệu" | Giữ nguyên. |
| 2 | Lỗi (không hiện toast) | Khoảng ngày > 12 tháng và > 365 ngày | (BE) "Chỉ được chọn tối đa 12 tháng (từ ngày đầu tháng đến ngày cuối tháng) hoặc tối đa 365 ngày." | Dùng chung câu với Phần A FR-LIST-01 STT 5 (câu khoảng ngày). **[cần Dev bổ sung hiển thị — hiện danh sách giữ dữ liệu cũ, không báo gì]** |
| 3 | Lỗi (không hiện toast) | Thiếu từ ngày hoặc đến ngày | (BE) "Thời gian không để trống" | "Vui lòng **chọn từ ngày và đến ngày**." **[cần Dev bổ sung hiển thị]** |
| 4 | Lỗi (không hiện toast) | Ngày không đúng định dạng BE | (BE) "Thời gian không hợp lệ" | "Ngày tìm kiếm không hợp lệ. Vui lòng **chọn lại ngày trên lịch**." **[cần Dev bổ sung hiển thị]** |
| 5 | Lỗi (không hiện toast) | Từ ngày > đến ngày | (BE) "Thời gian từ ngày đến ngày không hợp lệ" | "**Từ ngày không được lớn hơn đến ngày**." **[cần Dev bổ sung hiển thị]** |
| 6 | Lỗi (không hiện toast) | Lỗi hệ thống/mạng khác khi tải danh sách | Không hiển thị gì (nếu là lỗi chưa bắt: BE "Lỗi hệ thống") | "Tải hóa đơn không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." **[cần Dev bổ sung hiển thị]**; mất mạng dùng chung câu với Phần A FR-LIST-10 STT 2. |
| 7 | Tooltip (rê chuột icon thao tác) | Rê chuột vào icon trên dòng | "Phát hành" · "Sửa" · "Xem hóa đơn" · "Gửi" | Giữ nguyên. |
| 8 | Tooltip (ô Tên khách hàng) | Rê chuột vào tên khách hàng | Nguyên tên khách hàng | Giữ nguyên. |
| 9 | Điều hướng (không thông báo) | Vào thẳng URL khi không có quyền `1803` | Không có nội dung | "**Tài khoản chưa có quyền thao tác này**. Vui lòng **liên hệ chủ cửa hàng**." **[cần Dev bổ sung hiển thị trước khi chuyển về trang chủ]** |

### FR-EI-02 — Xem chi tiết hóa đơn

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Pop-up (modal thông tin) | Bấm dòng hóa đơn | Tiêu đề "Chi tiết hóa đơn - {{code}}" + nhãn trạng thái (ví dụ "Đã phát hành"/"Không xác định") | Giữ nguyên. |
| 2 | Thông tin (dòng bảng) | Hóa đơn không có dòng hàng | "Không có dữ liệu" | Giữ nguyên. |
| 3 | Lỗi (không hiện toast) | Không tìm thấy hóa đơn theo id/công ty | (BE) "Không tìm thấy hóa đon" (HTTP 500; lỗi chính tả "đon") | Dùng chung câu với Phần A FR-LIST-04 STT 5. **[cần Dev bổ sung hiển thị và đóng modal — hiện modal vẫn mở với toàn "--"]** |

### FR-EI-03 — Xem hóa đơn (PDF)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Thành công (toast) | Lấy PDF thành công | Tiêu đề "Thông báo": "Gửi dữ liệu thành công" | Dùng chung câu với Phần A FR-LIST-05 STT 1. |
| 2 | Lỗi (không hiện toast) | ikey rỗng | (BE) "EasyInvoice: null" — câu gốc "Ikey không được bỏ trống" **[ASSUMPTION]** | "Xem hóa đơn không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." **[cần Dev bổ sung hiển thị; dịch câu viết cứng thay cho "EasyInvoice: null"]** |
| 3 | Lỗi (không hiện toast) | Không tìm thấy hóa đơn trong bảng hóa đơn EasyInvoice | (BE) "EasyInvoice: null" — câu gốc "Không tìm thấy hóa đơn" **[ASSUMPTION]** | Dùng chung câu với Phần A FR-LIST-05 STT 5. **[cần Dev bổ sung hiển thị; dịch câu viết cứng thay cho "EasyInvoice: null"]** |
| 4 | Lỗi (không hiện toast) | Chưa cấu hình/URL cấu hình EasyInvoice trống hoặc sai | (BE) "EasyInvoice: null" — câu gốc "URL đang bỏ trống" / "URL không hợp lệ" **[ASSUMPTION]** | Chuyển thành popup, dùng chung khối cuối mục FR-EI-07 (STT 8). **[cần Dev bổ sung hiển thị]** |
| 5 | Lỗi (không hiện toast) | Thiếu tài khoản/mật khẩu EasyInvoice | (BE) "Lỗi hệ thống" (câu gốc "Tài khoản không hợp lệ" / "Mật khẩu đang bỏ trống") **[ASSUMPTION]** | Chuyển thành popup, dùng chung khối cuối mục FR-EI-07 (STT 8). **[cần Dev bổ sung hiển thị; trả mã lỗi riêng thay cho "Lỗi hệ thống"]** |
| 6 | Lỗi (không hiện toast) | Không kết nối được EasyInvoice | (BE) "EasyInvoice: null" — câu gốc "Không thể xem do kết nối đến hệ thống hóa đơn thất bại" **[ASSUMPTION]** | "Không thể kết nối hệ thống hóa đơn điện tử. Vui lòng **thử lại sau**." **[cần Dev bổ sung hiển thị]** |
| 7 | Lỗi (không hiện toast) | EasyInvoice trả trạng thái khác 200 / thân rỗng | (BE) "Lỗi hệ thống" — câu gốc "Trạng thái trả về không thành công" / "Kết quả trả về đang bỏ trống" **[ASSUMPTION]** | Dùng chung câu với STT 2. **[cần Dev bổ sung hiển thị]** |
| 8 | Lỗi (không hiện toast) | Lỗi trả về từ dịch vụ ngoài NGP/VTE/MOBI | Không liệt kê được — nằm trong thư viện tích hợp chưa đọc | Giữ câu do nhà cung cấp hóa đơn trả về. **[cần Dev liệt kê các câu NGP/VTE/MOBI trả và dịch mã thô]**; mã thô dùng câu dự phòng như STT 2. |

### FR-EI-04 — Phát hành 1 hóa đơn

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Xác nhận (pop-up) | Bấm icon "Phát hành" | Tiêu đề "Phát hành hóa đơn": "Bạn có chắc chắn muốn phát hành hóa đơn này không?" · nút "Hủy bỏ" / "Phát hành" | Dùng chung câu với Phần A FR-LIST-02 STT 13. |
| 2 | Thành công (toast) | BE trả `status=true` | "Gửi dữ liệu thành công" (không tiêu đề; nội dung = `reason` BE trả, đã dịch từ mã SUCCESS_SEND_DETAIL) | Dùng chung câu với Phần A FR-LIST-02 STT 18. |
| 3 | Thành công giả (toast) | Hóa đơn bị BE loại (mẫu số/trạng thái) hoặc không tìm thấy trong bảng hóa đơn EasyPOS | Cũng "Gửi dữ liệu thành công" | Không hiện toast thành công; hiện câu lỗi theo STT 4–6; trường hợp không tìm thấy hóa đơn dùng chung câu với Phần A FR-LIST-04 STT 5. **[cần Dev đọc phần hóa đơn bị loại BE trả về và trả lý do]** |
| 4 | Lỗi nội bộ (không hiện) | Mẫu số trống | (lưu vào hóa đơn) "Mẫu số hóa đơn để trống, cập nhật lại mẫu số để phát hành hóa đơn" | Chuyển thành popup, xem cuối mục FR-EI-04. **[cần Dev bổ sung hiển thị]** |
| 5 | Lỗi nội bộ (không hiện) | Mẫu số khác năm hiện tại (không phải VTE) | (lưu vào hóa đơn) "Mẫu số hóa đơn khác năm hiện tại, cập nhật lại mẫu số để phát hành hóa đơn" | Chuyển thành popup, xem cuối mục FR-EI-04. **[cần Dev bổ sung hiển thị]** |
| 6 | Lỗi nội bộ (không hiện) | Kết quả CQT khác trống/0 | "Trạng thái hóa đơn không hợp lệ" (ghi chú trong kết quả BE — câu viết cứng, không có trong bản dịch) | Dùng chung câu với Phần A FR-LIST-03 STT 7. **[cần Dev bổ sung hiển thị]** |
| 7 | Lỗi nội bộ (không hiện) | Loại tác vụ không xác định | (BE) "Loại nhật ký không được để trống" | Dùng chung câu với Phần A FR-LIST-02 STT 22. **[cần Dev bổ sung hiển thị — hiện BE nuốt lỗi]** |
| 8 | Lỗi (toast chung) | Lỗi mạng, quá nhiều yêu cầu, phiên hết hạn, lỗi hệ thống | Xem FR-EI-08 | Xem FR-EI-08. |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-EI-04)

**STT 4 & 5 — Mẫu số trống hoặc khác năm hiện tại khi phát hành**

* Tiêu đề: "Thông báo"
* Nội dung (STT 4): "Không thể phát hành hóa đơn do **chưa có mẫu số**. Vui lòng **cập nhật mẫu số hóa đơn**."
* Nội dung (STT 5): "Không thể phát hành hóa đơn do **mẫu số khác năm hiện tại**. Vui lòng **cập nhật mẫu số hóa đơn**."
* Nút hành động: **"Sửa hóa đơn"** (mở modal Sửa hóa đơn FR-EI-05 của đúng hóa đơn này, có trường "Mẫu số hóa đơn")
* Nút phụ: "Đóng"

*Ghi chú: Hiện BE chỉ lưu lỗi vào hóa đơn và vẫn trả thành công — Dev cần trả lý do để FE hiện popup này. Modal Sửa đang tải/lưu theo bảng hóa đơn EasyPOS (BR-hoa-don-ei-05-001); chưa xử lý xong điểm lệch bảng thì ẩn nút "Sửa hóa đơn", chỉ còn "Đóng". Chỉ hiện nút khi tài khoản có quyền sửa hóa đơn (0803).*

### FR-EI-05 — Sửa hóa đơn

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Cảnh báo (validate) | Bấm "Cập nhật" khi chưa chọn mẫu số | "Vui lòng chọn mẫu số hóa đơn!" (dưới ô chọn, ô đỏ; không toast) | Dùng chung câu với Phần A FR-LIST-04 STT 1. |
| 2 | Cảnh báo (pop-up) | Tổng tiền thanh toán = 0 | Tiêu đề "Cảnh báo!": "Hóa đơn chưa có giá trị [Tổng tiền thanh toán]. Bạn có muốn tiếp tục lưu hóa đơn không?" · nút "Quay lại" / "Đồng ý" | Dùng chung câu với Phần A FR-LIST-04 STT 2. |
| 3 | Thành công (toast) | Cập nhật thành công | "Cập nhật hóa đơn thành công" (không tiêu đề) | Dùng chung câu với Phần A FR-LIST-04 STT 3. |
| 4 | Lỗi (toast, BE 400) | `id` URL khác `id` trong dữ liệu gửi | "ID không hợp lệ" | Dùng chung câu với Phần A FR-LIST-04 STT 4. |
| 5 | Lỗi (toast, BE 400) | Không tìm thấy hóa đơn cùng id/công ty | "Không tìm thấy hóa đon" (lỗi chính tả "đon") | Dùng chung câu với Phần A FR-LIST-04 STT 5. |
| 6 | Lỗi (toast, BE 500) | Dịch vụ hóa đơn cho biết hóa đơn đã tồn tại/phát hành | "Hóa đơn đã phát hành, không thể sửa thông tin" | Dùng chung câu với Phần A FR-LIST-04 STT 8. |
| 7 | Lỗi (toast, BE 400) | Khách hàng không tồn tại/đã ngừng | "Không tìm thấy thông tin khách hàng" | Dùng chung câu với Phần A FR-LIST-04 STT 6. |
| 8 | Lỗi (toast, BE 400) | Ngày hóa đơn > hiện tại | "Ngày hóa đơn không được lớn hơn ngày hiện tại" | Dùng chung câu với Phần A FR-LIST-04 STT 7. |
| 9 | Lỗi (không hiện toast) | Tải chi tiết hóa đơn trước khi mở modal lỗi | (BE) "Không tìm thấy hóa đon" | Dùng chung câu với Phần A FR-LIST-04 STT 5. **[cần Dev bổ sung hiển thị — hiện bấm "Sửa" không có phản hồi]** |
| 10 | Lỗi (toast chung) | Lỗi mạng, quá nhiều yêu cầu, phiên hết hạn… | Xem FR-EI-08 | Xem FR-EI-08. |

### FR-EI-06 — Gửi hóa đơn qua email

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Pop-up (modal nhập) | Bấm icon "Gửi" | Tiêu đề "Gửi mail"; ô "Email"; nút "Hủy bỏ"/"Gửi" | Tiêu đề "Gửi mail" (giữ nguyên); ô "Email" thêm gợi ý: "Nhập tối đa 5 email, cách nhau bằng dấu phẩy" · nút "Hủy bỏ"/"Gửi" (giữ nguyên). |
| 2 | Thành công (toast) | Gửi thành công | "Gửi dữ liệu thành công" (không tiêu đề; = `message[0].message`) | Dùng chung câu với Phần A FR-LIST-06 STT 4. |
| 3 | Lỗi (toast, BE 400) | Email rỗng/thiếu | "Email không được để trống" | Dùng chung câu với Phần A FR-LIST-06 STT 5 (câu "Email không được để trống"). |
| 4 | Lỗi (toast, BE 400) | Thiếu id hóa đơn trong request | "Không tìm thấy id đơn hàng" (câu gốc dùng chung với đơn hàng) | Dùng chung câu với Phần A FR-LIST-06 STT 5 (câu "Không tìm thấy id đơn hàng"). |
| 5 | Lỗi (toast, BE 400) | Thiếu ikey | "Ikey hóa đơn không được bỏ trống" | Dùng chung câu với Phần A FR-LIST-06 STT 5 (câu "Ikey hóa đơn không được bỏ trống"). |
| 6 | Lỗi (toast, BE 400) | Email trùng nhau | "Không được nhập trùng email" | Dùng chung câu với Phần A FR-LIST-06 STT 7. |
| 7 | Lỗi (toast, BE 500) | Email sai định dạng | "EasyInvoice: Email không hợp lệ" | Dùng chung câu với Phần A FR-LIST-06 STT 8 (bỏ tiền tố "EasyInvoice: "). |
| 8 | Lỗi (toast, BE 400) | Hơn 5 email | "Số lượng mail tối đa" | Dùng chung câu với Phần A FR-LIST-06 STT 9. |
| 9 | Lỗi (toast, BE 500) | Không tìm thấy hóa đơn theo id ở bảng hóa đơn EasyPOS | "EasyInvoice: null" — câu gốc "Không tìm thấy hóa đơn" viết cứng **[ASSUMPTION]** | Dùng chung câu với Phần A FR-LIST-06 STT 6. **[cần Dev dịch câu viết cứng thay cho "EasyInvoice: null"]** |
| 10 | Lỗi (toast, BE 500) | Chưa cấu hình/URL EasyInvoice sai | "EasyInvoice: null" — câu gốc "URL đang bỏ trống" / "URL không hợp lệ" **[ASSUMPTION]** | Chuyển thành popup, dùng chung khối cuối mục FR-EI-07 (STT 8). |
| 11 | Lỗi (toast, BE) | Thiếu tài khoản/mật khẩu EasyInvoice | "Lỗi hệ thống" — câu gốc "Tài khoản không hợp lệ" / "Mật khẩu đang bỏ trống" **[ASSUMPTION]** | Chuyển thành popup, dùng chung khối cuối mục FR-EI-07 (STT 8). **[cần Dev trả mã lỗi riêng thay cho "Lỗi hệ thống"]** |
| 12 | Lỗi (toast, BE 500) | Gửi đến EasyInvoice thất bại | "EasyInvoice: null" — câu gốc "Gửi mail đến hệ thống hóa đơn thất bại" **[ASSUMPTION]** | "Không thể kết nối hệ thống hóa đơn điện tử. Vui lòng **thử lại sau**." **[cần xác nhận: có báo cho người dùng biết một số email đã gửi trước đó không]** |
| 13 | Lỗi (toast, BE 500) | EasyInvoice trả trạng thái khác 200 / thân rỗng | "EasyInvoice: null" — câu gốc "Trạng thái trả về không thành công" / "Kết quả trả về đang bỏ trống" **[ASSUMPTION]** | "Gửi email không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 14 | Lỗi (toast, BE 500) | EasyInvoice báo lỗi phía máy trạm/hệ thống | "EasyInvoice: null" — câu gốc "Lỗi từ máy trạm" / "Lỗi hệ thống" **[ASSUMPTION]** | Dùng chung câu với STT 13. |
| 15 | Lỗi (toast chung) | Lỗi mạng, quá nhiều yêu cầu, phiên hết hạn… | Xem FR-EI-08 | Xem FR-EI-08. |

### FR-EI-07 — Lấy dữ liệu hóa đơn từ EasyInvoice

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Pop-up (modal) | Bấm "Lấy dữ liệu hóa đơn" | Tiêu đề "Lấy dữ liệu hóa đơn" | Giữ nguyên. |
| 2 | Lỗi (toast) | Bấm "Tìm kiếm" khi chưa có mẫu số | "Mẫu số ký hiệu không được bỏ trống" (không tiêu đề) | "Vui lòng **chọn mẫu số hóa đơn**." **[cần xác nhận hướng dẫn khi công ty chưa có mẫu số nào trên EasyInvoice]** |
| 3 | Thông tin (dòng bảng) | Kết quả tìm rỗng | "Không có dữ liệu" | Giữ nguyên. |
| 4 | Tooltip | Rê chuột icon chưa đồng bộ | "Đồng bộ dữ liệu" | Giữ nguyên. |
| 5 | Tooltip | Rê chuột icon đã đồng bộ | "Đã đồng bộ dữ liệu" | Giữ nguyên. |
| 6 | Thành công (toast) | BE nhận yêu cầu đồng bộ | "Gửi yêu cầu đồng bộ thành công" (không tiêu đề; lấy `message[0].message`) | "Đã gửi yêu cầu **lấy hóa đơn**." (thống nhất chữ "lấy hóa đơn" với tên nút "Lấy dữ liệu hóa đơn") **[cần xác nhận thời gian xử lý nền để bổ sung hướng dẫn chờ]** |
| 7 | Thành công (không hiện) | Tìm dữ liệu từ EasyInvoice thành công | (BE) "Lấy dữ liệu thành công" — FE không hiển thị | — (không hiển thị câu cho người dùng) |
| 8 | Lỗi (toast, BE 400) | Thiếu URL/tài khoản/mật khẩu EasyInvoice | "Thông tin cấu hình EasyInvoice không hợp lệ" | Chuyển thành popup, xem cuối mục FR-EI-07. |
| 9 | Lỗi (toast, BE 500) | EasyInvoice trả lỗi HTTP khi tìm | "Lỗi" (mã ERROR; nội dung lỗi gốc của EasyInvoice bị bỏ — **[ASSUMPTION]**) | Giữ câu do EasyInvoice trả về. **[cần Dev giữ nội dung lỗi EasyInvoice, liệt kê các câu EasyInvoice trả và dịch mã thô]**; câu dự phòng: "Lấy hóa đơn không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 10 | Lỗi (toast, BE) | Không kết nối được EasyInvoice (hết thời gian chờ…) | "Lỗi hệ thống" (HTTP 417) **[ASSUMPTION]** | "Không thể kết nối hệ thống hóa đơn điện tử. Vui lòng **thử lại sau**." |
| 11 | Lỗi (toast, BE 400) | Chọn tất cả nhưng thiếu bộ lọc gốc | "Request lấy danh sách trống" | "Lấy hóa đơn không thành công. Vui lòng **tải lại trang**." |
| 12 | Lỗi (toast, BE 400) | Chọn tất cả nhưng tổng số trang < 1 | "Tổng số trang không hợp lệ" | Dùng chung câu với STT 11. |
| 13 | Lỗi (toast, BE 400) | Chọn từng dòng nhưng danh sách rỗng | "Danh sách dữ liệu đồng bộ trống" | "Vui lòng **chọn hóa đơn cần lấy**." |
| 14 | Lỗi (toast, BE 400) | Thiếu `comId` | "Id công ty không được bỏ trống" | Dùng chung câu với STT 11. |
| 15 | Lỗi (pop-up chung, BE 500) | `comId` không thuộc công ty/chi nhánh của người dùng | Pop-up "Đăng nhập thất bại": "Công ty không tồn tại, vui lòng kiểm tra lại tài khoản đăng nhập" (mã `COMPANY_NOT_EXISTS_CODE`, FR-EI-08) | Dùng chung câu với FR-EI-08 STT 8. |
| 16 | Lỗi (không hiện) | Hóa đơn không có dòng hàng khi lưu nền | "Danh sách sản phẩm rỗng" | "Không thể lấy hóa đơn {số hóa đơn} do **hóa đơn không có hàng hóa**." **[cần Dev bổ sung hiển thị kết quả đồng bộ nền và trả thêm số hóa đơn]** |
| 17 | Lỗi (không hiện) | Lỗi khi lưu nền (toàn bộ) | Chỉ ghi log phía BE | "Lấy hóa đơn không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." **[cần Dev bổ sung hiển thị kết quả đồng bộ nền]** |
| 18 | Lỗi (không hiện toast) | Không tải được danh sách mẫu số | Không có | "Tải mẫu số không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." **[cần Dev bổ sung hiển thị]** |
| 19 | Chữ chết (không hiển thị) | — | "Số hoá đơn được xử lý:" · "Số hoá đơn đã đồng bộ thành công:" · "Số hoá đơn đã đồng bộ không thành công:" · "Ghi chú" | Không chạy — không đề xuất. |
| 20 | Lỗi (toast chung) | Mạng, 429, phiên hết hạn… | Xem FR-EI-08 | Xem FR-EI-08. |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-EI-07)

**STT 8 (dùng chung cho FR-EI-03 STT 4, 5 và FR-EI-06 STT 10, 11) — Thông tin kết nối EasyInvoice thiếu hoặc không hợp lệ**

* Tiêu đề: "Thông báo"
* Nội dung: "**Tài khoản kết nối hóa đơn không hợp lệ**. Vui lòng **cập nhật cấu hình**."
* Nút hành động: **"Cập nhật cấu hình"** (chuyển sang màn Cấu hình hóa đơn — cùng đích với liên kết "Tại đây" ở FR-EI-08 STT 9 và nút "Cập nhật ngay" ở Phần A FR-LIST-02 STT 2)
* Nút phụ: "Đóng"

*Ghi chú: Người vào được màn này đã có quyền xem Cấu hình hóa đơn (1803); **[cần xác nhận]** quyền sửa cấu hình — tài khoản không có quyền sửa thì ẩn nút hành động, nội dung đổi thành "**Tài khoản kết nối hóa đơn không hợp lệ**. Vui lòng **liên hệ chủ cửa hàng**.", chỉ còn nút "Đóng". FR-EI-03 STT 4, 5 hiện chưa hiển thị gì — Dev cần bổ sung hiển thị trước.*

### FR-EI-08 — Toast/Pop-up dùng chung (interceptor)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Lỗi (toast) | `status=false` ở HTTP 200 / HTTP lỗi (không phải GET) | Tiêu đề "Thông báo": `message[0].message` hoặc mã thô | Dùng chung câu với Phần A FR-LIST-10 STT 1. |
| 2 | Lỗi (toast) | Mất mạng | "Mất kết nối internet, vui lòng kiểm tra lại đường truyền và thử lại sau." | Dùng chung câu với Phần A FR-LIST-10 STT 2. |
| 3 | Lỗi (toast) | HTTP 429 | "Bạn đang thực hiện quá nhiều yêu cầu trong thời gian ngắn. Vui lòng thử lại sau." | Dùng chung câu với Phần A FR-LIST-10 STT 3. |
| 4 | Lỗi (pop-up) | Token hết hạn | Tiêu đề "Đăng nhập thất bại": "Phiên đăng nhập của quý khách đã hết hạn. Quý khách vui lòng đăng nhập lại để tiếp tục sử dụng phần mềm." · nút "Đồng ý" | Dùng chung câu với Phần A FR-LIST-10 STT 4. |
| 5 | Lỗi (pop-up) | Hết hạn dùng thử | Tiêu đề "Tài khoản hết hạn": "Thời hạn dùng thử của phần mềm ĐÃ HẾT HẠN. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." · nút "Đồng ý" | Dùng chung câu với Phần A FR-LIST-10 STT 5. |
| 6 | Lỗi (pop-up) | Tài khoản khoá/hết hạn | Tiêu đề "Tài khoản hết hạn": "Tài khoản của bạn đã bị khóa hoặc hết hạn phần mềm. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." · nút "Đồng ý" | Dùng chung câu với Phần A FR-LIST-10 STT 6. |
| 7 | Lỗi (pop-up) | Chưa thanh toán phí / không có gói | Tiêu đề "Đăng nhập thất bại": "Tài khoản của bạn đã bị khóa do chưa thanh toán phí phần mềm. Để tiếp tục sử dụng, vui lòng liên hệ 190056565 để được hỗ trợ thanh toán. Xin cảm ơn!" · nút "Đồng ý" | Tiêu đề "Thông báo": "Tài khoản đã bị khóa do **chưa thanh toán phí phần mềm**. Vui lòng **liên hệ 190056565 để được hỗ trợ**." · nút "Đóng" **[cần xác nhận số tổng đài: FE 190056565, BE 1900565653 hoặc 19003369]** |
| 8 | Lỗi (pop-up) | Công ty/tài khoản/nhân viên không tồn tại | Tiêu đề "Đăng nhập thất bại": "Công ty không tồn tại, vui lòng kiểm tra lại tài khoản đăng nhập" · nút "Đồng ý" | Tiêu đề "Thông báo": "Không tìm thấy **thông tin tài khoản đăng nhập**. Vui lòng **đăng nhập lại hoặc liên hệ chủ cửa hàng**." · nút "Đăng nhập lại" |
| 9 | Lỗi (toast HTML) | `CANCEL_BILL_CHECK_INVOICE_UNAUTHORIZED` | "Thông tin tài khoản kết nối hóa đơn không hợp lệ. Vui lòng cập nhật để tiếp tục hủy đơn hàng. Tại đây" (tiêu đề "Thông báo", có liên kết) | Chuyển thành popup, dùng chung khối cuối mục FR-EI-07 (STT 8) — toast tự tắt sau vài giây nên người dùng không kịp bấm liên kết. |
| 10 | Thông báo (BE, mã chưa dịch ở FE) | `status=false` kèm câu BE | Mã thô nếu BE chưa dịch — các mã của màn này đều đã có bản dịch (xem bảng từng FR) | Giữ câu do hệ thống trả về. **[cần Dev liệt kê các mã chưa có bản dịch và dịch mã thô]**; mã thô dùng câu dự phòng: "**Hệ thống đang gặp sự cố**. Vui lòng **thử lại hoặc liên hệ tổng đài**." |

---

## Phần C — Màn Hóa đơn sàn TMĐT

### FR-ECOM-01 — Tra cứu, lọc, chọn hoá đơn, banner cảnh báo

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Cảnh báo (banner) | Có hoá đơn chưa phát hành và hoá đơn lỗi | "{dates} có tổng {n} hóa đơn chưa phát hành và {m} hóa đơn lỗi" (dates: "Ngày dd/MM/yyyy" hoặc "Ngày dd/MM/yyyy và ngày dd/MM/yyyy") | Dùng chung câu với Phần A FR-LIST-01 STT 3. |
| 2 | Cảnh báo (banner) | Chỉ có hoá đơn lỗi | "{dates} có {m} hóa đơn lỗi" | Dùng chung câu với Phần A FR-LIST-01 STT 3. |
| 3 | Cảnh báo (banner) | Chỉ có hoá đơn chưa phát hành | "{dates} có tổng {n} hóa đơn chưa phát hành" | Dùng chung câu với Phần A FR-LIST-01 STT 3. |
| 4 | Tooltip | Rê chuột vào biểu tượng cảnh báo trên dòng | Nội dung lỗi phát hành của hoá đơn (do BE ghi) | Dùng chung câu với Phần A FR-LIST-01 STT 6. |
| 5 | Lỗi (không hiện toast) | Tải danh sách / banner / chi tiết lỗi (GET) | Không có nội dung hiển thị | "Tải danh sách hóa đơn không thành công. Vui lòng **tải lại trang**." **[cần Dev bổ sung hiển thị — hiện màn giữ dữ liệu cũ, không báo gì]** |
| 6 | Pop-up cảnh báo cấu hình hoá đơn | Mở trang, cửa hàng đủ điều kiện kiểm tra (FR-ECOM-10) | Xem FR-ECOM-10 | Dùng chung câu với Phần A FR-LIST-02 STT 2–10 (xem FR-ECOM-10). |

### FR-ECOM-02 — Xem chi tiết, xem PDF, gửi mail

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Toast thành công (tiêu đề "Thông báo") | Mở PDF thành công (mỗi lần mở) | "Gửi dữ liệu thành công" (BE trả sai ngữ cảnh) | Dùng chung câu với Phần A FR-LIST-05 STT 1. |
| 2 | Toast AI | Mở PDF lỗi; mã `INVOICE_ECOMMERCE_VIEW_PDF_ERROR` | Nội dung lỗi BE (mặc định "Lỗi" nếu BE không trả nội dung) | Giữ câu do BE trả về. **[cần Dev liệt kê các câu BE/EasyInvoice trả và dịch mã thô]** Khi không có nội dung (thay "Lỗi"): "Xem hóa đơn không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 3 | Lỗi BE (không hiện toast interceptor) | Mở PDF khi hoá đơn thiếu `ikey` / không tìm thấy hoá đơn | "EasyInvoice: Ikey không được bỏ trống" / "EasyInvoice: Không tìm thấy hóa đơn" — GET nên **không** hiện toast tự động, chỉ có Toast AI ở dòng 2 | Câu dùng làm nội dung Toast AI (STT 2): thiếu ikey → "Xem hóa đơn không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." / không tìm thấy → "Không tìm thấy hóa đơn. Vui lòng **tải lại trang**." |
| 4 | Tooltip (viền đỏ) | Email sai định dạng | "Email không hợp lệ" | Dùng chung câu với Phần A FR-LIST-06 STT 1. |
| 5 | Tooltip (viền đỏ) | Nhập quá 5 email | "Chỉ được tối đa 5 email" | "**Chỉ được nhập tối đa 5 email**." (thống nhất với câu BE ở STT 10) |
| 6 | Tooltip (viền đỏ) | Nhập trùng email | "Không được nhập trùng email" | "**Không được nhập trùng email**." (giữ nguyên câu gốc; trùng Phần A FR-LIST-06 STT 7) |
| 7 | Toast thành công | Gửi mail thành công | "Gửi dữ liệu thành công" (từ `message[0].message` BE) | Dùng chung câu với Phần A FR-LIST-06 STT 4. |
| 8 | Toast lỗi BE (400) | Gửi mail trùng email (BE) | "Không được nhập trùng email" | Dùng chung câu với STT 6. |
| 9 | Toast lỗi BE (500) | Gửi mail email sai định dạng (EasyInvoice/MOBI) | "EasyInvoice: Email không hợp lệ" | Dùng chung câu với STT 4. |
| 10 | Toast lỗi BE (400) | Gửi quá 5 email (BE) | "Chỉ được nhập tối đa 5 email" | Dùng chung câu với STT 5. |
| 11 | Toast lỗi BE (500) | Không tìm thấy hoá đơn | "EasyInvoice: Không tìm thấy hóa đơn" | Dùng chung câu với STT 3 (vế không tìm thấy). |
| 12 | Toast lỗi BE (500) | Thiếu cấu hình kết nối hoá đơn | "EasyInvoice: URL đang bỏ trống" / "EasyInvoice: URL không hợp lệ" | Chuyển thành popup, xem cuối mục FR-ECOM-02. |
| 13 | Toast lỗi BE (417) | Thiếu tài khoản/mật khẩu kết nối hoá đơn, hoặc lỗi khi gọi nhà cung cấp | "EXCEPTION_ERROR" (mã thô — thông điệp cụ thể "Tài khoản không hợp lệ"/"Mật khẩu đang bỏ trống" bị mất vì ngoại lệ chung) | "Gửi email không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." **[cần Dev trả mã riêng cho thiếu tài khoản/mật khẩu kết nối để dùng popup STT 12]** |
| 14 | Toast lỗi BE (400) | Thiếu dữ liệu bắt buộc trong yêu cầu gửi mail (id hoá đơn, ikey, email) | Chuỗi JSON thô dạng `{"code": "INVOICE_IKEY_NOT_NULL","message": "Ikey hóa đơn không được bỏ trống"}` / "Email không được bỏ trống" | Thiếu email → "Vui lòng **nhập email người nhận**."; thiếu id/ikey → dùng chung câu với STT 13. **[cần Dev tách `message` khỏi chuỗi JSON, không hiện mã thô]** |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-ECOM-02)

**STT 12 — Thiếu/sai thông tin kết nối hóa đơn khi gửi email**

* Tiêu đề: "Thông báo"
* Nội dung: "Không thể gửi hóa đơn qua email do **thông tin kết nối hóa đơn chưa đầy đủ hoặc không hợp lệ**."
* Nút hành động: **"Cập nhật ngay"** (mở Cấu hình hóa đơn — cùng đích với nút "Cập nhật ngay" của pop-up readiness, Phần A FR-LIST-02 STT 2)
* Nút phụ: "Đóng"

*Ghi chú: Hiện người dùng chỉ thấy "URL đang bỏ trống/không hợp lệ" mà không biết phải sửa ở đâu; màn Cấu hình hóa đơn đã có sẵn nên đưa thẳng nút đến đó. Nếu Dev tách được mã lỗi thiếu tài khoản/mật khẩu (STT 13) thì dùng chung popup này.*

### FR-ECOM-03 — Phát hành hoá đơn (1 và hàng loạt)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Pop-up thông báo | Cấu hình ecommerce = "Token – Mới tạo lập" và hoá đơn trạng thái 0 | Tiêu đề "Thông báo": "Quý khách vui lòng lên hóa đơn phát hành hóa đơn để ký gửi thông điệp!" · nút "Hủy" | Dùng chung câu với Phần A FR-LIST-02 STT 11. |
| 2 | Pop-up xác nhận | Có hoá đơn ngày tạo lập < hôm nay | Tiêu đề "Thông báo": "Tồn tại hóa đơn có ngày tạo lập nhỏ hơn ngày hiện tại. Bạn có muốn chuyển những hóa đơn này về ngày hiện tại không?" · nút "Đồng ý" | Dùng chung câu với Phần A FR-LIST-02 STT 12. |
| 3 | Pop-up xác nhận | Phát hành 1 hoá đơn | Tiêu đề "Phát hành hóa đơn": "Bạn có chắc chắn muốn phát hành hóa đơn này không?" · nút "Phát hành" | Dùng chung câu với Phần A FR-LIST-02 STT 13. |
| 4 | Pop-up xác nhận | Phát hành nhiều hoá đơn | Tiêu đề "Phát hành hóa đơn": "Bạn có chắc chắn muốn phát hành những hóa đơn này không?" · nút "Phát hành" | Dùng chung câu với Phần A FR-LIST-03 STT 3. |
| 5 | Toast AI | Chưa chọn hoá đơn khi nhấn "Phát hành"; mã `INVOICE_ECOMMERCE_SELECTION_REQUIRED` | "Vui lòng chọn hóa đơn để phát hành" | Dùng chung câu với Phần A FR-LIST-03 STT 1. |
| 6 | Toast cảnh báo | Ký token, chọn nhiều hơn 20 hoá đơn | "Vui lòng chọn tối đa 20 hóa đơn để phát hành" | Dùng chung câu với Phần A FR-LIST-02 STT 20. |
| 7 | Toast AI | Ký token, thiếu chứng thư số / plugin | "Vui lòng cài đặt chứng thư số trước khi phát hành hóa đơn!" | Dùng chung câu với Phần A FR-LIST-02 STT 19. |
| 8 | Toast thành công | Ký token thành công | "Phát hành hóa đơn thành công" | Dùng chung câu với Phần A FR-LIST-02 STT 21. |
| 9 | Toast thành công | Phát hành 1 hoá đơn (phản hồi `status=true`) | "SUCCESS" (mã thô — BE trả mã `SUCCESS` làm lý do, không có bản dịch) | Dùng chung câu với Phần A FR-LIST-02 STT 17. **[cần Dev thay mã `SUCCESS` bằng câu này]** |
| 10 | Modal kết quả | Phát hành hàng loạt xong | Tiêu đề "Kết quả xử lý"; "Số chứng từ được xử lý: {n}", "Số chứng từ xử lý thành công: {n}", "Số chứng từ xử lý không thành công: {n}"; bảng cột Stt, Ngày hóa đơn, Mẫu số hóa đơn, Số hóa đơn, Mã cơ quan thuế, Kết quả CQT, Ghi chú; nút "Thoát" | Dùng chung câu với Phần A FR-LIST-03 STT 4. |
| 11 | Ghi chú dòng lỗi | Hoá đơn đã có kết quả CQT khác 0 | "Trạng thái hóa đơn không hợp lệ" | Dùng chung câu với Phần A FR-LIST-03 STT 7. |
| 12 | Toast lỗi (interceptor) + Toast AI | BE trả lỗi HTTP khi phát hành | Nội dung lỗi BE (mặc định "Lỗi" nếu rỗng) — **hiện 2 toast** | Giữ câu do BE trả về. **[cần Dev liệt kê các câu BE trả và dịch mã thô; chỉ hiện 1 toast]** Khi không có nội dung (thay "Lỗi"): "Phát hành không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 13 | Lỗi BE (417) | BE không tìm thấy danh sách hoá đơn cần phát hành hoặc lỗi hệ thống | "EXCEPTION_ERROR" (mã thô) | Dùng chung câu với STT 12 (câu dự phòng). **[cần Dev trả mã riêng cho trường hợp không tìm thấy hóa đơn]** |

### FR-ECOM-04 — Xoá hoá đơn chưa phát hành

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Pop-up xác nhận | Hoá đơn trạng thái rỗng | Tiêu đề "Xóa hóa đơn": "Bạn có chắc chắn muốn xóa hóa đơn này không?" · nút "Xóa hóa đơn" | Tiêu đề "Xóa hóa đơn": "Xác nhận **xóa hóa đơn này**?" · nút "Xóa hóa đơn" |
| 2 | Pop-up xác nhận | Hoá đơn trạng thái 0 (mới tạo lập) | Tiêu đề "Xóa hóa đơn": "Bạn có chắc chắn muốn xóa hóa đơn này không?  Hành động này không thể hoàn tác." · nút "Xóa hóa đơn" | Tiêu đề "Xóa hóa đơn": "Xác nhận xóa hóa đơn này? Hóa đơn sẽ bị **xóa cả trên EasyInvoice** và **không thể khôi phục**." · nút "Xóa hóa đơn" |
| 3 | Toast thành công | Xoá hoá đơn chưa phát hành thành công | "Xóa hóa đơn thành công" | "**Xóa hóa đơn thành công**." (giữ nguyên câu gốc) |
| 4 | Toast thành công | Xoá hoá đơn mới tạo lập (EI) thành công | "Xoá hoá đơn mới tạo lập thành công" | Dùng chung câu với STT 3. |
| 5 | Toast lỗi BE (404) | Hoá đơn không tồn tại | "Hoá đơn không tồn tại" | "Không tìm thấy hoá đơn. Vui lòng **tải lại trang**." |
| 6 | Toast lỗi BE (404) | Hoá đơn không được phép xoá | "Hóa đơn không được xóa" | "Không thể xóa do **hóa đơn đã gửi cơ quan thuế**." **[cần Dev tách mã cho các lý do còn lại: hóa đơn mới tạo lập không thuộc EasyInvoice, thiếu mẫu số/ikey]** |
| 7 | Toast lỗi BE (417/500) | Xoá dữ liệu / tạo tác vụ thất bại | "Failed to delete invoice and related data" / "Failed to create remove unsigned invoice task" | "Xóa hóa đơn không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |

### FR-ECOM-05 — Xuất Excel

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Toast lỗi BE (400) | Xuất "Hóa đơn" hoặc "Chi tiết hoá đơn" nhưng BE không có dữ liệu | "Không tìm thấy dữ liệu" | "**Không có hóa đơn** để xuất Excel. Vui lòng **đổi điều kiện lọc**." |
| 2 | Toast lỗi (interceptor) | Mất mạng / bị chặn quá nhiều yêu cầu | Xem FR-ECOM-10 | Dùng chung câu với Phần A FR-LIST-10 STT 2 (mất mạng) và STT 3 (quá nhiều yêu cầu). |
| 3 | Không có thông báo | Xuất thành công | — | Dùng chung câu với Phần A FR-LIST-08 STT 2. **[cần Dev bổ sung hiển thị — hiện tải file không có thông báo]** |

### FR-ECOM-06 — Sửa hoá đơn sàn

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Toast lỗi (tiêu đề "Thông báo") | Hoá đơn một thuế nhưng sản phẩm có thuế suất khác nhau | "Thuế sản phẩm không hợp lệ" | "**Các sản phẩm trên hóa đơn GTGT một thuế phải cùng thuế suất**." |
| 2 | Toast lỗi | Mã số thuế quá 14 ký tự | "Mã số thuế tối đa là 14 ký tự" | "Mã số thuế **tối đa là 14 ký tự**." (giữ nguyên câu gốc) |
| 3 | Toast lỗi | Có mã số thuế nhưng thiếu địa chỉ | "Địa chỉ không được để trống" | "**Địa chỉ** không được để trống khi **đã nhập mã số thuế**." |
| 4 | Toast lỗi | Thiếu ngày tạo hoá đơn | "Ngày tạo hóa đơn được để trống" (nguyên văn nguồn, thiếu chữ "không") | "**Ngày tạo hóa đơn** không được để trống." |
| 5 | Toast lỗi | Thiếu phương thức thanh toán | "Phương thức thanh toán không được để trống" | "**Phương thức thanh toán** không được để trống." (giữ nguyên câu gốc) |
| 6 | Toast lỗi | Không có sản phẩm | "Phải có ít nhất 1 sản phẩm trong hóa đơn" | "Phải có **ít nhất 1 sản phẩm** trong hóa đơn." (giữ nguyên câu gốc) |
| 7 | Toast lỗi | Thiếu tên sản phẩm | "Tên sản phẩm không được để trống" | "**Tên sản phẩm** không được để trống." (giữ nguyên câu gốc) |
| 8 | Toast lỗi | Thiếu tính chất sản phẩm | "Tính chất sản phẩm không được để trống" | "**Tính chất sản phẩm** không được để trống." (giữ nguyên câu gốc) |
| 9 | Toast lỗi | Thiếu số lượng | "Số lượng sản phẩm không được để trống." | "**Số lượng sản phẩm** không được để trống." (giữ nguyên câu gốc) |
| 10 | Toast lỗi | Thiếu đơn giá | "Đơn giá sản phẩm không được để trống." | "**Đơn giá sản phẩm** không được để trống." (giữ nguyên câu gốc) |
| 11 | Toast lỗi | Loại hoá đơn ≠ bán hàng và thiếu thuế sản phẩm | "Thuế sản phẩm không được để trống" | "**Thuế sản phẩm** không được để trống." (giữ nguyên câu gốc) |
| 12 | Toast lỗi | Xoá dòng sản phẩm cuối cùng | "Không thể xóa sản phẩm cuối cùng" | "Không thể xóa **sản phẩm cuối cùng**." (giữ nguyên câu gốc) |
| 13 | Pop-up xác nhận | Xoá một dòng sản phẩm | Tiêu đề "Cảnh báo xóa sản phẩm": "Bạn có chắc muốn xóa sản phẩm này?" · nút "Xác nhận", "Hủy bỏ" | Tiêu đề "Cảnh báo xóa sản phẩm": "Xác nhận **xóa sản phẩm này** khỏi hóa đơn?" · nút "Xác nhận", "Hủy bỏ" |
| 14 | Pop-up xác nhận | Tổng tiền thanh toán = 0 | Tiêu đề "Xác nhận sửa hoá đơn": "Hóa đơn chưa có giá trị [Tổng tiền thanh toán]. Bạn có muốn tiếp tục sửa hóa đơn không?" | Tiêu đề "Xác nhận sửa hoá đơn": "Hóa đơn có **Tổng tiền thanh toán bằng 0**. Xác nhận **tiếp tục sửa hóa đơn**?" (câu gốc trùng Phần A FR-LIST-04 STT 9 — đề nghị thống nhất) |
| 15 | Pop-up xác nhận | Có thêm sản phẩm mới vào hoá đơn | Tiêu đề "Xác nhận sửa hoá đơn": "Bạn đã thực hiện thay đổi sản phẩm trong đơn hàng. Vui lòng kiểm tra lại thông tin sản phẩm và giá trị đơn hàng trước khi xác nhận để đảm bảo tính chính xác." + ghi chú "Lưu ý: Bạn sẽ chịu trách nhiệm với cơ quan thuế về các thay đổi này." | Tiêu đề "Xác nhận sửa hoá đơn": "Sản phẩm đã thay đổi. Vui lòng **kiểm tra giá trị hóa đơn** trước khi xác nhận." + ghi chú "Người bán **chịu trách nhiệm với cơ quan thuế** về thay đổi." |
| 16 | Toast thành công | Cập nhật thành công | "Lưu dữ liệu thành công!" (lý do do BE trả) | "**Cập nhật hóa đơn thành công**." (thống nhất câu Phần A FR-LIST-04 STT 3) |
| 17 | Pop-up cảnh báo | Rời trang khi dữ liệu đã thay đổi | Tiêu đề "Cảnh báo": "Dữ liệu đã bị thay đổi, bạn có muốn lưu lại?" · nút "Hủy bỏ", "Đồng ý" | Tiêu đề "Cảnh báo": "Thông tin đã thay đổi. Xác nhận **lưu lại thay đổi**?" · nút "Không lưu", "Lưu lại" **[cần xác nhận hành vi nút "Hủy bỏ" hiện vẫn rời trang — C.6.2 #14]** |
| 18 | Toast lỗi BE (400, mã thô) | Hoá đơn một thuế nhưng thuế sản phẩm khác nhau (BE) | "Thuế sản phẩm không hợp lệ" (mã = chính câu này; trả HTTP 404 theo xử lý ngoại lệ của module) | Dùng chung câu với STT 1. |
| 19 | Toast lỗi BE (404) | Không tìm thấy hoá đơn | "Hoá đơn không tồn tại" | Dùng chung câu với FR-ECOM-04 STT 5. |

### FR-ECOM-07 — Xuất hoá đơn từ đơn hàng sàn

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Toast lỗi (tiêu đề "Thông báo") | Thiếu tên người mua và tên đơn vị | "Tên người mua hoặc tên đơn vị không được để trống" | "**Tên người mua hoặc tên đơn vị** không được để trống." (giữ nguyên câu gốc) |
| 2 | Toast lỗi | Có mã số thuế nhưng thiếu địa chỉ | "Địa chỉ không được để trống" | Dùng chung câu với FR-ECOM-06 STT 3. |
| 3 | Toast lỗi | Thiếu ngày tạo hoá đơn | "Ngày tạo hóa đơn được để trống" (nguyên văn nguồn, thiếu chữ "không") | Dùng chung câu với FR-ECOM-06 STT 4. |
| 4 | Toast lỗi | Thiếu phương thức thanh toán | "Phương thức thanh toán không được để trống" | Dùng chung câu với FR-ECOM-06 STT 5. |
| 5 | Toast lỗi | Không có sản phẩm | "Phải có ít nhất 1 sản phẩm trong hóa đơn" | Dùng chung câu với FR-ECOM-06 STT 6. |
| 6 | Toast lỗi | Thiếu tên sản phẩm | "Tên sản phẩm không được để trống" | Dùng chung câu với FR-ECOM-06 STT 7. |
| 7 | Toast lỗi | Thiếu tính chất sản phẩm | "Tính chất sản phẩm không được để trống" | Dùng chung câu với FR-ECOM-06 STT 8. |
| 8 | Toast lỗi | Thiếu số lượng | "Số lượng sản phẩm không được để trống." | Dùng chung câu với FR-ECOM-06 STT 9. |
| 9 | Toast lỗi | Thiếu đơn giá | "Đơn giá sản phẩm không được để trống." | Dùng chung câu với FR-ECOM-06 STT 10. |
| 10 | Toast lỗi | Loại hoá đơn GTGT nhiều thuế, thiếu thuế sản phẩm | "Thuế sản phẩm không được để trống" | Dùng chung câu với FR-ECOM-06 STT 11. |
| 11 | Toast lỗi | Mã số thuế quá 14 ký tự | "Mã số thuế tối đa là 14 ký tự" | Dùng chung câu với FR-ECOM-06 STT 2. |
| 12 | Toast lỗi | Xoá dòng sản phẩm cuối cùng | "Không thể xóa sản phẩm cuối cùng" | Dùng chung câu với FR-ECOM-06 STT 12. |
| 13 | Pop-up xác nhận | Xoá một dòng sản phẩm (web) | Tiêu đề "Cảnh báo xóa sản phẩm": "Bạn có chắc muốn xóa sản phẩm này?" · nút "Xác nhận", "Hủy bỏ" | Dùng chung câu với FR-ECOM-06 STT 13. |
| 14 | Pop-up xác nhận (mobile) | Xoá sản phẩm trên mobile | `Bạn có muốn xoá sản phẩm "<tên sản phẩm>" không?` · nút "Hủy", "Xóa" (hard-code) | `Xác nhận **xoá sản phẩm "<tên sản phẩm>"** khỏi hóa đơn?` · nút "Hủy", "Xóa" |
| 15 | Modal thông báo (hard-code) | Cấu hình gian hàng không đặt "không hỏi lại"; đơn có sản phẩm chưa ghép cặp | Tiêu đề "Thông báo": "Hóa đơn có chứa Sản phẩm chưa được ghép cặp"; bảng sản phẩm; chữ đỏ "Nếu tiếp tục xuất hóa đơn thì các sản phẩm chưa được ghép cặp sẽ được lấy theo sàn"; nút "Đi đến ghép cặp" / "Tiếp tục xuất hóa đơn" | Tiêu đề "Thông báo": "Hóa đơn có **sản phẩm chưa được ghép cặp**."; bảng sản phẩm; chữ đỏ "Nếu tiếp tục, các sản phẩm này sẽ **dùng thông tin sản phẩm trên sàn**."; nút "Đi đến ghép cặp" / "Tiếp tục xuất hóa đơn" |
| 16 | Modal thông báo (hard-code) | Như trên, đơn lấy sản phẩm theo sàn | Tiêu đề "Thông báo": "Sản phẩm đang được lấy theo sàn" · nút "Hủy" / "Tiếp tục" | Tiêu đề "Thông báo": "Hóa đơn sẽ dùng **thông tin sản phẩm trên sàn**." · nút "Hủy" / "Tiếp tục" |
| 17 | Modal thông báo (hard-code) | Như trên, đơn lấy sản phẩm theo danh mục POS | Tiêu đề "Thông báo": "Sản phẩm đang được lấy theo danh mục POS" · nút "Hủy" / "Tiếp tục" | Tiêu đề "Thông báo": "Hóa đơn sẽ dùng **thông tin sản phẩm của cửa hàng**." · nút "Hủy" / "Tiếp tục" |
| 18 | Pop-up xác nhận | Tổng tiền thanh toán = 0 | Tiêu đề "Xác nhận xuất hóa đơn": "Hóa đơn chưa có giá trị [Tổng tiền thanh toán]. Bạn có muốn tiếp tục xuất hóa đơn không?" | Tiêu đề "Xác nhận xuất hóa đơn": "Hóa đơn có **Tổng tiền thanh toán bằng 0**. Xác nhận **tiếp tục xuất hóa đơn**?" |
| 19 | Pop-up xác nhận | Tổng tiền hoá đơn lệch tổng tiền đơn hàng gốc | Tiêu đề "Xác nhận xuất hóa đơn": "Vui lòng kiểm tra lại chi tiết tiền thanh toán." | Tiêu đề "Xác nhận xuất hóa đơn": "**Tổng tiền hóa đơn khác tổng tiền đơn hàng trên sàn**. Vui lòng **kiểm tra lại chi tiết thanh toán**." |
| 20 | Pop-up xác nhận | Có sản phẩm thêm thủ công | Tiêu đề "Xác nhận xuất hóa đơn": "Bạn đã thực hiện thay đổi sản phẩm trong đơn hàng. Vui lòng kiểm tra lại thông tin sản phẩm và giá trị đơn hàng trước khi xác nhận để đảm bảo tính chính xác." + ghi chú "Bạn sẽ chịu trách nhiệm với cơ quan thuế về các thay đổi này." | Dùng chung câu với FR-ECOM-06 STT 15 (giữ tiêu đề "Xác nhận xuất hóa đơn"). |
| 21 | Toast thành công | Xuất hoá đơn thành công | "Xuất hóa đơn thành công." (tiêu đề "Thông báo") | "**Xuất hóa đơn thành công**." (giữ nguyên câu gốc) |
| 22 | Toast AI + toast interceptor | BE trả `status=false` | Nội dung lỗi BE (hiện 2 toast) | Giữ câu do BE trả về. **[cần Dev liệt kê các câu BE trả và dịch mã thô; chỉ hiện 1 toast]** Khi không có nội dung: "Xuất hóa đơn không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 23 | Toast AI | BE trả lỗi HTTP | Nội dung lỗi BE; mặc định "Lỗi" | Dùng chung câu với STT 22. |
| 24 | Lỗi BE (400) | Tên sản phẩm chứa emoji | "Tên sản phẩm có chứa emoji không được hỗ trợ khi phát hành hóa đơn. Vui lòng xóa emoji khỏi tên sản phẩm rồi thử lại." | "**Tên sản phẩm không được chứa biểu tượng cảm xúc (emoji)**." |
| 25 | Lỗi BE (400) | Hoá đơn gốc chưa hợp lệ khi tạo hoá đơn điều chỉnh (đơn trả hàng) | "Hóa đơn gốc phải hợp lệ trước khi tạo hóa đơn điều chỉnh" | "**Hóa đơn gốc phải hợp lệ** trước khi tạo hóa đơn điều chỉnh." (giữ nguyên câu gốc) |
| 26 | Lỗi BE (400) | Đơn đang được xử lý phát hành (khoá 30 giây) | "Đơn hàng đang được xử lý phát hành hóa đơn, vui lòng đợi giây lát." | "**Đơn hàng đang được xuất hóa đơn**. Vui lòng **thử lại sau 30 giây**." |
| 27 | Lỗi BE (400) | Đơn đã có hoá đơn | "Hóa đơn đã tồn tại" | Chuyển thành popup, xem cuối mục FR-ECOM-07. |
| 28 | Lỗi BE (400) | Thiếu người mua và tên đơn vị | "Tên đơn vị hoặc người mua không để trống" | Dùng chung câu với STT 1. |
| 29 | Lỗi BE (404) | Không tìm thấy / khách hàng ngừng hoạt động | "Không tìm thấy thông tin người mua" | "**Không tìm thấy người mua đang hoạt động**. Vui lòng **chọn lại người mua**." |
| 30 | Lỗi BE (400) | Có mã số thuế, thiếu địa chỉ người mua | "Địa chỉ người mua không để trống" | Dùng chung câu với FR-ECOM-06 STT 3. |
| 31 | Lỗi BE (400) | Cửa hàng chưa kết nối hoá đơn điện tử (không có mẫu số) | "Vui lòng kết nối HDDT để thực hiện tác vụ" | Chuyển thành popup, xem cuối mục FR-ECOM-07. |
| 32 | Lỗi BE (417) | Không tìm thấy đơn hàng; trạng thái đơn hàng không hợp lệ | "EXCEPTION_ERROR" (mã thô; thông điệp cụ thể "Trạng thái đơn hàng không hợp lệ, stauts: …" bị mất vì ngoại lệ chung) | Dùng chung câu với STT 22 (câu dự phòng). **[cần Dev trả mã riêng: không tìm thấy đơn hàng / trạng thái đơn hàng không hợp lệ; sửa "stauts"]** |
| 33 | Lỗi BE (400) | Thiếu mã đơn hàng / FKey trong yêu cầu | "Danh sách Code đơn hàng trống" / "FKey không để trống" | Dùng chung câu với STT 22 (câu dự phòng). **[cần Dev tách `message` khỏi chuỗi JSON, không hiện "Code", "FKey"]** |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-ECOM-07)

**STT 27 — Đơn hàng đã có hóa đơn**

* Tiêu đề: "Thông báo"
* Nội dung: "Không thể xuất hóa đơn do **đơn hàng đã có hóa đơn**."
* Nút hành động: **"Xem hóa đơn"** (mở màn Hoá đơn sàn lọc theo mã đơn — cùng điều hướng FR-ECOM-01 A1 đang dùng cho đơn đã có hoá đơn)
* Nút phụ: "Đóng"

*Ghi chú: Người dùng cần thấy hoá đơn đã có chứ không cần tạo lại; điều hướng theo mã đơn đã có sẵn ở màn Đơn hàng sàn.*

**STT 31 — Cửa hàng chưa kết nối hóa đơn điện tử**

* Tiêu đề: "Thông báo"
* Nội dung: "Không thể xuất hóa đơn do **cửa hàng chưa kết nối hóa đơn điện tử**."
* Nút hành động: **"Cấu hình hóa đơn"** (mở màn Cấu hình hóa đơn — như nút "Cấu hình" ở Phần A FR-LIST-02 STT 1)
* Nút phụ: "Đóng"

*Ghi chú: Câu gốc dùng viết tắt "HDDT" và "tác vụ"; màn Cấu hình hóa đơn đã có sẵn. Cần Dev bắt riêng mã lỗi này (hiện rơi vào Toast AI STT 23) để hiện popup.*

### FR-ECOM-08 — Gửi thông báo sai sót hoá đơn

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Toast lỗi | Chưa có thời gian | "Thời gian không để trống" | "**Ngày tạo lập** không được để trống." **[cần xác nhận: ô "Ngày tạo lập" chỉ đọc, người dùng không tự nhập được — đề nghị Dev tự điền]** |
| 2 | Toast lỗi | Chưa chọn tỉnh/thành | "Tỉnh/thành không để trống" | "Vui lòng **chọn Tỉnh/thành theo đăng ký kinh doanh**." |
| 3 | Toast lỗi | Tỉnh/thành không thuộc danh sách | "Tỉnh/thành không hợp lệ" | "**Tỉnh/thành không có trong danh sách**. Vui lòng **chọn lại Tỉnh/thành**." |
| 4 | Toast lỗi | Chưa nhập lý do | "Nội dung lý do không để trống" | "Vui lòng **nhập lý do**." |
| 5 | Toast thành công | Gửi thành công | "Gửi thông báo sai sót thành công" | "**Gửi thông báo sai sót thành công**." (giữ nguyên câu gốc) |
| 6 | Toast lỗi BE (400) | BE: tỉnh/thành không hợp lệ | "Tỉnh/thành không hợp lệ" | "**Tỉnh/thành không hợp lệ**. Vui lòng **gửi lại Thông báo sai sót**." (modal đã đóng khi có lỗi) |
| 7 | Toast lỗi BE (400) | BE: ngày tạo lập sai định dạng | "Thời gian không hợp lệ" | "**Ngày tạo lập không hợp lệ**. Vui lòng **gửi lại Thông báo sai sót**." |
| 8 | Toast lỗi BE (404, mã thô) | BE: số đơn hàng không khớp | "BILLS_INVALID" (mã thô — BE truyền ngược tham số nên chữ "Danh sách đơn hàng không hợp lệ" không được hiển thị) | "Không tìm thấy đơn hàng cần gửi thông báo. Vui lòng **liên hệ tổng đài**." **[cần Dev sửa tham số để không hiện mã thô]** |
| 9 | Toast lỗi BE (404) | BE: đơn chưa có hoá đơn | "Hoá đơn không tồn tại" | "Không thể gửi thông báo sai sót do **đơn hàng chưa có hóa đơn**." |
| 10 | Toast lỗi BE (400) | BE: không có hoá đơn nào đã phát hành và hợp lệ | "Trạng thái hóa đơn không hợp lệ" | "Không thể gửi thông báo sai sót do **hóa đơn chưa phát hành hợp lệ**." |
| 11 | Toast lỗi (interceptor, HTTP 200 `status=false`) | BE: tạo tác vụ thất bại | "Gửi dữ liệu thất bại" | "Gửi thông báo sai sót không thành công. Vui lòng **mở lại và gửi lại**." |
| 12 | Toast lỗi BE (400) | BE: thiếu dữ liệu bắt buộc (id công ty, id đơn, tỉnh, ngày tạo lập, lý do, phương thức thanh toán) | Các câu: "Id công ty không để trống", "ID đơn hàng trống", "Tỉnh/thành không để trống", "Ngày tạo lập không để trống", "Nội dung lý do không để trống", "Hình thức thanh toán không được bỏ trống" | Tỉnh/thành → dùng chung câu với STT 2; Ngày tạo lập → STT 1; Lý do → STT 4; Id công ty / ID đơn hàng / Hình thức thanh toán → "Gửi thông báo không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." **[cần Dev tách `message` khỏi chuỗi JSON; cần xác nhận FE có gửi "Hình thức thanh toán" hay không]** |

### FR-ECOM-09 — Cấu hình phát hành hoá đơn của gian hàng

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Toast cảnh báo | Chọn giờ phát hành trùng giờ của cửa hàng | "Không được trùng với thời gian phát hành hóa đơn" | "**Trùng giờ phát hành hóa đơn của cửa hàng**. Vui lòng **chọn giờ khác**." **[cần xác nhận so với giờ cấu hình POS hay gian hàng — C.6.2 #17]** |
| 2 | Toast cảnh báo | Chưa chọn trạng thái đơn tạo hoá đơn | "Vui lòng chọn trạng thái đơn hàng tạo hóa đơn" | "Vui lòng **chọn trạng thái đơn hàng tạo hóa đơn**." (giữ nguyên câu gốc) |
| 3 | Toast cảnh báo | Tự động theo giờ nhưng chưa chọn giờ | "Lỗi thời gian tự động tạo hóa đơn" | "Vui lòng **chọn giờ tự động tạo hóa đơn**." |
| 4 | Toast cảnh báo | Loại hình phát hành theo giờ nhưng chưa chọn giờ | "Lỗi thời gian phát hành hóa đơn" | "Vui lòng **chọn giờ phát hành hóa đơn**." |
| 5 | Toast cảnh báo | Giờ phát hành trùng giờ tự động tạo | "Lỗi thời gian phát hành hóa đơn trùng thời gian tự động tạo hóa đơn" | "**Giờ phát hành không được trùng giờ tự động tạo hóa đơn**." |
| 6 | Toast cảnh báo | Chưa chọn loại hình hoá đơn | "Vui lòng chọn loại hình hóa đơn" | "Vui lòng **chọn loại hình hóa đơn**." (giữ nguyên câu gốc) |
| 7 | Toast cảnh báo | Hoá đơn một thuế thiếu thuế suất | "Thuế xuất không được để trống" (nguyên văn nguồn, sai chính tả) | "**Thuế suất** không được để trống." |
| 8 | Toast cảnh báo | Chưa chọn đơn giá | "Vui lòng chọn đơn giá" | "Vui lòng **chọn đơn giá**." (giữ nguyên câu gốc) |
| 9 | Toast cảnh báo | Chưa chọn khách hàng | "Vui lòng chọn khách hàng" | "Vui lòng **chọn khách hàng**." (giữ nguyên câu gốc) |
| 10 | Toast cảnh báo | Chưa chọn hình thức thanh toán | "Vui lòng chọn hình thức thanh toán" | "Vui lòng **chọn hình thức thanh toán**." (giữ nguyên câu gốc) |
| 11 | Toast cảnh báo | Chọn "khác" nhưng chưa nhập | "Vui lòng nhập hình thức thanh toán khác" | "Vui lòng **nhập hình thức thanh toán khác**." (giữ nguyên câu gốc) |
| 12 | Toast cảnh báo | Chưa chọn loại chiết khấu | "Loại chiết khấu không được để trống" | "**Loại chiết khấu** không được để trống." (giữ nguyên câu gốc) |
| 13 | Toast cảnh báo | Chưa nhập giá trị chiết khấu sản phẩm | "Giá trị chiết khấu sản phẩm không được để trống" | "**Giá trị chiết khấu sản phẩm** không được để trống." (giữ nguyên câu gốc) |
| 14 | Toast cảnh báo | Chưa nhập phí vận chuyển | "Phí vận chuyển không được để trống" | "**Phí vận chuyển** không được để trống." (giữ nguyên câu gốc) |
| 15 | Toast cảnh báo (màn cha) | Tự động tạo ≠ Thủ công, hoá đơn một thuế, chưa chọn công thức đơn giá | "Không thể chọn tạo đơn hàng tự động. Để tạo đơn hàng, Đơn giá sản phẩm trước thuế vui lòng chọn tính toán theo công thức để đảm bảo hóa đơn chính xác!" | "Vui lòng **chọn công thức tính đơn giá trước thuế**." |
| 16 | Toast cảnh báo (màn cha) | Tự động tạo ≠ Thủ công, hoá đơn nhiều thuế | "Không thể chọn tạo đơn hàng tự động do chưa có thông tin thuế của sản phẩm!" | "Không thể tự động tạo hóa đơn do **sản phẩm chưa có thông tin thuế**." **[cần xác nhận nơi bổ sung thuế sản phẩm để thêm vế hướng dẫn]** |
| 17 | Toast cảnh báo (màn cha) | Tắt cả hai thuộc tính tên sản phẩm | "Vui lòng chọn ít nhất 1 trong 2 thuộc tính tên sản phẩm (Tên sản phẩm chính hoặc Tên biến thể)" | "Vui lòng **bật Tên sản phẩm chính hoặc Tên biến thể**." |
| 18 | Toast thành công | Lưu thành công | Nội dung `message[0].message` do BE trả — **không tra được nguyên văn** (chưa đọc BE lưu cấu hình) | Giữ câu do BE trả về. **[cần Dev liệt kê câu BE trả]** Nếu không phải câu tiếng Việt rõ nghĩa: "**Lưu cấu hình hóa đơn thành công**." |
| 19 | Pop-up cảnh báo | Chuyển tab / rời màn khi đã đổi dữ liệu | Tiêu đề "Cảnh báo": "Dữ liệu đã bị thay đổi, bạn có muốn lưu lại?" · nút "Hủy bỏ", "Đồng ý" | Dùng chung câu với FR-ECOM-06 STT 17. |
| 20 | Toast lỗi (interceptor) | BE từ chối lưu | Nội dung lỗi BE — **không tra được nguyên văn** (chưa đọc BE lưu cấu hình) | Giữ câu do BE trả về. **[cần Dev liệt kê các câu BE trả và dịch mã thô]** Dự phòng: "Lưu cấu hình không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |

### FR-ECOM-10 — Toast/Pop-up dùng chung (cảnh báo cấu hình hoá đơn, interceptor, toast AI)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Pop-up cảnh báo | Có cảnh báo cấu hình hoá đơn | Tiêu đề "Cảnh báo cấu hình hóa đơn"; lưu ý "Vui lòng xử lý toàn bộ cảnh báo trong vòng 12 giờ. Nếu quá thời hạn, hệ thống sẽ tự động khóa tính năng tạo đơn hàng." hoặc "Lưu ý: Quý khách cần xử lý toàn bộ cảnh báo trước {time} ngày {date} để đảm bảo tính năng tạo đơn hàng không bị gián đoạn. Sau thời hạn trên, hệ thống sẽ tự động khóa tính năng này."; nút "Để sau", "Kiểm tra lại", "Xác nhận" | Dùng chung câu với Phần A FR-LIST-02 STT 10. Nút "Kiểm tra lại" đang chuyển màn cấu hình gian hàng → đề xuất đổi nhãn **"Cập nhật cấu hình"** **[cần xác nhận]**. |
| 2 | Cảnh báo (mục trong pop-up) | Tài khoản kết nối hoá đơn sai/hết hiệu lực | "Tài khoản kết nối hóa đơn không đúng" — "Tài khoản kết nối hóa đơn chưa hợp lệ hoặc đã hết hiệu lực. Bạn cập nhật lại thông tin kết nối để tiếp tục phát hành hóa đơn và đồng bộ trạng thái hóa đơn." · nút "Cập nhật ngay" | Dùng chung câu với Phần A FR-LIST-02 STT 2. |
| 3 | Cảnh báo (mục) | Loại hình phát hành không hỗ trợ khi ký token | "Loại hình phát hành hóa đơn không được hỗ trợ" — "Loại hình phát hành hóa đơn {method} không được hỗ trợ khi chọn ký token trên hệ thống hóa đơn. Bạn cần cập nhật lại Loại hình phát hành hóa đơn hoặc chọn lại loại ký trên trang hóa đơn EasyInvoice" · nút "Cập nhật loại hình" | Dùng chung câu với Phần A FR-LIST-02 STT 3. |
| 4 | Cảnh báo (mục) | Chứng thư số không hợp lệ | "Chứng thư số không hợp lệ" — "Chứng thư số không hợp lệ, bạn cần đăng ký lại hoặc chọn chứng thư số hợp lệ trên trang EasyInvoice" · nút "Mở EasyInvoice" | Dùng chung câu với Phần A FR-LIST-02 STT 4. |
| 5 | Cảnh báo (mục) | Chứng thư số hết hạn | "Chứng thư số hết hạn" (tiêu đề và mô tả cùng chữ) | Dùng chung câu với Phần A FR-LIST-02 STT 5. **[cần Dev đồng bộ với Phần A: mô tả như STT 4 và có nút "Mở EasyInvoice" — hiện mô tả lặp tiêu đề, không có nút]** |
| 6 | Cảnh báo (mục) | Lỗi chứng thư số khác | Tiêu đề = thông điệp lỗi do dịch vụ hoá đơn trả (không cố định) | Dùng chung câu với Phần A FR-LIST-02 STT 6. |
| 7 | Cảnh báo (mục) | Lỗi mẫu số | Tiêu đề = thông điệp lỗi do dịch vụ trả; "Cập nhật mẫu số hoá đơn đang dùng." · nút "Cập nhật mẫu số" | Dùng chung câu với Phần A FR-LIST-02 STT 7. |
| 8 | Cảnh báo (mục) | Hết số lượng hoá đơn | "Gói hóa đơn đã hết số lượng" — "Gia hạn gói để tiếp tục phát hành hóa đơn." | Dùng chung câu với Phần A FR-LIST-02 STT 8. |
| 9 | Cảnh báo (mục) | Cấu hình thiếu / bị chặn | "Cấu hình hóa đơn chưa đầy đủ hoặc đã bị chặn phát hành hóa đơn" — "Cấu hình hóa đơn chưa đầy đủ hoặc đã bị chặn phát hành hóa đơn, vui lòng kiểm tra và cập nhật lại thông tin." | Dùng chung câu với Phần A FR-LIST-02 STT 9. |
| 10 | Toast lỗi | Mất mạng khi POST/PUT/DELETE/PATCH | "Mất kết nối internet, vui lòng kiểm tra lại đường truyền và thử lại sau." | Dùng chung câu với Phần A FR-LIST-10 STT 2. |
| 11 | Toast lỗi | HTTP 429 | "Bạn đang thực hiện quá nhiều yêu cầu trong thời gian ngắn. Vui lòng thử lại sau." | Dùng chung câu với Phần A FR-LIST-10 STT 3. |
| 12 | Toast lỗi có liên kết | Lỗi `CANCEL_BILL_CHECK_INVOICE_UNAUTHORIZED` | "Thông tin tài khoản kết nối hóa đơn không hợp lệ. Vui lòng cập nhật để tiếp tục hủy đơn hàng." + liên kết "Tại đây" | Dùng chung câu với Phần B FR-EI-08 STT 9. |
| 13 | Pop-up | Phiên đăng nhập hết hạn | Tiêu đề "Đăng nhập thất bại": "Phiên đăng nhập của quý khách đã hết hạn. Quý khách vui lòng đăng nhập lại để tiếp tục sử dụng phần mềm." | Dùng chung câu với Phần A FR-LIST-10 STT 4. |
| 14 | Pop-up | Dùng thử hết hạn | "Thời hạn dùng thử của phần mềm ĐÃ HẾT HẠN. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." | Dùng chung câu với Phần A FR-LIST-10 STT 5. |
| 15 | Pop-up | Tài khoản bị khoá / hết hạn | "Tài khoản của bạn đã bị khóa hoặc hết hạn phần mềm. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." | Dùng chung câu với Phần A FR-LIST-10 STT 6. |
| 16 | Pop-up | Chưa thanh toán phí | "Tài khoản của bạn đã bị khóa do chưa thanh toán phí phần mềm. Để tiếp tục sử dụng, vui lòng liên hệ 190056565 để được hỗ trợ thanh toán. Xin cảm ơn!" | Dùng chung câu với Phần B FR-EI-08 STT 7. |
| 17 | Pop-up | Công ty bị xoá | "Công ty không tồn tại, vui lòng kiểm tra lại tài khoản đăng nhập" | Dùng chung câu với Phần B FR-EI-08 STT 8. |
| 18 | Toast lỗi | Gói dịch vụ không hỗ trợ sàn TMĐT | "Chức năng liên quan đến sàn TMĐT không được hỗ trợ trong gói dịch vụ hiện tại của bạn. Vui lòng nâng cấp gói để sử dụng." | "**Gói dịch vụ hiện tại không hỗ trợ sàn TMĐT**. Vui lòng **nâng cấp gói**." |
| 19 | Toast lỗi (interceptor) | Mọi lỗi POST/PUT/DELETE khác | Tiêu đề "Thông báo"; nội dung = thông điệp BE hoặc mã thô | Dùng chung câu với Phần A FR-LIST-10 STT 1. |
| 20 | Toast AI | Lỗi được màn bắt riêng (xem các FR) | Nội dung lỗi; nút "Hỏi trợ lý AI" | Giữ khung toast và nút "Hỏi trợ lý AI"; nội dung theo từng FR. Khi không có nội dung (mặc định "Lỗi"): "**Hệ thống đang gặp sự cố**. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 21 | Toast lỗi kết nối gian hàng | Gian hàng hết hạn kết nối | "Gian hàng {{ shopName }} đang hết hạn kết nối, vui lòng kết nối lại." | "Gian hàng {{ shopName }} **đã hết hạn kết nối**. Vui lòng **kết nối lại**." |

---

## Phần D — Màn Cấu hình hóa đơn

### FR-CFG-01 — Khung màn hình & điều hướng tab

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Toast-E | Đổi tab khi cờ "cần cấu hình thông tin hoá đơn" bật | "Vui lòng cấu hình thông tin hóa đơn!" | Chuyển thành popup, xem cuối mục FR-CFG-01. Nếu giữ toast: "Vui lòng **lưu cấu hình thông tin hóa đơn** trước khi chuyển mục." |
| 2 | Toast-E | Rời route khi cờ bật | "Vui lòng cấu hình thông tin hóa đơn!" | Chuyển thành popup, xem cuối mục FR-CFG-01. Nếu giữ toast: "Vui lòng **lưu cấu hình thông tin hóa đơn** trước khi rời trang." |
| 3 | Popup (đã comment, không chạy) | Đổi tab khi dữ liệu thay đổi | Tiêu đề "Dữ liệu thay đổi": "Dữ liệu đã bị thay đổi, bạn có muốn lưu lại?" · nút "Cập nhật" | Không chạy — không đề xuất. **[cần xác nhận có bật lại popup này không — hiện đổi tab mất dữ liệu chưa lưu mà không hỏi]** |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-CFG-01)

**STT 1 & 2 — Chuyển mục/rời trang khi chưa lưu cấu hình thông tin hóa đơn cho tài khoản mới**

* Tiêu đề: "Thông báo"
* Nội dung: "Tài khoản hóa đơn vừa thay đổi. Vui lòng **lưu cấu hình thông tin hóa đơn** trước khi chuyển mục."
* Nút hành động: **"Cấu hình ngay"** (cuộn tới panel Cấu hình thông tin hóa đơn và bật chế độ sửa — dùng lại hành vi nút "Cấu hình ngay" của FR-CFG-06)
* Nút phụ: "Đóng"

*Ghi chú: STT 2 (rời trang) dùng cùng khối, đổi cuối câu thành "trước khi rời trang". Khi người dùng đang cuộn xuống phần khác của màn, toast không chỉ ra panel cần lưu; popup có nút đưa thẳng tới panel. Cờ bắt buộc chỉ bật sau khi kết nối tài khoản mới (BR-cau-hinh-hoa-don-01-001) nên vế "Tài khoản hóa đơn vừa thay đổi" đúng nguyên nhân.*

### FR-CFG-02 — Kết nối tài khoản HĐĐT (EI/NGP/VTE/MOBI)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Toast-E | Chưa chọn hệ thống | "Vui lòng chọn hệ thống hóa đơn!" | "Vui lòng **chọn hệ thống hóa đơn**." (giữ câu gốc, bỏ dấu chấm than) |
| 2 | Toast-E | Thiếu đường dẫn (không phải VTE) | "Vui lòng nhập đường dẫn!" | "Vui lòng **nhập đường dẫn hóa đơn**." |
| 3 | Toast-E | Thiếu tài khoản | "Vui lòng nhập tài khoản!" | "Vui lòng **nhập tài khoản**." (giữ câu gốc, bỏ dấu chấm than) |
| 4 | Toast-E | Thiếu mật khẩu | "Vui lòng nhập mật khẩu!" | "Vui lòng **nhập mật khẩu**." (giữ câu gốc, bỏ dấu chấm than) |
| 5 | Toast-S | Kết nối thành công | "Cập nhật thông tin thành công!" | "Kết nối tài khoản thành công." |
| 6 | Toast-E (interceptor) | BE: URL sai định dạng | "Đường dẫn không đúng định dạng." | "**Đường dẫn hóa đơn không đúng định dạng**. Vui lòng **nhập lại đường dẫn**." |
| 7 | Toast-E (interceptor) | BE: tên miền không khớp hệ thống | "Cấu hình đến hệ thống Hóa đơn điện tử không chính xác (sai hệ thống)" | "Không thể kết nối do **đường dẫn không khớp hệ thống hóa đơn đã chọn**." |
| 8 | Toast-E (interceptor) | Đăng nhập nhà cung cấp lỗi / VTE lấy token lỗi | "Đăng nhập hệ thống hóa đơn điện tử thất bại" | "Đăng nhập không thành công. Vui lòng **nhập lại tài khoản và mật khẩu**." **[cần xác nhận lỗi này chỉ do sai tài khoản/mật khẩu; nếu có nguyên nhân khác (lỗi kết nối nhà cung cấp) thì Dev tách mã và dùng câu "Không thể kết nối hệ thống hóa đơn điện tử. Vui lòng **thử lại sau**."]** |
| 9 | Toast-E (interceptor) | EI/NGP trả thông điệp thô | "`{thông điệp của nhà cung cấp}`" | Giữ câu do nhà cung cấp hóa đơn trả về. **[cần Dev liệt kê các câu EI/NGP trả và dịch mã thô]** Câu dự phòng khi là mã thô/tiếng Anh: "Không thể kết nối hệ thống hóa đơn điện tử. Vui lòng **thử lại sau**." |
| 10 | Toast-E (interceptor) | Công ty không tồn tại | "Công ty không tồn tại" | "Không tìm thấy thông tin cửa hàng. Vui lòng **tải lại trang**." |
| 11 | Popup | Tài khoản mới kết nối | "Xem FR-CFG-06" | Giữ nguyên — đề xuất câu tại FR-CFG-06 STT 1. |

### FR-CFG-03 — Huỷ liên kết tài khoản HĐĐT

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Popup | Bấm Xóa liên kết | Tiêu đề "Thông báo": "Bạn có chắc chắn muốn hủy liên kết hóa đơn?" · nút "Hủy" / "Xóa" | Tiêu đề "Thông báo": "Xác nhận xóa liên kết tài khoản hóa đơn điện tử? **Cấu hình thông tin hóa đơn sẽ bị xóa theo**." · nút "Đóng" / "Xóa liên kết" |
| 2 | Toast-S | Huỷ thành công | "Cập nhật thông tin thành công!" | "Xóa liên kết thành công." |
| 3 | Toast-E (interceptor) | Công ty không tồn tại | "Công ty không tồn tại" | Dùng chung câu với FR-CFG-02 STT 10. |

### FR-CFG-04 — Cấu hình thông tin hoá đơn

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Toast-E (có tiêu đề Thông báo) | Chọn mẫu số không hợp lệ | "Mẫu số không hợp lệ. Vui lòng cập nhật Cấu hình hóa đơn điện tử" | "**Mẫu số không hợp lệ**. Vui lòng **chọn mẫu số khác**." **[cần xác nhận trạng thái VALID_1/VALID_2 ứng với trạng thái mẫu nào trên hệ thống hóa đơn để nêu lý do cụ thể]** |
| 2 | Inline | Ký hiệu trống (VTE) | "Ký hiệu không được bỏ trống" | "**Ký hiệu** không được bỏ trống." (giữ nguyên câu gốc) |
| 3 | Inline | Mẫu số trống | "Mẫu số ký hiệu không được bỏ trống" | "**Mẫu số ký hiệu** không được bỏ trống." (giữ nguyên câu gốc) |
| 4 | Inline | Loại hình hoá đơn trống | "Loại hình hoá đơn không được bỏ trống" | "**Loại hình hoá đơn** không được bỏ trống." (giữ nguyên câu gốc) |
| 5 | Inline | VAT trống | "Giá trị phần trăm thuế GTGT không được bỏ trống" | "Vui lòng **chọn % VAT**." |
| 6 | Inline | VAT không tìm thấy | "Giá trị không hợp lệ" | "**% VAT không hợp lệ**. Vui lòng **chọn lại % VAT**." |
| 7 | Inline | Phát hành trống | "Loại hình phát hành hóa đơn không được bỏ trống" | "**Loại hình phát hành hóa đơn** không được bỏ trống." (giữ nguyên câu gốc) |
| 8 | Inline | Thời gian trống (phát hành tự động) | "Thời gian không để trống" | "Vui lòng **chọn thời gian phát hành**." |
| 9 | Popup | Click loại hình phát hành bị khoá | Tiêu đề "Thông báo": "Loại hình phát hành hóa đơn không được phép sửa. Vui lòng liên hệ hỗ trợ" · nút "Xác nhận" (ẩn "Hủy") | Tiêu đề "Thông báo": "Không thể sửa **loại hình phát hành hóa đơn đã thiết lập**. Vui lòng **liên hệ tổng đài để được hỗ trợ**." · nút "Đóng" **[cần xác nhận số tổng đài để ghi vào câu]** |
| 10 | Toast-E | Hủy khi cờ bắt buộc bật | "Vui lòng cấu hình thông tin hóa đơn!" | "Vui lòng **lưu cấu hình cho tài khoản hóa đơn mới**." |
| 11 | Toast-S | Lưu thành công | "Cập nhật thông tin thành công!" | "Cập nhật cấu hình hóa đơn thành công." |
| 12 | Toast-E (interceptor) | BE: VAT trống | "Thuế xuất không được để trống" | Dùng chung câu với STT 5. |
| 13 | Toast-E (interceptor) | BE: thời gian trống | "Thời gian phát hành hoá đơn không được để trống" | Dùng chung câu với STT 8. |
| 14 | Toast-E (interceptor) | BE: ký hiệu trống | "Kí hiệu hoá đơn không được để trống" | Dùng chung câu với STT 2. |
| 15 | Toast-E (interceptor) | BE: loại hình phát hành null | "Loại hình phát hành hoá đơn không được để trống" | Dùng chung câu với STT 7. |
| 16 | Toast-E (interceptor) | BE: loại hình hoá đơn null | "Loại hình hoá đơn không được để trống" | Dùng chung câu với STT 4. |
| 17 | Toast-E (interceptor) | BE: gas sai khung giờ | "(mã thô - chưa tra)" | "Thời gian phát hành **ngoài khung giờ cho phép**. Vui lòng **chọn giờ khác**." **[cần Dev bổ sung bản dịch mã lỗi và khung giờ cho phép của doanh nghiệp xăng dầu]** |

### FR-CFG-05 — Cập nhật đường dẫn hoá đơn

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Popup | Bấm Cập nhật đường dẫn | "Nhập đường dẫn hóa đơn điện tử" | Giữ nguyên. |
| 2 | Inline | URL sai định dạng | "Định dạng đường dẫn không hợp lệ" | Dùng chung câu với FR-CFG-02 STT 6. |

### FR-CFG-06 — Modal nhắc cấu hình sau khi kết nối

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Popup | Kết nối tài khoản mới thành công | Tiêu đề "Thông báo kết nối thành công.": "Kết nối tài khoản hóa đơn điện tử thành công. Vui lòng cập nhật và kiểm tra lại cấu hình thông tin hóa đơn bên dưới để đảm bảo quá trình phát hành không bị lỗi." · nút "Cấu hình ngay" | Tiêu đề "Kết nối thành công": "Kết nối tài khoản hóa đơn điện tử thành công. **Cấu hình thông tin hóa đơn đã được đặt lại**. Vui lòng **cấu hình lại**." · nút "Cấu hình ngay" |

### FR-CFG-07 — Mã Cơ quan Thuế cấp

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Toast-S | Đã có mã | "Đã có mã cơ quan thuế cấp!" | "Đã có mã cơ quan thuế cấp." (giữ câu gốc, bỏ dấu chấm than) |
| 2 | Toast-W | Chưa có mã | "Chưa có mã cơ quan thuế cấp" | "**Chưa có mã cơ quan thuế cấp**. Vui lòng **thử lại sau**." |

### FR-CFG-08 — Cấu hình bán hàng

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Toast-E | Prefix cân sai định dạng khi lưu | "Vui lòng nhập prefix cân điện tử gồm đúng 2 ký tự số" | Dùng chung câu với STT 2. |
| 2 | Toast-E (tiêu đề Thông báo) | Prefix cân trong modal không đủ 2 số | "Prefix cân điện tử phải gồm đúng 2 ký tự số" | "**Mã cân phải gồm đúng 2 chữ số**." |
| 3 | Toast-E | Chưa chọn loại hình giảm giá | "Loại hình giảm giá không được bỏ trống" | "**Loại hình giảm giá** không được bỏ trống." (giữ nguyên câu gốc) |
| 4 | Toast-E + Inline | Tiền tố mã đơn trống | "Tiền tố không được bỏ trống" | "**Tiền tố** không được bỏ trống." (giữ nguyên câu gốc) |
| 5 | Toast-E | Nhập/dán tiền tố ký tự không hợp lệ | "Tiền tố chỉ được chứa chữ cái, số" | "**Tiền tố chỉ được chứa chữ cái, số**." (giữ nguyên câu gốc) |
| 6 | Toast-E | Tiền tố quá dài | "Tiền tố không được vượt quá 30 ký tự" | "**Tiền tố không được vượt quá 30 ký tự**." (giữ nguyên câu gốc) |
| 7 | Toast-E | Giá xăng không hợp lệ | "Cấu hình giá xăng không hợp lệ" | "**Giá xăng phải lớn hơn 0**." **[cần xác nhận lỗi này chỉ bắt giá ≤ 0 hay cả ô trống/số lít sai — nếu khác thì Dev trả đúng lý do]** |
| 8 | Toast-E | Giá tiền trùng | "Giá tiền không được trùng!" | "**Giá tiền không được trùng nhau**." |
| 9 | Toast-E | Số lít trùng | "Lít không được trùng!" | "**Số lít không được trùng nhau**." |
| 10 | Toast-W | Hệ số mã ngẫu nhiên ngoài 6-12 | "Vui lòng nhập số trong khoảng 6 đến 12" | "**Hệ số mã ngẫu nhiên phải từ 6 đến 12**." |
| 11 | Toast-E (tiêu đề Thông báo) | Tên HTTT trống | "Tên phương thức thanh toán không được để trống!" | "**Tên phương thức thanh toán** không được để trống." (giữ câu gốc, bỏ dấu chấm than) |
| 12 | Toast-E (tiêu đề Thông báo) | Tên HTTT trùng | "Tên phương thức thanh toán không được trùng nhau!" | "**Tên phương thức thanh toán không được trùng nhau**." (giữ câu gốc, bỏ dấu chấm than) |
| 13 | Popup | Bật cân điện tử | "Cấu hình cân điện tử (modal, nút Hủy / Lưu cấu hình)" | Giữ nguyên. |
| 14 | Toast-S | Lưu thành công | "`message[0].message` hoặc "Cập nhật cấu hình bán hàng thành công!"" | Giữ câu do hệ thống trả về; câu mặc định: "Cập nhật cấu hình bán hàng thành công." **[cần Dev liệt kê các câu BE trả]** |
| 15 | Toast-E (interceptor) | BE: SP đặc trưng trong kho | "Không được phép cập nhật cấu hình do đang tồn tại sản phẩm đặc trưng trong kho" | "Không thể cập nhật cấu hình do **trong kho đang có hàng đặc thù**." **[cần xác nhận "sản phẩm đặc trưng" là "Hàng đặc thù" trên màn và hướng xử lý cho người dùng để bổ sung vế "Vui lòng…"]** |
| 16 | Toast-E (interceptor) | BE: PTTT chỉ cho gas | "Chức năng này chỉ áp dụng cho loại hình kinh doanh xăng dầu" | "Chức năng này **chỉ áp dụng cho loại hình kinh doanh xăng dầu**." (giữ nguyên câu gốc) |
| 17 | Toast-E (interceptor) | BE: PTTT không tìm thấy | "Không tìm thấy phương thức thanh toán" | "Không tìm thấy phương thức thanh toán. Vui lòng **tải lại trang**." |
| 18 | Toast-E (interceptor) | BE: loại chiết khấu sai | "Cấu hình loại chiết khấu không hợp lệ" | "**Loại hình giảm giá không hợp lệ**. Vui lòng **chọn lại loại hình giảm giá**." |
| 19 | Toast-E (interceptor) | BE: tiền tố mã cân > 10 ký tự | "Tiền tố mã cân không hợp lệ (tối đa 10 ký tự)" | Dùng chung câu với STT 2. **[cần xác nhận: BE cho tối đa 10 ký tự, FE bắt đúng 2 chữ số — Dev thống nhất quy tắc]** |

### FR-CFG-09 — Cấu hình sản phẩm

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Inline + Toast-E | EAN13 tiền tố có chữ | "Tiền tố mã vạch của kiểu EAN13 chỉ được nhập số." | "**Tiền tố mã vạch của kiểu EAN13 chỉ được nhập số**." (giữ nguyên câu gốc) |
| 2 | Inline + Toast-E | Tiền tố ký tự đặc biệt | "Tiền tố mã vạch chỉ được nhập chữ và số." | "**Tiền tố mã vạch chỉ được nhập chữ và số**." (giữ nguyên câu gốc) |
| 3 | Inline + Toast-E | Tiền tố trống | "Tiền tố mã vạch không được để trống" | "**Tiền tố mã vạch** không được để trống." (giữ nguyên câu gốc) |
| 4 | Inline + Toast-E | Tiền tố > 6 | "Tiền tố mã vạch tối đa 6 ký tự." | "**Tiền tố mã vạch tối đa 6 ký tự**." (giữ nguyên câu gốc) |
| 5 | Inline + Toast-E | Độ dài trống | "Độ dài mã vạch không được để trống" | "**Độ dài mã vạch** không được để trống." (giữ nguyên câu gốc) |
| 6 | Inline + Toast-E | Độ dài ngoài 5-50 | "Độ dài mã vạch phải nhập số từ 5 đến 50." | "**Độ dài mã vạch phải nhập số từ 5 đến 50**." (giữ nguyên câu gốc) |
| 7 | Inline + Toast-E | Độ dài ≤ tiền tố | "Độ dài barcode phải lớn hơn số ký tự của tiền tố ít nhất 1 ký tự" | "**Độ dài mã vạch phải lớn hơn độ dài tiền tố**." |
| 8 | Toast-S | Lưu thành công | "`message[0].message` hoặc "Cập nhật cấu hình sản phẩm thành công!"" | Giữ câu do hệ thống trả về; câu mặc định: "Cập nhật cấu hình sản phẩm thành công." **[cần Dev liệt kê các câu BE trả]** |
| 9 | Toast-E | HTTP lỗi | "Cập nhật cấu hình sản phẩm thất bại!" | "Lưu cấu hình không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." **[cần Dev bỏ toast kép: khi interceptor đã hiện lý do thì không hiện thêm câu này]** |
| 10 | Toast-E | status=false có message | "`message[0].message`" | Giữ câu do hệ thống trả về. **[cần Dev liệt kê các câu BE trả và dịch mã thô]** Câu dự phòng khi là mã thô: "**Hệ thống đang gặp sự cố**. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 11 | Toast-E (interceptor) | BE: SP đặc trưng trong kho | "Không được phép cập nhật cấu hình do đang tồn tại sản phẩm đặc trưng trong kho" | Dùng chung câu với FR-CFG-08 STT 15. |
| 12 | Toast-E (interceptor) | BE: tiền tố > 6 | "Tiền tố mã vạch không hợp lệ (tối đa 6 ký tự)" | Dùng chung câu với STT 4. |
| 13 | Toast-E (interceptor) | BE: độ dài sai | "Độ dài mã vạch không hợp lệ (5 - 50 ký tự)" | Dùng chung câu với STT 6. |
| 14 | Toast-E (interceptor) | BE: loại mã vạch sai | "Loại mã vạch không hợp lệ" | "**Loại mã vạch không hợp lệ**. Vui lòng **chọn CODE128 hoặc EAN13**." |

### FR-CFG-10 — Cấu hình khách hàng

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Toast-S | Lưu thành công | "`message[0].message` hoặc "Lưu cấu hình thành công"" | Giữ câu do hệ thống trả về; câu mặc định: "Cập nhật cấu hình khách hàng thành công." **[cần Dev liệt kê các câu BE trả]** |
| 2 | Toast-E | Lỗi khi gọi | "Lỗi lưu cấu hình" | Dùng chung câu với FR-CFG-09 STT 9. |

### FR-CFG-11 — Cấu hình thông báo

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Inline | Email > 255 ký tự | "Email không được vượt quá {{length}} ký tự" | "**Email không được vượt quá {{length}} ký tự**." (giữ nguyên câu gốc) |
| 2 | Inline | Sai định dạng email | "Email không đúng định dạng" | Dùng chung câu với Phần A FR-LIST-06 STT 1. |
| 3 | Inline | Email trùng | "Email này đã được thêm" | "**Email này đã được thêm**." (giữ nguyên câu gốc) |
| 4 | Inline | Danh sách email rỗng | "Chưa thêm email. Thông báo này sẽ không được gửi qua email." | "Chưa thêm email. **Thông báo này sẽ không gửi qua email**." (bỏ chữ "được" cho gọn) |
| 5 | Popup | Bấm xoá email | Tiêu đề "Xóa địa chỉ email": "Bạn có chắc chắn muốn xóa thông báo tới email: {{email}}? Thao tác này không thể khôi phục." · nút "Hủy bỏ" · "Xóa" | Tiêu đề "Xóa địa chỉ email": "Xác nhận **xóa email {{email}}** khỏi danh sách nhận thông báo?" · nút "Hủy bỏ" · "Xóa" **[cần xác nhận email bị xoá ngay hay chỉ khi bấm Cập nhật; nếu xoá ngay thì giữ thêm câu "Thao tác này không thể khôi phục."]** |
| 6 | Toast-E | Bấm Cập nhật khi có email sai định dạng | "Có {{count}} email không đúng định dạng!" | "Không thể lưu do **{{count}} email không hợp lệ**. Vui lòng **sửa hoặc xóa**." |
| 7 | Toast-S | Lưu thành công | "Cập nhật cấu hình thành công" | "Cập nhật cấu hình thành công." (giữ nguyên câu gốc) |
| 8 | Toast-E | Lưu thất bại | "Cập nhật cấu hình thất bại" (kèm "." + lý do nếu có) | Có lý do từ hệ thống: "Lưu cấu hình không thành công. {lý do}." **[cần Dev liệt kê các lý do BE trả và dịch mã thô]**. Không có lý do: dùng chung câu với FR-CFG-12 STT 3. |

### FR-CFG-12 — Cấu hình HKD

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Toast-S | Lưu thành công | "Cập nhật cấu hình thành công" | Dùng chung câu với FR-CFG-11 STT 7. |
| 2 | Toast-E (interceptor) | Loại doanh thu rỗng/sai | "Thông tin loại doanh thu không được bỏ trống hoặc không hợp lệ" | "Vui lòng **chọn nhóm doanh thu**." **[cần xác nhận mã này kiểm ô "Nhóm doanh thu" hay "Phương thức tổng hợp doanh thu" để ghi đúng tên ô]** |
| 3 | Toast-E (interceptor) | Lỗi lưu cấu hình | "Lưu cấu hình lỗi" | "Lưu cấu hình không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |

### FR-CFG-13 — Kết nối CSDL Dược Quốc gia (nhà thuốc)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Inline | Thiếu tài khoản | "Vui lòng nhập tên đăng nhập!" | "Vui lòng **nhập tài khoản**." (theo đúng nhãn ô "Tài khoản") |
| 2 | Inline | Thiếu mật khẩu | "Vui lòng nhập mật khẩu!" | "Vui lòng **nhập mật khẩu**." |
| 3 | Inline | Thiếu loại cơ sở | "Vui lòng chọn loại cơ sở!" | "Vui lòng **chọn loại cơ sở**." |
| 4 | Toast-S | Kết nối thành công | "Kết nối tài khoản CSDL Dược thành công!" | "Kết nối Dược Quốc gia thành công." |
| 5 | Popup | Sau kết nối thành công | Tiêu đề "Kết nối thành công": "Tài khoản đã kết nối với Cơ sở dữ liệu Dược Quốc gia. Để bắt đầu liên thông, thực hiện theo 3 bước: (1) Cập nhật / tạo mới sản phẩm theo dữ liệu thuốc từ CSDL Dược; (2) Liên thông tồn đầu kỳ tại Quản lý xuất nhập kho; (3) Các phiếu nhập / xuất sau đó tự liên thông theo cấu hình. Lưu ý: Sản phẩm chưa cập nhật sẽ chưa thể liên thông." · nút "Để sau" · "Cập nhật sản phẩm ngay" | Tiêu đề "Kết nối thành công": "Vui lòng **làm 3 bước sau để bắt đầu liên thông**:" rồi danh sách xuống dòng: "1. **Cập nhật sản phẩm theo dữ liệu thuốc**." · "2. Liên thông tồn đầu kỳ tại Quản lý xuất nhập kho." · "3. Phiếu nhập/xuất sau đó tự liên thông." · lưu ý "**Sản phẩm chưa cập nhật sẽ không thể liên thông**." · nút "Để sau" · "Cập nhật sản phẩm ngay" (mỗi bước một dòng ngắn để đọc lướt) |
| 6 | Toast-S | Lưu chế độ tự động/thủ công | "Cập nhật cấu hình tự động đồng bộ thành công!" | "Cập nhật chế độ liên thông thành công." |
| 7 | Toast-E (interceptor) | Kết nối lỗi đăng nhập | "Xác thực tài khoản không thành công! Vui lòng cập nhật lại thông tin tài khoản kết nối" (bản libs: "Kết nối thất bại với hệ thống dược quốc gia") | "Không thể kết nối do **sai tài khoản hoặc mật khẩu**. Vui lòng **nhập lại**." **[cần xác nhận BE chỉ trả mã này khi sai tài khoản/mật khẩu; nếu gồm cả lỗi phía Dược Quốc gia thì tách mã]**. Đề nghị Dev thống nhất 1 bản dịch cho 2 module. |
| 8 | Toast-E (interceptor) | Không phải ngành nhà thuốc | "Loại hình kinh doanh không hợp lệ" | "Không thể kết nối do **cửa hàng không thuộc ngành nhà thuốc**." |
| 9 | Toast-E (interceptor) | Loại cơ sở sai | "loại cơ sở không hợp lệ" | "**Loại cơ sở không hợp lệ**. Vui lòng **chọn lại loại cơ sở**." |
| 10 | Toast-E (interceptor) | Tài khoản đã gắn công ty khác | "Tài khoản đã được kết nối và đang ở trạng thái hoạt động" | "**Tài khoản đã kết nối với cửa hàng khác**. Vui lòng **dùng tài khoản khác**." |
| 11 | Toast-E (interceptor) | BE validate thiếu tài khoản/mật khẩu/loại cơ sở | "Tên đăng nhập không được để trống / Mật khẩu không được để trống / Loại cơ sở không được để trống" | Dùng chung câu với STT 1, 2, 3 (theo thứ tự). |
| 12 | Toast-E (interceptor) | Số GCN > 200 ký tự | "Số giấy chứng nhận không được phép vượt quá 200 kí tự" | "**Số giấy chứng nhận kinh doanh không được vượt quá 200 ký tự**." |
| 13 | Toast-E (interceptor) | Lưu tự động liên thông khi chưa có cấu hình kết nối | (mã thô / không tra thấy — có thể lỗi hệ thống) | "Không thể lưu chế độ liên thông do **chưa kết nối Dược Quốc gia**." **[cần Dev bổ sung mã lỗi riêng thay vì để lỗi hệ thống]** |

### FR-CFG-14 — Kết nối ngân hàng / cổng thanh toán (BIDV, TCB, VCB)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Toast-E | Đổi loại BIDV khi Hộ kinh doanh đang tích hợp | "Bạn phải huỷ kết nối Hộ Kinh Doanh trước" | Chuyển thành popup, xem cuối mục FR-CFG-14. |
| 2 | Toast-E | Tắt hết cổng / cập nhật không có cổng | "Bạn phải chọn ít nhất 1 cổng thanh toán" | "Vui lòng **chọn ít nhất 1 cổng thanh toán**." |
| 3 | Toast-W | Huỷ khi mặc định là BIDV | "Hình thức thanh toán mặc định hiện tại đang là BIDV, bạn vui lòng chọn lại hình thức khác trước khi huỷ" | "**BIDV đang là thanh toán mặc định**. Vui lòng **đổi mặc định trước khi hủy**." **[cần xác nhận màn đổi hình thức thanh toán mặc định để gắn nút mở màn đó]** |
| 4 | Toast-W | Huỷ khi mặc định là cổng thanh toán (BIDV/TCB/VCB) | "Hình thức thanh toán mặc định hiện tại đang là cổng thanh toán, bạn vui lòng chọn lại hình thức khác trước khi huỷ" | "**Ngân hàng là thanh toán mặc định**. Vui lòng **đổi mặc định trước khi hủy**." **[cần xác nhận như STT 3]** |
| 5 | Popup | Bấm huỷ liên kết | Tiêu đề "Cảnh báo": "Bạn có muốn huỷ liên kết với ngân hàng này không?" · nút "Hủy" · "Đồng ý" | Tiêu đề "Cảnh báo": "Xác nhận **hủy liên kết với ngân hàng {tên ngân hàng}**?" · nút "Đóng" · "Hủy liên kết" **[cần Dev truyền tên ngân hàng]** (đổi nhãn nút để không nhầm "Hủy" với "hủy liên kết") |
| 6 | Popup | TCB đã kết nối, bấm huỷ | Tiêu đề "Huỷ liên kết TechComBank": "Bạn vui lòng lên ứng dụng Techcombank để hủy kết nối" · liên kết "HƯỚNG DẪN HỦY KẾT NỐI" · nút "Xác nhận" | Tiêu đề "Hủy liên kết Techcombank": "Vui lòng **hủy kết nối trên ứng dụng Techcombank**." · liên kết "Hướng dẫn hủy kết nối" · nút "Đóng" |
| 7 | Popup | QR xác thực | Tiêu đề "Quét mã Qr code xác thực tài khoản" (+ hướng dẫn VCB/TCB, đếm ngược, "Quý khách vui lòng truy cập ứng dụng Techcombank/Vietcombank để xác thực kết nối", nút "XÁC THỰC NGAY") | Tiêu đề "Quét mã QR để xác thực tài khoản"; câu đếm ngược: "Vui lòng **mở ứng dụng Techcombank/Vietcombank để xác thực kết nối**."; nút "Xác thực ngay". Hướng dẫn VCB/TCB giữ nguyên. |
| 8 | Toast-S | BIDV kết nối xong | "Kết nối đã được thiết lập thành công" | "Kết nối BIDV thành công." |
| 9 | Toast-S | BIDV cập nhật xong | "Cập nhật thành công" | "Cập nhật thông tin BIDV thành công." |
| 10 | Toast-S | Kết quả TCB/VCB thành công (ngân hàng báo về) | `{lý do/thông điệp từ MQTT}`, ví dụ "Tích hợp cửa hàng {tên} với TCB thành công" / "Tích hợp thành công tài khoản {tên} với Techcombank" | Giữ câu do hệ thống ngân hàng trả về. **[cần Dev liệt kê các câu ngân hàng trả]**; đề nghị thống nhất: "Kết nối {tên ngân hàng} thành công." |
| 11 | Toast-E | Ngân hàng từ chối / yêu cầu hết hạn | `{lý do}`, ví dụ "Tích hợp cửa hàng {tên} bị từ chối: {lý do}" hoặc "Hết hạn yêu cầu tích hợp" | Giữ câu do hệ thống ngân hàng trả về. **[cần Dev liệt kê các câu ngân hàng trả và dịch mã thô]**. Đề nghị thống nhất: từ chối "Ngân hàng từ chối kết nối: {lý do}."; hết hạn "**Yêu cầu kết nối đã hết hạn**. Vui lòng **gửi lại yêu cầu kết nối**." |
| 12 | Toast-E | Form VCB sai từng trường | "{tên trường} chưa chính xác hoặc đang bị thiếu" (Kênh kết nối / Số điện thoại / Tên Tài Khoản / Số tài khoản / Thông tin thiết bị) | "Vui lòng **nhập đầy đủ và đúng {tên trường}**." Đề nghị Dev dùng đúng nhãn ô trên màn ("Kênh liên kết", "Chủ tài khoản" thay cho "Kênh kết nối", "Tên Tài Khoản"). |
| 13 | Toast-E | Form VCB sai (chung) | "Vui lòng điền đầy đủ thông tin bắt buộc" | "Vui lòng **điền đầy đủ thông tin bắt buộc**." (giữ nguyên câu gốc) |
| 14 | Toast-E | VCB lỗi kết nối | "Có lỗi khi kết nối Vietcombank" | "Không thể kết nối Vietcombank. Vui lòng **thử lại sau**." **[cần Dev bổ sung lý do nếu Vietcombank trả về]** |
| 15 | Toast-E | Mã xác thực VCB sai/hết hạn | "Mã xác thực không hợp lệ hoặc đã hết hạn" | "**Mã xác thực không đúng hoặc đã hết hạn**. Vui lòng **kết nối lại**." |
| 16 | Toast-E | Không có đường dẫn xác thực | "Không tìm thấy đường dẫn xác thực" | "Không thể mở trang xác thực ngân hàng. Vui lòng **thử kết nối lại**." |
| 17 | Toast-S | Bật/tắt tích hợp | `{reason từ BE}` (BE trả "Cập nhật thành công!") | "Cập nhật cổng thanh toán thành công." **[cần Dev thay câu BE trả]** |
| 18 | Inline BIDV HKD | Chủ tài khoản | "Chủ tài khoản là bắt buộc / Chủ tài khoản không hợp lệ" | "**Chủ tài khoản** là bắt buộc" / "**Chủ tài khoản không hợp lệ**" (giữ nguyên câu gốc) **[cần Dev bổ sung quy tắc hợp lệ để ghi rõ, vd "chỉ gồm chữ cái"]** |
| 19 | Inline BIDV HKD | CCCD | "Căn cước công dân là bắt buộc / Căn cước công dân không hợp lệ / Căn cước công dân không được vượt quá 50 ký tự!" | "**Căn cước công dân** là bắt buộc" / "**Căn cước công dân không hợp lệ**" / "**Căn cước công dân không được vượt quá 50 ký tự**" (bỏ "!") **[cần xác nhận giới hạn 50 ký tự — TCB dùng 12]** |
| 20 | Inline BIDV HKD | Số điện thoại | "Số điện thoại là bắt buộc / Số điện thoại Không hợp lệ / Số điện thoại không được vượt quá 50 ký tự!" | "**Số điện thoại** là bắt buộc" / "**Số điện thoại không hợp lệ**" / "**Số điện thoại không được vượt quá 50 ký tự**" (sửa chữ "Không" viết hoa, bỏ "!") |
| 21 | Inline BIDV HKD | Số tài khoản | "Số tài khoản là bắt buộc / Số tài khoản không được vượt quá 10 ký tự!" | "**Số tài khoản** là bắt buộc" / "**Số tài khoản không được vượt quá 10 ký tự**" (bỏ "!") **[cần xác nhận giới hạn 10 ký tự — VCB và Thông tin cửa hàng dùng 30]** |
| 22 | Inline BIDV DN | ID dịch vụ / mã dịch vụ | "Id dịch vụ ... bắt buộc / Id dịch vụ không được vượt quá 10 ký tự! / Mã dịch vụ không được vượt quá 250 ký tự!" (hiện ở ô chủ tài khoản) | "**ID dịch vụ** là bắt buộc" / "**ID dịch vụ không được vượt quá 10 ký tự**" / "**Mã dịch vụ không được vượt quá 250 ký tự**" **[cần Dev sửa hiển thị dưới đúng ô ID dịch vụ / Mã dịch vụ, không hiện ở ô Chủ tài khoản]** |
| 23 | Inline TCB | Tên cửa hàng | "Tên cửa hàng là bắt buộc / Tên cửa hàng không hợp lệ" | "**Tên cửa hàng** là bắt buộc" / "**Tên cửa hàng không hợp lệ**" (giữ nguyên câu gốc) **[cần Dev bổ sung quy tắc hợp lệ]** |
| 24 | Inline TCB | Hộ kinh doanh | "Hộ kinh doanh là bắt buộc / Hộ kinh doanh Không hợp lệ / Hộ kinh doanh không được vượt quá 50 ký tự!" | "**Hộ kinh doanh** là bắt buộc" / "**Hộ kinh doanh không hợp lệ**" / "**Hộ kinh doanh không được vượt quá 50 ký tự**" (sửa chữ "Không" viết hoa, bỏ "!") |
| 25 | Inline TCB | Chủ tài khoản | "Chủ tài khoản là bắt buộc / Chủ tài khoản không được vượt quá 10 ký tự!" | "**Chủ tài khoản** là bắt buộc" / "**Chủ tài khoản không được vượt quá 10 ký tự**" (bỏ "!") **[cần xác nhận giới hạn 10 ký tự cho họ tên — BE cho 255]** |
| 26 | Inline TCB | CCCD | "Căn cước công dân là bắt buộc / ... không hợp lệ / ... không được vượt quá 12 ký tự!" | "**Căn cước công dân** là bắt buộc" / "**Căn cước công dân không hợp lệ**" / "**Căn cước công dân không được vượt quá 12 ký tự**" (bỏ "!") |
| 27 | Inline VCB | Các trường | "Kênh liên kết là bắt buộc; Chủ tài khoản là bắt buộc / không hợp lệ; Số điện thoại là bắt buộc / Số điện thoại phải có 10 chữ số; Số tài khoản là bắt buộc / Số tài khoản không được vượt quá 30 ký tự" | Giữ nguyên câu gốc, in đậm tên trường/quy tắc: "**Kênh liên kết** là bắt buộc"; "**Chủ tài khoản** là bắt buộc" / "**Chủ tài khoản không hợp lệ**"; "**Số điện thoại** là bắt buộc" / "**Số điện thoại phải có 10 chữ số**"; "**Số tài khoản** là bắt buộc" / "**Số tài khoản không được vượt quá 30 ký tự**" |
| 28 | Toast-E (interceptor) | BIDV: danh sách cổng trống | "Danh sách cổng thanh toán không được để trống" | Dùng chung câu với STT 2. |
| 29 | Toast-E (interceptor) | BIDV thiếu loại tài khoản | "Loại tài khoản không được bỏ trống" | "Vui lòng **chọn loại tài khoản Hộ kinh doanh hoặc Doanh nghiệp**." |
| 30 | Toast-E (interceptor) | BIDV thiếu STK/Tên/CCCD/SĐT | "Số tài khoản không được bỏ trống / Tên chủ tài khoản không được bỏ trống / CCCD không được bỏ trống / Số điện thoại không được bỏ trống" | Dùng chung câu với STT 21, 18, 19, 20 (câu "… là bắt buộc" của từng ô). |
| 31 | Toast-E (interceptor) | BIDV DN thiếu ID/mã dịch vụ/chủ TK | "ID dịch vụ không được để trống / Mã dịch vụ không được để trống / Chủ tài khoản không được để trống" | "**ID dịch vụ** không được để trống" / "**Mã dịch vụ** không được để trống" / "**Chủ tài khoản** không được để trống" (giữ nguyên câu gốc) |
| 32 | Toast-E (interceptor) | Gọi BIDV lỗi | "Có lỗi xảy ra khi gọi tới hệ thống BIDV" (hoặc mô tả lỗi của BIDV) | Có mô tả lỗi: giữ câu do BIDV trả về **[cần Dev liệt kê các câu BIDV trả và dịch mã thô]**. Không có mô tả: "Không thể kết nối BIDV. Vui lòng **thử lại sau**." |
| 33 | Toast-E (interceptor) | BIDV: số tài khoản đã liên kết (mã 182) | "Số tài  khoản đã  tồn tại liên kết dịch vụ tại BIDV. Vui  lòng liên hệ  ngân  hàng  để được hỗ trợ." | "**Số tài khoản đã liên kết dịch vụ tại BIDV**. Vui lòng **liên hệ BIDV**." (bỏ dấu cách thừa) |
| 34 | Toast-E (interceptor) | Huỷ BIDV khi chưa liên kết | "Vui lòng liên kết tài khoản BIDV trước khi thực hiện tác vụ" | "Không thể hủy do **chưa liên kết tài khoản BIDV**." |
| 35 | Toast-E (interceptor) | Huỷ TCB/VCB khi chưa có thông tin | "không tìm thấy thông tin tích hợp" | "Không tìm thấy thông tin kết nối ngân hàng. Vui lòng **tải lại trang**." |
| 36 | Toast-E (interceptor) | TCB đăng ký: BE kiểm tra dữ liệu | "Vui lòng nhập tên cửa hàng / Tên cửa hàng chỉ chứa tối đa 255 ký tự / Vui lòng nhập mã khách hàng / CustomerName tối đa 255 ký tự / Vui lòng nhập số căn cước / NationalIdNo chỉ chứa số (tối đa 20) / Vui lòng nhập tên công ty / Tên công ty chỉ chứa tối đa 255 ký tự" | "Vui lòng **nhập tên cửa hàng**" / "**Tên cửa hàng không được vượt quá 255 ký tự**" / "Vui lòng **nhập chủ tài khoản**" / "**Chủ tài khoản không được vượt quá 255 ký tự**" / "Vui lòng **nhập căn cước công dân**" / "**Căn cước công dân chỉ gồm chữ số, tối đa 20 số**" / "Vui lòng **nhập hộ kinh doanh**" / "**Hộ kinh doanh không được vượt quá 255 ký tự**" **[cần xác nhận "mã khách hàng"/CustomerName ứng với ô "Chủ tài khoản", "tên công ty" ứng với ô "Hộ kinh doanh"]** |
| 37 | Toast-E (interceptor) | VCB đăng ký: BE kiểm tra dữ liệu | "Channel Id không được bỏ trống / Channel id không quá 10 ký tự (code giới hạn 15) / Số điện thoại không được bỏ trống / Số điện thoại không quá 10 ký tự / Tên khách hàng không được bỏ trống / Tên khách hàng không quá 200 ký tự / Số tài khoản không đươc để trống / Số tài khoản không dài quá 30 ký tự" | "**Kênh liên kết** không được để trống" / "**Kênh liên kết không được vượt quá {N} ký tự**" **[cần Dev thống nhất N = 10 hay 15]** / "**Số điện thoại** không được để trống" / "**Số điện thoại không được vượt quá 10 ký tự**" / "**Chủ tài khoản** không được để trống" / "**Chủ tài khoản không được vượt quá 200 ký tự**" / "**Số tài khoản** không được để trống" / "**Số tài khoản không được vượt quá 30 ký tự**" |
| 38 | Toast-E (interceptor) | TCB đăng ký: BankHub lỗi | "Gọi API BankHub thất bại: {thông điệp} / Response từ  BankHub không hợp lệ" | "Không thể kết nối Techcombank. Vui lòng **thử lại sau**." **[cần Dev liệt kê {thông điệp} BankHub trả và dịch mã thô]** |
| 39 | Toast-E (interceptor) | VCB: yêu cầu đang xử lý | "Yêu cầu đang được xử lý." | "**Yêu cầu kết nối Vietcombank đang xử lý**. Vui lòng **chờ kết quả xác thực**." |
| 40 | Toast-E (interceptor) | VCB huỷ thất bại | "Hủy kết nối thất bại!" | "Hủy kết nối không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 41 | Toast-E (interceptor) | Công ty không tồn tại (TCB) | (RuntimeException "Không tìm thấy công ty với comId = {id}" — không qua dịch, có thể ra lỗi hệ thống) | "**Hệ thống đang gặp sự cố**. Vui lòng **thử lại hoặc liên hệ tổng đài**." **[cần Dev bổ sung mã lỗi có bản dịch, không lộ mã cửa hàng]** |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-CFG-14)

**STT 1 — Đổi loại tài khoản BIDV khi đang kết nối Hộ kinh doanh**

* Tiêu đề: "Thông báo"
* Nội dung: "Không thể đổi loại tài khoản do **đang kết nối BIDV Hộ kinh doanh**. Vui lòng **hủy kết nối Hộ kinh doanh trước**."
* Nút hành động: **"Hủy kết nối"** (chạy luồng Huỷ kết nối A1 của FR-CFG-14: vẫn qua kiểm tra thanh toán mặc định STT 3/4 và popup xác nhận STT 5)
* Nút phụ: "Đóng"

*Ghi chú: Nút "Hủy kết nối" chỉ hiện khi người dùng có quyền sửa cấu hình; không có quyền thì nội dung đổi thành "… Vui lòng **liên hệ chủ cửa hàng**." và chỉ còn nút "Đóng".*

### FR-CFG-15 — Xác nhận OTP (BIDV)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Toast-E | Nhập ít hơn 6 số | "Vui lòng nhập đầy đủ mã xác nhận" | "Vui lòng **nhập đủ 6 số mã xác nhận**." |
| 2 | Toast-S | Gửi lại OTP thành công | `{reason}` — BE trả "Gửi mã OTP thành công!" | "Gửi lại mã xác nhận thành công." **[cần Dev thay câu BE trả]** |
| 3 | Toast-E | Xác nhận thất bại | "Đăng ký thất bại" (đóng modal, kèm toast kép với interceptor) | "Kết nối BIDV không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." **[cần Dev bỏ toast này khi interceptor đã hiện lý do (STT 4), tránh toast kép]** |
| 4 | Toast-E (interceptor) | OTP sai/hết hạn | "Mã xác minh không chính xác hoặc đã hết hạn" | "**Mã xác nhận không đúng hoặc hết hạn**. Vui lòng **bấm Gửi lại**." **[cần Dev giữ modal mở khi sai mã để người dùng gửi lại/nhập lại]** |

### FR-CFG-16 — Thông tin cửa hàng

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Toast-E (Thông báo) | Mã cơ sở y tế trống | "Mã cơ sở y tế không được để trống" | "**Mã cơ sở y tế** không được để trống." (giữ nguyên câu gốc) |
| 2 | Toast-E (Thông báo) | Tên cửa hàng trống | "Tên cửa hàng không được bỏ trống" | "**Tên cửa hàng** không được bỏ trống." (giữ nguyên câu gốc) |
| 3 | Toast-E (Thông báo) | Mã số thuế trống | "Mã số thuế không được bỏ trống" | "**Mã số thuế** không được bỏ trống." (giữ nguyên câu gốc) |
| 4 | Toast-E (Thông báo) | Tài khoản trống | "Tài khoản không được bỏ trống" | "**Tài khoản** không được bỏ trống." (giữ nguyên câu gốc) |
| 5 | Toast-E (Thông báo) | Số điện thoại trống (nhà thuốc) | "Số điện thoại không được để trống" | "**Số điện thoại** không được để trống." (giữ nguyên câu gốc) |
| 6 | Toast-E (Thông báo) | Họ tên trống | "Họ tên người liên hệ không được bỏ trống" | "**Họ tên người liên hệ** không được bỏ trống." (giữ nguyên câu gốc) |
| 7 | Toast-E (Thông báo) | Mã địa điểm > 5 | "Mã địa điểm kinh doanh không được quá 5 ký tự" | "**Mã địa điểm kinh doanh không được vượt quá 5 ký tự**." |
| 8 | Toast-E (Thông báo) | Tên cửa hàng > 255 | "Tên cửa hàng không được quá 255 ký tự" | "**Tên cửa hàng không được vượt quá 255 ký tự**." |
| 9 | Toast-E (Thông báo) | Họ tên > 100 | "Họ và tên không được quá 100 ký tự" | "**Họ tên người liên hệ không được vượt quá 100 ký tự**." |
| 10 | Toast-E (Thông báo) | Địa chỉ > 255 | "Địa chỉ không được quá 255 ký tự" | "**Địa chỉ không được vượt quá 255 ký tự**." |
| 11 | Toast-E (Thông báo) | Email > 100 | "Email không được quá 100 ký tự" | "**Email không được vượt quá 100 ký tự**." |
| 12 | Toast-E (Thông báo) | Tên ngân hàng > 400 | "Tên ngân hàng không được quá 400 ký tự" | "**Tên ngân hàng không được vượt quá 400 ký tự**." |
| 13 | Toast-E (Thông báo) | Số tài khoản > 30 | "Số tài khoản không được quá 30 ký tự" | "**Số tài khoản không được vượt quá 30 ký tự**." |
| 14 | Toast-E (Thông báo) | Số tài khoản không có chữ số | "Số tài khoản phải chứa ít nhất một chữ số" | "**Số tài khoản phải chứa ít nhất một chữ số**." (giữ nguyên câu gốc) |
| 15 | Toast-E (Thông báo) | Tên người thụ hưởng > 50 | "Tên người thụ hưởng không được quá 50 ký tự" | "**Tên người thụ hưởng không được vượt quá 50 ký tự**." |
| 16 | Toast-E (Thông báo) | Mã CSKCB > 50 | "Mã cơ sở khám chữa bệnh không được quá 50 ký tự" | "**Mã cơ sở y tế không được vượt quá 50 ký tự**." **[cần xác nhận "mã cơ sở khám chữa bệnh" chính là ô "Mã cơ sở y tế" trên màn]** |
| 17 | Toast-S | Lưu thành công | `{reason từ BE}` | "Cập nhật thông tin cửa hàng thành công." **[cần Dev liệt kê câu BE trả; nếu khác thì thay bằng câu này]** |
| 18 | Toast-E (interceptor) | BE: mã CSKCB > 50 | "Mã cơ sở khám chữa bệnh không được vượt quá 50 kí tự" | Dùng chung câu với STT 16. |
| 19 | Toast-E (interceptor) | BE: công ty / người dùng | "Công ty không hợp lệ / Tài khoản không tồn tại / Id công ty không được bỏ trống" | "Không thể lưu thông tin cửa hàng. Vui lòng **tải lại trang**." (dùng cho cả 3 mã) |
| 20 | Toast-E (interceptor) | BE: sửa MST / tên đăng nhập | "Không được phép sửa mã số thuế / Không được phép sửa tên đăng nhập" | "Không được phép sửa **mã số thuế**." / "Không được phép sửa **tên đăng nhập**." (giữ nguyên câu gốc) |
| 21 | Toast-E (interceptor) | BE: ngân hàng thiếu/thừa | "Tên tài khoản và số tài khoản ngân hàng phải để trống khi không chọn ngân hàng / Tên tài khoản và số tài khoản ngân hàng không được để trống khi đã chọn ngân hàng" | "Vui lòng **chọn ngân hàng** hoặc **xóa số tài khoản và tên người thụ hưởng**." / "Vui lòng **nhập số tài khoản và tên người thụ hưởng**." |
| 22 | Toast-E (interceptor) | BE: tên cửa hàng / MST / tài khoản / họ tên trống | "Không để trống tên công ty / Không để trống mã số thuế công ty / Tên đăng nhập không được bỏ trống / Họ tên người liên hệ không được bỏ trống" | Dùng chung câu với STT 2, 3, 4, 6 (theo thứ tự). |
| 23 | Toast-E (interceptor) | BE: email | "Email không được vượt 100 ký tự. / Email không hợp lệ" | Dùng chung câu với STT 11 / Dùng chung câu với FR-CFG-11 STT 2. |
| 24 | Toast-E (interceptor) | BE: biển số / mã địa điểm | "Biển số xe không hợp lệ / Mã địa điểm kinh doanh không được vượt quá 5 ký tự" | "**Biển số xe không hợp lệ**." **[cần Dev bổ sung quy tắc biển số hợp lệ để ghi hướng dẫn]** / Dùng chung câu với STT 7. |

### FR-CFG-17 — Định dạng số

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Toast-E (Thông báo) | Dấu ngăn cách trống | "Dấu ngăn cách không được để trống" | "**Dấu ngăn cách** không được để trống." (giữ nguyên câu gốc) |
| 2 | Toast-E (Thông báo) | Số chữ số thập phân trống | "Số chữ số phần thập phân không được để trống" | "**Số chữ số phần thập phân** không được để trống." (giữ nguyên câu gốc) |
| 3 | Toast-S | Lưu thành công | `{reason từ BE}` | "Cập nhật định dạng số thành công." **[cần Dev liệt kê câu BE trả; nếu khác thì thay bằng câu này]** |
| 4 | Toast-E | Lưu thất bại | `message[0].message` | Giữ câu do hệ thống trả về **[cần Dev liệt kê các câu BE trả và dịch mã thô]**. Không có câu: dùng chung câu với FR-CFG-12 STT 3. **[cần Dev kiểm tra toast kép với interceptor]** |
| 5 | Toast-E (interceptor) | BE: dấu ngăn cách sai | "Dấu ngăn cách không hợp lệ" | "**Dấu ngăn cách không hợp lệ**. Vui lòng **chọn lại dấu ngăn cách**." |
| 6 | Toast-E (interceptor) | BE: số thập phân sai | "Cấu hình số lượng số thập phân không hợp lệ" | "**Số chữ số phần thập phân không hợp lệ**." **[cần Dev trả thêm khoảng cho phép để ghi "phải từ {min} đến {max}"]** |
| 7 | Toast-E (interceptor) | BE: trường trống | "Định dạng số không được bỏ trống" | "Vui lòng **chọn dấu ngăn cách và nhập số chữ số thập phân**." |

### FR-CFG-18 — Kết nối Cơ quan Thuế

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Inline | Thiếu tên đăng nhập | "Tên đăng nhập không được để trống!" | Dùng chung câu với Phần E FR-TAX-08 STT 1 (cùng tính năng). |
| 2 | Inline | Thiếu mật khẩu | "Mật khẩu không được để trống!" | Dùng chung câu với Phần E FR-TAX-08 STT 2 (cùng tính năng). |
| 3 | Toast-S | Gửi yêu cầu thành công | "Gửi yêu cầu kết nối thành công!" | Dùng chung câu với Phần E FR-TAX-08 STT 3 (cùng tính năng). |
| 4 | Toast-S | Kết quả xác minh thành công | "Xác minh thành công" | Dùng chung câu với Phần E FR-TAX-08 STT 5 (cùng tính năng). |
| 5 | Toast-E | Kết quả xác minh thất bại | "Xác minh thất bại" | Dùng chung câu với Phần E FR-TAX-08 STT 6 (cùng tính năng). |
| 6 | Toast-S | Lưu tự động đồng bộ | "Cập nhật cấu hình tự động đồng bộ hóa đơn thành công." | Dùng chung câu với Phần E FR-TAX-08 STT 7 (cùng tính năng). |
| 7 | Toast-E | Lưu đồng bộ thất bại (status 0) | "Không lưu được cấu hình tự động đồng bộ. Vui lòng thử lại." | Dùng chung câu với Phần E FR-TAX-08 STT 8 (cùng tính năng). |

### FR-CFG-19 — Các khối phụ theo ngành

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Popup (gas) | Đổi người dùng mặc định | Tiêu đề "Xác nhận": "Tất cả dữ liệu về cấu hình {TK/CD} sẽ bị xoá và không thể khôi phục. Bạn có chắc chắn?" · nút "Hủy" · "Xác nhận" | Tiêu đề "Xác nhận": "Đổi người dùng mặc định sẽ **xóa toàn bộ cấu hình {TK/CD} hiện tại** **[cần Dev hiển thị tên đầy đủ thay cho "TK/CD"]**. **Dữ liệu đã xóa không thể khôi phục**." · nút "Hủy" · "Xác nhận" |
| 2 | Toast-S (gas) | Lưu nhân viên | `{reason}` | "Cập nhật nhân viên mặc định thành công." **[cần Dev liệt kê câu BE trả; nếu khác thì thay bằng câu này]** |
| 3 | Toast-E (Thông báo, vàng) | Mã config trống | "Mã config sản phẩm là bắt buộc." | "**Mã cấu hình sản phẩm** là bắt buộc." **[cần xác nhận nhãn cột trên màn; nếu là "Mã config" đề nghị đổi nhãn sang tiếng Việt]** |
| 4 | Toast-E (Thông báo, vàng) | Tên hiển thị trống / > 400 | "Tên hiển thị là bắt buộc." | Trống: "**Tên hiển thị** là bắt buộc." (giữ nguyên câu gốc). Quá dài: "**Tên hiển thị không được vượt quá 400 ký tự**." **[cần Dev bổ sung tách thông báo theo 2 điều kiện]** |
| 5 | Toast-E (Thông báo, vàng) | Kiểu dữ liệu trống | "Kiểu dữ liệu là bắt buộc." | "**Kiểu dữ liệu** là bắt buộc." (giữ nguyên câu gốc) |
| 6 | Toast-E (Thông báo, vàng) | Combobox thiếu giá trị | "Giá trị dữ liệu là bắt buộc khi chọn kiểu dữ liệu là Combobox." | "**Giá trị dữ liệu** là bắt buộc khi chọn kiểu **danh sách chọn**." **[cần đổi nhãn "Combobox" trên màn sang tiếng Việt cho khớp]** |
| 7 | Toast-E (Thông báo, vàng) | Dữ liệu tính toán có ký tự | "Dữ liệu tính toán không được chứa ký tự." | "**Dữ liệu tính toán không được chứa chữ cái**." **[cần xác nhận loại ký tự bị chặn (chữ cái, ký tự đặc biệt…)]** |
| 8 | Toast-E (Thông báo, vàng) | Lên hoá đơn trùng | "Cấu hình lên hóa đơn không được trùng nhau." | "**Cấu hình lên hóa đơn không được trùng nhau**." (giữ nguyên câu gốc) |
| 9 | Toast-E (Thông báo, vàng) | Tiền công + GTGT nhiều thuế | "Tiền công theo từng sản phẩm không áp dụng loại hình hóa đơn GTGT nhiều thuế" | "**Tiền công theo từng sản phẩm không áp dụng cho hóa đơn GTGT nhiều thuế**." |
| 10 | Toast-E (Thông báo, vàng) | Thêm dòng quá giới hạn | "Sản phẩm không được quá 5 dòng" | "**Chỉ được thêm tối đa 5 dòng sản phẩm**." **[cần Dev sửa điều kiện `> 5` đang cho phép 6 dòng]** |
| 11 | Toast-E (Thông báo, vàng) | Công thức vượt số sản phẩm | "Số công thức không được nhiều hơn số sản phẩm" | "**Số công thức không được nhiều hơn số sản phẩm**." (giữ nguyên câu gốc) |
| 12 | Popup (vàng) | Xoá dòng | Tiêu đề "Xác nhận xóa dòng": "Bạn có chắc chắn muốn xóa hàng này không?" · nút "Hủy" · "Xác nhận" | Tiêu đề "Xác nhận xóa dòng": "Xác nhận **xóa dòng cấu hình này**?" · nút "Hủy" · "Xóa" |
| 13 | Toast-S (vàng) | Lưu thành công | `{reason}` | "Cập nhật cấu hình vàng thành công." **[cần Dev liệt kê câu BE trả; nếu khác thì thay bằng câu này]** |
| 14 | Toast-W (khách sạn) | Làm tròn theo ngày chưa có thời gian | "Vui lòng nhập thời gian làm tròn" | "Vui lòng **nhập thời gian làm tròn**." (giữ nguyên câu gốc) |
| 15 | Toast-S (khách sạn) | Lưu thành công | `{reason}` — BE: "Lưu thông tin cấu hình thành công" | "Lưu thông tin cấu hình thành công." (giữ nguyên câu gốc) |
| 16 | Toast-E (interceptor, khách sạn) | BE lỗi | "Lưu cấu hình lỗi" | Dùng chung câu với FR-CFG-12 STT 3. |
| 17 | Toast-S (điều chỉnh phát hành) | Lưu thành công | `{reason}` — BE: "Lưu thông tin cấu hình thành công" | Dùng chung câu với STT 15. |
| 18 | Toast-E (điều chỉnh phát hành) | Lưu thất bại | `message[0].message` | Giữ câu do hệ thống trả về **[cần Dev liệt kê các câu BE trả và dịch mã thô]**. Không có câu: dùng chung câu với FR-CFG-12 STT 3. |

### FR-CFG-20 — Toast/Pop-up dùng chung (interceptor)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Toast-E | Lỗi BE (không phải GET) | `{message[0].message hoặc mã lỗi}` (tiêu đề "Thông báo") | Dùng chung câu với Phần A FR-LIST-10 STT 1. |
| 2 | Toast-E | HTTP 200, `status=false` | như STT 1 | Dùng chung câu với Phần A FR-LIST-10 STT 1. |
| 3 | Toast-E | Mất mạng | `error.noInternet` [nguyên văn chưa tra] | Dùng chung câu với Phần A FR-LIST-10 STT 2. |
| 4 | Toast-E | HTTP 429 | `error.spam` [nguyên văn chưa tra] | Dùng chung câu với Phần A FR-LIST-10 STT 3. |
| 5 | Popup | Phiên đăng nhập hết hạn | Tiêu đề "Đăng nhập thất bại": "Phiên đăng nhập của quý khách đã hết hạn. Quý khách vui lòng đăng nhập lại để tiếp tục sử dụng phần mềm." | Dùng chung câu với Phần A FR-LIST-10 STT 4. |
| 6 | Popup | Hết hạn dùng thử | Tiêu đề "Tài khoản hết hạn": "Thời hạn dùng thử của phần mềm ĐÃ HẾT HẠN. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." | Dùng chung câu với Phần A FR-LIST-10 STT 5. |
| 7 | Popup | Tài khoản khoá/hết hạn | Tiêu đề "Tài khoản hết hạn": "Tài khoản của bạn đã bị khóa hoặc hết hạn phần mềm. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." | Dùng chung câu với Phần A FR-LIST-10 STT 6. |
| 8 | Popup | Chưa thanh toán phí phần mềm | "Tài khoản của bạn đã bị khóa do chưa thanh toán phí phần mềm. Để tiếp tục sử dụng, vui lòng liên hệ 190056565 để được hỗ trợ thanh toán. Xin cảm ơn!" | Dùng chung câu với Phần B FR-EI-08 STT 7. |
| 9 | Popup | Công ty bị xoá | "Công ty không tồn tại, vui lòng kiểm tra lại tài khoản đăng nhập" | Dùng chung câu với Phần B FR-EI-08 STT 8. |
| 10 | Toast-E (có liên kết "Tại đây") | Huỷ đơn khi tài khoản kết nối hóa đơn không hợp lệ | "Thông tin tài khoản kết nối hóa đơn không hợp lệ. Vui lòng cập nhật để tiếp tục hủy đơn hàng." + liên kết "Tại đây" tới màn Cấu hình hoá đơn | Dùng chung câu với Phần B FR-EI-08 STT 9. |
| 11 | Toast-E (400 từ kiểm tra cấu hình) | `INVOICE_CONNECTION_INCOMPLETE` | "Thông tin kết nối Hóa đơn điện tử chưa đầy đủ ({0}). Vui lòng kiểm tra lại cấu hình." | Chuyển thành popup, xem cuối mục FR-CFG-20. |
| 12 | Toast-E (400 từ kiểm tra cấu hình) | `INVOICE_CONFIG_MISSING` | "Vui lòng hoàn thiện cấu hình thông tin hóa đơn ({0}) trước khi thực hiện thanh toán." | Chuyển thành popup, xem cuối mục FR-CFG-20. |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-CFG-20)

**STT 11 — Thông tin kết nối hóa đơn điện tử còn thiếu (màn bán hàng)**

* Tiêu đề: "Thông báo"
* Nội dung: "**Thông tin kết nối hóa đơn điện tử còn thiếu ({0})**. Vui lòng **bổ sung tại Cấu hình hóa đơn**."
* Nút hành động: **"Mở Cấu hình hóa đơn"** (chuyển màn Cấu hình hóa đơn, tab Kết nối hóa đơn điện tử — FR-CFG-02)
* Nút phụ: "Đóng"

**STT 12 — Chưa hoàn thiện cấu hình thông tin hóa đơn khi thanh toán**

* Tiêu đề: "Thông báo"
* Nội dung: "Không thể thanh toán do **chưa hoàn thiện cấu hình thông tin hóa đơn ({0})**. Vui lòng **cập nhật tại Cấu hình hóa đơn**."
* Nút hành động: **"Mở Cấu hình hóa đơn"** (chuyển màn Cấu hình hóa đơn, khối Cấu hình thông tin hóa đơn — FR-CFG-04)
* Nút phụ: "Đóng"

*Ghi chú: {0} cần là tên mục bằng lời thường như trên màn (vd "mẫu số", "ký hiệu"), không phải tên trường kỹ thuật — **[cần Dev xác nhận nội dung {0}]**. Người dùng không có quyền sửa cấu hình thì ẩn nút hành động, nội dung đổi vế sau thành "Vui lòng **liên hệ chủ cửa hàng**." Nếu Phần A chuẩn hoá chung pop-up "Cảnh báo cấu hình hóa đơn" thì 2 mã này dùng chung khối đó.*

---

## Phần E — Màn Hóa đơn từ thuế

### FR-TAX-01 — Danh sách hóa đơn thuế, tìm kiếm, bộ lọc, cấu hình cột, khóa tính năng

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Pop-up (cảnh báo) | Cả hai tính năng hóa đơn thuế bị khóa | Tiêu đề "Thông báo": "Chức năng hiện tại đang tạm khóa." | Tiêu đề "Thông báo": "Chức năng **Hóa đơn từ thuế đang tạm khóa**. Vui lòng **liên hệ tổng đài để được hỗ trợ**." **[cần xác nhận lý do khóa và cách mở khóa để thay vế hướng dẫn]** |
| 2 | Pop-up (thông tin) | Tính năng bật và có thông điệp cấu hình từ xa | Nội dung do cấu hình từ xa quy định (chưa xác định được); ô "Không hiển thị lại trong hôm nay" | Giữ nội dung do cấu hình từ xa trả về; ô "Không hiển thị lại trong hôm nay" giữ nguyên. **[cần Dev cung cấp các thông điệp đang cấu hình để rà theo chuẩn]** |
| 3 | Thông tin (dòng bảng) | Danh sách rỗng | "Không có dữ liệu" | Giữ nguyên. |
| 4 | Lỗi (không hiện toast) | Lỗi tải danh sách (GET) | (không hiển thị) | "Tải hóa đơn không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." **[cần Dev bổ sung hiển thị]** |

### FR-TAX-02 — Đồng bộ hóa đơn từ thuế

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Cảnh báo (toast) | Từ ngày lớn hơn Đến ngày | "Thời gian đồng bộ không hợp lệ!" | "Từ ngày đồng bộ **không được lớn hơn Đến ngày**." |
| 2 | Cảnh báo (toast) | Số ngày vượt 31 (HĐ điện tử) / 10 (máy tính tiền) | "Thời gian đồng bộ không được vượt quá {{ value }} ngày!" | "Thời gian đồng bộ **không được vượt quá {{ value }} ngày**." (giữ nguyên câu gốc, bỏ "!") |
| 3 | Thành công (toast) | Tạo tiến trình thành công | "Gửi yêu cầu đồng bộ thành công!" | "Gửi yêu cầu đồng bộ thành công." (giữ nguyên câu gốc, bỏ "!") |
| 4 | Thông tin (trong modal) | Luôn hiện | "Vui lòng truy cập Đồng bộ hóa đơn từ thuế để theo dõi tiến trình đồng bộ." | "Vui lòng **truy cập Đồng bộ hóa đơn từ thuế** để theo dõi tiến trình đồng bộ." (giữ nguyên câu gốc) |
| 5 | Cảnh báo (trong modal) | Chọn loại "Hóa đơn từ máy tính tiền" | "Lưu ý: Theo quy định của cơ quan Thuế, hóa đơn khởi tạo từ máy tính tiền chỉ hỗ trợ đồng bộ trong vòng 10 ngày." | "Lưu ý: Theo quy định của cơ quan Thuế, hóa đơn từ máy tính tiền chỉ đồng bộ **tối đa 10 ngày mỗi lần**." |
| 6 | Xác nhận (trong modal) | Chế độ tạo lại tiến trình | "Bạn có muốn tạo lại tiến tính đồng bộ từ ngày {{ fromDate }} đến ngày {{ toDate }}?" (sai chính tả "tiến tính") | "Xác nhận **đồng bộ lại hóa đơn từ ngày {{ fromDate }} đến ngày {{ toDate }}**?" |
| 7 | Lỗi (toast BE) | Chưa có tài khoản thuế (`MISSING_TAX_ACCOUNT`) | "Không tìm thấy thông tin tài khoản kết nối hệ thống Thuế" | Chuyển thành popup, xem cuối mục FR-TAX-02. |
| 8 | Lỗi (toast BE) | Tài khoản chưa xác minh (`ACCOUNT_NOT_VERIFIED`) | "Tài khoản hệ thống Thuế của bạn chưa được xác minh, vui lòng kiểm tra lại" | Chuyển thành popup, xem cuối mục FR-TAX-02. |
| 9 | Lỗi (toast BE) | EB HUB lỗi (`CREATE_INVOICE_TAX_SYNC_PROCESS_FAILED`, HTTP 500) | "Không thể tạo tiến trình đồng bộ lúc này, vui lòng thử lại sau" | "Đồng bộ không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 10 | Lỗi (toast BE) | Không lấy được token EB HUB (`GET_EB_TAX_HUB_TOKEN_ERROR`) | "Không thể kết nối tới hệ thống EB HUB" | "Không thể kết nối hệ thống hóa đơn điện tử. Vui lòng **thử lại sau**." (bỏ tên nội bộ "EB HUB") |
| 11 | Lỗi (toast BE) | Thiếu/không hợp lệ trường bắt buộc (hiếm gặp vì FE điền sẵn) | `FROM_DATE_NOT_NULL`: "Điều kiện tìm kiếm thiếu thông tin Từ ngày" · `TO_DATE_NOT_NULL`: "Điều kiện tìm kiếm thiếu thông tin Đến ngày" · `INVOICE_TYPE_NOT_NULL`: "Loại hóa đơn đồng bộ không được để trống" · `INVOICE_TYPE_INVALID`: "Loại hóa đơn đồng bộ không hợp lệ" · `INVOICE_DIRECTION_NOT_NULL`: "Loại hình đồng bộ hóa đơn (Mua vào/Bán ra) không được để trống" · `INVOICE_DIRECTION_INVALID`: "Loại hình đồng bộ hóa đơn (Mua vào/Bán ra) không hợp lệ." | `FROM_DATE_NOT_NULL`: "Vui lòng **chọn Từ ngày**." · `TO_DATE_NOT_NULL`: "Vui lòng **chọn Đến ngày**." · `INVOICE_TYPE_NOT_NULL`: "Vui lòng **chọn loại hóa đơn**." · `INVOICE_TYPE_INVALID`: "Loại hóa đơn không hợp lệ. Vui lòng **chọn lại loại hóa đơn**." · `INVOICE_DIRECTION_NOT_NULL` / `INVOICE_DIRECTION_INVALID` (chiều lấy theo tab, người dùng không chọn trong modal): "Đồng bộ không thành công. Vui lòng **tải lại trang**." |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-TAX-02)

**STT 7 (và FR-TAX-03 STT 3) — Chưa kết nối tài khoản Cơ quan Thuế**

* Tiêu đề: "Thông báo"
* Nội dung: "**Cửa hàng chưa kết nối tài khoản Cơ quan Thuế**. Vui lòng **kết nối tại Cấu hình hóa đơn**."
* Nút hành động: **"Cấu hình kết nối"** (mở Cấu hình hóa đơn → mục "Cấu hình kết nối Cơ Quan Thuế" — FR-TAX-08)
* Nút phụ: "Đóng"

**STT 8 (và FR-TAX-03 STT 4) — Tài khoản Cơ quan Thuế chưa xác minh thành công**

* Tiêu đề: "Thông báo"
* Nội dung: "**Tài khoản Cơ quan Thuế chưa xác minh thành công**. Vui lòng **chờ xác minh hoặc cập nhật tài khoản tại Cấu hình hóa đơn**."
* Nút hành động: **"Cấu hình kết nối"** (mở Cấu hình hóa đơn → mục "Cấu hình kết nối Cơ Quan Thuế", nơi hiện nhãn "Đang chờ xác minh"/"Xác minh thất bại" — FR-TAX-08)
* Nút phụ: "Đóng"

*Ghi chú: Mục "Cấu hình kết nối Cơ Quan Thuế" chỉ hiện khi bật cấu hình từ xa `TAX_CONNECTION/CD`. Khi mục này bị ẩn thì ẩn nút "Cấu hình kết nối", vế hướng dẫn đổi thành "Vui lòng **liên hệ tổng đài để được hỗ trợ**.", chỉ còn nút "Đóng". Cùng một mã lỗi BE dùng cho cả màn đồng bộ (FR-TAX-02) và màn Lịch sử đồng bộ (FR-TAX-03) nên nội dung viết không gắn với thao tác cụ thể.*

### FR-TAX-03 — Lịch sử đồng bộ và hủy tiến trình

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Pop-up xác nhận | Bấm "Hủy tiến trình" | Tiêu đề "Hủy tiến trình đồng bộ": "Bạn có chắc chắn muốn hủy tiến trình đồng bộ hóa đơn từ thuế?"; nút "Hủy bỏ" / "Xác nhận" | Tiêu đề "Hủy tiến trình đồng bộ": "Xác nhận **hủy các lượt đồng bộ đang chạy**?" · nút "Đóng" / "Hủy tiến trình" (tránh nút "Hủy bỏ" đứng cạnh việc "hủy" gây nhầm) |
| 2 | Thành công (toast) | Gửi yêu cầu hủy thành công | "Đã gửi yêu cầu hủy tiến trình đồng bộ!" | "Đã gửi yêu cầu hủy đồng bộ." (rút gọn câu gốc, bỏ "!") |
| 3 | Lỗi (toast BE) | Chưa có tài khoản thuế | "Không tìm thấy thông tin tài khoản kết nối hệ thống Thuế" | Dùng chung câu với FR-TAX-02 STT 7 (chuyển thành popup, xem cuối mục FR-TAX-02). |
| 4 | Lỗi (toast BE) | Tài khoản chưa xác minh | "Tài khoản hệ thống Thuế của bạn chưa được xác minh, vui lòng kiểm tra lại" | Dùng chung câu với FR-TAX-02 STT 8 (chuyển thành popup, xem cuối mục FR-TAX-02). |
| 5 | Lỗi (toast BE) | EB HUB không hủy được (`CANCEL_INVOICE_TAX_SYNC_PROCESS_FAILED`) | "Hủy tiến trình đồng bộ thất bại" | "Hủy đồng bộ không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 6 | Tooltip | Rê chuột vào biểu tượng cảnh báo trên dòng | Nội dung lỗi của tiến trình (có thể là văn bản lỗi thô của hệ thống hoặc "Dữ liệu trả về rỗng") | Giữ câu do hệ thống đồng bộ trả về. **[cần Dev liệt kê các câu lỗi tiến trình và dịch văn bản lỗi thô]** Riêng "Dữ liệu trả về rỗng": "Không nhận được dữ liệu hóa đơn. Vui lòng **đồng bộ lại**." **[cần xác nhận "rỗng" là do không có hóa đơn trong khoảng ngày hay do lỗi; nếu không có hóa đơn thì không nên báo thất bại]** Văn bản lỗi thô không dịch được: "**Hệ thống đang gặp sự cố**. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 7 | Thông tin (dòng bảng) | Danh sách rỗng | "Không có dữ liệu" | Giữ nguyên. |
| 8 | Lỗi (không hiện toast) | Lỗi tải danh sách (GET) / BE lỗi cập nhật trạng thái từ EB HUB | (không hiển thị) | Lỗi tải danh sách: "Tải lịch sử không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." **[cần Dev bổ sung hiển thị]** · Lỗi cập nhật trạng thái nền: — (không hiển thị câu cho người dùng) |

### FR-TAX-04 — Xem hóa đơn dạng PDF và xuất PDF

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Thông tin (trong modal) | Đang tải gói hóa đơn | "Đang tải hóa đơn" | Giữ nguyên. |
| 2 | Lỗi (trong modal) | Không tải/giải nén được | "Không tải được hóa đơn!" | "Tải hóa đơn không thành công. Vui lòng **đóng và mở lại hóa đơn**." |
| 3 | Lỗi (toast) | Từ `/invoice`, phản hồi không có dữ liệu | `reason` do BE trả hoặc "Không tìm thấy hóa đơn thuế" | Giữ câu do hệ thống trả về (`reason`). **[cần Dev liệt kê các câu `reason` BE trả và dịch mã thô]** Câu mặc định: "Không tìm thấy hóa đơn từ thuế. Vui lòng **tải lại trang**." |
| 4 | Lỗi (không hiện gì) | Từ `/invoice`, BE ném lỗi `NOT_FOUND_TAX_INVOICE` ("Không tìm thấy hoá đơn") / `BILL_ID_ERROR` ("Mã hóa đơn không hợp lệ.") | (không hiển thị — GET) | Dùng chung câu với STT 3 (câu mặc định). **[cần Dev bổ sung hiển thị — hiện người dùng bấm xem PDF mà màn không phản hồi]** |
| 5 | Lỗi (không hiện gì) | Xuất PDF thất bại | (không hiển thị) | "Xuất PDF không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." **[cần Dev bổ sung hiển thị]** |

### FR-TAX-05 — Tạo phiếu nhập kho từ hóa đơn mua vào

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Thông tin (khung) | Luôn hiện | "Để tạo phiếu nhập hàng, vui lòng kiểm tra và chọn đúng Nhà cung cấp, hàng hóa theo hóa đơn. Nếu chưa có trong hệ thống, bạn có thể tạo mới. Lưu ý hàng hóa cần có đơn vị tính giống với hóa đơn từ thuế." | "Vui lòng **chọn nhà cung cấp, hàng hóa theo hóa đơn** (thêm mới nếu chưa có). Đơn vị tính phải **giống hóa đơn**." |
| 2 | Lỗi (toast BE) | Không có chi tiết hóa đơn (`NOT_FOUND_TAX_CHILDREN_INVOICE`) | "Không tìm thấy sản phẩm trong hoá đơn đồng bộ" | "Không tìm thấy **hàng hóa trong hóa đơn**. Vui lòng **liên hệ tổng đài**." **[cần xác nhận nguyên nhân: hóa đơn không có dòng hàng hay chưa nhận đủ chi tiết từ thuế; nếu là chưa nhận đủ thì đổi hướng dẫn thành "thử lại sau"]** |
| 3 | Lỗi (toast FE) | Cùng điều kiện #2 | "Không tìm thấy hóa đơn con!" | Bỏ toast này — dùng chung câu với STT 2 (tránh 2 toast cùng lúc; "hóa đơn con" là thuật ngữ nội bộ). |
| 4 | Lỗi (toast BE) | Không tìm thấy hóa đơn (`NOT_FOUND_TAX_INVOICE`) | "Không tìm thấy hoá đơn" | "Không tìm thấy hóa đơn. Vui lòng **tải lại trang**." |
| 5 | Lỗi (không hiện gì) | Lỗi tải chi tiết khác (GET lỗi mạng, …) | (không hiển thị) | Dùng chung câu với FR-TAX-01 STT 4. **[cần Dev bổ sung hiển thị — hiện màn trống không báo gì]** |
| 6 | Cảnh báo (toast) | Bấm "Nhập kho" khi chưa có NCC khớp | "Không có nhà cung cấp trùng với nhà cung cấp từ thuế. Vui lòng chọn lại nhà cung cấp hoặc thêm mới!" | Chuyển thành popup, xem cuối mục FR-TAX-05. |
| 7 | Cảnh báo (toast) | Chưa chọn kho | "Vui lòng chọn kho!" | "Vui lòng **chọn kho hàng**." |
| 8 | Cảnh báo (toast) | Không còn sản phẩm | "Không có sản phẩm nào để nhập kho!" | "Không thể nhập kho do **không có sản phẩm nào**." |
| 9 | Cảnh báo (toast) | Có sản phẩm chưa bật lô/theo dõi tồn kho | "Sản phẩm chưa bật sử dụng lô hàng hoặc theo dõi tồn kho." | "Sản phẩm {tên sản phẩm} **chưa bật theo dõi tồn kho hoặc lô hàng**." **[cần Dev trả thêm tên sản phẩm]** **[cần xác nhận nơi bật để thêm vế hướng dẫn]** |
| 10 | Cảnh báo (toast) | Có sản phẩm không thuộc kho đã chọn | "Có sản phẩm không thuộc kho {{ name }}, vui lòng chọn kho hoặc sản phẩm khác." | "Có sản phẩm **không thuộc kho {{ name }}**. Vui lòng **chọn kho hoặc sản phẩm khác**." (giữ nguyên câu gốc, tách câu) |
| 11 | Cảnh báo (toast) | Có sản phẩm lệch ĐVT hoặc không có ĐVT | "Có sản phẩm không trùng đơn vị tính từ thuế hoặc sản phẩm không có đơn vị tính." | "Đơn vị tính của sản phẩm **phải giống hóa đơn từ thuế**." |
| 12 | Cảnh báo (toast) | Sản phẩm dùng lô nhưng chưa chọn lô | "Vui lòng chọn lô cho sản phẩm sử dụng lô!" | "Vui lòng **chọn lô cho sản phẩm sử dụng lô**." (giữ nguyên câu gốc, bỏ "!") |
| 13 | Cảnh báo (tooltip dòng) | Sản phẩm không thuộc kho đã chọn | "Sản phẩm không thuộc kho {{ name }}, vui lòng chọn kho hoặc sản phẩm khác." (đã gặp biến thể hiển thị "Sản phẩm sản phẩm không thuộc kho …" ở dòng — Open questions #22) | "Sản phẩm **không thuộc kho {{ name }}**. Vui lòng **chọn kho hoặc sản phẩm khác**." **[cần Dev sửa lỗi lặp chữ "Sản phẩm sản phẩm"]** |
| 14 | Cảnh báo (tooltip dòng) | ĐVT không trùng ĐVT từ thuế | "Đơn vị tính không trùng với đơn vị tính từ thuế." | "Đơn vị tính **không giống đơn vị tính trên hóa đơn**." |
| 15 | Cảnh báo (tooltip dòng) | Sản phẩm không có ĐVT | "Sản phẩm không có đơn vị tính" | "Sản phẩm **chưa có đơn vị tính**. Vui lòng **thêm đơn vị tính**." |
| 16 | Cảnh báo (tooltip dòng, BE) | Không thấy sản phẩm tương ứng (`WARN_PRODUCT_NOT_FOUND`) | "Không thấy mặt hàng tương ứng và ĐVT không trùng với ĐVT từ thuế" | "**Không tìm thấy sản phẩm tương ứng**. Vui lòng **chọn hoặc thêm mới sản phẩm**." |
| 17 | Cảnh báo (tooltip dòng, BE) | Lệch ĐVT (`WARN_UNIT_MISMATCH`) | "ĐVT không trùng với ĐVT từ thuế" | Dùng chung câu với STT 14 (bỏ viết tắt "ĐVT"). |
| 18 | Thông tin (dòng bảng) | Không có dòng sản phẩm | "Chưa có sản phẩm nào." | Giữ nguyên. |
| 19 | Thông tin (nhãn) | Gợi ý trong dòng | "Tên sp từ thuế: {{ value }}" · "Đvt từ thuế: {{ value }}" · "Không tìn thấy sản phẩm tương ứng" (sai chính tả "tìn") | "Tên sản phẩm từ thuế: {{ value }}" · "Đơn vị tính từ thuế: {{ value }}" · "Không tìm thấy sản phẩm tương ứng" (viết đủ chữ, sửa chính tả) |
| 20 | Cảnh báo (trong modal tạo sản phẩm) | Đơn vị tính từ thuế chưa có trong hệ thống | "Đơn vị tính {{ name }} không tồn tại trong hệ thống. Vui lòng thêm mới đơn vị tính!" | "Đơn vị tính {{ name }} **chưa có trong hệ thống**. Vui lòng **thêm mới đơn vị tính**." (rút gọn câu gốc, bỏ "!") |
| 21 | Pop-up xác nhận | Số lượng dòng ≤ 0 | Tiêu đề "Xóa sản phẩm": "Bạn chắc chắn muốn xóa sản phẩm {{ name }} khỏi danh sách sản phẩm nhập kho?"; nút "Hủy" / "Xóa" | Tiêu đề "Xóa sản phẩm": "Xác nhận **xóa sản phẩm {{ name }} khỏi phiếu nhập kho**?" · nút "Hủy" / "Xóa" |
| 22 | Cảnh báo (toast) | Sản phẩm là đơn vị tính chuyển đổi, không bật được theo dõi tồn kho | Tiêu đề "Thông báo": "Sản phẩm là đơn vị tính chuyển đổi không thể bật tồn kho" | Tiêu đề "Thông báo": "Không thể bật theo dõi tồn kho **cho sản phẩm có đơn vị tính chuyển đổi**." (dùng đúng câu chung ở tài liệu Sản phẩm FR-01 STT 29/38) |
| 23 | Pop-up | Sản phẩm cần bật theo dõi tồn kho | Modal "Thêm thông tin tồn kho" (tên sản phẩm, Theo dõi hàng tồn kho, giá nhập, số lượng; nút "Không lưu"/"Lưu"); thành công hiện toast nội dung BE (**[ASSUMPTION]** theo phản hồi API cập nhật sản phẩm) | Modal giữ nguyên. Toast thành công: "Bật theo dõi tồn kho thành công." **[cần Dev xác nhận nội dung toast BE đang trả (khóa `easyPos.product.info.message`)]** |
| 24 | Cảnh báo (toast) | Thêm phụ thu nhưng thiếu sản phẩm phụ thu mặc định | "Không tìm thấy sản phẩm phụ thu!" | "**Không tìm thấy sản phẩm phụ thu**. Vui lòng **liên hệ tổng đài**." **[cần xác nhận người dùng có tự tạo lại sản phẩm phụ thu được không; nếu có thì đổi hướng dẫn]** |
| 25 | Thông tin (dòng bảng) | Danh sách phụ thu rỗng | "Không có dữ liệu" | Giữ nguyên. |
| 26 | Pop-up | Bấm "Nhập kho" khi hợp lệ | Modal "Xác nhận thanh toán": "Số tiền cần thanh toán", "Phương thức thanh toán:", "Trả nhà cung cấp", "Ghi nợ" | Giữ nguyên. |
| 27 | Cảnh báo (toast) | Chưa có phương thức thanh toán nào để chọn | "Vui lòng thêm phương thức thanh toán" | "Vui lòng **thêm phương thức thanh toán**." (giữ nguyên câu gốc) |
| 28 | Cảnh báo (toast + dòng) | Chọn "Khác" nhưng chưa nhập hình thức thanh toán | "Vui lòng nhập hình thức thanh toán!" (cả toast và dòng lỗi dưới ô nhập) | "Vui lòng **nhập hình thức thanh toán**." (giữ nguyên câu gốc, bỏ "!") |
| 29 | Cảnh báo (toast + dòng) | Số tiền trả nhỏ hơn số tiền cần thanh toán (khi không ghi nợ) | "Số tiền trả phải lớn hơn hặc bằng số tiền cần thanh toán!" (sai chính tả "hặc") | "Số tiền trả **phải lớn hơn hoặc bằng số tiền cần thanh toán**." (sửa chính tả "hặc", bỏ "!") |
| 30 | Cảnh báo (toast) | Loại hình xăng dầu, chọn "Khác" chưa nhập hình thức thanh toán | "Vui lòng nhập hình thức thanh toán!" (cùng nội dung #28) | Dùng chung câu với STT 28. |
| 31 | Pop-up | Thêm phương thức thanh toán mới | Modal tạo/sửa phương thức thanh toán dùng chung (không liệt kê chi tiết) | Giữ nguyên (modal dùng chung, rà ở tài liệu sở hữu modal). |
| 32 | Thành công (toast) | Tạo phiếu nhập kho thành công | "Nhập kho thành công!" | "Nhập kho thành công." (giữ nguyên câu gốc, bỏ "!") |
| 33 | Lỗi (toast FE) | Tạo phiếu thất bại | "Nhập kho thất bại. Vui lòng thử lại sau!" (hiện thêm sau toast lỗi BE) | Bỏ toast FE khi BE đã trả lỗi (tránh 2 toast cùng lúc); BE không trả nội dung thì dùng chung câu với STT 35. |
| 34 | Lỗi (toast BE) | Hóa đơn không tồn tại khi tạo phiếu (`NOT_FOUND_TAX_INVOICE`) | "Không tìm thấy hoá đơn" | Dùng chung câu với STT 4. |
| 35 | Lỗi (toast BE) | Không tạo được phiếu (`RS_INOUT_WARD_COULD_NOT_CREATE`) | "Không thể tạo được phiếu nhập kho" | "Nhập kho không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 36 | Lỗi (toast BE) | Gọi POS BE không có dữ liệu (`ERROR_CALL_BACKEND`) | `ERROR_CALL_BACKEND` (mã thô, không có bản dịch) | "**Hệ thống đang gặp sự cố**. Vui lòng **thử lại hoặc liên hệ tổng đài**." **[cần Dev bổ sung bản dịch cho mã]** |
| 37 | Lỗi (toast BE) | Hai sản phẩm thuế trùng ghép cặp (`DUPLICATE_PRODUCT_MAPPING_FROM_TAX`) | "Các sản phẩm từ thuế có trùng tên, đơn vị tính và mã sản phẩm không thể ghép cặp với 2 sản phẩm khác nhau trong POS" | "Các dòng hàng giống nhau trên hóa đơn **phải chọn cùng một sản phẩm**." **[cần Dev trả thêm tên hàng hóa bị trùng]** |
| 38 | Lỗi (toast BE) | Thiếu/không hợp lệ dữ liệu phiếu nhập (kiểm tra bean của dịch vụ thuế) | `COMPANY_ID_NOT_NULL`: "Id công ty không được bỏ trống" · `RS_INOUT_WARD_TYPE_NOT_NULL`: "Loại giao dịch không để trống" · `RS_INOUT_WARD_TYPE_INVALID`: "Loại giao dịch không hợp lệ" · `RS_INOUT_WARD_QUANTITY_NOT_NULL`/`_INVALID`: "Tổng số lượng không để trống" (hai mã cùng nội dung) · `RS_INOUT_WARD_AMOUNT_NOT_NULL`: "Tổng tiền hàng không để trống" · `RS_INOUT_WARD_PAID_AMOUNT_NOT_NULL`: "Số tiền đã trả không được để trống" · `RS_INOUT_WARD_DEBT_NOT_NULL`: "Tổng tiền nợ không được để trống" · `RS_INOUT_WARD_DISCOUNT_AMOUNT_NOT_NULL`: "Tổng tiền chiết khấu không để trống" · `RS_INOUT_WARD_COST_AMOUNT_NOT_NULL`: "Tổng tiền chi phí phát sinh không để trống" · `RS_INOUT_WARD_TOTAL_AMOUNT_NOT_NULL`: "Tổng tiền thanh toán không để trống" · `RS_INOUT_WARD_DETAIL_NOT_EMPTY`: "Chi tiết nhập kho không để trống" · `RS_INOUT_WARD_PAYMENT_METHOD_NOT_BLANK`: "Hình thức thanh toán không để trống" · `RS_INOUT_WARD_DETAIL_POSITION_NOT_EMPTY`: "Số thứ tự sản phẩm không để trống" · `RS_INOUT_WARD_DETAIL_POSITION_INVALID_EMPTY`: "Số thứ tự sản phẩm không hợp lệ" · `RS_INOUT_WARD_DETAIL_AMOUNT_NOT_NULL`: "Thành tiền sản phẩm không để trống" · `RS_INOUT_WARD_DETAIL_TOTAL_AMOUNT_NOT_NULL`: "Tổng tiền thanh toán cho sản phẩm không để trống" · `PRODUCT_NAME_MUST_NOT_EMPTY`: "Tên sản phẩm không được để trống" · `PRODUCT_CODE_NOT_NULL`: "Mã sản phẩm không được để trống" · `PRODUCT_ID_NOT_NULL`: "ID sản phẩm không được để trống" · `PPU_ID_NOT_NULL`: "ID đơn vị tính không được để trống" · `PPU_ID_INVALID`: "ID đơn vị tính không hợp lệ" · `UNIT_ID_NOT_NULL`: "ID đơn vị tính không được để trống" · `QUANTITY_NOT_NULL`: "Số lượng không được để trống" · `QUANTITY_INVALID`: "Số lượng phải lớn hơn 0" · `UNIT_PRICE_NOT_NULL`: "Đơn giá không được để trống" · `TAX_INVOICE_ID_NOT_NULL`: "ID hóa đơn thuế không được để trống" | Mã người dùng tự sửa được: `RS_INOUT_WARD_PAYMENT_METHOD_NOT_BLANK` → dùng chung câu với STT 28 · `RS_INOUT_WARD_DETAIL_NOT_EMPTY` → dùng chung câu với STT 8 · `PRODUCT_ID_NOT_NULL` → dùng chung câu với STT 16 · `PPU_ID_NOT_NULL` / `UNIT_ID_NOT_NULL`: "Vui lòng **chọn đơn vị tính cho sản phẩm**." · `QUANTITY_NOT_NULL`: "Vui lòng **nhập số lượng sản phẩm**." · `QUANTITY_INVALID`: "Số lượng **phải lớn hơn 0**." (giữ nguyên câu gốc) · `UNIT_PRICE_NOT_NULL`: "Vui lòng **nhập giá nhập cho sản phẩm**." — Các mã còn lại (người dùng không tự gây ra, FE đã điền sẵn: `COMPANY_ID_*`, `RS_INOUT_WARD_TYPE_*`, `RS_INOUT_WARD_QUANTITY_*`, các mã tổng tiền, `RS_INOUT_WARD_DETAIL_POSITION_*`, `RS_INOUT_WARD_DETAIL_*AMOUNT*`, `PRODUCT_NAME_MUST_NOT_EMPTY`, `PRODUCT_CODE_NOT_NULL`, `PPU_ID_INVALID`, `TAX_INVOICE_ID_NOT_NULL`) → dùng chung câu với STT 35. |
| 39 | Lỗi (toast BE) | Lỗi nghiệp vụ của POS khi tạo phiếu nhập (tồn kho, lô, …) | Nội dung do POS BE trả về qua dịch vụ thuế (chưa liệt kê — xem SRS Nhập kho) | Giữ câu do hệ thống Nhập kho trả về. **[cần Dev liệt kê các câu POS trả và dịch mã thô]** Mã thô không dịch được → dùng chung câu với STT 36. |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-TAX-05)

**STT 6 — Không tìm thấy nhà cung cấp theo hóa đơn**

* Tiêu đề: "Thông báo"
* Nội dung: "**Không tìm thấy nhà cung cấp theo mã số thuế trên hóa đơn**. Vui lòng **chọn nhà cung cấp hoặc thêm mới**."
* Nút hành động: **"Thêm nhà cung cấp"** (mở modal thêm nhà cung cấp đã có sẵn trên màn, điền sẵn mã số thuế và tên từ hóa đơn)
* Nút phụ: "Chọn nhà cung cấp" (đóng popup, mở ô "Chọn nhà cung cấp")

*Ghi chú: Popup chỉ dùng khi hệ thống không tự ghép được nhà cung cấp theo mã số thuế (BR-hoa-don-tu-thue-05-001). Nếu người dùng tự xoá nhà cung cấp đã ghép thì chỉ hiện toast "Vui lòng **chọn nhà cung cấp**." — cần Dev tách 2 trường hợp này.*

### FR-TAX-06 — Tạo đơn hàng từ hóa đơn bán ra

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Thông tin (khung) | Luôn hiện | "Để tạo đơn hàng, vui lòng kiểm tra và chọn đúng khách hàng, hàng hóa theo hóa đơn. Nếu chưa có trong hệ thống, bạn có thể tạo mới. Lưu ý hàng hóa cần có đơn vị tính giống với hóa đơn từ thuế." | "Vui lòng **chọn khách hàng, hàng hóa theo hóa đơn** (thêm mới nếu chưa có). Đơn vị tính phải **giống hóa đơn**." |
| 2 | Lỗi (toast BE + FE) | Không có chi tiết hóa đơn (`NOT_FOUND_TAX_CHILDREN_INVOICE`) | "Không tìm thấy sản phẩm trong hoá đơn đồng bộ" và "Không tìm thấy hóa đơn con!" | Dùng chung câu với FR-TAX-05 STT 2; bỏ toast FE "Không tìm thấy hóa đơn con!" (tránh 2 toast cùng lúc). |
| 3 | Lỗi (toast BE) | Không tìm thấy hóa đơn | "Không tìm thấy hoá đơn" | Dùng chung câu với FR-TAX-05 STT 4. |
| 4 | Lỗi (toast) | Không lấy được thông tin sản phẩm khi chọn/ghép | "Không lấy được thông tin sản phẩm" | "Tải sản phẩm không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 5 | Cảnh báo (toast) | Bấm "Thanh toán" chưa chọn khách hàng | "Vui lòng chọn khách hàng!" | "Vui lòng **chọn khách hàng**." (giữ nguyên câu gốc, bỏ "!") |
| 6 | Cảnh báo (toast) | Có sản phẩm chưa chọn kho | "Có {{ count }} sản phẩm chưa chọn kho!" | "Có {{ count }} sản phẩm **chưa chọn kho**." (giữ nguyên câu gốc, bỏ "!") |
| 7 | Cảnh báo (toast) | Sản phẩm dùng lô chưa chọn lô | "Vui lòng chọn lô cho sản phẩm sử dụng lô!" | Dùng chung câu với FR-TAX-05 STT 12. |
| 8 | Cảnh báo (toast) | Số lượng vượt tồn kho (công ty không cho bán âm kho) | "Số lượng vượt quá tồn kho!" | "Số lượng **vượt quá tồn kho**. Vui lòng **giảm số lượng hoặc chọn kho khác**." |
| 9 | Cảnh báo (toast) | ĐVT không trùng ĐVT sản phẩm từ thuế | "Đơn vị tính không trùng với đơn vị tính sản phẩm từ thuế!" | Dùng chung câu với FR-TAX-05 STT 11. |
| 10 | Cảnh báo (tooltip dòng) | Dòng chưa chọn kho | "Vui lòng chọn kho!" | Dùng chung câu với FR-TAX-05 STT 7. |
| 11 | Cảnh báo (tooltip dòng) | Dòng dùng lô chưa chọn lô | "Vui lòng chọn lô hàng!" | "Vui lòng **chọn lô hàng**." (giữ nguyên câu gốc, bỏ "!") |
| 12 | Cảnh báo (tooltip dòng) | Dòng vượt tồn kho | "Số lượng vượt quá tồn kho!" | Dùng chung câu với STT 8. |
| 13 | Cảnh báo (toast) | Bấm "Chọn lô" khi chưa chọn kho | "Vui lòng chọn kho!" | "Vui lòng **chọn kho trước khi chọn lô**." |
| 14 | Cảnh báo (toast) | Thêm phụ thu nhưng thiếu sản phẩm phụ thu mặc định | "Không tìm thấy sản phẩm phụ thu!" | Dùng chung câu với FR-TAX-05 STT 24. |
| 15 | Pop-up xác nhận | Số lượng dòng ≤ 0 | Tiêu đề "Xóa sản phẩm": "Bạn chắc chắn muốn xóa sản phẩm {{ name }} khỏi danh sách sản phẩm đơn hàng?"; nút "Hủy" / "Xóa" | Tiêu đề "Xóa sản phẩm": "Xác nhận **xóa sản phẩm {{ name }} khỏi đơn hàng**?" · nút "Hủy" / "Xóa" |
| 16 | Pop-up | Bấm "Thanh toán" hợp lệ | Modal "Xác nhận thanh toán" (chiều bán ra): "Số tiền cần thanh toán", "Phương thức thanh toán:", "Khách trả", "Ghi nợ" | Giữ nguyên. |
| 17 | Cảnh báo (toast) | Chưa có phương thức thanh toán nào để chọn | "Vui lòng thêm phương thức thanh toán" | Dùng chung câu với FR-TAX-05 STT 27. |
| 18 | Cảnh báo (toast + dòng) | Chọn "Khác" chưa nhập phương thức thanh toán hóa đơn | "Vui lòng nhập hình thức thanh toán!" | Dùng chung câu với FR-TAX-05 STT 28. |
| 19 | Cảnh báo (toast + dòng) | Số tiền khách trả nhỏ hơn số cần thanh toán (không ghi nợ) | "Số tiền trả phải lớn hơn hặc bằng số tiền cần thanh toán!" | Dùng chung câu với FR-TAX-05 STT 29. |
| 20 | Thành công (toast) | Tạo đơn thành công | Nội dung do BE trả; mặc định "Tạo đơn hàng thành công!" | "Tạo đơn hàng thành công." (bỏ "!"; đề nghị luôn dùng câu cố định này thay cho câu BE trả) |
| 21 | Thành công (toast, không dùng) | Hàm "Lưu đơn" (nút đã ẩn) | "Lưu đơn hàng thành công!" | Không chạy — không đề xuất. |
| 22 | Lỗi (toast BE) | Hóa đơn không phải "Hóa đơn mới" (`TAX_INVOICE_NOT_NEW`) | "Hệ thống chỉ cho phép tạo đơn hàng với trạng thái \"Hóa đơn mới\"" | "Chỉ tạo đơn hàng từ hóa đơn có trạng thái **Hóa đơn mới**." |
| 23 | Lỗi (toast BE) | Không tìm thấy hóa đơn (`NOT_FOUND_TAX_INVOICE`) | "Không tìm thấy hoá đơn" | Dùng chung câu với FR-TAX-05 STT 4. |
| 24 | Lỗi (toast BE) | Không tạo được đơn (`CREATE_BILL_FROM_INVOICE_FAILED`) | "Không thể tạo được đơn hàng từ hoá đơn đồng bộ từ thuế về" | "Tạo đơn hàng không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 25 | Lỗi (toast BE) | Gọi POS BE không có dữ liệu (`ERROR_CALL_BACKEND`) | `ERROR_CALL_BACKEND` (mã thô) | Dùng chung câu với FR-TAX-05 STT 36. |
| 26 | Lỗi (toast BE) | Hai sản phẩm thuế trùng ghép cặp | "Các sản phẩm từ thuế có trùng tên, đơn vị tính và mã sản phẩm không thể ghép cặp với 2 sản phẩm khác nhau trong POS" | Dùng chung câu với FR-TAX-05 STT 37. |
| 27 | Lỗi (toast BE) | Kiểm tra dữ liệu đơn hàng của dịch vụ thuế không đạt (hiếm — FE đã chặn) | `TAX_INVOICE_ID_NOT_NULL`: "ID hóa đơn thuế không được để trống" · `BILL_DETAIL_NOT_NULL`: "Danh sách chi tiết hóa đơn không được để trống" · `CUSTOMER_ID_NOT_NULL`: "ID khách hàng không được để trống" · `BILL_DATE_NOT_NULL`: "Ngày hóa đơn không được để trống" · `DELIVERY_TYPE_INVALID`: "Hình thức giao hàng không hợp lệ" · `QUANTITY_PRODUCT_NOT_NULL`: "Số lượng sản phẩm không được để trống" · `QUANTITY_PRODUCT_INVALID`: "Số lượng sản phẩm không hợp lệ" · `TOTAL_PRETAX_NOT_NULL`: "Tổng tiền trước thuế không được để trống" · `TOTAL_PRE_TAX_INVALID`: "Tổng tiền trước thuế không hợp lệ" · `AMOUNT_NOT_NULL`: "Số tiền không được để trống" · `AMOUNT_INVALID`: "Số tiền không hợp lệ" · `AMOUNT_GREATER_THAN_ZERO`: "Số tiền phải lớn hơn 0" · `VAT_RATE_NOT_NULL`: "Thuế suất không được để trống" · `TOTAL_AMOUNT_NOT_NULL`: "Tổng tiền không được để trống" · `BILL_STATUS_IN_VALID`: "Trạng thái của hóa đơn không hợp lệ" · `DESCRIPTION_MAX_LENGTH`: "Ghi chú vượt quá độ dài cho phép" · `BILL_BUYER_NAME_MAX_LENGTH`: "Tên người mua vượt quá độ dài cho phép" · `PAYMENT_METHOD_MAX_LENGTH`: "Phương thức thanh toán vượt quá độ dài cho phép" · `UNIQUE_KEY_NOT_NULL`: "Khóa duy nhất (uniqueKey) không được để trống" · `PRODUCTS_NOT_NULL`: "Danh sách sản phẩm không được để trống" · `PRODUCT_ID_NOT_NULL`: "ID sản phẩm không được để trống" · `PRODUCT_ID_NOT_VALID`: "ID sản phẩm không hợp lệ" · `PPU_ID_NOT_NULL`: "ID đơn vị tính không được để trống" · `PRODUCT_NAME_NOT_NULL`: "Tên sản phẩm không được để trống" · `PRODUCT_NAME_MAX_LENGTH_INVALID`: "Tên sản phẩm vượt quá độ dài cho phép" · `UNIT_PRICE_INVALID`: "Đơn giá không hợp lệ" · `WAREHOUSE_ID_NULL`: "ID kho không được để trống" · `POSITION_ID_INVALID`: "Vị trí không hợp lệ" · `LICENSEPLATES_INVALID`: "Biển số xe không hợp lệ" · `TAXI_ADDRESS_INVALID`: "Địa chỉ taxi không hợp lệ" · `BILL_LICENSE_PLATE_NOT_NULL`: "Biển số xe không được để trống" · `FEATURE_NOT_NULL`: "Tính năng không được để trống" | Mã người dùng tự sửa được: `CUSTOMER_ID_NOT_NULL` → dùng chung câu với STT 5 · `WAREHOUSE_ID_NULL` → dùng chung câu với FR-TAX-05 STT 7 · `PRODUCT_ID_NOT_NULL` → dùng chung câu với FR-TAX-05 STT 16 · `PPU_ID_NOT_NULL`: "Vui lòng **chọn đơn vị tính cho sản phẩm**." · `BILL_DETAIL_NOT_NULL` / `PRODUCTS_NOT_NULL`: "Không thể tạo đơn hàng do **không có sản phẩm nào**." · `QUANTITY_PRODUCT_NOT_NULL`: "Vui lòng **nhập số lượng sản phẩm**." · `QUANTITY_PRODUCT_INVALID`: "Số lượng sản phẩm không hợp lệ." **[cần Dev bổ sung lý do cụ thể]** · `AMOUNT_GREATER_THAN_ZERO`: "Số tiền **phải lớn hơn 0**." (giữ nguyên câu gốc) · `DESCRIPTION_MAX_LENGTH`: "Ghi chú **không được vượt quá 512 ký tự**." · `BILL_BUYER_NAME_MAX_LENGTH`: "Tên người mua **không được vượt quá 100 ký tự**." · `PAYMENT_METHOD_MAX_LENGTH`: "Phương thức thanh toán **không được vượt quá 50 ký tự**." · `PRODUCT_NAME_MAX_LENGTH_INVALID`: "Tên sản phẩm **không được vượt quá 500 ký tự**." — Các mã còn lại (người dùng không tự gây ra: `TAX_INVOICE_ID_NOT_NULL`, `BILL_DATE_NOT_NULL`, `DELIVERY_TYPE_INVALID`, các mã tổng tiền/số tiền/thuế suất, `BILL_STATUS_IN_VALID`, `UNIQUE_KEY_NOT_NULL`, `PRODUCT_ID_NOT_VALID`, `PRODUCT_NAME_NOT_NULL`, `UNIT_PRICE_INVALID`, `POSITION_ID_INVALID`, `LICENSEPLATES_INVALID`, `TAXI_ADDRESS_INVALID`, `BILL_LICENSE_PLATE_NOT_NULL`, `FEATURE_NOT_NULL`) → dùng chung câu với STT 24. |
| 28 | Lỗi (toast BE) | Lỗi nghiệp vụ của POS khi tạo đơn (tồn kho, lô, …) | Nội dung do POS BE trả về qua dịch vụ thuế (chưa liệt kê — xem SRS Bán hàng) | Giữ câu do hệ thống Bán hàng trả về. **[cần Dev liệt kê các câu POS trả và dịch mã thô]** Mã thô không dịch được → dùng chung câu với FR-TAX-05 STT 36. |

### FR-TAX-07 — Liên kết hóa đơn thuế ↔ phiếu nhập kho / đơn hàng

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Lỗi (toast BE) | Thay thế đơn "ĐH từ HĐ bán ra" (`CANNOT_REPLACE_TAX_INTEGRATION`) | "Không thể thay thế hóa đơn được lấy từ cơ quan thuế" | "Không thể thay thế **hóa đơn được lấy từ cơ quan thuế**." (giữ nguyên câu gốc) |
| 2 | Lỗi (toast BE) | Trả hàng/điều chỉnh đơn "ĐH từ HĐ bán ra" (`CANNOT_ADJUST_TAX_INTEGRATION`) | "Không thể điều chỉnh hóa đơn được lấy từ cơ quan thuế" | "Không thể trả hàng hoặc điều chỉnh **hóa đơn được lấy từ cơ quan thuế**." (câu gốc chỉ nói "điều chỉnh" trong khi người dùng bấm "Trả hàng" cũng nhận câu này) |
| 3 | Cảnh báo (toast/nhãn) | Hủy đơn có hóa đơn hợp lệ | "Đơn hàng có hóa đơn hợp lệ, không được phép hủy đơn hàng" | "Không thể hủy đơn hàng do **đơn đã có hóa đơn hợp lệ**." **[cần xác nhận câu này có áp dụng cho đơn "ĐH từ HĐ bán ra" không — Open questions #15]** |
| 4 | Thông tin (nhãn) | Nguồn đơn/nguồn hóa đơn | "ĐH từ HĐ bán ra" · "HĐ bán ra" · "HĐ từ POS" · "ĐH từ POS" | "Đơn từ hóa đơn bán ra" · "Hóa đơn bán ra" · "Hóa đơn từ POS" · "Đơn từ POS" (viết đủ chữ thay viết tắt ĐH/HĐ) **[cần xác nhận độ rộng cột đủ chỗ]** |
| 5 | Lỗi (không hiện) | Gỡ liên kết thất bại sau khi xoá phiếu/đơn | (không hiển thị) | — (không hiển thị câu cho người dùng) |
| 6 | Lỗi (không hiện) | Không tìm thấy chứng từ để gỡ (`RS_INOUT_WARD_NOT_FOUND_TO_DELETE`, `BILL_NOT_FOUND_TO_DELETE`) | Nội bộ: "Không tìm thấy phiếu nhập xuất kho từ hoá đơn đồng bộ về để xoá" · "Không tìm thấy bill tương ứng để xóa" | — (không hiển thị câu cho người dùng) |

### FR-TAX-08 — Kết nối tài khoản Cơ quan Thuế, trạng thái xác minh, tự động đồng bộ

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Cảnh báo (dòng lỗi) | Để trống tên đăng nhập | "Tên đăng nhập không được để trống!" | "**Tên đăng nhập** không được để trống." (giữ nguyên câu gốc, bỏ "!") |
| 2 | Cảnh báo (dòng lỗi) | Để trống mật khẩu | "Mật khẩu không được để trống!" | "**Mật khẩu** không được để trống." (giữ nguyên câu gốc, bỏ "!") |
| 3 | Thành công (toast) | Gửi yêu cầu kết nối thành công | "Gửi yêu cầu kết nối thành công!" | "Gửi yêu cầu kết nối thành công." (giữ nguyên câu gốc, bỏ "!") |
| 4 | Thông tin (nhãn) | Trạng thái chờ | "Đang chờ xác minh" | Giữ nguyên. |
| 5 | Thành công (toast, WebSocket) | EB HUB xác nhận đăng nhập thuế thành công | "Xác minh thành công" | "Xác minh tài khoản thuế thành công." |
| 6 | Lỗi (toast, WebSocket) | Đăng nhập thuế thất bại | "Xác minh thất bại" | "Xác minh không thành công. Vui lòng **nhập lại tên đăng nhập và mật khẩu**." **[cần Dev trả thêm lý do thất bại nếu không phải do sai tài khoản]** |
| 7 | Thành công (toast) | Lưu cấu hình tự động đồng bộ | "Cập nhật cấu hình tự động đồng bộ hóa đơn thành công." | Bật: "Đã bật tự động đồng bộ hóa đơn." · Tắt: "Đã tắt tự động đồng bộ hóa đơn." |
| 8 | Lỗi (toast) | Lưu cấu hình tự động đồng bộ không thành công | "Không lưu được cấu hình tự động đồng bộ. Vui lòng thử lại." | "Cập nhật tự động đồng bộ không thành công. Vui lòng **thử lại**." (giữ hướng dẫn "thử lại" của câu gốc để không vượt 15 chữ) |
| 9 | Lỗi (toast BE) | Không kết nối được EB HUB (`GET_EB_TAX_HUB_TOKEN_ERROR`) | "Không thể kết nối tới hệ thống EB HUB" | Dùng chung câu với FR-TAX-02 STT 10. |
| 10 | Lỗi (toast BE) | EB HUB từ chối đăng nhập (`LOGIN_TAX_HUB_FAILED`) | "Đăng nhập hệ thống Thuế thất bại" | "Kết nối tài khoản thuế không thành công. Vui lòng **thử lại sau**." **[cần xác nhận lỗi này có do sai tên đăng nhập/mật khẩu không; nếu có thì dùng chung câu với STT 6]** |
| 11 | Lỗi (toast BE) | Kiểm tra dữ liệu tài khoản (hiếm — FE đã chặn trống) | `USERNAME_TAX_ACCOUNT_NOT_NULL`: "Tên đăng nhập hệ thống Thuế không được để trống" · `USERNAME_TAX_ACCOUNT_INVALID_LENGTH`: "Tên đăng nhập hệ thống Thuế không hợp lệ, chỉ chấp nhận độ dài 1 - 50 ký tự" · `PASSWORD_TAX_ACCOUNT_NOT_NULL`: "Mật khẩu đăng nhập hệ thống Thuế không được để trống" · `PASSWORD_TAX_ACCOUNT_INVALID_LENGTH`: "Mật khẩu đăng nhập hệ thống Thuế không hợp lệ, chỉ chấp nhận độ dài 1 - 50 ký tự" | `USERNAME_TAX_ACCOUNT_NOT_NULL` → dùng chung câu với STT 1 · `PASSWORD_TAX_ACCOUNT_NOT_NULL` → dùng chung câu với STT 2 · `USERNAME_TAX_ACCOUNT_INVALID_LENGTH`: "Tên đăng nhập **không được vượt quá 50 ký tự**." · `PASSWORD_TAX_ACCOUNT_INVALID_LENGTH`: "Mật khẩu **không được vượt quá 50 ký tự**." **[cần Dev thêm giới hạn 50 ký tự ở ô nhập — Open questions #4]** |
| 12 | Lỗi (toast BE) | Cập nhật cấu hình đồng bộ thất bại (`UPDATE_INVOICE_TAX_AUTO_SYNC_CONFIG_FAILED`) | "Cập nhật cấu hình đồng bộ hóa đơn thất bại" | Dùng chung câu với STT 8 (chỉ hiện 1 toast, tránh BE và FE cùng báo). |
| 13 | Lỗi (không hiện gì) | Tải tài khoản hiện có lỗi (GET) | (không hiển thị) | "Tải tài khoản thuế không thành công. Vui lòng **tải lại trang**." **[cần Dev bổ sung hiển thị — hiện form trống dễ khiến người dùng tưởng chưa kết nối]** |
| 14 | Thông tin (nhãn) | Điều kiện tự động đồng bộ | "Cấu hình tự động đồng bộ hóa đơn" · "Tự động đồng bộ hóa đơn mua vào từ Cơ quan Thuế, mỗi 60 phút một lần." | Giữ nguyên. |
| 15 | Lỗi (toast BE) | Tính năng "Tự động đồng bộ" chưa có API trên nhánh dịch vụ thuế đã đọc (`PUT /v1/integration/tax/sync-process/auto-sync-config`) | Toast lỗi của gateway/BE (404 hoặc mã thô) — **[ASSUMPTION]** nội dung chưa xác định | Dùng chung câu với STT 8. **[cần Dev xác nhận API đã có trên bản phát hành — Open questions #1]** Khi lên bản có lỗi trùng chi nhánh: "**Chi nhánh {1} đang bật tự động đồng bộ**. Vui lòng **tắt tại chi nhánh đó**." |

### FR-TAX-09 — Callback và xử lý nền của dịch vụ thuế (không có giao diện)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Lỗi nội bộ (không hiển thị) | Thiếu chữ ký đối tác (`MISSING_PARTNER_SIGNATURE`) | "Thiếu thông tin chữ ký" | — (không hiển thị câu cho người dùng) |
| 2 | Lỗi nội bộ (không hiển thị) | Chữ ký không hợp lệ (`VERIFY_PARTNER_FAILED`) | "Thông tin chữ ký không hợp lệ" | — (không hiển thị câu cho người dùng) |
| 3 | Lỗi nội bộ (không hiển thị) | Thiếu mã tác vụ / dữ liệu (`MISSING_TASK_ID`, `MISSING_DATA_BODY`, `INVALID_TASK_ID`) | "Task ID không được để trống" · "Yêu cầu dữ liệu trong 'data' của yêu cầu không được bỏ trống" · "TaskId không hợp lệ" | — (không hiển thị câu cho người dùng) |
| 4 | Lỗi nội bộ (không hiển thị) | Không tìm thấy công ty theo mã tác vụ (`COMPANY_NOT_FOUND_WITH_TASK_ID`) | "Không có thông tin công ty khớp với task ID {0}" | — (không hiển thị câu cho người dùng) **[cần xác nhận: lỗi ở bước xác minh khiến nhãn "Đang chờ xác minh" treo mãi — nên chuyển "Xác minh thất bại" để người dùng thấy câu FR-TAX-08 STT 6]** |
| 5 | Lỗi nội bộ (không hiển thị) | Tác vụ/chi tiết đã xử lý (`TASK_ALREADY_PROCESSED`, `INVOICE_DETAIL_HAS_PROCESSED`) | "Tiến trình này đã được xử lý" · "Thông tin chi tiết của hóa đơn này đã được xử lý" | — (không hiển thị câu cho người dùng) |
| 6 | Lỗi nội bộ (không hiển thị) | Chi tiết không khớp hóa đơn nào (`INVALID_INVOICE_DETAIL`); lưu chi tiết lỗi (`SAVE_INVOICE_DETAIL_FAILED`); thiếu file zip (`INVOICE_ZIP_FILE_NULL`); gửi WebSocket lỗi (`SEND_DATA_TO_WEBSOCKET_FAIL`) | "Thông tin sản phẩm hóa đơn không khớp với hóa đơn nào" · "Lưu thông tin chi tiết hóa đơn thất bại" · "Nội dung file ZIP hóa đơn không được để trống" · "Gửi dữ liệu đến WebSocket lỗi" | — (không hiển thị câu cho người dùng) |
| 7 | Lỗi nội bộ (tooltip FR-TAX-03) | Dữ liệu trả về rỗng | "Dữ liệu trả về rỗng" | Dùng chung câu với FR-TAX-03 STT 6 (phần "Dữ liệu trả về rỗng"). |

### FR-TAX-10 — Toast/Pop-up dùng chung (interceptor)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Lỗi (toast) | `status=false` ở HTTP 200 / HTTP lỗi | Tiêu đề "Thông báo": `message[0].message` hoặc mã thô | Dùng chung câu với Phần A FR-LIST-10 STT 1. |
| 2 | Lỗi (toast) | Mất mạng | "Mất kết nối internet, vui lòng kiểm tra lại đường truyền và thử lại sau." | Dùng chung câu với Phần A FR-LIST-10 STT 2. |
| 3 | Lỗi (toast) | HTTP 429 | "Bạn đang thực hiện quá nhiều yêu cầu trong thời gian ngắn. Vui lòng thử lại sau." | Dùng chung câu với Phần A FR-LIST-10 STT 3. |
| 4 | Lỗi (pop-up) | Token hết hạn | Tiêu đề "Đăng nhập thất bại": "Phiên đăng nhập của quý khách đã hết hạn. Quý khách vui lòng đăng nhập lại để tiếp tục sử dụng phần mềm." | Dùng chung câu với Phần A FR-LIST-10 STT 4. |
| 5 | Lỗi (pop-up) | Hết hạn dùng thử | "Thời hạn dùng thử của phần mềm ĐÃ HẾT HẠN. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." | Dùng chung câu với Phần A FR-LIST-10 STT 5. |
| 6 | Lỗi (pop-up) | Tài khoản khoá/hết hạn | "Tài khoản của bạn đã bị khóa hoặc hết hạn phần mềm. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." | Dùng chung câu với Phần A FR-LIST-10 STT 6. |
| 7 | Lỗi (pop-up) | Chưa thanh toán | "Tài khoản của bạn đã bị khóa do chưa thanh toán phí phần mềm. Để tiếp tục sử dụng, vui lòng liên hệ 190056565 để được hỗ trợ thanh toán. Xin cảm ơn!" | Dùng chung câu với Phần B FR-EI-08 STT 7. |
| 8 | Lỗi (pop-up) | Công ty bị xoá | "Công ty không tồn tại, vui lòng kiểm tra lại tài khoản đăng nhập" | Dùng chung câu với Phần B FR-EI-08 STT 8. |
| 9 | Lỗi (toast) | Lỗi không dịch được của BE (chưa có bản dịch) | Mã lỗi thô (ví dụ `ERROR_CALL_BACKEND`) | Dùng chung câu với Phần A FR-LIST-10 STT 1 (câu dự phòng khi gặp mã thô). |
| 10 | Lỗi (toast BE, chung) | Lỗi hệ thống chung của thư viện BE | Tuỳ lỗi: "Yêu cầu không hợp lệ", "Lỗi không xác định", "Dữ liệu không hợp lệ" (nội dung cơ sở của thư viện, **[ASSUMPTION]** có thể hiển thị với mọi API dịch vụ thuế) | "Lỗi không xác định" → dùng chung câu với STT 9 · "Yêu cầu không hợp lệ" / "Dữ liệu không hợp lệ": "Thao tác không thành công. Vui lòng **tải lại trang và thử lại**." **[cần Dev trả mã lỗi cụ thể theo từng API]** |

---

## Kết quả rà soát

Toàn bộ 669 dòng (A 94 · B 83 · C 148 · D 211 · E 133) và 17 khối popup đã được rà từng dòng theo bộ chuẩn ở mục "Nguyên tắc đề xuất ở đây", thêm một lượt đọc độc lập đóng vai chủ hộ kinh doanh ngoài 40 tuổi (436 câu viết mới, 32 điểm vướng đã xử lý), kèm kiểm tra tự động bằng script: độ dài, từ cấm, số cụm in đậm và 241 tham chiếu "Dùng chung câu với…" (tất cả trỏ đúng dòng có thật).

| Chỉ số | Kết quả |
| --- | --- |
| Số câu toast lỗi/cảnh báo có nội dung | 402 |
| Độ dài trung bình / dài nhất | 9,7 / 15 chữ (1 ngoại lệ 16 chữ: FR-TAX-05 STT 22, giữ đúng câu chung với tài liệu Sản phẩm) |
| Toast thành công | 43 câu, dài nhất 8 chữ |
| Nội dung popup | tối đa 25 chữ (1 ngoại lệ: FR-CFG-13 STT 5, popup hướng dẫn 3 bước liên thông Dược — giữ bố cục gốc); nhãn nút tối đa 5 chữ |
| Mẫu "Chưa … được", "Hãy", "bạn", dấu "!", khẩu ngữ, thuật ngữ kỹ thuật trong câu đề xuất | 0 |
| Câu in đậm quá 2 cụm hoặc in đậm vế "Không thể…/… không thành công" | 0 |

**Các từ/cụm đã thay chính:**

| Từ/cụm cũ | Thay bằng |
| --- | --- |
| "Bạn có chắc chắn muốn … không?" | "Xác nhận **[việc] [đối tượng]**?" |
| "Gửi dữ liệu thành công" (dùng cho mọi việc) | Câu đúng việc: "Gửi phát hành hóa đơn thành công.", "Gửi hóa đơn qua email thành công."… |
| "Cập nhật thông tin thành công!" (dùng chung cho kết nối/xoá liên kết/lưu) | "Kết nối tài khoản thành công.", "Xóa liên kết thành công.", "Cập nhật cấu hình hóa đơn thành công." |
| Mã thô (`EXCEPTION_ERROR`, `SUCCESS`, `BILLS_INVALID`, `ERROR_CALL_BACKEND`…) | Câu dự phòng theo việc + **[cần Dev dịch mã]** |
| "EasyInvoice: null", "URL…", "Ikey…", "customerId…", "Id công ty…" | Câu nêu việc không thực hiện được + hướng dẫn (tải lại trang / cập nhật cấu hình) |
| "Đăng nhập thất bại" (tiêu đề khi đang dùng phần mềm) | "Thông báo" |
| "… thất bại", "Lỗi …" | "[Việc] không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| "không được quá N ký tự" | "không được vượt quá N ký tự" |
| Viết tắt "HĐ", "ĐH", "ĐVT", "HDDT", "CQT", "sp" | Viết đủ chữ |
| Sai chính tả "hóa đon", "Thuế xuất", "tiến tính", "hặc", "tìn", "đươc", "kí tự" | Sửa đúng chính tả |
| "bạn", "Quý khách", dấu "!" | Bỏ |
