# Đề xuất nội dung Toast/Popup — Nghiệp vụ Bán hàng

**Nguồn:** `docs/ban-hang/srs/srs.md` (mục 4.x.4 — Danh mục đầy đủ Toast/Popup của từng FR, 205 toast/popup). Tài liệu này là bản gốc của bộ khung dùng chung cho `docs/cai-tien-toast-san-pham/de-xuat-toast-popup-san-pham.md` và `docs/cai-tien-toast-kho/de-xuat-toast-popup-kho.md` — bản này đã được cập nhật lại để đồng bộ các quy tắc được tinh chỉnh thêm ở 2 tài liệu sau (giọng văn, quy tắc in đậm, chuẩn độ dài, bảng tham khảo phần mềm khác).

**Mục tiêu:** Một thông báo lỗi tốt cần trả lời ngắn gọn 3 câu hỏi: (1) Chuyện gì vừa xảy ra — bằng ngôn ngữ người dùng, không phải mã lỗi kỹ thuật; (2) Vì sao (nếu biết) — nêu đúng nguyên nhân nghiệp vụ; (3) Giờ phải làm gì — hướng dẫn hành động cụ thể, ngắn gọn. Khung này do PO đề xuất (Chương IX mục 9.5, `docs/ke-hoach-2027/ke-hoach-tich-hop-2027.md`), **chưa chốt chính thức** với Product/Design/CTO — tài liệu này là bước soạn đề xuất cụ thể theo khung đó cho riêng nghiệp vụ Bán hàng.

**Nguyên tắc đề xuất ở đây** (bộ chuẩn hợp nhất, áp dụng cho mọi câu trong tài liệu):

* **Người đọc:** chủ hộ kinh doanh (HKD) ngoài 40 tuổi, không quen máy tính, chỉ liếc toast 1–3 giây. Đọc lướt một lần phải hiểu ngay (1) việc gì không thực hiện được / chuyện gì xảy ra, (2) phải làm gì.
* **Giọng văn trang trọng, lịch sự, dễ hiểu** (chuẩn phần mềm như Sapo/KiotViet — xem mục tham khảo bên dưới):
  * Câu đầy đủ, có đối tượng rõ ràng; không câu cụt, không thiếu chủ ngữ.
  * Mẫu câu: lỗi chặn thao tác "**Không thể [làm việc] [đối tượng]** do [nguyên nhân]."; lỗi hệ thống "**[Việc] không thành công**. Vui lòng **thử lại** hoặc liên hệ tổng đài."; quy tắc dữ liệu "**[Trường] không được vượt quá N ký tự**." / "**[Đối tượng] đã tồn tại trên hệ thống**."; thiếu dữ liệu bắt buộc "Vui lòng **nhập/chọn [trường]**."; thành công "**[Việc] [đối tượng] thành công**."
  * Không dùng: mẫu "Chưa [làm] được…", "Hãy", "bạn", dấu chấm than, khẩu ngữ ("rồi", "lạ", "đi", "chưa xong", "không còn", "bị sai", "cái khác", "nhờ"); không đổ lỗi cho người dùng.
  * Không dùng thuật ngữ kỹ thuật (id, request, định dạng, đồng bộ, CSDL, batch…).
* **Nội dung:** không bịa hoặc che nguyên nhân — lỗi kỹ thuật người dùng không tự gây ra vẫn nêu đúng việc không thực hiện được + nguyên nhân thật bằng lời thường + hành động khớp nguyên nhân. Hướng dẫn phải là hành động cụ thể, không "Vui lòng kiểm tra lại" chung chung. Giữ nguyên placeholder `{0}`, `{1}`…; chỗ cần thêm dữ liệu ghi **[cần Dev trả thêm …]**.
* **Độ dài** (đếm theo chữ): toast lỗi/cảnh báo 8–12 chữ, tối đa 15; toast thành công 3–6 chữ, tối đa 8; nội dung popup tối đa 25 chữ, nhãn nút tối đa 5 chữ. Cần giải thích dài hơn thì nâng thành popup.
* **In đậm:** in đậm **lý do** và **hướng dẫn** (việc người dùng cần làm) — đây là phần người dùng cần nhất; KHÔNG in đậm vế báo sự việc ("Không thể…", "… không thành công") vì người dùng vừa thao tác nên đã biết. Hướng dẫn in đậm trọn cụm (vd "Vui lòng **tải lại trang và mở lại phiếu**"). Câu quy tắc tự là hướng dẫn thì in đậm quy tắc (vd "**Giá bán phải lớn hơn 0**"). Tối đa 2 cụm/câu, không in đậm cả câu. Ví dụ: "Không thể lưu kho do **hết phiên đăng nhập**. Vui lòng **đăng nhập lại**."
* **Ưu tiên giữ câu gốc:** câu gốc đã rõ nghĩa, đúng, đủ ngắn thì **giữ nguyên câu gốc**, chỉ thêm in đậm (ghi chú "giữ nguyên câu gốc"). Chỉ viết lại khi câu gốc có lỗi thật: mã thô, sai nghĩa, mơ hồ, thiếu hướng dẫn, sai chính tả, lộ thuật ngữ kỹ thuật. **Không thêm quy tắc/nguyên nhân không có trong SRS** — chỗ cần thêm thì ghi **[cần Dev bổ sung…]**.
* **Câu dùng chung:** các tình huống lặp lại trong cùng tài liệu (hết phiên, không tìm thấy, trùng mã/tên, không đủ tồn kho, thiếu quyền, lỗi hệ thống) dùng đúng một mẫu câu; các mã dùng chung với nghiệp vụ Sản phẩm/Kho thì giữ cùng ý với 2 tài liệu đó.
* **Nâng cấp Toast → Popup có nút hành động:** chỗ nào đang chỉ báo "không làm được X" nhưng hệ thống đã có sẵn một tính năng KHÁC (đã tài liệu hoá trong `srs.md`) giải quyết đúng nhu cầu thật của người dùng, thì thay bằng popup (tiêu đề "Thông báo", mô tả ngắn lý do bị chặn, 1–2 nút hành động cụ thể) — theo đúng mẫu người dùng cung cấp. Các khối này nằm cuối mỗi mục FR có áp dụng (FR-01, FR-03, FR-04, FR-05, FR-06, FR-07, FR-08), không bịa thêm tính năng mới.
* Đây là **đề xuất của BA**, chưa qua PO/UX/Dev duyệt — cần xác nhận trước khi đưa vào code hoặc file dịch (`messages_vi.properties`).

## Tham khảo phần mềm khác & chuẩn giọng văn

**Phần mềm trong nước** (câu hiển thị thật, trích từ trang trợ giúp):

| Phần mềm | Ví dụ câu thông báo | Số chữ |
| --- | --- | --- |
| Sapo | "Mã đơn hàng đã tồn tại trên hệ thống" | 9 |
| Sapo | "Mã đơn hàng không được vượt quá 50 ký tự" | 10 |
| Sapo | "Tên sản phẩm là bắt buộc" | 5 |
| Sapo | "Số lượng sản phẩm phải là số lớn hơn 0" | 10 |
| Sapo | "Ngày đặt hàng không được lớn hơn ngày ghi nhận file." | 11 |
| Sapo | "Có vấn đề xảy ra trong quá trình cập nhật dữ liệu sản phẩm sang đối tác Tiki. Vui lòng thử lại sau!" | 23 |
| KiotViet | "Vui lòng nhập địa chỉ truy cập cửa hàng" | 9 |

* **Độ dài:** khoảng 90 câu tiếng Việt của Sapo và KiotViet có **trung bình ~9 chữ, trung vị 9 chữ**; câu dài nhất ~20–23 chữ là trường hợp hiếm.
* **Giọng văn:** trang trọng, ngắn, không đại từ ("bạn") hay chỉ dùng "anh/chị"; dùng "Vui lòng", không dùng "Hãy"; gần như không có dấu chấm than; mẫu câu phổ biến: "[Đối tượng] không được vượt quá…", "[Đối tượng] là bắt buộc", "[Đối tượng] đã tồn tại trên hệ thống", "[Đối tượng] phải là số lớn hơn 0".
* **Điểm yếu của họ (không học theo):** đa số chỉ nêu quy tắc, ít khi nói cách xử lý; nhiều lỗi từ đối tác hiện nguyên tiếng Anh/mã thô.
* *Lưu ý độ tin cậy:* phần lớn câu Sapo được trích qua bản tóm tắt trang trợ giúp; MISA eShop không công bố nguyên văn thông báo nên không có số liệu.

**Hướng dẫn thiết kế quốc tế:**

* Material Design (Google): snackbar/toast **1 dòng**, dòng lý tưởng **40–60 ký tự** (~9–13 chữ tiếng Việt); việc rủi ro cao/cần quyết định thì dùng hộp thoại (popup), không dùng toast.
* Shopify Polaris: toast thành công **ngắn, tối đa ~3 từ** theo mẫu "danh từ + động từ" (vd "Product saved"); không khuyến khích dùng toast cho lỗi; nếu dùng thì tối đa 2 dòng, nêu cụ thể, ngôn ngữ đơn giản.
* Google (tech writing), Microsoft, Workday: chỉ cho người dùng **cách sửa**, không chỉ nêu lỗi; giọng bình tĩnh, lịch sự, không đổ lỗi cho người dùng, không viết hoa toàn bộ, không dùng dấu chấm than.

**Chuẩn áp dụng cho tài liệu này** (tổng hợp từ các nguồn trên + vai người dùng HKD ngoài 40 tuổi):

| Loại | Độ dài mục tiêu | Tối đa | Mẫu câu |
| --- | --- | --- | --- |
| Toast lỗi/cảnh báo | 8–12 chữ | 15 chữ | "**Không thể [làm việc] [đối tượng]** do [nguyên nhân]." / "**[Đối tượng] [vấn đề]**. Vui lòng **[hành động]**." |
| Toast thành công | 3–6 chữ | 8 chữ | "**[Việc] [đối tượng] thành công**." |
| Lỗi dòng file import | 4–10 chữ | 15 chữ | "[Cột/đối tượng] [vấn đề]" — không "Vui lòng", không in đậm |
| Nội dung popup | 15–20 chữ | 25 chữ | Lý do bị chặn + gợi ý; hành động nằm ở nút (nhãn nút ≤5 chữ) |

* **Trang trọng nhưng dễ hiểu:** dùng từ chuẩn mực của phần mềm ("không thể", "không thành công", "đã tồn tại", "là bắt buộc", "không được vượt quá", "không đủ", "chưa hoàn thành", "không tồn tại hoặc đã bị xoá"; "không hợp lệ" chỉ khi kèm lý do hoặc hướng xử lý) thay cho khẩu ngữ ("Chưa [làm] được", "lạ", "rồi", "đi", "chưa xong", "không còn", "cái khác", "bị sai"); tránh thuật ngữ kỹ thuật (id, request, định dạng, đồng bộ, CSDL).
* Dùng "Vui lòng", không dùng "Hãy", không dùng "bạn"; không dấu chấm than; không đổ lỗi ("Bạn đã nhập sai" → "Số lượng không hợp lệ").

**Nguồn:** [Sapo – lỗi nhập file đơn hàng](https://help.sapo.vn/xu-ly-loi-thuong-gap-khi-nhap-file-don-hang-tren-sapo-omniai) · [Sapo – lỗi đăng bán đa sàn](https://help.sapo.vn/cac-van-de-thuong-gap-khi-dang-ban-san-pham-da-san) · [Sapo – lỗi đồng bộ kho](https://help.sapo.vn/cac-van-de-thuong-gap-khi-dong-bo-kho-va-gia-giua-sapo-va-san-tmdt) · [KiotViet – quản lý hàng hoá trong kho](https://www.kiotviet.vn/huong-dan-su-dung-kiotviet/fnb-hang-hoa/quan-ly-hang-hoa-trong-kho-hang/) · [MISA eShop – cảnh báo xuất quá tồn](https://helpeshop.misa.vn/kb/tai-sao-da-nhap-kho-nhung-khi-ban-hang-van-canh-bao-xuat-qua-so-ton) · [Material Design – Snackbars](https://material.io/components/snackbars) · [Shopify Polaris – Toast](https://polaris.shopify.com/components/deprecated/toast) · [Shopify Polaris – Error messages](https://polaris.shopify.com/content/error-messages) · [Google – Set the right tone](https://developers.google.com/tech-writing/error-messages/set-tone) · [Microsoft – Error message guidelines](https://learn.microsoft.com/en-us/windows/win32/debug/error-message-guidelines) · [Workday – Error and alert messages](https://canvas.workday.com/content/ui-text/error-alert-messages)

---

## FR-01 — Tạo đơn hàng (CORE)

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- |
| 1 | Request thiếu/sai định dạng một trường bắt buộc (xem STT 15–28) | "{câu lỗi của trường sai đầu tiên}" | Giữ nguyên — đây là cơ chế hiển thị động (hệ thống lấy đúng câu lỗi của trường sai đầu tiên), không phải một câu cố định; xem đề xuất cụ thể tại từng STT tương ứng (15–28). |
| 2 | Số chữ số thập phân vượt cấu hình làm tròn | "Dữ liệu gửi lên không hợp lệ ({0} - {1})" | "Số lượng/đơn giá đang có **nhiều chữ số thập phân hơn cấu hình cho phép ({0} - {1})**. Vui lòng **nhập lại cho đúng số chữ số thập phân quy định**." |
| 3 | Không đọc được cấu hình tạo đơn của công ty | "CONFIG_CREATE_BILL_NULL" (mã thô) | "Không thể tạo đơn do **hệ thống chưa tải được cấu hình bán hàng của cửa hàng**. Vui lòng **thử lại hoặc liên hệ CSKH**." |
| 4 | Máy tính tiền kết nối CQT chưa khai mã máy, đơn hoàn thành | *(không có toast — chỉ nhả nút)* | "**Máy tính tiền này chưa khai báo mã số với Cơ quan thuế** nên chưa thể hoàn thành đơn. Vui lòng **khai báo mã máy tính tiền trước khi thanh toán**." |
| 5 | Trùng khoá chống trùng (bấm 2 lần / mạng chậm) | "Yêu cầu tạo đơn hàng bị trùng lặp" | "**Đơn hàng vừa được gửi và đang được xử lý**. Vui lòng **đợi trong giây lát, không bấm lưu nhiều lần**." |
| 6 | Thiếu một phần thông tin kết nối hoá đơn điện tử | "Thông tin kết nối Hóa đơn điện tử chưa đầy đủ ({0}). Vui lòng kiểm tra lại cấu hình." | **Nâng cấp thành Popup có nút điều hướng** (xem khối mẫu cuối mục FR-01). |
| 7 | Thiếu thông tin hoá đơn (mẫu số/ký hiệu) | "Vui lòng hoàn thiện cấu hình thông tin hóa đơn ({0}) trước khi thực hiện thanh toán." | **Nâng cấp thành Popup có nút điều hướng** (xem khối mẫu cuối mục FR-01) — cùng màn Cấu hình hoá đơn điện tử với STT 6. |
| 8 | Thiếu thông tin khách hàng bắt buộc (hàng có thông tin xe) | "Thông tin {0} của khách hàng không được để trống" | "Thông tin {0} của khách hàng đang để trống — **bắt buộc với đơn có sản phẩm liên quan đến xe**. Vui lòng **nhập đầy đủ trước khi lưu đơn**." |
| 9 | Nhật ký bơm xăng đã gắn đơn khác | "Nhật ký này đã được tạo đơn." | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-01). |
| 10 | Nhật ký bơm xăng đang bị giữ khoá | "Nhật ký đang được tạo đơn, vui lòng thử lại sau" | Giữ nguyên — đã nêu đủ lý do và hướng xử lý. |
| 11 | Sửa đơn: id không tồn tại | "Không tìm thấy đơn hàng" | "**Không tìm thấy đơn hàng này, có thể đơn đã bị xoá hoặc thay đổi**. Vui lòng **tải lại danh sách đơn và thử lại**." |
| 12 | Đơn không ở trạng thái lưu tạm / bàn đã bị xoá | "Đơn hàng không được phép cập nhập" | "Đơn hàng này không thể chỉnh sửa vì **không còn ở trạng thái lưu tạm hoặc bàn đã bị xoá**. Vui lòng **kiểm tra lại trạng thái đơn**." |
| 13 | Khách hàng của đơn đã bị xoá/ngừng hoạt động | "Không thể sửa đơn nếu khách hàng hoặc sản phẩm đã xóa" | "Không thể sửa đơn này vì **khách hàng đã bị xoá hoặc ngừng hoạt động**. Vui lòng **tạo đơn mới với khách hàng khác**." |
| 14 | Đơn cũ có sản phẩm đã bị xoá khỏi danh mục | "Không thể sửa đơn hàng có sản phẩm đã xóa" | "Không thể sửa đơn này vì **có sản phẩm đã bị xoá khỏi danh mục**. Vui lòng **tạo đơn mới**." |
| 15 | Thiếu khoá chống trùng/xác thực | "MISSING_UNIQUE_KEY" (mã thô) | "**Có lỗi khi gửi dữ liệu tạo đơn**. Vui lòng **thử lại hoặc báo kỹ thuật**." |
| 16 | Request từ app Windows cũ | "REQUEST_WINDOW_NOT_ALLOW" (mã thô) | "**Phiên bản ứng dụng trên máy tính đang cũ**, không thể tạo đơn. Vui lòng **cập nhật phần mềm lên phiên bản mới nhất**." |
| 17 | Tạo mới mà không gửi khối thanh toán | "Danh sách thanh toán rỗng" | "Đơn hàng chưa có thông tin thanh toán. Vui lòng **chọn phương thức thanh toán trước khi hoàn tất**." |
| 18 | Tổng số lượng sản phẩm = 0 | "Số lượng phải lớn hơn 0" | "**Tổng số lượng sản phẩm trong đơn đang bằng 0**. Vui lòng **kiểm tra lại số lượng trước khi lưu đơn**." |
| 19 | Đơn hoàn thành thiếu phương thức/nguồn tiền thanh toán | "Phương thức thanh toán không hợp lệ hoặc để trống" | "Đơn hàng chưa chọn phương thức thanh toán hợp lệ. Vui lòng **chọn lại phương thức thanh toán trước khi hoàn tất**." |
| 20 | Ngày đơn ở ngày tương lai | "Thời gian không hợp lệ" | "**Ngày tạo đơn không được ở thời điểm tương lai**. Vui lòng **kiểm tra lại ngày giờ trên thiết bị**." |
| 21 | Có mã số thuế người mua mà thiếu địa chỉ | "Địa chỉ không để trống với KH/NCC có mã số thuế" | "**Khách hàng/nhà cung cấp có mã số thuế bắt buộc phải có địa chỉ**. Vui lòng **nhập địa chỉ**." |
| 22 | Tính chất hàng hoá sai miền giá trị | "Tính chất hóa hàng không hợp lệ" | "**Tính chất hàng hóa khai báo cho sản phẩm không hợp lệ**. Vui lòng **kiểm tra lại cấu hình tính chất hàng hóa**." |
| 23 | Trống cả tên khách lẫn tên người mua | "Tên khách hàng không được để trống" | "Đơn hàng chưa có tên khách hàng. Vui lòng **nhập tên khách hàng hoặc chọn khách lẻ mặc định**." |
| 24 | Không tìm thấy khách theo id | "Id khách hàng không hợp lệ" | "**Không tìm thấy khách hàng đã chọn, có thể khách hàng đã bị xoá**. Vui lòng **chọn lại khách hàng**." |
| 25 | Khách lẻ mà nhập mã số thuế | "Thông tin khách lẻ không hợp lệ" | "**Khách lẻ (mặc định) không được nhập mã số thuế**. Vui lòng **chọn khách hàng cụ thể nếu cần xuất hóa đơn có mã số thuế**." |
| 26 | Có tiền voucher mà chưa bật cấu hình áp dụng | "Cấu hình hệ thống không cho phép sử dụng voucher" | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-01). |
| 27 | Sửa từ mobile đơn có >1 phòng/bàn | "Chức năng này hiện đang được phát triển trên mobile. Vui lòng thực hiện trên web." | Giữ nguyên — đã nêu đủ lý do và hướng xử lý. |
| 28 | Bán tại chỗ (không lưu trú) chưa chọn bàn | "Tên bàn không để trống" | "Chưa chọn bàn. Vui lòng **chọn bàn trước khi thanh toán**." |
| 29 | Lưu trú: trùng phòng/giờ trong cùng đơn | "Phòng {0} đang được sử dụng. Vui lòng chọn phòng khác." | "Phòng **{0} đang bị trùng khung giờ với một phòng khác trong cùng đơn này**. Vui lòng **chọn phòng khác**." |
| 30 | Lưu trú: phòng đang dùng ở đơn khác, trùng giờ | "Phòng {0} đã được sử dụng. Vui lòng chọn phòng khác." | "Phòng **{0} đã được một đơn khác đặt trùng khung giờ này**. Vui lòng **chọn phòng khác**." |
| 31 | Khách lẻ trả bằng thẻ | "Thanh toán qua thẻ không áp dụng cho Khách hàng mặc định" | "**Khách lẻ (mặc định) không thể thanh toán bằng thẻ**. Vui lòng **chọn khách hàng cụ thể để dùng thẻ**." |
| 32 | Khách chưa có ví thẻ | "Khách hàng chưa có thẻ" | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-01). |
| 33 | Số dư thẻ không đủ | "Số dư trong thẻ không đủ" | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-01). |
| 34 | Khách lẻ trả bằng điểm | "Thanh toán bằng điểm không áp dụng cho Khách hàng mặc định" | "**Khách lẻ (mặc định) không thể thanh toán bằng điểm**. Vui lòng **chọn khách hàng cụ thể để dùng điểm**." |
| 35 | Không tìm thấy ký hiệu hoá đơn (HTTP 500) | "Không tìm thấy ký hiệu hóa đơn" | **Nâng cấp thành Popup có nút điều hướng** (xem khối mẫu cuối mục FR-01) — cùng màn Cấu hình hoá đơn điện tử với STT 6, 7, 36. |
| 36 | Dải số ký hiệu cũ hết hạn, chưa có ký hiệu năm mới (HTTP 500) | "Dải số đã hết hạn. Bạn vui lòng cập nhật Cấu hình hóa đơn điện tử" | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-01). |
| 37 | Trùng khoá chống trùng hoặc mã CQT dùng lại trong 5 phút | "Mã cơ quan thuế đã tồn tại" | "**Mã cơ quan thuế này vừa được dùng cho một đơn khác trong 5 phút gần đây**. Vui lòng **thử lại sau ít phút**." |
| 38 | Năm trong mã CQT không khớp năm hiện tại (câu toast sai chính tả) | "Mã cơ quan **thế** không tồn tại" | "Mã cơ quan thuế không tồn tại do **năm trong mã không khớp năm hiện tại**. Vui lòng **sinh lại mã cơ quan thuế**." |
| 39 | Gộp đơn chỉ chọn 1 đơn | "Dữ liệu gửi lên không hợp lệ" | "**Cần chọn ít nhất 2 đơn hàng để gộp**. Vui lòng **chọn thêm đơn**." |
| 40 | Đơn trong danh sách gộp đã gộp trước đó | "Đơn hàng {0} đã được gộp, hiện không thể thay đổi" | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-01) thay vì chỉ báo chặn — đơn {0} đang bị khoá vì đã nằm trong một lần gộp khác, mà cách duy nhất để gỡ ra là Huỷ gộp (FR-07) trước. |
| 41 | Đơn trong danh sách gộp không còn ở trạng thái lưu tạm | "Trạng thái đơn hàng không hợp lệ" | "**Một trong các đơn được chọn không còn ở trạng thái lưu tạm** nên không thể gộp. Vui lòng **tải lại danh sách đơn và chọn lại**." |
| 42 | Thiếu/sai thông tin xe trên dòng hàng | "Số khung không được để trống" (và nhóm câu tương tự) | "**Thông tin xe (số khung/số máy/biển số...) đang để trống hoặc không hợp lệ**. Vui lòng **kiểm tra lại thông tin xe trên dòng hàng**." |
| 43 | Topping khai sai / sai món cha | "Danh sách sản phẩm bán kèm không hợp lệ" | "**Sản phẩm bán kèm (topping) đang khai không đúng với món chính**. Vui lòng **kiểm tra lại topping đã chọn cho từng sản phẩm**." |
| 44 | Chưa chọn topping bắt buộc (câu dịch thiếu tên sản phẩm) | "Sản phẩm  bắt buộc phải bán cùng sản phẩm bán kèm. Vui lòng kiểm tra lại" | "Sản phẩm **{0} bắt buộc phải chọn thêm sản phẩm bán kèm trước khi lưu đơn**. Vui lòng **kiểm tra lại**." |
| 45 | Đơn vị tính không khớp sản phẩm | "Danh sách đơn vị không hợp lệ" | "**Đơn vị tính đang chọn không khớp với sản phẩm**. Vui lòng **chọn lại đơn vị tính phù hợp**." |
| 46 | Voucher không khả dụng (chưa chạy/hết giờ/sai đối tượng) | "Voucher {0} không còn khả dụng" | "Voucher **{0} chưa thể áp dụng (chưa đến thời gian hiệu lực, ngoài khung giờ hoặc không đúng đối tượng)**. Vui lòng **kiểm tra lại điều kiện hoặc chọn voucher khác**." |
| 47 | Voucher hết hạn | "Voucher {0} đã hết hạn" | "Voucher **{0} đã hết hạn**. Vui lòng **chọn voucher khác**." |
| 48 | Bảng giá không tồn tại/hết hiệu lực | "Bảng giá không tồn tại" | "**Bảng giá áp dụng cho đơn này không còn tồn tại hoặc đã hết hiệu lực**. Vui lòng **chọn lại bảng giá**." |
| 49 | Kiểm tra song song quá thời gian cho phép hoặc lỗi bất thường | "Lỗi hệ thống" (HTTP 500) | "**Hệ thống xử lý quá thời gian cho phép** nên chưa thể hoàn tất tạo đơn. Vui lòng **thử lại; nếu vẫn lỗi, báo kỹ thuật kèm thời điểm thao tác**." |
| 50 | Sản phẩm/kho không tìm thấy hoặc combo thiếu thành phần | "Danh sách sản phẩm không hợp lệ" | "**Một số sản phẩm trong đơn không còn tồn tại trong kho, hoặc combo đang thiếu thành phần**. Vui lòng **kiểm tra lại danh sách sản phẩm**." |
| 51 | Sản phẩm theo dõi lô chưa chọn lô, hoặc lô không thuộc kho | "Vui lòng bổ sung lô hàng cho sản phẩm {0}" | Giữ nguyên — đã nêu đủ hướng xử lý. |
| 52 | Vượt tồn kho (theo đơn vị quy đổi, chưa tính giữ chỗ) | "Sản phẩm {0} vượt quá số lượng tồn kho" | "Sản phẩm **{0} vượt quá số lượng tồn kho**. Vui lòng **giảm số lượng hoặc kiểm tra lại tồn kho**." |
| 53 | Vượt tồn kho do bị giữ chỗ tạm bởi đơn khác | "Sản phẩm {0} vượt quá số lượng tồn kho" | "Sản phẩm {0} tạm thời không đủ vì **đang được giữ chỗ bởi một đơn hàng khác**. Vui lòng **thử lại sau hoặc giảm số lượng**." |
| 54 | Vượt tồn kho tính theo lô | "Sản phẩm [{0} - {1}]: Số lô [{2}] không đủ số lượng tồn kho" | "Sản phẩm {0} - {1}, **lô {2} không đủ số lượng tồn kho**. Vui lòng **chọn lô khác hoặc giảm số lượng**." |
| 55 | Hoá đơn bán hàng mang thuế suất > 0 (hoặc mẫu đặc biệt sai thuế suất) | "Thuế suất không hợp lệ" | "**Thuế suất khai báo không hợp lệ với loại hóa đơn này**. Vui lòng **kiểm tra lại thuế suất của sản phẩm**." |
| 56 | Mẫu hoá đơn đặc biệt có tiền thuế > 0 | "Tiền thuế không hợp lệ" | "**Mẫu hóa đơn đặc biệt này không được phép có tiền thuế lớn hơn 0**. Vui lòng **kiểm tra lại cấu hình thuế của sản phẩm**." |
| 57 | Hoá đơn một thuế suất, topping/KM lệch thuế suất đơn | "Thuế suất sản phẩm khác thuế suất đơn hàng" | "**Thuế suất của sản phẩm/topping không khớp với thuế suất chung của đơn hàng**. Vui lòng **kiểm tra lại thuế suất sản phẩm**." |
| 58 | Dòng đặc biệt sai tính chất hàng hoá | "Tính chất hàng hóa không hợp lệ" | "**Tính chất hàng hóa của dòng đặc biệt này không hợp lệ**. Vui lòng **kiểm tra lại cấu hình dòng hàng**." |
| 59 | Không phải HĐ bán hàng mà có dòng ghi chú giảm thuế | "Hóa đơn giá trị gia tăng không được phép có sản phẩm ghi chú" | "**Hóa đơn giá trị gia tăng không được phép có dòng ghi chú giảm thuế**. Vui lòng **xóa dòng ghi chú hoặc đổi loại hóa đơn**." |
| 60 | Giảm trừ thuế thiếu thuế suất/tiền/dòng ghi chú | "Thuế suất giảm trừ không được để trống" · "Tiền giảm trừ không được để trống" · "Không tìm thấy sản phẩm giảm trừ" | "Thông tin giảm trừ thuế chưa đầy đủ (**thiếu thuế suất, tiền giảm trừ hoặc sản phẩm giảm trừ**). Vui lòng **bổ sung đầy đủ trước khi lưu đơn**." |
| 61 | Dòng hàng có tiền thuế âm, không dùng giảm trừ riêng | "Sản phẩm {0} phải có tổng tiền thuế lớn hơn 0" | "Sản phẩm **{0} đang có tổng tiền thuế âm hoặc bằng 0**. Vui lòng **kiểm tra lại hoặc dùng dòng giảm trừ thuế riêng**." |
| 62 | Đặt tên tuỳ ý khi cấu hình tên động đang tắt | "Cấu hình tên động giảm giá hóa đơn không hợp lệ" | **Nâng cấp thành Popup có 2 nút hành động** (xem khối mẫu cuối mục FR-01). |
| 63 | Có giảm giá nhưng thiếu dòng chiết khấu | "Đơn hàng chưa có sản phẩm chiết khấu" | "**Đơn hàng có áp dụng giảm giá nhưng chưa có dòng chiết khấu tương ứng**. Vui lòng **kiểm tra lại cấu hình giảm giá**." |
| 64 | Phiếu đặt chỗ gắn với đơn đã bị xoá | "Phiếu đặt chỗ không tồn tại" | "**Phiếu đặt chỗ liên kết với đơn này đã bị xóa**. Vui lòng **kiểm tra lại hoặc tạo phiếu đặt chỗ mới**." |
| 65 | IMEI/serial trùng hoặc không hợp lệ | "Danh sách imei/serial không hợp lệ" · "Serial/IMEI không hợp lệ" | "**Số IMEI/Serial đang nhập bị trùng hoặc không hợp lệ**. Vui lòng **kiểm tra lại số IMEI/Serial của sản phẩm**." |
| 66 | Thành phần combo vượt tồn (theo số liệu giao diện gửi) | "Sản phẩm {0} vượt quá số lượng tồn kho" | "Thành phần **{0} trong combo vượt quá số lượng tồn kho**. Vui lòng **giảm số lượng combo hoặc kiểm tra lại tồn kho thành phần**." |
| 67 | Không dựng được thông tin sản phẩm cho dòng hàng | "Danh sách sản phẩm không hợp lệ" | "**Hệ thống không lấy được đầy đủ thông tin cho một số sản phẩm trong đơn**. Vui lòng **tải lại trang và thử lại**." |
| 68 | Mã phụ sản phẩm quá dài | "Mã sản phẩm 2 không được vượt quá 50 ký tự" | "**Mã sản phẩm phụ (mã 2) đang vượt quá 50 ký tự**. Vui lòng **rút ngắn mã sản phẩm**." |
| 69 | Lỗi ghi dữ liệu phụ/cấu hình phí dịch vụ (hiếm) | "DISCOUNT_INVOICE_CONTENT_INVALID" (mã thô) · "Thông cấu hình thuế suất đơn hàng không hợp lệ" | "**Có lỗi khi ghi nhận cấu hình thuế/giảm giá cho đơn hàng**. Vui lòng **thử lại hoặc báo kỹ thuật kèm mã đơn**." |
| 70 | Bản ghi chống trùng ở DB đã tồn tại (lớp chặn trùng thứ hai) | "Yêu cầu tạo đơn hàng bị trùng lặp" | "**Đơn hàng này đã được tạo trước đó, có thể do bấm lưu nhiều lần**. Vui lòng **kiểm tra lại danh sách đơn trước khi tạo lại**." |
| 71 | Bếp đã trả món, sửa đơn giảm/xoá món đó | "Không thể hủy món đã cung ứng" | "**Món này đã được bếp cung ứng (trả món)** nên không thể hủy hoặc giảm số lượng. Vui lòng **liên hệ quản lý nếu cần điều chỉnh**." |
| 72 | Không tìm thấy hoá đơn gốc để gắn | "Không tìm thấy hoá đơn" | "**Không tìm thấy hóa đơn gốc để gắn vào đơn hàng này**. Vui lòng **kiểm tra lại hóa đơn hoặc liên hệ CSKH**." |
| 73 | Lỗi không phải lỗi nghiệp vụ (bất kỳ tầng nào) | "EXCEPTION_ERROR" (HTTP 417) | "**Có lỗi hệ thống khi xử lý đơn hàng**. Vui lòng **thử lại; nếu vẫn lỗi, báo kỹ thuật kèm mã đơn và thời điểm thao tác**." |
| 74 | Id công ty để trống | "Id công ty không được bỏ trống" | "**Có lỗi khi gửi dữ liệu tạo đơn (thiếu thông tin công ty)**. Vui lòng **thử lại hoặc báo kỹ thuật**." |
| 75 | Id khách hàng để trống/< 1 | "Id khách hàng không được để trống" | "**Có lỗi khi gửi thông tin khách hàng**. Vui lòng **chọn lại khách hàng rồi thử lại**." |
| 76 | Ngày tạo đơn để trống | "Ngày tạo không được để trống" | "**Thiếu ngày tạo đơn**. Vui lòng **kiểm tra lại đồng hồ hệ thống và thử lại, hoặc báo kỹ thuật nếu còn lỗi**." |
| 77 | Kiểu giao đơn để trống hoặc ngoài 1–8 | "Kiểu giao đơn không hợp lệ" | "**Loại hình giao dịch của đơn hàng không hợp lệ**. Vui lòng **thử lại hoặc báo kỹ thuật**." |
| 78 | Số lượng để trống/âm | "Số lượng phải lớn hơn 0" | "**Số lượng sản phẩm phải lớn hơn 0**. Vui lòng **kiểm tra lại số lượng đã nhập**." |
| 79 | Tổng tiền/thành tiền sai định dạng | "Tổng tiền không được để trống" · "Thành tiền phải lớn hơn hoặc bằng 0" | "**Tổng tiền hoặc thành tiền của đơn hàng không hợp lệ**. Vui lòng **kiểm tra lại số tiền đã nhập**." |
| 80 | Tổng tiền trước thuế để trống | "Tổng tiền trước thuế không được bỏ trống" | "**Thiếu tổng tiền trước thuế của đơn hàng**. Vui lòng **kiểm tra lại thông tin đơn trước khi lưu**." |
| 81 | Thuế suất để trống | "Thuế suất không được để trống" | "**Thiếu thuế suất áp dụng cho đơn hàng**. Vui lòng **kiểm tra lại thuế suất sản phẩm/đơn hàng**." |
| 82 | Trạng thái đơn để trống/ngoài 0–1 | "Trạng thái đơn hàng không hợp lệ" | "**Trạng thái đơn hàng không hợp lệ**. Vui lòng **thử lại hoặc báo kỹ thuật nếu còn lỗi**." |
| 83 | Diễn giải quá 512 ký tự | "Diễn giải vượt quá độ dài cho phép" | "**Nội dung diễn giải vượt quá 512 ký tự cho phép**. Vui lòng **rút ngắn nội dung**." |
| 84 | Tên người mua quá 100 ký tự | "Tên người mua không được vượt quá 100 ký tự" | Giữ nguyên — đã đủ rõ nghĩa và ngắn gọn. |
| 85 | Danh sách sản phẩm để trống | "Danh sách sản phẩm không được bỏ trống" | "Đơn hàng chưa có sản phẩm nào. Vui lòng **thêm sản phẩm trước khi lưu đơn**." |
| 86 | Thiếu id/tên/mã/đơn giá/loại/kho của dòng sản phẩm | "Id sản phẩm không được để trống" · "Tên sản phẩm không được để trống" · "Mã sản phẩm không được để trống" · "Đơn giá không được để trống" · "Loại sản phẩm không được bỏ trống" · "Id Kho hàng trống" | "**Dòng sản phẩm đang thiếu thông tin bắt buộc (tên/mã/đơn giá/loại/kho)**. Vui lòng **kiểm tra lại thông tin sản phẩm trước khi lưu đơn**." |
| 87 | Số tiền thanh toán/thẻ vượt độ dài số | "Số tiền chỉ được phép tối đa 15 số nguyên và 6 số thập phân" | Giữ nguyên — đã đủ rõ nghĩa và ngắn gọn. |
| 88 | Tên phương thức thanh toán mới quá 50 ký tự | "Tên phương thức thanh toán không được vượt quá 50 ký tự" | Giữ nguyên — đã đủ rõ nghĩa và ngắn gọn. |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-01)

Chỗ dưới đây có sẵn một tính năng khác đã tài liệu hoá (Huỷ gộp — FR-07) giải quyết đúng việc đang bị chặn, nên thay vì chỉ báo "không làm được" thì bật popup cho người dùng bấm thẳng hành động đó (theo mẫu ảnh người dùng gửi: tiêu đề "Thông báo", mô tả ngắn, 1-2 nút hành động cụ thể thay vì chỉ có "Đóng").

**STT 40 — Đơn trong danh sách gộp đã gộp trước đó**
- Tiêu đề: "Thông báo"
- Nội dung: "**Đơn hàng {0} đã được gộp vào một đơn khác** nên chưa thể gộp tiếp."
- Nút hành động: **"Huỷ gộp đơn {0}"** (mở thẳng thao tác Huỷ gộp của FR-07 cho đơn đó)
- Nút phụ: "Bỏ chọn đơn này" (loại đơn {0} khỏi danh sách đang gộp, tiếp tục với các đơn còn lại)

*(Lưu ý: "Bỏ chọn đơn này" là hành động trong cùng màn hình chọn đơn để gộp, không phải gọi API mới — chỉ cần xác nhận với Dev/UX là màn hình chọn đơn có hỗ trợ bỏ chọn từng dòng.)*

**STT 9 — Nhật ký bơm xăng đã gắn đơn khác**
- Tiêu đề: "Thông báo"
- Nội dung: "Nhật ký bơm này **đã được dùng để tạo một đơn hàng khác**."
- Nút hành động: **"Xem đơn đã tạo từ nhật ký này"** (mở đúng đơn đang gắn log đó để kiểm tra/sửa tiếp)
- Nút phụ: "Chọn nhật ký khác" (quay lại danh sách nhật ký bơm để chọn log chưa dùng)

**STT 26 — Có tiền voucher mà cửa hàng chưa bật cấu hình áp dụng voucher**
- Tiêu đề: "Thông báo"
- Nội dung: "Cửa hàng **chưa bật tính năng sử dụng voucher** nên không thể áp voucher cho đơn này."
- Nút hành động: **"Bỏ voucher khỏi đơn"** (xoá voucher đang áp, tiếp tục thanh toán không voucher)
- Nút phụ: "Mở cấu hình voucher" (chỉ hiện nếu người dùng có quyền cấu hình; nếu không có quyền thì chỉ hiện nút đầu kèm câu "Liên hệ quản trị để bật cấu hình nếu cần dùng voucher")

**STT 32 — Khách hàng chưa có ví thẻ nhưng đơn có tiền trả bằng thẻ**
- Tiêu đề: "Thông báo"
- Nội dung: "Khách hàng này **chưa có thẻ thành viên** nên chưa thể thanh toán bằng thẻ."
- Nút hành động: **"Tạo thẻ cho khách"** (mở màn tạo thẻ thành viên ngay cho khách đang chọn)
- Nút phụ: "Bỏ tiền thẻ khỏi thanh toán" (chuyển phần tiền đó sang phương thức khác, giữ nguyên các dòng còn lại của đơn)

**STT 33 — Số dư trong thẻ không đủ**
- Tiêu đề: "Thông báo"
- Nội dung: "**Số dư trong thẻ của khách không đủ để thanh toán số tiền này**."
- Nút hành động: **"Nạp thêm tiền vào thẻ"** (mở màn nạp tiền cho đúng thẻ đang dùng)
- Nút phụ: "Đổi phương thức thanh toán khác" (giảm/bỏ phần trả bằng thẻ, chuyển sang tiền mặt/chuyển khoản...)

**STT 36 — Dải số ký hiệu hoá đơn cũ hết hạn, chưa có ký hiệu năm mới**
- Tiêu đề: "Thông báo"
- Nội dung: "**Dải số hoá đơn của năm cũ đã hết hạn và chưa có dải số năm mới** nên chưa thể hoàn thành đơn. Hay gặp vào đầu năm mới."
- Nút hành động: **"Mở Cấu hình hoá đơn điện tử"** (đi thẳng tới màn đăng ký/chọn ký hiệu hoá đơn năm mới)
- Nút phụ: "Đóng"

**STT 6, 7 & 35 — Thiếu/sai thông tin kết nối hoặc ký hiệu hoá đơn điện tử**
- Tiêu đề: "Thông báo"
- Nội dung: "Chưa thể lập hoá đơn điện tử vì **thông tin cấu hình hoá đơn chưa đầy đủ hoặc chưa đúng ({0} — mẫu số/ký hiệu/thông tin kết nối tuỳ trường hợp)**."
- Nút hành động: **"Mở Cấu hình hoá đơn điện tử"** (đi thẳng tới màn cấu hình để bổ sung/sửa thông tin đang thiếu)
- Nút phụ: "Đóng"

*(Gộp chung 1 khối mẫu cho 3 trường hợp vì cùng nguyên nhân gốc — thiếu/sai cấu hình hoá đơn điện tử — và cùng trỏ về một màn cấu hình; **cần xác nhận** placeholder {0} đủ để phân biệt rõ 3 tình huống trong cùng một mẫu popup.)*

**STT 62 — Đặt tên tuỳ ý cho giảm giá hoá đơn khi cấu hình tên động đang tắt**
- Tiêu đề: "Thông báo"
- Nội dung: "**Cửa hàng chưa bật cấu hình cho phép đặt tên tùy ý cho giảm giá hoá đơn**."
- Nút hành động: **"Dùng tên giảm giá mặc định"** (bỏ tên tuỳ ý vừa nhập, tiếp tục lưu đơn với tên mặc định của hệ thống)
- Nút phụ: "Mở cấu hình tên động" (chỉ hiện nếu người dùng có quyền cấu hình; nếu không có quyền thì chỉ hiện nút đầu kèm câu "Liên hệ quản trị để bật cấu hình nếu cần đặt tên tuỳ ý")

## FR-02 — Tạo đơn hàng theo loại hình kinh doanh đặc thù

| STT | Loại hình | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Xăng dầu | Log bơm đã gắn vào một đơn khác (đơn tạo mới từ log, không phải sửa đơn, không phải đơn thay thế) | Nguồn không cung cấp nguyên văn — chỉ có mã lỗi hệ thống báo log đã gắn đơn khác | "Log bơm này đã được dùng cho **một đơn hàng khác**. Vui lòng **chọn lại log bơm hoặc kiểm tra đơn đã tạo từ log đó**." |
| 2 | Lưu trú | Hai dòng phòng trùng phòng và trùng khung giờ (cùng đơn hoặc với đơn khác đang mở) | Nguồn không cung cấp nguyên văn — ghi chú nội bộ "nêu rõ phòng và khung giờ" | "Phòng {tên phòng} **đã được đặt trong khung giờ {khung giờ} ở một đơn khác**. Vui lòng **chọn phòng khác hoặc đổi khung giờ**." |
| 3 | Lưu trú | Thiếu giờ nhận phòng khi tạo đơn | Nguồn không cung cấp nguyên văn — mã lỗi hệ thống báo bắt buộc có giờ nhận phòng | "Không thể tạo đơn do **thiếu giờ nhận phòng**. Vui lòng **nhập giờ nhận phòng**." |
| 4 | Lưu trú (phiếu đặt phòng) | Giờ trả không sau giờ nhận khi đặt phòng | Nguồn không cung cấp nguyên văn — mã lỗi hệ thống báo giờ trả phải sau giờ nhận | "Giờ trả phòng phải **sau giờ nhận phòng**. Vui lòng **kiểm tra lại giờ nhận/trả**." |
| 5 | Ăn uống | Đơn bán tại chỗ chưa chọn bàn | Nguồn không cung cấp nguyên văn cố định — tên gọi trong thông báo thay đổi theo cấu hình hiển thị của cửa hàng (bàn / phòng / khu vực) | "Vui lòng **chọn {tên khu vực theo cấu hình}** trước khi tạo đơn bán tại chỗ." (placeholder tự thay bằng "bàn" / "phòng" / "khu vực" theo cấu hình cửa hàng — dùng chung 1 câu cho cả 3 trường hợp) |
| 6 | Vàng bạc | Loại hình Vàng bạc, bật cấu hình tính tiền công, tổng tiền công khác 0 | "Tiền công" (nhãn hiển thị trên hoá đơn, không phải thông báo lỗi) | Giữ nguyên "Tiền công" — tên nhãn đã rõ nghĩa với người dùng ngành vàng bạc, không cần đổi. Không áp khung 3 câu hỏi vì đây là nhãn hiển thị, không phải toast/popup lỗi. |
| 7 | Spa và thẩm mỹ | Không tìm được dòng cha khớp cho một gói liệu trình | Không có thông báo nào hiển thị cho người dùng | **Đề xuất THÊM cảnh báo** (hiện đang im lặng): "Một số liệu trình trong gói {tên gói} **không khớp dữ liệu và đã bị bỏ qua**. Đơn vẫn được lưu." — lý do: dữ liệu bị mất âm thầm, dễ khiến nhân viên tưởng đơn đã lưu đủ liệu trình, gây sai sót khi phục vụ khách. |
| 8 | Vận tải và xe | Gửi số khung/số máy nhưng dòng hàng không được đánh dấu tính chất "loại hình vận chuyển" | Không có thông báo nào hiển thị cho người dùng | **Đề xuất THÊM cảnh báo** (hiện đang im lặng): "Số khung/số máy không được lưu vì **dòng hàng này chưa được đánh dấu là hàng vận chuyển**. Vui lòng **kiểm tra lại cấu hình dòng hàng**." — lý do: người dùng đã nhập nhưng dữ liệu bị âm thầm loại bỏ, dễ phát sinh khiếu nại về sau. |
| 9 | Ăn uống | Không đọc được file cấu hình số nghị quyết cho sản phẩm ghi chú giảm trừ thuế | Ghi log kỹ thuật nội bộ, không phải thông báo hiển thị cho người dùng | Không áp dụng — lỗi kỹ thuật nội bộ, không hiển thị UI. |

## FR-03 — Vòng đời đơn giao hàng

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- |
| 1 | Hãng vận chuyển từ chối cấp mã vận đơn khi tạo đơn giao hàng | Nguồn không cung cấp nguyên văn — chỉ mô tả hành vi "trả lỗi ngay, đơn giữ nguyên trạng thái chưa hoàn thành" | **Nâng cấp thành Popup có 2 nút hành động** (xem khối mẫu bên dưới) — hệ thống hỗ trợ ≥2 hãng vận chuyển (BR-ban-hang-03-006) nên có 2 lựa chọn thật sự, không chỉ là "thử lại" chung chung. |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-03)

**STT 1 — Hãng vận chuyển từ chối cấp mã vận đơn**
- Tiêu đề: "Thông báo"
- Nội dung: "Không tạo được vận đơn do **hãng vận chuyển từ chối cấp mã**. Đơn hàng vẫn được giữ nguyên, chưa mất dữ liệu."
- Nút hành động: **"Thử lại"** (gọi lại đúng hãng vận chuyển vừa chọn)
- Nút hành động: **"Đổi hãng vận chuyển khác"** (chọn hãng còn lại trong 2 hãng hệ thống hỗ trợ)

## FR-04 — Thay thế đơn hàng

| STT | Chặng | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 1 | 1 | Liệu trình đơn cũ đã dùng ít nhất 1 buổi | (không nêu câu cụ thể — mã lỗi CANNOT_REPLACE_BILL_WITH_USED_TREATMENT) | "Không thể thay thế đơn hàng này vì **liệu trình đã được sử dụng (ít nhất 1 buổi)**. Vui lòng **chọn đơn hàng khác để thay thế**." |
| 2 | 1 | Không tìm thấy đơn cũ theo id + công ty | (không nêu câu cụ thể — mã lỗi BILL_NOT_FOUND) | "Không tìm thấy đơn hàng cần thay thế. Vui lòng **tải lại trang và thử lại**." |
| 3 | 1 | Hoá đơn lần thay thế/trả hàng gần nhất là hoá đơn tích hợp thuế | (không nêu câu cụ thể — mã lỗi CANNOT_REPLACE_TAX_INTEGRATION) | "Không thể thay thế đơn hàng vì **hoá đơn gần nhất đã tích hợp với cơ quan thuế**. Vui lòng **liên hệ bộ phận kế toán để xử lý trước khi thay thế**." |
| 4 | 1 | Hoá đơn lần thay thế/trả hàng gần nhất đã phát hành và đang chờ thuế kiểm tra | (không nêu câu cụ thể — mã lỗi BILL_CANNOT_REPLACE) | "Không thể thay thế đơn hàng vì **hoá đơn đã phát hành và đang chờ cơ quan thuế kiểm tra**. Vui lòng **đợi kiểm tra hoàn tất rồi thử lại**." |
| 5 | 1 | Đơn cũ không ở trạng thái Đã hoàn thành (1) hoặc Thay thế (6) | (không nêu câu cụ thể — mã lỗi BILL_STATUS_INVALID) | "Không thể thay thế đơn hàng vì **chỉ áp dụng cho đơn ở trạng thái Đã hoàn thành hoặc Đã thay thế**. Vui lòng **kiểm tra lại trạng thái đơn hàng**." |
| 6 | 1 | Vận đơn GoShip của đơn cũ đang giao/đã giao mà thông tin giao hàng thay đổi | (không nêu câu cụ thể — mã lỗi GOSHIP_RETURN_STATUS_INVALID) | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-04). |
| 7 | 1 | Vi phạm luật tạo đơn (tồn kho, khách hàng, thanh toán…) khi tạo đơn mới | (không nêu câu cụ thể — dùng chung mã lỗi của chức năng tạo đơn) | Dùng nguyên câu thông báo lỗi tương ứng đã đề xuất ở FR-01 (theo đúng lỗi cụ thể: tồn kho/khách hàng/thanh toán…) — không tạo câu riêng cho FR-04 để tránh lệch nghĩa với màn tạo đơn gốc. |
| 8 | 1 | Tạo vận đơn GoShip mới cho đơn thay thế thất bại | (không nêu câu cụ thể — mã lỗi CREATE_DELIVERY_ORDER_FAILED hoặc lý do GoShip trả về) | "Tạo đơn thay thế thất bại vì **không tạo được vận đơn giao hàng**. Toàn bộ thao tác đã được huỷ, thông tin vừa nhập chưa bị mất — vui lòng **kiểm tra lại thông tin giao hàng và thử lại**." |
| 9 | 1 | Tạo đơn thay thế thành công | (không nêu câu cụ thể — trả mã thành công kèm id đơn mới) | "Tạo đơn thay thế thành công. Đơn hàng cũ sẽ chuyển sang trạng thái Bị thay thế khi hệ thống xử lý xong." |
| 10 | 2 | Đơn mới đã có hoá đơn khi job chạy | (không nêu câu cụ thể — "INVOICE_EXISTS") | Không áp dụng — lỗi nội bộ/kỹ thuật, không hiển thị cho người dùng cuối (chỉ ghi log để Dev tra cứu). |
| 11 | 2 | Đơn cũ (tham chiếu) chưa có hoá đơn khi job chạy | (không nêu câu cụ thể — "INVOICE_OLD_EXISTS") | Không áp dụng — lỗi nội bộ/kỹ thuật, không hiển thị cho người dùng cuối (chỉ ghi log để Dev tra cứu). |
| 12 | 3 | Mã băm liên service không khớp cửa sổ thời gian hợp lệ | (không nêu câu cụ thể — mã lỗi HASH_INCORRECT_CODE) | Không áp dụng — lỗi nội bộ/kỹ thuật, không hiển thị cho người dùng cuối (chỉ ghi log để Dev tra cứu). |
| 13 | 3 | Hoá đơn đang được một request khác xử lý (khoá chưa nhả) | (không nêu câu cụ thể — mã lỗi BILL_COMPLETE_REPLACE_PROCESSING) | Không áp dụng — lỗi nội bộ/kỹ thuật, không hiển thị cho người dùng cuối (chỉ ghi log để Dev tra cứu). |
| 14 | 3 | Chặng 3 xử lý xong, đơn cũ chuyển Bị thay thế | "Thay thế đơn hàng {mã đơn cũ} bằng đơn hàng {mã đơn mới}" | "Đơn hàng {mã đơn cũ} đã được thay thế bằng đơn hàng {mã đơn mới} (do **giao hàng không thành công**)." |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-04)

**STT 6 — Vận đơn GoShip của đơn cũ đang giao/đã giao mà thông tin giao hàng thay đổi**
- Tiêu đề: "Thông báo"
- Nội dung: "Không thể thay thế đơn vì **vận đơn hiện đang giao hoặc đã giao, trong khi thông tin giao hàng mới lại khác**."
- Nút hành động: **"Xem trạng thái vận đơn"** (mở chi tiết vòng đời giao hàng của đơn — FR-03 — để biết khi nào vận đơn hoàn tất)
- Nút phụ: "Đóng"

*(Yếu hơn các khối khác vì chưa xác nhận được việc "đợi vận đơn hoàn tất" có mất bao lâu và người dùng có cần làm gì thêm ngoài chờ hay không — cần hỏi PO/Dev.)*

## FR-05 — Huỷ đơn hàng

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- |
| 1 | Đơn không tồn tại / không thuộc công ty đang đăng nhập (mọi API huỷ đơn lẻ) | (không nêu câu cụ thể — mã lỗi: BILL_NOT_EXIST) | "Không tìm thấy đơn hàng này trong hệ thống. Vui lòng **kiểm tra lại mã đơn hoặc công ty đang đăng nhập**." |
| 2 | Huỷ đơn chưa hoàn thành: mã đơn gửi lên không khớp mã đơn lưu trên hệ thống | (không nêu câu cụ thể) | "Huỷ đơn chưa thành công do **mã đơn không khớp dữ liệu hệ thống**. Vui lòng **tải lại trang và thực hiện huỷ lại**." [cần Dev sửa để hiển thị đúng khi code được fix — hiện hệ thống đang trả cờ thành công giả] |
| 3 | Huỷ đơn chưa hoàn thành: đơn đã hoàn thành hoặc đã huỷ | (không nêu câu cụ thể — mã lỗi: BILL_NOT_CANCEL) | "Không thể huỷ vì **đơn hàng đã hoàn thành hoặc đã được huỷ trước đó**." |
| 4 | Huỷ đơn chưa hoàn thành: đơn đã bị gộp vào đơn khác | (không nêu câu cụ thể — mã lỗi: BILL_ALREADY_MERGE) | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-05) — đường duy nhất để huỷ được đơn này là Huỷ gộp (FR-07) trước. |
| 5 | Huỷ đơn chưa hoàn thành: có món đã trả cho khách (bật bếp) | (không nêu câu cụ thể — mã lỗi: BILL_NOT_CANCEL) | "Không thể huỷ vì **đơn đã có món được trả cho khách**. Vui lòng **xử lý hoàn/đổi món theo quy trình thủ công**." |
| 6 | Huỷ đơn đã hoàn thành: liệu trình của đơn đã được sử dụng | (không nêu câu cụ thể — mã lỗi: CANNOT_CANCEL_BILL_WITH_USED_TREATMENT) | "Không thể huỷ đơn vì **phiếu liệu trình đi kèm đã được khách sử dụng**. Vui lòng **xử lý liệu trình trước khi huỷ đơn**." |
| 7 | Dịch vụ hoá đơn gọi huỷ: thiếu/sai mã băm xác thực | (không nêu câu cụ thể — mã lỗi: HASH_CODE_NOT_NULL / HASH_INCORRECT_CODE) | "Yêu cầu huỷ đơn không hợp lệ do **thiếu hoặc sai mã xác thực**. Vui lòng **liên hệ bộ phận kỹ thuật kiểm tra lại tích hợp**." |
| 8 | Huỷ đơn đã hoàn thành: đơn không ở trạng thái cho phép (khác Đã hoàn thành/Bị thay thế/Thay thế) | (không nêu câu cụ thể — mã lỗi: BILL_NOT_EXIST) | "Không thể huỷ vì **đơn hàng hiện không ở trạng thái cho phép huỷ**. Vui lòng **kiểm tra lại trạng thái đơn**." |
| 9 | Huỷ đơn đã hoàn thành: đã có yêu cầu huỷ khác trong 3 phút gần nhất | (không nêu câu cụ thể — mã lỗi: BILL_NOT_EXIST) | "Đơn hàng đang được xử lý huỷ bởi một yêu cầu khác. Vui lòng **đợi ít phút rồi kiểm tra lại trạng thái đơn trước khi thao tác tiếp**." |
| 10 | Huỷ đơn đã hoàn thành: phiếu bảo hành phát sinh từ đơn đã được sử dụng | (không nêu câu cụ thể — mã lỗi kèm tên sản phẩm: WARRANTY_TICKET_USED: <tên sản phẩm>) | "Không thể huỷ đơn vì **phiếu bảo hành của sản phẩm {0} đã được sử dụng**. Vui lòng **xử lý phiếu bảo hành trước khi huỷ đơn**." |
| 11 | Huỷ đơn đã hoàn thành: hoá đơn thay thế/bị thay thế liên quan đang chờ kiểm tra thuế | (không nêu câu cụ thể — mã lỗi: BILL_NOT_CANCEL) | "Không thể huỷ vì **hoá đơn liên quan (thay thế/bị thay thế) đang chờ kiểm tra thuế**. Vui lòng **thử lại sau khi có kết quả kiểm tra**." |
| 12 | Huỷ đơn đã hoàn thành: hàng theo lô chưa phân bổ đủ số lượng | (không nêu câu cụ thể — mã lỗi: ERROR_BATCH_REQUIRED_ALLOCATION) | "Không thể huỷ vì **hàng theo lô trong đơn chưa được phân bổ đủ số lượng**. Vui lòng **phân bổ lại lô hàng rồi thử huỷ lại**." |
| 13 | Vận đơn đang ở trạng thái không cho phép huỷ | (không nêu câu cụ thể — mã lỗi: DELIVERY_CANCEL_STATUS_INVALID) | "Không thể huỷ vì **vận đơn hiện đang ở trạng thái không cho phép huỷ**. Vui lòng **kiểm tra trạng thái vận chuyển trước khi thử lại**." |
| 14 | Hoá đơn đã phát hành và hợp lệ về thuế (nhà cung cấp EasyInvoice) | (không nêu câu cụ thể — mã lỗi: CANCEL_BILL_INVOICE_VALID_NOT_ALLOWED) | **Nâng cấp thành Popup có 2 nút hành động** (xem khối mẫu cuối mục FR-05) — hoá đơn đã chốt với cơ quan thuế nên không thể huỷ xoá, nhưng FR-04 (Thay thế đơn) và FR-08 (Trả hàng) đều là đường chính thức để xử lý tiếp. |
| 15 | Hoá đơn đã phát hành, trạng thái thuế khác (nhà cung cấp EasyInvoice) | (không nêu câu cụ thể — mã lỗi: CANCEL_BILL_INVOICE_PUBLISHED_NOT_ALLOWED) | "Không thể huỷ vì **hoá đơn điện tử đã được phát hành**. Vui lòng **kiểm tra trạng thái hoá đơn trên hệ thống thuế trước khi xử lý tiếp**." (giữ dạng toast — trạng thái thuế đang "chưa rõ" (không hợp lệ/không hợp lệ), nguồn chưa xác nhận Thay thế/Trả hàng có áp dụng được ngay cho ca này hay phải chờ, nên không gộp vào popup 2 nút như STT 14/16 để tránh đề xuất sai) |
| 16 | Hoá đơn đã phát hành (mọi trạng thái thuế), nhà cung cấp VTE/NGP | (không nêu câu cụ thể — mã lỗi: CANCEL_BILL_INVOICE_VALID_NOT_ALLOWED) | **Nâng cấp thành Popup có 2 nút hành động** (xem khối mẫu cuối mục FR-05) — cùng tình huống với STT 14, chỉ khác nhà cung cấp hoá đơn. |
| 17 | Gọi EasyInvoice kiểm tra hoá đơn bị lỗi xác thực (401) | (không nêu câu cụ thể — mã lỗi: CANCEL_BILL_CHECK_INVOICE_UNAUTHORIZED) | **Nâng cấp thành Popup có nút điều hướng** (xem khối mẫu cuối mục FR-05) — cùng màn Cấu hình hoá đơn điện tử với STT 18. |
| 18 | Gọi EasyInvoice lỗi khác/thiếu cấu hình | (không nêu câu cụ thể — mã lỗi: CANCEL_BILL_CHECK_INVOICE_FAILED) | **Nâng cấp thành Popup có nút điều hướng** (xem khối mẫu cuối mục FR-05) — cùng màn Cấu hình hoá đơn điện tử với STT 17. |
| 19 | Dịch vụ hoá đơn gọi huỷ: hoá đơn đang kiểm tra thuế hoặc chưa có kết quả mà đã có số hoá đơn | (không nêu câu cụ thể — mã lỗi: CANCEL_BILL_INVALID) | "Không thể huỷ vì **hoá đơn đang trong quá trình kiểm tra thuế**. Vui lòng **đợi có kết quả rồi thử lại**." |
| 20 | Cửa hàng xăng dầu: nguồn tiền hoàn không hợp lệ | (không nêu câu cụ thể — mã lỗi: PAYMENT_SOURCE_NOT_FOUND) | "Không thể huỷ vì **nguồn tiền hoàn lại không hợp lệ**. Vui lòng **chọn lại nguồn tiền hoàn rồi thử lại**." |
| 21 | Huỷ hàng loạt: danh sách đơn sau khi lọc vượt quá 50 đơn | (không nêu câu cụ thể — mã lỗi: NUMBER_OF_INVOICES_EXCEEDS_THE_ALLOWED) | "Không thể huỷ vì **danh sách vượt quá 50 đơn cho phép mỗi lần**. Vui lòng **chia nhỏ danh sách và thử lại**." |
| 22 | Huỷ hàng loạt: lỗi xác thực hoặc lỗi khác ở bước đầu xử lý | (không nêu câu cụ thể — mã lỗi gộp chung: CANCEL_LIST_BILL_FAIL) | "Không thể huỷ các đơn đã chọn do **lỗi xử lý ban đầu**. Vui lòng **thử lại**; nếu vẫn lỗi, **liên hệ hỗ trợ kỹ thuật**." |
| 23 | Huỷ hàng loạt: một đơn trong danh sách đang có yêu cầu huỷ khác xử lý trong 5 phút | (không nêu câu cụ thể — mã lỗi: BILL_CANCEL_PROCESSING) | "Không thể huỷ cả lô vì **có đơn đang được xử lý huỷ bởi yêu cầu khác**. Vui lòng **đợi ít phút rồi thử huỷ lại cả lô**." |
| 24 | Huỷ hàng loạt: hoá đơn của đơn ở trạng thái thuế chưa có kết quả/đang kiểm tra/không hợp lệ | (không nêu câu cụ thể — mã lỗi: COMPLETED_ORDER_INVALID_INVOICE_STATUS) | "Đơn {mã đơn} không được huỷ vì **hoá đơn đang chờ hoặc không hợp lệ về thuế**. Các đơn còn lại trong danh sách vẫn được xử lý huỷ bình thường." |
| 25 | Huỷ hàng loạt: hoá đơn của đơn đang ở trạng thái nháp | (không nêu câu cụ thể — mã lỗi: INVOICE_JUST_CREATED) | "Đơn {mã đơn} không được huỷ vì **hoá đơn vẫn đang ở trạng thái nháp**. Vui lòng **hoàn tất hoặc xoá hoá đơn nháp trước khi huỷ**." |
| 26 | Huỷ hàng loạt: hoá đơn của đơn đã phát hành và hợp lệ về thuế | (không nêu câu cụ thể — mã lỗi: COMPLETED_ORDER_AND_PULISHED_INVOICE) | "Đơn {mã đơn} không được huỷ vì **hoá đơn điện tử đã phát hành và hợp lệ về thuế**. Vui lòng **lập hoá đơn điều chỉnh/thay thế thay vì huỷ**." |
| 27 | Huỷ đơn đã hoàn thành: giao dịch hoàn tác gặp lỗi ở bước cuối | (không nêu câu cụ thể — người dùng chỉ nhận lỗi hệ thống chung chung) | "Huỷ đơn không thành công do **lỗi hệ thống trong quá trình xử lý**. Vui lòng **thử lại sau**; nếu vẫn lỗi, **liên hệ hỗ trợ kỹ thuật để kiểm tra trạng thái đơn**." |
| 28 | Huỷ theo danh sách id: cơ chế khoá khiến không đơn nào thực sự được huỷ | (không nêu câu cụ thể — hệ thống trả kết quả rỗng, không báo lỗi) | "Huỷ đơn không thành công, chưa có đơn nào trong danh sách được huỷ. Vui lòng **thử huỷ lại hoặc liên hệ hỗ trợ nếu lỗi tiếp diễn**." [cần Dev sửa lỗi khoá nội bộ trước, đây chỉ là câu đề xuất khi lỗi còn tồn tại] |
| 29 | Huỷ đơn thành công (mọi API) | (không nêu câu cụ thể hiển thị trên màn hình — chỉ có mã kết quả thành công nội bộ) | "Huỷ đơn hàng thành công." |
| 30 | Dịch vụ hoá đơn gọi huỷ một đơn thành công (thông báo nội bộ gửi cho người tạo đơn) | "Hệ thống đã huỷ đơn hàng {mã đơn} thành công {thông tin bổ sung}" | "Đơn hàng {mã đơn} đã được huỷ thành công theo yêu cầu từ dịch vụ hoá đơn. {thông tin bổ sung}" |
| 31 | Trước khi gọi API huỷ đơn (popup xác nhận) [ASSUMPTION] | (nguồn không mô tả câu chữ popup xác nhận cụ thể — chỉ suy ra từ việc có trường lý do huỷ được lưu lại) | "Huỷ đơn {mã đơn}? Thao tác này sẽ hoàn lại tồn kho và tiền đã thu (nếu có), không thể khôi phục sau khi xác nhận." |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-05)

Hai nhóm dưới đây đang chặn thao tác huỷ, nhưng hệ thống đã có sẵn tính năng khác (đã tài liệu hoá ở FR khác) giải quyết đúng nhu cầu thật của người dùng — nên gợi ý thẳng hành động thay vì chỉ báo "không làm được", theo đúng tinh thần ảnh mẫu người dùng gửi (popup "Thông báo", mô tả ngắn, các nút là hành động thay thế cụ thể).

**STT 4 — Đơn đã bị gộp vào đơn khác (huỷ đơn chưa hoàn thành)**
- Tiêu đề: "Thông báo"
- Nội dung: "**Đơn hàng này đã được gộp vào một đơn khác** nên chưa thể huỷ trực tiếp."
- Nút hành động: **"Huỷ gộp đơn này"** (mở thao tác Huỷ gộp của FR-07; sau khi huỷ gộp xong đơn trở lại Chưa hoàn thành và huỷ được bình thường)
- Nút phụ: "Xem đơn gộp" (mở đơn mới đã gộp để kiểm tra trước khi quyết định)

**STT 14 & 16 — Hoá đơn điện tử đã phát hành và hợp lệ về thuế (huỷ đơn đã hoàn thành)**
- Tiêu đề: "Thông báo"
- Nội dung: "Không thể huỷ vì **hoá đơn điện tử đã phát hành và hợp lệ về thuế**. Có thể xử lý đơn này bằng một trong hai cách sau:"
- Nút hành động: **"Thay thế đơn"** (mở FR-04 — tạo đơn mới thay cho đơn này, đơn cũ sẽ tự chuyển Bị thay thế sau khi hoá đơn thay thế phát hành xong)
- Nút hành động: **"Trả hàng"** (mở FR-08 — lập phiếu trả một phần hoặc toàn bộ hàng của đơn này mà không cần huỷ cả đơn)

*(Lưu ý: **cần xác nhận** đây đúng là 2 hướng xử lý thực tế nhân viên hay dùng khi gặp tình huống này, trước khi đưa vào thiết kế — Thay thế đơn phù hợp khi cần làm lại cả đơn (ví dụ giao hàng thất bại), Trả hàng phù hợp khi chỉ cần hoàn một phần hàng.)*

**STT 17 & 18 — Gọi EasyInvoice kiểm tra hoá đơn thất bại (xác thực hoặc thiếu cấu hình)**
- Tiêu đề: "Thông báo"
- Nội dung: "Không thể kiểm tra hoá đơn điện tử với nhà cung cấp EasyInvoice do **lỗi xác thực hoặc thiếu cấu hình kết nối**."
- Nút hành động: **"Mở Cấu hình hoá đơn điện tử"** (đi thẳng tới màn cấu hình kết nối EasyInvoice để kiểm tra/sửa lại)
- Nút phụ: "Đóng"

## FR-06 — Xoá đơn hàng

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- |
| 1 | Xoá được ít nhất 1 đơn trong lô | "(không nêu câu cụ thể — mã BILL_COMPLETED_REMOVE_SUCCESS)" | "**Đã xoá thành công {n} đơn hàng.**" |
| 2 | Không có đơn nào trong lô đủ điều kiện xoá | "(không nêu câu cụ thể — mã BILL_COMPLETED_REMOVE_FAIL)" | "Không đơn hàng nào được xoá. Vui lòng **kiểm tra lại điều kiện của các đơn đã chọn**." |
| 3 | Người dùng không có quyền Bill.DELETE | "(không nêu câu cụ thể — HTTP 403)" | "**Không có quyền xoá đơn hàng** nên thao tác đã bị huỷ. Vui lòng **liên hệ quản trị viên để được cấp quyền**." |
| 4 | Nhà thuốc: phiếu nhập/xuất kho của đơn trong lô đã đồng bộ lên hệ thống dược quốc gia | "(không nêu câu cụ thể — mã RS_INOUT_WARD_PHARMA_SYNCED_CANNOT_DELETE)" | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-06). [lý tưởng là Dev sửa để chỉ rõ đúng đơn gây lỗi thay vì chặn mù cả lô] |
| 5 | Đơn gửi lên không ở trạng thái "Đã huỷ" | "(không nêu câu cụ thể — mã BILL_STATUS_INVALID)" | "Đơn **chưa ở trạng thái Đã huỷ** nên không thể xoá." |
| 6 | Đơn còn hoá đơn điện tử ràng buộc (đã phát hành/đã huỷ/nháp còn tồn tại theo dịch vụ/nháp thuộc VTE-NGP/gọi dịch vụ hoá đơn lỗi) | "(không nêu câu cụ thể — mã BILL_NOT_REMOVE)" | "Đơn còn **hoá đơn điện tử liên quan** nên không thể xoá." |
| 7 | Đơn có hoá đơn nháp được dịch vụ hoá đơn xác nhận không còn tồn tại | "(không có — nguồn ghi nhận đây là điểm bất thường, không có câu/lý do hiển thị cho người dùng)" | "Đơn chưa được xoá, vui lòng **bấm Xoá lại một lần nữa để hoàn tất**. [cần Dev sửa hành vi gốc, đây là câu tạm]" |
| 8 | [ASSUMPTION] — thao tác xoá cứng, không thể khôi phục | "(nguồn không mô tả — **cần xác nhận** có popup xác nhận hay không)" | Tiêu đề: "Xác nhận xoá đơn hàng". Nội dung: "Đơn hàng sẽ **bị xoá vĩnh viễn và KHÔNG THỂ khôi phục** (khác với Huỷ đơn). Có chắc chắn muốn xoá?" |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-06)

**STT 4 — Nhà thuốc: một đơn trong lô có phiếu kho đã đồng bộ hệ thống dược quốc gia, chặn chung cả lô**
- Tiêu đề: "Thông báo"
- Nội dung: "Không thể xoá cả lô vì **có ít nhất 1 đơn trong danh sách đã đồng bộ phiếu kho lên hệ thống dược quốc gia**."
- Nút hành động: **"Chuyển sang xoá từng đơn"** (tắt chế độ chọn theo lô, hiển thị checkbox từng đơn để người dùng tự loại trừ đơn gây lỗi rồi xoá phần còn lại)
- Nút phụ: "Đóng"

*(Về lâu dài nên đề nghị Dev trả về đúng danh sách đơn gây chặn trong response, để không phải dò thủ công; đây là giải pháp tạm cho hành vi hiện tại.)*

## FR-07 — Gộp / Tách đơn hàng

| STT | Thao tác | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Gộp | `mergeBillIds` chỉ có 1 phần tử | (không nêu câu cụ thể — mã lỗi `BAD_REQUEST`) | "Cần chọn ít nhất 2 đơn để gộp. Vui lòng **chọn thêm đơn rồi thử lại**." |
| 2 | Gộp | Một đơn trong danh sách đã ở trạng thái Đã gộp | (không nêu câu cụ thể — mã lỗi `BILL_ALREADY_MERGE`, kèm mã đơn) | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-07). |
| 3 | Gộp | Một đơn trong danh sách ở trạng thái khác Chưa hoàn thành | (không nêu câu cụ thể — mã lỗi `BILL_STATUS_IN_VALID`) | "Chỉ có thể gộp các đơn đang ở trạng thái Chưa hoàn thành. Vui lòng **kiểm tra lại danh sách đơn đã chọn**." |
| 4 | Gộp | Một đơn trong danh sách từng là kết quả của một lần gộp trước | (không nêu câu cụ thể — mã lỗi `BILL_ALREADY_MERGE`, kèm danh sách mã đơn vi phạm) | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-07) — cùng nguyên nhân gốc với STT 2 (đơn đang vướng một lần gộp khác), chỉ khác đơn này là đơn MỚI (kết quả gộp) thay vì đơn CŨ bị gộp. |
| 5 | Gộp | Id đơn không tồn tại/thuộc công ty khác trong `mergeBillIds` | (không có thông báo nào — lọt qua kiểm tra) | "**Một hoặc nhiều đơn trong danh sách chọn không tồn tại hoặc không thuộc công ty** nên không thể gộp. Vui lòng **kiểm tra lại danh sách đơn rồi thử lại**." **[cần Dev vá lỗ hổng này trước — đây là câu đề xuất cho khi lỗ hổng được sửa và chặn đúng]** |
| 6 | Gộp | Gộp hợp lệ | (không nêu câu cụ thể — trả `SUCCESS_UPDATE`) | "Gộp đơn thành công. Các đơn đã chọn được gộp thành một đơn mới." |
| 7 | Tách | `splitDatas` rỗng hoặc chỉ có 1 phần tử | (không nêu câu cụ thể — mã lỗi `BAD_REQUEST`) | "Cần tách đơn thành ít nhất 2 phần. Vui lòng **thêm đơn con rồi thử lại**." |
| 8 | Tách | Người dùng không có quyền `Bill.SPLIT` | (không nêu câu cụ thể) | "Không có quyền tách đơn. Vui lòng **liên hệ quản lý để được cấp quyền**." |
| 9 | Tách | Đơn gốc không tồn tại/không thuộc công ty | (không nêu câu cụ thể — mã lỗi `BILL_NOT_FOUND`) | "Không tìm thấy đơn cần tách. Vui lòng **tải lại danh sách đơn rồi thử lại**." |
| 10 | Tách | Đơn gốc không ở trạng thái Chưa hoàn thành | (không nêu câu cụ thể — mã lỗi `BILL_STATUS_INVALID`) | "Chỉ có thể tách đơn đang ở trạng thái Chưa hoàn thành. Vui lòng **kiểm tra lại trạng thái đơn**." |
| 11 | Tách | Một đơn con lỗi khi tạo qua xương sống tạo đơn | theo mã lỗi tương ứng của tài liệu Tạo đơn hàng | "Tách đơn không thành công do **lỗi khi tạo đơn con ({lý do cụ thể theo luồng Tạo đơn hàng})**. Không đơn nào bị thay đổi, vui lòng **thử lại**." |
| 12 | Tách | Tách hợp lệ | (không nêu câu cụ thể — `SUCCESS_UPDATE`) | "Tách đơn thành công. Đơn gốc chuyển sang Đã tách và các đơn con đã được tạo." |
| 13 | Huỷ gộp | Người dùng không có cả `Bill.SPLIT` lẫn `Bill.MERGE` | (không nêu câu cụ thể) | "Không có quyền huỷ gộp đơn. Vui lòng **liên hệ quản lý để được cấp quyền**." |
| 14 | Huỷ gộp | `isCancelMerge` để trống | (không nêu câu cụ thể — trả `status = false` nhưng message `SUCCESS`) | "**Thiếu thông tin huỷ gộp** nên hệ thống chưa thực hiện huỷ gộp. Vui lòng **kiểm tra lại và thử lại**." **[cần Dev sửa để trả đúng status, đây là câu đề xuất cho hành vi đúng]** |
| 15 | Huỷ gộp | Đơn gộp không tồn tại/không thuộc công ty | (không nêu câu cụ thể — mã lỗi `BILL_NOT_FOUND`) | "Không tìm thấy đơn gộp cần huỷ. Vui lòng **tải lại danh sách đơn rồi thử lại**." |
| 16 | Huỷ gộp | Đơn gộp không ở trạng thái Chưa hoàn thành | (không nêu câu cụ thể — mã lỗi `BILL_STATUS_INVALID`) | "Chỉ có thể huỷ gộp khi đơn đang ở trạng thái Chưa hoàn thành. Vui lòng **kiểm tra lại trạng thái đơn**." |
| 17 | Huỷ gộp | Đơn không có dòng nối MERGE nào | (không nêu câu cụ thể — trả `SUCCESS_UPDATE`) | "**Đơn này không có dữ liệu gộp** nên không có gì để huỷ. Vui lòng **kiểm tra lại đơn đã chọn**." **[cần Dev sửa để trả đúng status, đây là câu đề xuất cho hành vi đúng]** |
| 18 | Huỷ gộp | Huỷ gộp hợp lệ | (không nêu câu cụ thể) | "Huỷ gộp thành công. Các đơn cũ đã trở lại trạng thái Chưa hoàn thành." |
| 19 | Huỷ tách | Đơn gốc không tồn tại/không thuộc công ty | (không nêu câu cụ thể — mã lỗi `BILL_NOT_FOUND`) | "Không tìm thấy đơn gốc cần huỷ tách. Vui lòng **tải lại danh sách đơn rồi thử lại**." |
| 20 | Huỷ tách | Đơn gốc không ở đúng trạng thái Đã tách | (không nêu câu cụ thể — mã lỗi `BILL_STATUS_INVALID`) | "Chỉ có thể huỷ tách khi đơn gốc đang ở trạng thái Đã tách. Vui lòng **kiểm tra lại trạng thái đơn**." |
| 21 | Huỷ tách | Ít nhất 1 đơn con không còn Chưa hoàn thành | (không nêu câu cụ thể — mã lỗi `BILL_CANNOT_CANCEL_SPLIT`, kèm mã đơn con vi phạm) | "Không thể huỷ tách vì **đơn con {mã đơn} đã thay đổi trạng thái**. Vui lòng **kiểm tra lại các đơn con trước khi huỷ tách**." |
| 22 | Huỷ tách | Không có đơn con nào được ghi nối | (không nêu câu cụ thể — trả thành công) | "**Không tìm thấy đơn con liên kết với đơn này** nên chưa thể huỷ tách. Vui lòng **liên hệ kỹ thuật để kiểm tra lại đơn**." **[cần Dev sửa để trả đúng status, đây là câu đề xuất cho hành vi đúng]** |
| 23 | Huỷ tách | Huỷ tách hợp lệ | (không nêu câu cụ thể) | "Huỷ tách thành công. Đơn gốc đã mở lại với các món ban đầu." |
| 24 | Ghép phòng | Thiếu `targetBill` | thông báo theo ràng buộc `@NotNull` — mã lỗi `BILL_TARGET_NOT_NULL` | "Chưa chọn đơn đích để ghép phòng. Vui lòng **chọn đơn đích rồi thử lại**." |
| 25 | Ghép phòng | Thiếu `cancelSource` | thông báo theo ràng buộc `@NotNull` — mã lỗi `BILL_SOURCE_STATUS_NOT_NULL` | "Chưa xác định có huỷ đơn nguồn sau khi ghép hay không. Vui lòng **chọn lại rồi thử lại**." |
| 26 | Ghép phòng | Thiếu `sourceBill` | (không có thông báo nghiệp vụ — lỗi 500 NullPointerException) | "Có lỗi xảy ra khi ghép phòng, thao tác chưa được thực hiện. Vui lòng **thử lại**; nếu vẫn lỗi, **báo bộ phận kỹ thuật kèm thời điểm thao tác**." |
| 27 | Ghép phòng | Huỷ đơn nguồn thất bại theo luật huỷ đơn chưa hoàn thành | lý do cụ thể của luồng huỷ đơn, hoặc mã lỗi `BILL_SOURCE_UPDATE_FAIL` | "Không thể huỷ đơn nguồn **({lý do cụ thể theo luồng huỷ đơn})** nên chưa thể ghép phòng. Vui lòng **kiểm tra lại đơn nguồn rồi thử lại**." |
| 28 | Ghép phòng | Mã đơn nguồn (`billCode`) gửi sai khi huỷ nguồn | (không có cảnh báo — API huỷ đơn trả `status = true` dù mã không khớp) | "**Mã đơn nguồn không khớp với đơn đang ghép**, hệ thống đã dừng thao tác để tránh sai lệch dữ liệu. Vui lòng **kiểm tra lại đơn nguồn trước khi ghép phòng**." **[cần Dev vá lỗ hổng này trước — đây là câu đề xuất cho khi lỗ hổng được sửa và chặn đúng]** |
| 29 | Ghép phòng | Lịch đặt đơn nguồn không tồn tại/không thuộc công ty | (không nêu câu cụ thể — mã lỗi `RESERVATION_NOT_EXISTS_CODE`) | "Không tìm thấy lịch đặt của đơn nguồn. Vui lòng **kiểm tra lại thông tin đặt phòng rồi thử lại**." |
| 30 | Ghép phòng | Lưu đơn nguồn thất bại qua xương sống tạo đơn | lý do cụ thể của xương sống, hoặc mã lỗi `BILL_SOURCE_UPDATE_FAIL` | "Không thể lưu đơn nguồn **({lý do cụ thể từ hệ thống tạo đơn})**. Vui lòng **thử lại thao tác ghép phòng**." |
| 31 | Ghép phòng | Lưu đơn đích thất bại qua xương sống tạo đơn | lý do cụ thể của xương sống, hoặc mã lỗi `BILL_TARGET_UPDATE_FAIL` | "Không thể lưu đơn đích **({lý do cụ thể từ hệ thống tạo đơn})**. Vui lòng **thử lại thao tác ghép phòng**." |
| 32 | Ghép phòng | Ghép phòng hợp lệ | (không nêu câu cụ thể) | "Ghép phòng thành công. Lịch đặt và tiền cọc đã được chuyển theo quy tắc, các máy khác đã cập nhật." |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-07)

**STT 2 & 4 — Đơn trong danh sách gộp đang vướng một lần gộp khác (đơn cũ đã bị gộp / đơn mới là kết quả gộp trước)**
- Tiêu đề: "Thông báo"
- Nội dung: "**Đơn {mã đơn} đang thuộc một lần gộp khác** nên chưa thể gộp tiếp."
- Nút hành động: **"Huỷ gộp đơn {mã đơn}"** (mở thao tác Huỷ gộp ngay tại đây cho đơn vướng, xong thì có thể chọn lại để gộp)
- Nút phụ: "Bỏ chọn đơn này" (loại đơn {mã đơn} khỏi danh sách đang gộp, tiếp tục gộp các đơn còn lại)

## FR-08 — Trả hàng

| STT | Thao tác | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Trả hàng | Hàng trả thuộc gói liệu trình đã dùng ≥1 buổi | (không nêu câu cụ thể — mã lỗi `CANNOT_RETURN_BILL_WITH_USED_TREATMENT`) | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-08). |
| 2 | Trả hàng | Dòng hàng có theo dõi lô không chọn lô | (không nêu câu cụ thể — mã lỗi `ERROR_PRODUCT_BATCH_REQUIRED`) | "Sản phẩm này được quản lý theo lô nhưng **chưa chọn lô**. Vui lòng **chọn lô hàng trước khi tiếp tục trả hàng**." |
| 3 | Trả hàng | Thành phần combo có theo dõi lô không chọn lô | (không nêu câu cụ thể — mã lỗi `ERROR_COMBO_PRODUCT_BATCH_REQUIRED`) | "Thành phần trong combo được quản lý theo lô nhưng **chưa chọn lô**. Vui lòng **chọn lô cho từng thành phần trước khi tiếp tục**." |
| 4 | Trả hàng | Đơn gốc không tồn tại/sai công ty/sai trạng thái | (không nêu câu cụ thể — mã lỗi `BILL_NOT_EXIST`) | "Không tìm thấy đơn hàng gốc hợp lệ để trả (**đơn có thể không tồn tại hoặc không thuộc công ty này**). Vui lòng **kiểm tra lại đơn hàng và thử lại**." |
| 5 | Trả hàng | Voucher trên dòng trả không thuộc công ty | (không nêu câu cụ thể — mã lỗi `VOUCHER_COMPANY_NOT_FOUND`) | "Voucher áp dụng trên dòng trả **không thuộc công ty hiện tại**. Vui lòng **kiểm tra lại voucher hoặc bỏ voucher này khỏi phiếu trả**." |
| 6 | Trả hàng | Vận đơn GoShip không cho phép trả | (không nêu câu cụ thể — lỗi trả thẳng từ GoShip) | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-08). |
| 7 | Trả hàng | Request trả hàng bị từ chối ở các cửa ⑤–⑧ sau khi vận đơn GoShip đã bị huỷ ở bước ④ | (không nêu câu cụ thể — **cần xác nhận** cách xử lý) | Không áp dụng — đây là rủi ro quy trình nội bộ cần Dev xử lý thứ tự lại, không phải toast hiển thị khi trả hàng thành công/thất bại bình thường. |
| 8 | Trả hàng | Đơn gốc là đơn từ tích hợp thuế | (không nêu câu cụ thể — mã lỗi `CANNOT_ADJUST_TAX_INTEGRATION`) | "Không thể trả hàng vì **đơn gốc đến từ hệ thống tích hợp hoá đơn thuế**. Vui lòng **xử lý điều chỉnh qua hệ thống hoá đơn điện tử/thuế liên quan**." |
| 9 | Trả hàng | Khách hàng trên phiếu trả khác khách hàng đơn gốc | (không nêu câu cụ thể — mã lỗi `CUSTOMER_NOT_MATCH_ORIGINAL_BILL`) | "Khách hàng trên phiếu trả **không khớp với khách hàng của đơn gốc**. Vui lòng **chọn đúng khách hàng của đơn hàng gốc để tiếp tục**." |
| 10 | Trả hàng | Sản phẩm/đơn vị tính không hợp lệ | (không nêu câu cụ thể — mã lỗi `PRODUCT_INVALID`) | "Sản phẩm hoặc đơn vị tính trên phiếu trả **không hợp lệ**. Vui lòng **kiểm tra lại sản phẩm/đơn vị tính và thử lại**." |
| 11 | Trả hàng | Số lượng trả vượt (đã bán − đã trả) — Luật số lượng được trả | (không nêu câu cụ thể, kèm tên sản phẩm — mã lỗi `RETURN_BILL_QUANTITY_INVALID`) | "Số lượng trả của sản phẩm {0} **vượt quá số lượng còn được phép trả**. Vui lòng **giảm số lượng trả xuống còn tối đa {1} hoặc kiểm tra lại đơn gốc**." (placeholder `{1}` **cần xác nhận** có tính lấy được không) |
| 12 | Trả hàng | Đơn gốc không có hoá đơn | (không nêu câu cụ thể — mã lỗi `INVOICE_NOT_FOUND`) | "**Không tìm thấy hoá đơn của đơn gốc** nên không thể trả hàng. Hệ thống đã huỷ toàn bộ thao tác, vui lòng **thử lại hoặc liên hệ hỗ trợ nếu lỗi tiếp diễn**." |
| 13 | Trả hàng | Phương thức thanh toán rỗng/không hợp lệ | (không nêu câu cụ thể — mã lỗi `PAYMENT_METHOD_IS_VALID`) | "Phương thức thanh toán **không hợp lệ hoặc bị thiếu** nên không thể hoàn tất trả hàng. Hệ thống đã huỷ toàn bộ thao tác, vui lòng **kiểm tra lại phương thức thanh toán và thử lại**." |
| 14 | Trả hàng | Đơn gốc không có dòng lịch sử thanh toán nào | (không nêu câu cụ thể — lỗi `IndexOutOfBounds`) | "Đã có lỗi hệ thống **khi xử lý lịch sử thanh toán của đơn hàng này**. Vui lòng **thử lại sau hoặc liên hệ bộ phận hỗ trợ kỹ thuật nếu lỗi vẫn tiếp diễn**." |
| 15 | Huỷ phiếu trả | Bấm huỷ lặp lại trong vòng 3 phút (khoá chống bấm trùng) | (không nêu câu cụ thể — không có thông báo lỗi) | "Yêu cầu huỷ phiếu trả của bạn đang được xử lý. Vui lòng **đợi trong giây lát, không bấm huỷ nhiều lần**." |
| 16 | Huỷ phiếu trả | Phiếu trả không tồn tại/sai công ty/không ở trạng thái Trả hàng | (không nêu câu cụ thể — mã lỗi `BILL_NOT_FOUND`) | "Không tìm thấy phiếu trả hợp lệ để huỷ (**phiếu có thể không tồn tại hoặc không ở trạng thái Trả hàng**). Vui lòng **kiểm tra lại phiếu trả và thử lại**." |
| 17 | Huỷ phiếu trả | Hoá đơn điều chỉnh của phiếu trả đã phát hành | (không nêu câu cụ thể — mã lỗi `INVOICE_STATUS_INVALID`) | "Không thể huỷ phiếu trả vì **hoá đơn điều chỉnh của phiếu này đã được phát hành**. Vui lòng **xử lý hoá đơn điều chỉnh trước khi huỷ phiếu trả**." |
| 18 | Huỷ phiếu trả | Phiếu nhập kho trả hàng đã đồng bộ hệ thống dược (riêng nhà thuốc) | (không nêu câu cụ thể — mã lỗi `RS_INOUT_WARD_PHARMA_SYNCED_CANNOT_DELETE`) | "Không thể huỷ phiếu trả vì **phiếu nhập kho trả hàng đã đồng bộ với hệ thống dược quốc gia**. Vui lòng **liên hệ bộ phận phụ trách để xử lý đồng bộ trước khi huỷ**." |
| 19 | Đổi hàng | Hàng bị giảm số lượng có liệu trình đã sử dụng | (không nêu câu cụ thể — mã lỗi `CANNOT_RETURN_BILL_WITH_USED_TREATMENT`) | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-08) — cùng tình huống với STT 1, áp cho luồng Đổi hàng. |
| 20 | Đổi hàng | Vận đơn GoShip của đơn cũ không cho phép trả | (không nêu câu cụ thể — lỗi trả thẳng từ GoShip) | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-08) — cùng tình huống với STT 6. |
| 21 | Đổi hàng | Lập/kích hoạt vận đơn mới cho đơn mới thất bại | (không nêu câu cụ thể — mã lỗi `CREATE_DELIVERY_ORDER_FAILED`) | "**Không thể tạo/kích hoạt vận đơn cho đơn hàng mới** nên toàn bộ yêu cầu đổi hàng đã bị huỷ. Vui lòng **thử lại; nếu lỗi tiếp diễn, liên hệ bộ phận hỗ trợ**." |
| 22 | Đổi hàng | Huỷ đơn cũ thất bại (sai trạng thái/đang khoá chống bấm trùng) nhưng hệ thống không đọc kết quả | (không nêu câu cụ thể — không có cảnh báo hiển thị cho người dùng — **cần xác nhận** xử lý) | "**Huỷ đơn cũ không thành công** nhưng hệ thống đã tạo đơn mới, **có thể gây trùng đơn và trừ kho hai lần**. Vui lòng **kiểm tra lại cả đơn cũ và đơn mới, liên hệ hỗ trợ kỹ thuật để đối soát kho/đơn hàng**." [cần Dev sửa để đọc đúng kết quả huỷ đơn cũ trước khi tạo đơn mới — đây là câu đề xuất cho khi lỗi được vá]

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-08)

**STT 1 & 19 — Sản phẩm/hàng bị giảm thuộc gói liệu trình đã sử dụng (chặn Trả hàng / Đổi hàng)**
- Tiêu đề: "Thông báo"
- Nội dung: "Sản phẩm {0} không thể trả vì **liệu trình đi kèm đã được sử dụng**. Vẫn có thể tiếp tục với các sản phẩm còn lại."
- Nút hành động: **"Bỏ sản phẩm {0} khỏi phiếu"** (loại dòng hàng này, giữ nguyên các dòng khác đang trả/đổi)
- Nút phụ: "Huỷ thao tác"

*(**Cần xác nhận** màn Trả hàng/Đổi hàng có cho bỏ từng dòng khỏi phiếu đang lập hay bắt phải huỷ cả phiếu rồi làm lại — nếu được thì đây là cách xử lý mượt nhất, tương tự "Ẩn sản phẩm" trong ảnh mẫu: không xoá/trả được thì bỏ nó ra khỏi thao tác, phần còn lại vẫn chạy bình thường.)*

**STT 6 & 20 — Đơn vị vận chuyển (GoShip) từ chối yêu cầu trả hàng cho vận đơn (chặn Trả hàng / Đổi hàng)**
- Tiêu đề: "Thông báo"
- Nội dung: "Đơn vị vận chuyển **từ chối yêu cầu trả hàng cho vận đơn này**."
- Nút hành động: **"Xem trạng thái vận đơn"** (mở chi tiết vòng đời giao hàng của đơn — FR-03 — để biết đơn đang ở bước nào)
- Nút phụ: "Đóng"

*(Yếu hơn 3 khối trên vì "liên hệ GoShip" vẫn là cách xử lý chính khi bị đối tác vận chuyển từ chối — nút "Xem trạng thái vận đơn" chỉ giúp người dùng tự tra cứu nhanh lý do trước khi gọi GoShip, **cần xác nhận** có đáng làm riêng một nút hay gộp luôn vào nội dung.)*
