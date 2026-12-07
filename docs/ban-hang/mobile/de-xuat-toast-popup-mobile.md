# Đề xuất nội dung Toast/Dialog/Popup — Nghiệp vụ Bán hàng (Mobile App - Flutter)

**Nguồn:** `docs/ban-hang/mobile/srs-ban-hang-mobile-app.html` (mục 4.x.4 — Danh mục đầy đủ Toast/Dialog/Popup của từng FR, ~121 toast/dialog/popup trên App Mobile Flutter). Áp dụng cùng bộ khung đã thống nhất với 3 tài liệu chị em:
- `docs/ban-hang/srs/de-xuat-toast-popup.md` (Bán hàng — Web/Backend)
- `docs/cai-tien-toast-san-pham/de-xuat-toast-popup-san-pham.md` (Sản phẩm)
- `docs/cai-tien-toast-kho/de-xuat-toast-popup-kho.md` (Kho)

**Mục tiêu:** Một thông báo lỗi tốt cần trả lời ngắn gọn 3 câu hỏi: (1) Chuyện gì vừa xảy ra — bằng ngôn ngữ người dùng, không phải mã lỗi/locale key kỹ thuật; (2) Vì sao (nếu biết) — nêu đúng nguyên nhân nghiệp vụ; (3) Giờ phải làm gì — hướng dẫn hành động cụ thể, ngắn gọn. Khung này do PO đề xuất (Chương IX mục 9.5, `docs/ke-hoach-2027/ke-hoach-tich-hop-2027.md`), **chưa chốt chính thức** với Product/Design/CTO — tài liệu này là bước soạn đề xuất cụ thể theo khung đó cho riêng bản Mobile App (Flutter) của nghiệp vụ Bán hàng.

**Nguyên tắc đề xuất ở đây** (bộ chuẩn hợp nhất, áp dụng cho mọi câu trong tài liệu):

* **Người đọc:** chủ hộ kinh doanh (HKD) ngoài 40 tuổi, dùng điện thoại, không rành thuật ngữ kỹ thuật, chỉ liếc toast 1–3 giây. Đọc lướt một lần phải hiểu ngay (1) việc gì không thực hiện được / chuyện gì xảy ra, (2) phải làm gì.
* **Giọng văn trang trọng, lịch sự, dễ hiểu** (chuẩn phần mềm như Sapo/KiotViet — xem mục tham khảo bên dưới):
  * Câu đầy đủ, có đối tượng rõ ràng; không câu cụt, không thiếu chủ ngữ.
  * Mẫu câu: lỗi chặn thao tác "**Không thể [làm việc] [đối tượng]** do [nguyên nhân]."; lỗi hệ thống "**[Việc] không thành công**. Vui lòng **thử lại** hoặc liên hệ tổng đài."; quy tắc dữ liệu "**[Trường] không được vượt quá N ký tự**." / "**[Đối tượng] đã tồn tại trên hệ thống**."; thiếu dữ liệu bắt buộc "Vui lòng **nhập/chọn [trường]**."; thành công "**[Việc] [đối tượng] thành công**."
  * Không dùng: mẫu "Chưa [làm] được…", "Hãy", "bạn" (trừ khi câu gốc đã dùng "Quý khách" trang trọng), dấu chấm than, khẩu ngữ ("rồi", "lạ", "đi", "chưa xong", "không còn", "bị sai", "cái khác", "nhờ"); không đổ lỗi cho người dùng.
  * Không dùng thuật ngữ kỹ thuật (locale key, `response.reason`, mã lỗi offline, "circuit breaker"...) — thay bằng mô tả thường; **giữ nguyên** các placeholder dữ liệu động (`@productName`, `@code`, `@quantity`...) vì đây là nơi hệ thống tự điền.
* **Nội dung:** không bịa hoặc che nguyên nhân — lỗi kỹ thuật người dùng không tự gây ra vẫn nêu đúng việc không thực hiện được + nguyên nhân thật bằng lời thường + hành động khớp nguyên nhân. Hướng dẫn phải là hành động cụ thể, không "Vui lòng kiểm tra lại" chung chung. Chỗ cần thêm dữ liệu ghi **[cần Dev trả thêm …]**.
* **Độ dài** (đếm theo chữ): toast lỗi/cảnh báo 8–12 chữ, tối đa 15; toast thành công 3–6 chữ, tối đa 8; nội dung popup/dialog xác nhận tối đa 25 chữ. Cần giải thích dài hơn thì giữ dạng dialog/popup (không ép về toast).
* **In đậm:** in đậm **lý do** và **hướng dẫn** (việc người dùng cần làm) — đây là phần người dùng cần nhất; KHÔNG in đậm vế báo sự việc ("Không thể…", "… không thành công") vì người dùng vừa thao tác nên đã biết. Tối đa 2 cụm/câu, không in đậm cả câu. Ví dụ: "Không thể tạo đơn do **chưa chọn bàn**. Vui lòng **chọn bàn trước khi tiếp tục**."
* **Ưu tiên giữ câu gốc:** câu gốc đã rõ nghĩa, đúng, đủ ngắn, không lộ thuật ngữ kỹ thuật thì **giữ nguyên câu gốc**, chỉ thêm in đậm (ghi chú "giữ nguyên câu gốc, chỉ thêm in đậm"). Chỉ viết lại khi câu gốc có lỗi thật: mơ hồ, thiếu hướng dẫn, lộ tên biến/locale key kỹ thuật. **Không thêm quy tắc/nguyên nhân không có trong SRS** — chỗ cần thêm thì ghi **[cần Dev bổ sung…]** / **[cần PO xác nhận…]**.
* **Loại "Xác nhận"/"UI"/"Badge" đã có sẵn:** nhiều mục trong bản Mobile này đã là dialog xác nhận có sẵn 2 lựa chọn hoặc chỉ là nhãn hiển thị (khác với bản Web, vốn chủ yếu là toast một chiều) — các mục này chỉ cần làm rõ nghĩa + bỏ thuật ngữ kỹ thuật, không ép theo khuôn "Không thể... Vui lòng...".
* **Đặc thù riêng của Mobile — giữ nguyên ý nghĩa nghiệp vụ, không bịa thêm:** "chế độ ngoại tuyến/offline", "đồng bộ (sync)", "bộ nhớ thiết bị thấp" là tính năng thật đã tài liệu hoá trong SRS Mobile (mục 4.1.E — Offline Mode, Circuit Breaker, Đồng bộ 2 pha) — chỉ đổi giọng văn kỹ thuật thành lời thường, không xoá bỏ thông tin về offline/sync.
* **Nâng cấp Toast → Popup có nút hành động:** chỉ áp dụng cho các mục đang là Toast/Cảnh báo/Lỗi (chưa phải "Xác nhận" có sẵn 2 lựa chọn) mà bản thân câu gốc hoặc SRS đã nhắc tới một tính năng/màn hình KHÁC giải quyết đúng nhu cầu — thay vì chỉ báo "không làm được" thì bật popup gợi ý thẳng hành động đó. Các khối này nằm cuối mỗi mục FR có áp dụng, không bịa thêm tính năng mới.
* Đây là **đề xuất của BA**, chưa qua PO/UX/Dev duyệt — cần xác nhận trước khi đưa vào code hoặc file `vi_VN.json`.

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

**Hướng dẫn thiết kế quốc tế:**

* Material Design (Google): snackbar/toast **1 dòng**, dòng lý tưởng **40–60 ký tự** (~9–13 chữ tiếng Việt); việc rủi ro cao/cần quyết định thì dùng hộp thoại (dialog), không dùng toast — đúng với cách bản Mobile này đã dùng nhiều "Xác nhận" (dialog) hơn hẳn bản Web.
* Shopify Polaris: toast thành công **ngắn, tối đa ~3 từ**; không khuyến khích dùng toast cho lỗi.
* Google (tech writing), Microsoft, Workday: chỉ cho người dùng **cách sửa**, không chỉ nêu lỗi; giọng bình tĩnh, lịch sự, không đổ lỗi cho người dùng, không viết hoa toàn bộ, không dùng dấu chấm than.

**Chuẩn áp dụng cho tài liệu này** (tổng hợp từ các nguồn trên + vai người dùng HKD ngoài 40 tuổi, dùng điện thoại):

| Loại | Độ dài mục tiêu | Tối đa | Mẫu câu |
| --- | --- | --- | --- |
| Toast lỗi/cảnh báo | 8–12 chữ | 15 chữ | "**Không thể [làm việc] [đối tượng]** do [nguyên nhân]." / "**[Đối tượng] [vấn đề]**. Vui lòng **[hành động]**." |
| Toast thành công | 3–6 chữ | 8 chữ | "**[Việc] [đối tượng] thành công**." |
| Nội dung dialog xác nhận | 15–20 chữ | 25 chữ | Lý do + hệ quả của hành động; 2 lựa chọn nằm ở nút |

**Nguồn:** [Sapo – lỗi nhập file đơn hàng](https://help.sapo.vn/xu-ly-loi-thuong-gap-khi-nhap-file-don-hang-tren-sapo-omniai) · [KiotViet – quản lý hàng hoá trong kho](https://www.kiotviet.vn/huong-dan-su-dung-kiotviet/fnb-hang-hoa/quan-ly-hang-hoa-trong-kho-hang/) · [Material Design – Snackbars](https://material.io/components/snackbars) · [Shopify Polaris – Toast](https://polaris.shopify.com/components/deprecated/toast) · [Google – Set the right tone](https://developers.google.com/tech-writing/error-messages/set-tone) · [Microsoft – Error message guidelines](https://learn.microsoft.com/en-us/windows/win32/debug/error-message-guidelines) · [Workday – Error and alert messages](https://canvas.workday.com/content/ui-text/error-alert-messages)

---

## FR-01 — Tạo đơn hàng (CORE), Thanh toán & Bán hàng Offline

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | Bán tại chỗ chưa chọn bàn | "Không có bàn được chọn" (`order_tableEmpty`) | Chưa chọn bàn. Vui lòng **chọn bàn trước khi tạo đơn**. |
| 2 | Lỗi | Giỏ hàng rỗng | "Danh sách sản phẩm không được để trống" (`order_noteListProd`) | Giỏ hàng chưa có sản phẩm. Vui lòng **thêm sản phẩm trước khi tạo đơn**. |
| 3 | Lỗi | SP quản lý lô chưa chọn lô | "Sản phẩm "@productName" chưa chọn lô" (`bills_productNotSelectedBatch`) | Sản phẩm @productName **chưa chọn lô hàng**. Vui lòng **chọn lô trước khi tiếp tục**. |
| 4 | Lỗi | SP quản lý IMEI chưa chọn mã | "Vui lòng chọn mã số Serial/IMEI cho sản phẩm "@productName"" (`bills_selectImeiForProduct`) | Vui lòng **chọn mã số Serial/IMEI cho sản phẩm @productName**. *(giữ nguyên câu gốc, chỉ thêm in đậm)* |
| 5 | Cảnh báo | Màn chọn IMEI bấm xác nhận khi rỗng | "Vui lòng chọn IMEI/Serial" (`bills_enterImei`) | Vui lòng **chọn IMEI/Serial** trước khi xác nhận. |
| 6 | Xác nhận | Tổng tiền đơn = 0đ | "Đơn hàng chưa có giá trị [Tổng tiền hàng]. Bạn có muốn tiếp tục @save không?" (`order_messageOrderNoValue`) | Đơn hàng đang có tổng tiền bằng 0 đồng. Xác nhận **tiếp tục lưu đơn** trong trường hợp này? |
| 7 | Cảnh báo | Voucher hết hạn trước khi thanh toán | "Khuyến mại <names> đã hết hạn và đã được gỡ khỏi đơn hàng." (Hardcoded, `check_order_action.dart:133`) | Khuyến mại <names> **đã hết hạn** nên đã tự động được gỡ khỏi đơn hàng. |
| 8 | Cảnh báo | Chênh lệch VAT > 1đ | "Chênh lệch tiền thuế đơn hàng và tổng thuế sản phẩm là @differenceđ. Qúy khách vui lòng chỉnh sửa lại tiền thuế của sản phẩm để khớp với thuế đơn hàng." (`bills_warningUpdateVatAmountGreater1`) | Tiền thuế đơn hàng đang **chênh lệch @differenceđ** so với tổng thuế sản phẩm. Quý khách vui lòng **chỉnh sửa tiền thuế cho khớp**. |
| 9 | Xác nhận | Chênh lệch VAT = 1đ | "Chênh lệch tiền thuế đơn hàng và tổng thuế sản phẩm là @differenceđ. Hệ thống sẽ tự động điều chỉnh tiền chênh lệch vào tiền thuế của sản phẩm cuối cùng." (`bills_warningUpdateVatAmountEqual1`) | Tiền thuế đơn hàng chênh lệch @differenceđ so với thuế sản phẩm. Hệ thống sẽ **tự động điều chỉnh vào thuế sản phẩm cuối cùng**. |
| 10 | Xác nhận | Thiếu trường cấu hình HĐĐT (EPM-4569) | "Không thể tạo đơn hàng vì thiếu @fields. Vui lòng vào Cấu hình hóa đơn điện tử để bổ sung." (`bills_invoiceConfigMissing`) | **Nâng cấp thành Popup có nút điều hướng** (xem khối mẫu cuối mục FR-01). |
| 11 | Xác nhận | Ký hiệu máy tính tiền thiếu mã CQT | "Không thể tạo đơn hàng vì chưa có @fields. Vui lòng vào Cấu hình hóa đơn điện tử để bổ sung." (`bills_invoiceMissingTaxAuthCode`) | **Nâng cấp thành Popup có nút điều hướng** (xem khối mẫu cuối mục FR-01) — cùng màn Cấu hình hoá đơn điện tử với STT 10. |
| 12 | Xác nhận | BE trả mã lỗi 300 thiếu thông tin người mua | Tiêu đề: "Bổ sung thông tin người mua" · Nội dung: `response.reason` · Nút: "Bổ sung" (`bills_supplementBuyerInfo`) | Giữ nguyên tiêu đề "Bổ sung thông tin người mua" và nút "Bổ sung". Phần nội dung cần hiển thị đúng lý do cụ thể còn thiếu bằng lời thường (ví dụ "Thiếu tên hoặc mã số thuế của người mua") thay vì hiển thị thẳng `response.reason` thô từ máy chủ — **[cần Dev xác nhận danh sách lý do cụ thể trả về để viết sẵn câu tiếng Việt cho từng trường hợp, tránh lộ nội dung kỹ thuật]**. |
| 13 | Xác nhận | Bấm thoát khi đang tạo đơn dở | "Xác nhận dừng tạo đơn hàng? Thông tin đơn hàng sẽ không được lưu khi dừng tạo đơn hàng. Bạn có chắc chắn rằng muốn thực hiện?" (`order_notificationCreateOrder` / `order_messageCreateOrder`) | Dừng tạo đơn hàng này? Thông tin đã nhập sẽ **không được lưu lại**. |
| 14 | Thông báo | Tạo / Lưu / Cập nhật đơn thành công | "Tạo đơn hàng thành công" · "Lưu đơn hàng thành công" · "Cập nhật đơn hàng thành công!" (`order_createOrderSuccess` / `order_saveOrderSuccess` / `bills_updateOrderSuccess`) | "**Tạo đơn hàng thành công**." · "**Lưu đơn hàng thành công**." · "**Cập nhật đơn hàng thành công**." *(giữ nguyên câu gốc, chỉ thêm in đậm và bỏ dấu chấm than)* |
| 15 | Lỗi | Số lô không đủ tồn kho | "@productName : Số lô @lotNo không đủ số lượng tồn kho." (`bills_LotNoEnough`) | Sản phẩm @productName, lô @lotNo **không đủ tồn kho**. Vui lòng **chọn lô khác**. |
| 16 | Lỗi | Bán vượt tồn kho | "Sản phẩm <tên> xuất quá số lượng tồn (<tồn> <đvt>)" (`bills_product` + `bills_overQuantity`) | Sản phẩm <tên> **vượt quá tồn kho (còn <tồn> <đvt>)**. Vui lòng **giảm số lượng**. |
| 17 | Cảnh báo | Tồn kho dưới định mức tối thiểu | "Sản phẩm <tên> có hạn mức tồn dưới <min>" (`bills_warningMinQuantity`) | Sản phẩm <tên> **tồn dưới định mức tối thiểu**. Vui lòng **nhập thêm hàng**. |
| 18 | Cảnh báo | Chưa chọn nhóm topping bắt buộc | "Bạn chưa chọn nhóm bán kèm bắt buộc!" (`order_primaryToppingEmpty`) | Chưa chọn nhóm bán kèm bắt buộc. Vui lòng **chọn trước khi tiếp tục**. |
| 19 | Lỗi | SP/Combo chưa có lô hàng trong kho | "Sản phẩm chưa có lô hàng. Vui lòng nhập kho trước khi bán" (`bills_errorHaveNotBatch`) | Sản phẩm chưa có lô hàng. Vui lòng **nhập kho trước khi bán**. *(giữ nguyên câu gốc, chỉ thêm in đậm)* |
| 20 | Cảnh báo | Combo dưới SL tối thiểu / vượt tối đa | "Số lượng sản phẩm của @name tối thiểu là: @quantity" · "...tối đa được chọn là: @quantity" (`login_minimumQuantity` / `login_maximumQuantity`) | Số lượng sản phẩm trong @name **phải từ @quantity trở lên**. Vui lòng **chọn thêm sản phẩm**. · Số lượng sản phẩm trong @name **không được vượt quá @quantity**. Vui lòng **giảm bớt sản phẩm đã chọn**. |
| 21 | Cảnh báo | Chưa chọn kho / SP vượt SL tặng tối đa | "Vui lòng chọn kho" · "Sản phẩm '@productName' vượt quá số lượng tặng cho phép!" (`wareHouse_notification` / `order_messageMaxPromotion`) | Vui lòng **chọn kho** trước khi tiếp tục. · Sản phẩm @productName **vượt quá số lượng được tặng cho phép**. Vui lòng **giảm số lượng tặng**. |
| 22 | Lỗi | Chưa chọn SP khuyến mại | "Bạn chưa chọn sản phẩm khuyến mại" (`order_notSelectProduct`) | Chưa chọn sản phẩm khuyến mại. Vui lòng **chọn sản phẩm áp dụng khuyến mại**. |
| 23 | Xác nhận | Đổi sang loại CTKM khác trên cùng đơn | "Mỗi đơn hàng chỉ được áp dụng một chương trình khuyến mại, ấn tiếp tục đơn hàng sẽ tự động huỷ chương trình khuyến mại trước đó. Bạn có muốn tiếp tục?" (`order_messageSwitchVoucherType`) | Mỗi đơn chỉ áp dụng được **một chương trình khuyến mại**. Tiếp tục sẽ **tự động huỷ khuyến mại đang áp dụng trước đó**. |
| 24 | Lỗi | CTKM thay đổi khi sửa đơn | "Khuyến mại đã thay đổi, một số ưu đãi không còn hợp lệ" (`bills_promotionChangedSomeInvalid`) | Một số khuyến mại **không còn hợp lệ**. Vui lòng **kiểm tra lại đơn hàng**. |
| 25 | Xác nhận | Quy đổi điểm khi thẻ chưa có chính sách | "Thẻ [ @cardName ] không tồn tại chính sách. Bạn có chắc chắn muốn quy đổi điểm không?" (`order_notificationCard`) | Thẻ @cardName **chưa có chính sách quy đổi điểm**. Vẫn muốn **tiếp tục quy đổi điểm** cho thẻ này? |
| 26 | Lỗi | Tiền quy đổi điểm ≤ 0 | "Số tiền quy đổi phải lớn hơn 0" (`order_validatePoint`) | **Số tiền quy đổi điểm phải lớn hơn 0**. *(giữ nguyên câu gốc, chỉ thêm in đậm)* |
| 27 | Cảnh báo | Huỷ món bếp đã cung ứng | "Không thể hủy món đã cung ứng" (`order_cannot_cancel_delivered`) | Không thể huỷ món này vì **món đã được bếp cung ứng**. Vui lòng **liên hệ quản lý nếu cần điều chỉnh**. |
| 28 | Thông báo | Huỷ món bếp thành công | "Đã huỷ thành công" (`configPrint_cancelSuccessMessageSimple`) | **Đã huỷ món thành công**. |
| 29 | Lỗi | Chưa chọn PTTT ở màn Thanh toán | "Vui lòng chọn phương thức thanh toán" (`bills_pleaseChoosePaymentMethod`) | Vui lòng **chọn phương thức thanh toán**. *(giữ nguyên câu gốc, chỉ thêm in đậm)* |
| 30 | Lỗi | Khách lẻ / NCC mặc định ghi nợ | "Khách lẻ không được ghi nợ. Vui lòng nhập đủ số tiền thanh toán." · "Nhà cung cấp mặc định không được phép ghi nợ" (`bills_retailCustomerNoDebt` / `rsInoutward_defaultSupplierNoDebt`) | **Khách lẻ (mặc định) không được ghi nợ**. Vui lòng **nhập đủ số tiền thanh toán**. · **Nhà cung cấp mặc định không được ghi nợ**. Vui lòng **chọn nhà cung cấp cụ thể nếu cần ghi nợ**. |
| 31 | Xác nhận | Ghi đè lịch sử thanh toán cũ | "Sau khi xác nhận, tất cả lịch sử thanh toán trước đó sẽ mất, hệ thống sẽ ghi nhận thông tin thanh toán mới." (`wareHouse_warehouseNotify`) | Xác nhận sẽ **xoá toàn bộ lịch sử thanh toán trước đó** và **ghi nhận thông tin thanh toán mới**. |
| 32 | Lỗi | Hạn mức Cổng thanh toán / VietQR (<2.000đ hoặc >500tr) | "Giá trị đơn hàng tối thiểu là 2.000 VND" · "...tối đa là 500.000.000 VND" · "Số tiền dưới 2.000đ / trên 500.000.000đ, vui lòng chuyển khoản thường" (`bills_minValueOrder` / `bills_maxValueOrder` / `bills_vietQrBelowMinUseTransfer`) | **Giá trị đơn hàng tối thiểu để thanh toán qua cổng là 2.000đ**. · **Giá trị đơn hàng tối đa để thanh toán qua cổng là 500.000.000đ**. · Số tiền **dưới 2.000đ hoặc trên 500.000.000đ** không thể thanh toán qua VietQR. Vui lòng **chuyển khoản thông thường**. |
| 33 | Cảnh báo | Thao tác không hỗ trợ khi Offline | "Chức năng không khả dụng trong chế độ ngoại tuyến" · "Không thể thay đổi bảng giá/kho ở chế độ offline" (`connectInternet_featureNotAvailableOffline` / `gas_cannotChangePriceListOffline`) | Chức năng này **không dùng được khi đang ngoại tuyến**. Vui lòng **kết nối mạng để sử dụng**. · Không thể đổi bảng giá/kho **khi đang ngoại tuyến**. Vui lòng **kết nối mạng rồi thử lại**. |
| 34 | Lỗi | Bộ nhớ máy ở mức nguy kịch / thấp (Offline) | Dialog `OfflineModeStorageDialog.showCritical` (chặn tạo đơn) · Toast `OfflineToast.showLowStorageWarning` (cảnh báo) (`offline_order_service.dart:52,63`) | Đây cùng là hai thông báo kiểm tra bộ nhớ thiết bị đã nêu nội dung cụ thể ở STT 41 (mức thấp — dạng cảnh báo) và STT 42 (mức nguy kịch — chặn lưu đơn). **[cần Dev xác nhận đây có phải cùng một cấu phần với STT 41/42 hay là 2 bản hiển thị khác nhau, để tránh viết trùng nội dung ở 2 nơi]**. |
| 35 | Xác nhận | Voice Order thiếu quyền Mic/Bluetooth/Speech | "Bạn chưa cấp quyền đầy đủ quyền Microphone, Bluetooth hoặc Nhận dạng Lời nói — Hãy mở cài đặt để cấp quyền cho ứng dụng và chay lại." (`bills_permissionDenied` / `bills_requestPermission`) | Ứng dụng **chưa được cấp đủ quyền Microphone, Bluetooth hoặc Nhận dạng giọng nói**. Vui lòng **mở Cài đặt để cấp quyền rồi thử lại**. |
| 36 | Cảnh báo | Micro chưa sẵn sàng / chưa nói / Barcode không thấy | "Micro chưa sẵn sàng lắng nghe" · "Hãy bật micro và nói gì đó" · "Không có sản phẩm nào" (`bills_microUnavailable` / `bills_textFromVoiceEmpty` / `product_notFoundProduct`) | Micro chưa sẵn sàng để lắng nghe. Vui lòng **thử lại sau giây lát**. · Chưa nhận được giọng nói. Vui lòng **bật micro và nói lại**. · Không tìm thấy sản phẩm phù hợp. Vui lòng **thử lại bằng từ khoá khác**. |
| 37 | Lỗi | Nhập tiền/giảm giá < minMoney | "Thuế sản phẩm phải lớn hơn 0" (`bills_warningUpdateDetailVat`) | **Thuế sản phẩm phải lớn hơn 0**. *(giữ nguyên câu gốc, chỉ thêm in đậm; điều kiện kích hoạt trong bảng gốc ghi là "giảm giá < minMoney" nhưng câu lại về thuế sản phẩm — [cần Dev xác nhận lại đúng điều kiện gắn với câu này])* |
| 38 | Cảnh báo | Xoá dòng tách dịch vụ khi chỉ còn 1 dòng / Lô < minQuantity | "Phải có ít nhất 1 sản phẩm" · "Số lượng lô tối thiểu của @productName là @quantity" (`bills_atLeastOneProductRequired` / `bills_batchMinQuantityOfProduct`) | **Đơn hàng phải có ít nhất 1 sản phẩm**. · Số lượng lô của @productName **phải từ @quantity trở lên**. |
| 39 | Cảnh báo | Thu hồi CTKM cấp sản phẩm | "Đơn hàng không còn đủ điều kiện khuyến mại" (`bills_promotionNotEligible`) | Đơn hàng **không còn đủ điều kiện áp dụng khuyến mại**. Vui lòng **kiểm tra lại đơn hàng**. |
| 40 | Thông báo | Huỷ món có tên SP / Thông báo bếp thành công / Hoàn thành KDS | "Đã huỷ số lượng @quantity sản phẩm @productName" · "Thông báo bếp thành công" · "Đã chế biến xong 1 / tất cả các món @dish" · "Cung ứng một / tất cả" (`configPrint_cancelSuccessMessage` / `bills_notifyKitchenSuccess` / `processing_*`) | "**Đã huỷ @quantity @productName**." · "**Đã thông báo bếp thành công**." · "**Đã chế biến xong @dish**." / "**Đã chế biến xong tất cả các món**." · "**Đã cung ứng một phần**." / "**Đã cung ứng toàn bộ**." |
| 41 | Cảnh báo | Mất mạng trong màn Bán hàng / Bộ nhớ thấp (<100MB) | "Hệ thống tạm thời mất kết nối. Bạn vẫn có thể bán hàng" · "Bộ nhớ thiết bị sắp đầy (còn @mb MB / dưới 100 MB). Vui lòng dọn dẹp để đảm bảo lưu trữ đơn hàng ngoại tuyến." (`toastNetworkLostInSale` / `storageWarning*`) | **Hệ thống tạm thời mất kết nối mạng**. Vẫn có thể **tiếp tục bán hàng bình thường**. · Bộ nhớ thiết bị **sắp đầy (còn @mb MB)**. Vui lòng **dọn bớt dữ liệu để lưu được đơn hàng ngoại tuyến**. |
| 42 | Lỗi | Bộ nhớ thiết bị nguy kịch (<20MB — chặn lưu đơn Offline) | "Bộ nhớ thiết bị không đủ — Bộ nhớ trống của máy hiện còn [@mb MB / dưới 20 MB]. Để bảo vệ dữ liệu và tránh lỗi ghi đơn hàng ngoại tuyến, hệ thống tạm ngừng lưu thêm đơn mới." (`storageTitle` / `storageBody*`) | Bộ nhớ thiết bị **chỉ còn @mb MB**, không đủ để lưu đơn ngoại tuyến. Vui lòng **giải phóng bớt bộ nhớ máy**. |
| 43 | Xác nhận | Popup mất mạng / Lỗi server (OfflineModeConfirmDialog) | "Mất kết nối mạng" / "Hệ thống đang gặp sự cố!" — "...Bạn vẫn có thể tiếp tục bán hàng; đơn hàng sẽ tự động đồng bộ khi có mạng/hệ thống hoạt động trở lại." (Nút: "Đóng" / "Bán hàng") (`reasonClientNetwork` / `dialogTitleServerDown`) | Tiêu đề: "Mất kết nối mạng" / "Hệ thống đang gặp sự cố". Nội dung: Vẫn có thể **tiếp tục bán hàng**; đơn hàng sẽ **tự động đồng bộ khi có mạng trở lại**. (Nút: "Đóng" / "Bán hàng" — giữ nguyên, chỉ bỏ "Bạn" và dấu chấm than) |
| 44 | Thông báo | Banner & Kết quả đồng bộ Offline | "Chế độ ngoại tuyến - @count đơn cần đồng bộ" · "Đang đồng bộ - @count đơn" · "Đã đồng bộ - @count đơn" · "Đã đồng bộ: @success thành công, @failed thất bại" · "Đồng bộ thành công" (`banner*` / `syncSingleSuccess`) | Giữ nguyên — đây là banner trạng thái thường trực (không phải thông báo cảnh báo một lần), nội dung đã rõ nghĩa và không lộ thuật ngữ kỹ thuật. Riêng dòng cuối bold lại: "**Đồng bộ thành công**". |
| 45 | Lỗi | Bấm đồng bộ khi Offline / Đồng bộ thất bại / Mã lỗi đồng bộ | "Vui lòng kiểm tra kết nối mạng" · "Đồng bộ thất bại: @error" · "Sản phẩm không đủ tồn kho" · "Đơn hàng xử lý thất bại trên hệ thống" · "Đơn hàng đã vượt quá số lần đồng bộ lại" (`error_messageOffline` / `offlineErrorCode.*`) | Vui lòng **kiểm tra kết nối mạng** để đồng bộ đơn hàng. · **Đồng bộ đơn hàng không thành công**: @error. *(giữ @error vì đây là lý do đã được hệ thống dịch sang tiếng Việt qua bộ ánh xạ mã lỗi, không phải mã lỗi gốc — [cần Dev xác nhận @error luôn là câu tiếng Việt đã dịch])* · Sản phẩm trong đơn **không đủ tồn kho** để đồng bộ. Vui lòng **kiểm tra lại tồn kho**. · Đơn hàng **xử lý thất bại trên hệ thống**. Vui lòng **thử đồng bộ lại hoặc báo kỹ thuật**. · Đơn hàng **đã vượt quá số lần đồng bộ lại cho phép**. Vui lòng **liên hệ kỹ thuật để xử lý**. |
| 46 | UI / Hint | Ghi chú QR Offline & Fallback mất mạng tải ảnh QR | "Vui lòng quét mã QR bên dưới để thanh toán (Mã tạm tính Offline)" · "Không có kết nối mạng. Vui lòng chuyển khoản thủ công theo thông tin trên." (`paymentOfflineQrCodeNote` / `offlineManualTransferHint`) | Vui lòng quét mã QR bên dưới để thanh toán (**mã QR tạm thời dùng khi ngoại tuyến**). · Không có kết nối mạng. Vui lòng **chuyển khoản thủ công theo thông tin bên trên**. |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-01)

Hai tình huống dưới đây cùng gốc từ một nguyên nhân (thiếu/sai thông tin cấu hình hoá đơn điện tử) và cùng tự nêu rõ trong câu gốc là phải "vào Cấu hình hóa đơn điện tử để bổ sung" — gộp chung 1 khối popup có nút điều hướng, theo đúng cách đã làm ở trang Bán hàng Web FR-01.

**STT 10 & 11 — Thiếu thông tin cấu hình hoá đơn điện tử**
- Tiêu đề: "Thông báo"
- Nội dung: "Chưa thể tạo đơn hàng vì **thông tin cấu hình hoá đơn điện tử chưa đầy đủ (@fields)**."
- Nút hành động: **"Mở Cấu hình hoá đơn điện tử"** (đi thẳng tới màn cấu hình hoá đơn điện tử để bổ sung thông tin đang thiếu)
- Nút phụ: "Đóng"

*(STT 10 thiếu trường cấu hình chung, STT 11 thiếu riêng mã số CQT trên ký hiệu máy tính tiền — cùng trỏ về một màn cấu hình nên dùng chung 1 mẫu popup, @fields tự điền đúng danh sách trường còn thiếu theo từng tình huống — [cần Dev xác nhận @fields đủ để phân biệt rõ 2 tình huống trong cùng mẫu popup].)*

## FR-02 — Tạo đơn theo loại hình kinh doanh đặc thù

| STT | Loại hình | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :-- | :-- | :-- | :-- | :-- | :-- |
| 1 | Lưu trú | Cảnh báo | Trả phòng khi phòng đang trống (chưa nhận) | "Vui lòng nhận phòng trước khi trả" | "Vui lòng **nhận phòng trước khi trả**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 2 | Lưu trú / DV giờ | Cảnh báo | Giờ trả ≤ giờ nhận / Giờ bắt đầu ≥ kết thúc | "Thời gian kết thúc phải lớn hơn thời gian bắt đầu" · "Thời gian bắt đầu phải nhỏ hơn thời gian kết thúc" | "**Thời gian kết thúc phải lớn hơn thời gian bắt đầu**." · "**Thời gian bắt đầu phải nhỏ hơn thời gian kết thúc**." (giữ nguyên câu gốc, chỉ thêm in đậm; 2 câu cùng một quy tắc — đề nghị Dev hợp nhất thành 1) |
| 3 | Dịch vụ giờ | Cảnh báo | Chưa chọn thời gian sử dụng để tính giá | "Vui lòng chọn thời gian sử dụng để tính giá" | "Vui lòng **chọn thời gian sử dụng để tính giá**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 4 | Lưu trú | Thông báo | Nhận phòng thành công | "Nhận phòng thành công" | "**Nhận phòng thành công**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 5 | Lưu trú | Xác nhận | Chuyển sang đơn phòng khác trên sơ đồ | "Xác nhận chuyển đến đơn hàng @area - @product" | "Xác nhận chuyển đơn sang **@area - @product**?" (viết lại ngắn gọn hơn — câu gốc "chuyển đến đơn hàng" dễ gây hiểu nhầm là gộp đơn) |
| 6 | Xăng dầu / Taxi | Cảnh báo | PTTT rỗng (Gas/Taxi cũ chọn "Khác") / chưa chọn PTTT Taxi | "Hình thức thanh toán không được để trống!" · "Vui lòng chọn phương thức thanh toán" | "**Hình thức thanh toán không được để trống**." (bỏ dấu chấm than theo chuẩn giọng văn) · "Vui lòng **chọn phương thức thanh toán**." (giữ nguyên câu gốc, chỉ thêm in đậm) — đề nghị Dev hợp nhất vì cùng một ý nghĩa |
| 7 | Bán xe | Lỗi | Bán xe nhưng chưa chọn khách hàng (đang là khách lẻ) | "Vui lòng chọn khách hàng" | "Không thể bán xe do **chưa chọn khách hàng**. Vui lòng **chọn khách hàng trước khi tiếp tục**." |
| 8 | Bán xe | Lỗi | Thiếu số khung/số máy hoặc chưa đủ thông tin xe | "Sản phẩm @productName yêu cầu nhập số khung xe" · "Sản phẩm @productName chưa nhập đủ thông tin xe" | "Sản phẩm @productName **yêu cầu nhập số khung xe**." (giữ nguyên câu gốc, chỉ thêm in đậm) · "Sản phẩm @productName **chưa nhập đủ thông tin xe**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 9 | Bán xe | Lỗi | Sai định dạng form thông tin xe (năm SX, chữ số) | "Vui lòng chọn @field" · "Năm sản xuất từ @min đến @max" · "Tối đa @digits chữ số phần nguyên/thập phân" | "Vui lòng **chọn đầy đủ thông tin xe còn thiếu**." (bỏ `@field` vì là tên trường kỹ thuật, không hiển thị trực tiếp cho người dùng) · "**Năm sản xuất phải trong khoảng @min – @max**." (giữ nguyên câu gốc, chỉ thêm in đậm) · "**Chỉ được nhập tối đa @digits chữ số phần nguyên/thập phân**." (giữ nguyên câu gốc, chỉ thêm in đậm) **[cần Dev xác nhận tên trường cụ thể đang thiếu để ghép đúng câu đầu tiên theo từng ngữ cảnh]** |
| 10 | Nhà thuốc | Cảnh báo | Tắt công tắc "Bán thuốc theo đơn" | "Nếu bạn không bật bán thuốc theo đơn, thì đơn thuốc bạn đang tạo sẽ không gửi lên CSDL Dược quốc gia" | "Nếu không bật **bán thuốc theo đơn**, đơn thuốc này **sẽ không được gửi lên Cơ sở dữ liệu Dược quốc gia**." (bỏ "bạn", viết đầy đủ "Cơ sở dữ liệu" thay vì viết tắt kỹ thuật "CSDL") |
| 11 | Nhà thuốc | Xác nhận | Thay thế đơn thuốc hiện tại bằng đơn thuốc khác | "Xác nhận thay thế đơn thuốc hiện tại bằng đơn thuốc trước đó?" | "Xác nhận thay thế đơn thuốc hiện tại bằng **đơn thuốc trước đó**?" (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 12 | Nhà thuốc | Xác nhận | Xóa dòng thuốc cuối thuộc đơn thuốc | "Bạn có muốn bán thuốc theo đơn nữa không?" | "Xoá dòng thuốc cuối sẽ tắt **bán thuốc theo đơn** cho đơn này. Tiếp tục?" (bỏ "bạn"; viết lại rõ nghĩa — câu gốc đặt câu hỏi mơ hồ, không nêu rõ hệ quả của việc xoá) **[cần PO xác nhận đúng ý nghĩa nghiệp vụ của câu hỏi gốc trước khi áp dụng]** |

*(STT 10: nội dung dài hơn chuẩn toast 1 dòng vì liên quan dữ liệu gửi Cơ quan quản lý dược — đề xuất hiển thị dạng cảnh báo/banner mở rộng hoặc popup xác nhận 2 nút ("Tiếp tục tắt" / "Giữ bật") thay vì toast ngắn, để người dùng không tắt nhầm một cấu hình có ảnh hưởng pháp lý. **[cần PO xác nhận có nâng thành popup xác nhận hay giữ dạng cảnh báo]**.)*

Không có mục nào trong FR-02 đủ điều kiện nâng cấp Toast → Popup có nút hành động theo quy tắc đã nêu ở đầu tài liệu (không có tính năng thay thế nào được nhắc trong câu gốc/SRS để gắn nút điều hướng).

## FR-03 — Đơn giao hàng

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :-- | :-- | :-- | :-- | :-- |
| 1 | Cảnh báo | Chạm chọn "Giao hàng" khi thiết bị đang ở chế độ Offline | "Chức năng không khả dụng trong chế độ ngoại tuyến" | "Không thể dùng chức năng Giao hàng do **thiết bị đang ở chế độ ngoại tuyến**. Vui lòng **kết nối mạng và thử lại**." |

Không có mục nào trong FR-03 đủ điều kiện nâng cấp Toast → Popup có nút hành động — đây là lỗi kết nối mạng thuần tuý, không có tính năng thay thế nào để gắn nút điều hướng.

## FR-04 — Thay thế đơn hàng

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :-- | :-- | :-- | :-- | :-- |
| 1 | Xác nhận | Bấm nút "Thay thế" trên màn tạo đơn thay thế | "Bạn có muốn tiếp tục Thay thế đơn hàng @idOrder ? Đơn hàng sẽ được thay thế khi hóa đơn thay thế hợp lệ. Lưu ý: Đơn hàng Thay thế có thể tiếp tục Thay thế." | "Xác nhận thay thế đơn hàng **@idOrder**? Đơn chỉ được thay thế khi **hóa đơn thay thế hợp lệ**." (bỏ "bạn"; rút gọn về đúng ≤25 chữ cho nội dung popup — xem ghi chú bên dưới cho phần lưu ý còn lại) |
| 2 | UI / Auto | Tick checkbox "Thay thế về 0" | Checkbox: "Thay thế về 0" · Dòng ghi chú tự sinh: "Thay thế cho đơn hàng \<mã đơn\>" | Checkbox: giữ nguyên "Thay thế về 0" **[cần PO xác nhận ý nghĩa cụ thể của "về 0" để cân nhắc đổi thành nhãn rõ nghĩa hơn cho người dùng 40+, ví dụ nêu rõ đại lượng nào được đặt về 0]** · Dòng ghi chú tự sinh: "Thay thế cho đơn hàng **@idOrder**" (đổi placeholder `<mã đơn>` thành `@idOrder` cho nhất quán với các placeholder khác trong tài liệu, không đổi nghĩa) |
| 3 | Lỗi | Không có quyền 0708 | "Bạn không có quyền truy cập chức năng này" | "**Không có quyền truy cập chức năng này**. Vui lòng **liên hệ quản trị viên để được cấp quyền**." (bỏ "bạn") |
| 4 | Lỗi | Lỗi kết nối / lỗi nghiệp vụ từ BE (và dùng chung validate FR-01) | "Không thể kết nối tới máy chủ / Quý khách vui lòng kiểm tra lại kết nối mạng" hoặc response.reason từ BE | "**Không thể kết nối tới máy chủ**. Vui lòng **kiểm tra lại kết nối mạng và thử lại**." (bỏ "Quý khách" cho thống nhất giọng văn với các tài liệu chị em). Trường hợp lỗi nghiệp vụ trả về từ máy chủ (`response.reason`): không hiển thị nguyên văn kỹ thuật — dùng đúng câu đã đề xuất tương ứng ở `docs/ban-hang/srs/de-xuat-toast-popup.md` FR-01 cho từng mã lỗi dùng chung. |

*(STT 1: câu gốc còn ghi chú nghiệp vụ quan trọng "Đơn hàng Thay thế có thể tiếp tục Thay thế" — để giữ nội dung popup chính ≤25 chữ, đề xuất hiển thị phần này thành dòng ghi chú nhỏ hơn bên dưới câu hỏi xác nhận, không gộp vào câu hỏi chính: "Lưu ý: đơn thay thế này vẫn có thể tiếp tục được thay thế sau đó." **[cần Dev/UX xác nhận popup xác nhận có hỗ trợ dòng ghi chú phụ cỡ chữ nhỏ hơn hay không]**.)*

Không có mục nào trong FR-04 đủ điều kiện nâng cấp Toast → Popup có nút hành động theo quy tắc đã nêu — STT 1 đã là Xác nhận có sẵn 2 lựa chọn, các STT còn lại không có tính năng thay thế nào được nhắc trong câu gốc/SRS.

## FR-05 — Huỷ đơn hàng

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :-- | :-- | :-- | :-- | :-- |
| 1 | Xác nhận | Xác nhận huỷ đơn (thường / trả hàng) | "Bạn có chắc chắn huỷ đơn hàng này?" (`order_showPopupCancelBill`) | "Xác nhận huỷ đơn hàng này?" (bỏ "Bạn" theo chuẩn giọng văn chung; không có lý do/hướng dẫn riêng nên không cần in đậm) |
| 2 | Xác nhận | Huỷ đơn đã phát hành HĐĐT | "Bạn có chắc chắn huỷ đơn hàng này? Hủy đơn hàng đồng thời hủy hóa đơn đã phát hành. Bạn vui lòng làm thông báo sai sót trên trang web Hóa đơn điện tử!" (`order_showPopupCancelBill` + `order_warningCancelInvoice`) | "Huỷ đơn sẽ **đồng thời huỷ hóa đơn điện tử đã phát hành**. Vui lòng tiếp tục để **lập thông báo sai sót**." (bỏ "Bạn" và dấu chấm than; bỏ cụm "trên trang web Hóa đơn điện tử" vì theo SRS mobile, Thông báo sai sót đã có màn hình riêng ngay trong App — không còn điều hướng sang trang web **[cần Dev/PO xác nhận lại câu gốc đang mô tả đúng luồng cũ, nay đã lỗi thời]**) |
| 3 | Lỗi | Gửi Thông báo sai sót nhưng để trống Tỉnh/TP | "Tỉnh thành không được để trống!" (`bills_provinceNotEmpty`) | "**Tỉnh/Thành phố** không được để trống." (bỏ dấu chấm than) |
| 4 | Xác nhận | Xác nhận gửi Thông báo sai sót | "Bạn có chắc chắn muốn huỷ đơn hàng này? (Hệ thống sẽ tự động hủy hóa đơn sau khi thông báo sai sót được CQT chấp thuận)" (`bills_notiConfirmSaveNotiError`) | "Xác nhận gửi thông báo sai sót? Hệ thống sẽ **tự động huỷ hóa đơn sau khi được cơ quan thuế chấp thuận**." (bỏ "Bạn"; viết lại "CQT" thành "cơ quan thuế" cho rõ nghĩa) |
| 5 | Cảnh báo | Đơn đang đồng bộ / xử lý | "Đang xử lý" (`bills_processing`) | "**Đơn hàng đang được xử lý**. Vui lòng **đợi trong giây lát**." |
| 6 | Cảnh báo | Chặn huỷ đơn online / sync lỗi khi offline | "Chức năng này không khả dụng trong chế độ offline" · "Chức năng không khả dụng trong chế độ ngoại tuyến" (`connectInternet_deleteOrderUnavailable` / `featureNotAvailableOffline`) | "Không thể huỷ đơn do **đang ở chế độ ngoại tuyến (mất kết nối mạng)**." (dùng chung 1 câu cho cả 2 locale key, thay "offline" bằng "ngoại tuyến" — đề nghị Dev hợp nhất 2 mã) |
| 7 | Lỗi | Không có quyền 0704 | "Bạn không có quyền truy cập chức năng này" (`account_userNotAuthorized`) | "**Không có quyền huỷ đơn hàng**. Vui lòng **liên hệ quản trị viên**." (bỏ "Bạn"; nêu rõ đúng chức năng đang bị chặn thay vì câu chung "chức năng này") |
| 8 | Thông báo | Kết quả API huỷ / TBSS | Hiển thị trực tiếp `result.reason` / `res.message.joinMessages` từ Backend (Dynamic BE response) | Không áp dụng — nội dung động từ BE, không phải câu cố định. |

*Không có dòng nào trong FR-05 đủ điều kiện nâng cấp Toast → Popup có nút hành động: các dòng Lỗi/Cảnh báo còn lại (STT 3, 5, 6, 7) đều là lỗi dữ liệu, trạng thái xử lý hoặc chặn quyền/kết nối — không có tính năng khác thay thế đúng nhu cầu, nên giữ nguyên dạng toast.*

## FR-06 — Xoá đơn hàng

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :-- | :-- | :-- | :-- | :-- |
| 1 | Xác nhận | Bấm nút "Xoá đơn hàng" | "Bạn có chắc muốn xoá đơn hàng @code này không?" (`bills_confirmRemoveOrder`) | "Xác nhận **xoá đơn hàng @code**?" (bỏ "Bạn"; giữ nguyên placeholder `@code`) |
| 2 | Thông báo | Xoá đơn thành công (online / chi tiết / sync) | "Xóa đơn hàng thành công" (`connectInternet_deleteOrderSuccess`) | "**Xoá đơn hàng thành công**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 3 | Thông báo | Xoá đơn offline tại danh sách khi đang mất mạng | "Đã xoá đơn. Sẽ đồng bộ lên server khi có mạng" (`connectInternet_deleteOrderOfflineScheduled`) | "Đã xoá đơn khỏi máy. Sẽ **tự cập nhật lên hệ thống khi có mạng**." (thay "server" bằng "hệ thống" để tránh thuật ngữ kỹ thuật) |
| 4 | Lỗi | Xoá đơn offline thất bại (đơn giản / kèm lý do) | "Xóa đơn hàng thất bại" · "Xóa đơn hàng thất bại: @error" (`deleteOrderFailedSimple` / `deleteOrderFailed`) | "**Xoá đơn hàng không thành công**. Vui lòng **thử lại**." — trường hợp có lý do: "Xoá đơn hàng không thành công do @error. Vui lòng **thử lại**." **[cần Dev xác nhận @error đã là câu tiếng Việt thường, không phải mã lỗi thô]** |
| 5 | Lỗi | Thiếu companyId hoặc orderId | "Không tìm thấy đơn hàng" (`bills_orderNotFound`) | "**Không tìm thấy đơn hàng**. Vui lòng **tải lại danh sách đơn và thử lại**." |
| 6 | Cảnh báo | Đơn đang đồng bộ / chặn xoá đơn server hoặc sync lỗi khi offline | "Đang xử lý" · "Chức năng này không khả dụng trong chế độ offline" (`bills_processing` / `deleteOrderUnavailable`) | Dùng chung câu với FR-05 STT 5 (xử lý) và STT 6 (ngoại tuyến). |
| 7 | Lỗi | Không có quyền 0709 / Lỗi BE dataFalse | "Bạn không có quyền truy cập chức năng này" · hoặc `dataFalse.first.error` (`account_userNotAuthorized` / Dynamic) | Trường hợp thiếu quyền: "**Không có quyền xoá đơn hàng**. Vui lòng **liên hệ quản trị viên**." (dùng chung mẫu với FR-05 STT 7, đổi "huỷ" thành "xoá"). Trường hợp `dataFalse.first.error`: Không áp dụng — nội dung động từ BE, không phải câu cố định. |

*Không có dòng nào trong FR-06 đủ điều kiện nâng cấp Toast → Popup có nút hành động: các dòng Lỗi/Cảnh báo còn lại (STT 4, 5, 6, 7) đều là lỗi đồng bộ/dữ liệu/quyền — không có tính năng khác thay thế đúng nhu cầu, nên giữ nguyên dạng toast.*

## FR-07 — Gộp/Tách đơn, Huỷ gộp/Huỷ tách

| STT | Thao tác | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :-- | :-- | :-- | :-- | :-- | :-- |
| 1 | Gộp | Lỗi | Chọn < 2 đơn để gộp | "Vui lòng chọn ít nhất hai đơn hàng để gộp đơn" | "Vui lòng chọn **ít nhất hai đơn hàng** để gộp đơn." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 2 | Gộp | Xác nhận | Bấm "Gộp đơn" sau khi chọn ≥ 2 đơn | "Gộp đơn hàng đồng thời sẽ hủy tất cả giảm giá đơn hàng, phụ thu và các chương trình khuyến mại" | "Gộp đơn hàng đồng thời sẽ **hủy tất cả giảm giá, phụ thu và khuyến mại** đang áp dụng trên các đơn." (giữ ý câu gốc, chỉ thêm in đậm và rút gọn cho vừa popup) |
| 3 | Tách | Xác nhận | Bấm "Tách đơn" ở danh sách đơn | "Tách đơn hàng đồng thời sẽ hủy tất cả giảm giá đơn hàng, phụ thu và các chương trình khuyến mại" | "Tách đơn hàng đồng thời sẽ **hủy tất cả giảm giá, phụ thu và khuyến mại** đang áp dụng trên đơn." (giữ ý câu gốc, chỉ thêm in đậm và rút gọn) |
| 4 | Tách | Lỗi | Bấm thêm đơn tách khi không còn SP dư | "Không còn sản phẩm nào để tách" | "**Không còn sản phẩm nào để tách**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 5 | Tách | Lỗi | Bấm xoá khi chỉ còn 2 đơn tách | "Phải có ít nhất 2 đơn hàng" | "Không thể xoá thêm do **tách đơn phải giữ ít nhất 2 đơn hàng**." |
| 6 | Tách | Lỗi | Có đơn tách chưa chọn SP nào | "Cần chọn ít nhất một sản phẩm để thực hiện tách đơn" | "Cần chọn **ít nhất một sản phẩm** để thực hiện tách đơn." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 7 | Tách | Lỗi | SP gốc chưa được phân bổ đủ 100% SL | "Sản phẩm @productName chưa phân bổ đủ số lượng" | "Sản phẩm @productName **chưa phân bổ đủ số lượng**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 8 | Tách | Xác nhận | Xác nhận gửi yêu cầu tách đơn | "Bạn muốn tách đơn @code thành @count đơn chứ?" | "Xác nhận **tách đơn @code thành @count đơn**?" (bỏ "Bạn muốn…chứ" theo giọng văn trang trọng) |
| 9 | Tách | Thông báo | Tách đơn thành công | "Tách đơn hàng @code thành công" | "**Tách đơn hàng @code thành công**." |
| 10 | Huỷ gộp/tách | Xác nhận | Bấm "Hủy gộp đơn" / "Hủy tách đơn" | "Bạn có muốn hủy gộp đơn hàng @code ?" · "Bạn có muốn hủy tách đơn hàng @code ?" | "Xác nhận **huỷ gộp đơn hàng @code**?" · "Xác nhận **huỷ tách đơn hàng @code**?" (bỏ "Bạn có muốn") |

*(Không có dòng nào trong FR-07 đủ điều kiện nâng cấp Toast → Popup có nút hành động: các lỗi đã là chỉ dẫn trực tiếp, không có thao tác thay thế nào khác ngoài chính luồng Gộp/Tách/Huỷ đang mô tả.)*

## FR-08 — Trả hàng, Huỷ phiếu trả

| STT | Thao tác | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :-- | :-- | :-- | :-- | :-- | :-- |
| 1 | Trả hàng | Lỗi | Đơn đã trả hết hàng trước đó | "Không thể trả hàng do sản phẩm của đơn hàng đã được trả hết trước đó!" | "Không thể trả hàng do **sản phẩm trong đơn đã được trả hết trước đó**." (bỏ dấu chấm than) |
| 2 | Trả hàng | Lỗi | Đơn còn dư nợ (debt != 0) | "Đơn hàng của bạn còn dư nợ, vui lòng thanh toán trước khi trả hàng!" | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-08). |
| 3 | Trả hàng | Xác nhận | HĐ đã phát hành nhưng trạng thái thuế không hợp lệ/đang kiểm tra | "Đơn hàng này có trạng thái thái hóa đơn là không hợp lệ. Trả đơn hàng thì sinh ra đơn hàng mới? Bạn có muốn tiếp tục?" | "Hoá đơn của đơn này **đang ở trạng thái không hợp lệ**. Trả hàng sẽ **tạo một đơn hàng mới**. Tiếp tục?" (sửa lỗi lặp chữ "trạng thái thái", bỏ "Bạn") |
| 4 | Trả hàng | Xác nhận | Đơn chưa đẩy lên HĐĐT | "Đơn hàng này chưa được đẩy lên hóa đơn. Nếu bạn trả hàng thì đơn hàng này bị hủy đi. Bạn có muốn tiếp tục không?" | "Đơn hàng chưa được đẩy lên hoá đơn. Trả hàng sẽ **huỷ đơn hàng này**. Tiếp tục?" (bỏ "bạn") |
| 5 | Trả hàng | Xác nhận | Đơn có HĐ mới tạo lập trên EasyInvoice | "Đơn hàng đã tồn tại hóa đơn mới tạo lập trên hệ thống HĐĐT EasyInvoice. Nếu bạn trả hàng thì đơn hàng này bị hủy đi. Bạn có muốn tiếp tục không?" | "Đơn hàng đã có **hoá đơn mới trên hệ thống EasyInvoice**. Trả hàng sẽ **huỷ đơn hàng này**. Tiếp tục?" (bỏ "bạn") |
| 6 | Trả hàng | Xác nhận | Xác nhận trả hàng trước khi mở màn hoàn tiền | "Bạn chắc chắn muốn trả hàng. Đơn hàng trả hàng sẽ thành công khi hóa đơn điều chỉnh hợp lệ" | "Xác nhận trả hàng. Giao dịch chỉ hoàn tất khi **hoá đơn điều chỉnh hợp lệ**." (bỏ "Bạn") |
| 7 | Trả hàng | Thông báo | Trả hàng thành công | "Trả hàng thành công" | "**Trả hàng thành công**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 8 | Trả hàng | Cảnh báo | Chưa trả đủ SL tối thiểu sản phẩm khuyến mại | "Do hàng trả không đủ điều kiện khuyến mại, phải trả tối thiểu @quantity sản phẩm khuyến mại" | "Chưa đủ **điều kiện khuyến mại**. Trả **tối thiểu @quantity sản phẩm khuyến mại**." |
| 9 | Trả hàng | Cảnh báo | Trả SP khuyến mại/topping khi chưa trả SP chính | "Phải trả sản phẩm "@product" trước khi trả sản phẩm khuyến mại của nó" | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-08). |
| 10 | Trả hàng | Cảnh báo | Đơn không còn đủ điều kiện CTKM → thu hồi toàn bộ quà | "Đơn hàng không còn đủ điều kiện áp dụng CTKM, toàn bộ sản phẩm khuyến mại sẽ được thu hồi" | "Đơn không còn đủ **điều kiện khuyến mại**, toàn bộ **quà sẽ bị thu hồi**." |
| 11 | Trả hàng | Lỗi | Chưa chọn SP nào để trả | "Vui lòng chọn ít nhất một sản phẩm để trả hàng" | "Vui lòng chọn **ít nhất một sản phẩm** để trả hàng." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 12 | Trả hàng | Lỗi | Voucher trả không hợp lệ (>1 voucher 100+300) | "Không thể trả hàng" | "Không thể trả hàng do **voucher áp dụng không hợp lệ**. Vui lòng **kiểm tra lại voucher**." **[cần Dev xác nhận rõ điều kiện "không hợp lệ" ở đây — ví dụ đang kết hợp đồng thời voucher giảm 100% và voucher 300k]** |
| 13 | Trả hàng | Lỗi | SP quản lý lô chưa chọn lô nhập lại | "Sản phẩm "@productName" chưa chọn lô" | "Sản phẩm @productName **chưa chọn lô**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 14 | Huỷ phiếu trả | Xác nhận | Bấm "Hủy đơn hàng" trên phiếu trả | "Bạn có chắc chắn huỷ đơn hàng này?" | "Xác nhận **huỷ phiếu trả hàng này**?" (bỏ "Bạn có chắc chắn") |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-08)

**STT 2 — Đơn còn dư nợ, chưa thể trả hàng**
- Tiêu đề: "Thông báo"
- Nội dung: "Đơn hàng còn dư nợ chưa thanh toán nên **chưa thể trả hàng**."
- Nút hành động: **"Thanh toán ngay"** (mở thẳng màn thanh toán dư nợ của đơn)
- Nút phụ: "Đóng"

**STT 9 — Trả sản phẩm khuyến mại/topping khi chưa trả sản phẩm chính**
- Tiêu đề: "Thông báo"
- Nội dung: "Cần trả sản phẩm @product trước khi trả **sản phẩm khuyến mại đi kèm**."
- Nút hành động: **"Thêm @product vào phiếu trả"** (tự động thêm sản phẩm chính vào danh sách trả cùng lúc)
- Nút phụ: "Bỏ sản phẩm khuyến mại khỏi phiếu trả" (loại riêng dòng khuyến mại này, giữ nguyên các dòng khác đang trả)

*(Cần PO/Dev xác nhận màn Trả hàng có hỗ trợ tự thêm sản phẩm chính vào phiếu trả bằng một thao tác hay phải quay lại chọn thủ công.)*

## FR-09 — Khu vực, Bàn/Phòng, Gọi món QR & Đặt chỗ

| STT | Nhóm | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :-- | :-- | :-- | :-- | :-- | :-- |
| 1 | Khu vực/Bàn | Lỗi | Không có quyền viewArea / addArea | "Bạn không có quyền truy cập chức năng này" | "**Không có quyền truy cập chức năng này**." (bỏ "Bạn") |
| 2 | Khu vực/Bàn | Xác nhận | Thao tác CRUD Khu vực/Bàn khi đang Offline | "Mất kết nối — Hệ thống tạm thời mất kết nối. Bạn vẫn có thể tiếp tục bán hàng, đơn hàng sẽ tự động đồng bộ ngay khi có kết nối trở lại." | Tiêu đề: "Mất kết nối". Nội dung: "Hệ thống tạm mất kết nối. Đơn hàng sẽ **tự động đồng bộ khi có mạng trở lại**." (bỏ "Bạn", rút gọn cho vừa popup) |
| 3 | Khu vực/Bàn/Đặt | Xác nhận | Thoát / Huỷ khi đã thay đổi dữ liệu chưa lưu | "Bỏ thay đổi? Bạn có thay đổi chưa lưu. Bạn có chắc muốn huỷ bỏ các thay đổi này?" | Tiêu đề: "Bỏ thay đổi?". Nội dung: "Có thay đổi chưa lưu. Xác nhận **huỷ bỏ các thay đổi này**?" (bỏ "Bạn") |
| 4 | Khu vực/Bàn | Cảnh báo | Chạm bàn đang có đơn khi ở chế độ Sửa | "@table Đang sử dụng, không thể chỉnh sửa" | "@table **đang sử dụng**, không thể chỉnh sửa." (giữ gần nguyên câu gốc, chỉ thêm in đậm) |
| 5 | Khu vực/Bàn | Xác nhận | Xoá Khu vực, Bàn, Hạng phòng, Phòng | "Bạn có chắc muốn xoá @area?" (Nút: "Đồng ý") | "Xác nhận **xoá @area**?" (Nút: "Đồng ý" — giữ nguyên nút) |
| 6 | Khu vực/Bàn | Badge | Thẻ bàn có đơn offline chưa đồng bộ | "OFFLINE (Chưa sync)" | "OFFLINE (Chưa đồng bộ)" (thay "sync" bằng tiếng Việt, không lộ thuật ngữ kỹ thuật) |
| 7 | QR Order | Thông báo | Nhận đơn gọi món QR / Xác nhận phục vụ QR | "Nhận đơn thành công" · "Xác nhận" | "**Nhận đơn thành công**." (giữ nguyên câu gốc, chỉ thêm in đậm) · "Xác nhận" (giữ nguyên — nhãn nút) |
| 8 | QR Order | Xác nhận | Từ chối / Huỷ đơn gọi món QR | Sheet "Lý do hủy": "Khách không ở quán" / "Khác" ("Nhập lý do hủy") | Tiêu đề sheet: "Lý do huỷ đơn". Lựa chọn: "Khách không có mặt tại quán" (sửa "ở quán" cho trang trọng hơn) / "Khác" (hiện ô "Nhập lý do huỷ") |
| 9 | Giá phòng | Lỗi | Điều kiện giá chưa chọn thứ/ngày hoặc trùng ngày/thứ | "Bắt buộc phải chọn ít nhất 1 thứ hoặc 1 ngày" · "Điều kiện ngày hoặc thứ không được trùng" · "Điều kiện @index1 và @index2 không được trùng ngày hoặc thứ" | "Bắt buộc phải chọn **ít nhất 1 thứ hoặc 1 ngày**." · "**Điều kiện ngày hoặc thứ không được trùng**." · "**Điều kiện @index1 và @index2 không được trùng ngày hoặc thứ**." (giữ nguyên 3 câu gốc, chỉ thêm in đậm — đây là câu quy tắc, tự thân đã là hướng dẫn) |
| 10 | Giá phòng | Lỗi | Điều kiện giá chưa thiết lập giá nào / trống ngày đặc biệt | "Điều kiện giá thứ @index chưa có giá nào được thiết lập" · "Không được để trống thiết lập giá với điều kiện ngày đặc biệt thứ @index" | "Điều kiện giá thứ @index **chưa có giá nào được thiết lập**." · "**Không được để trống thiết lập giá** với điều kiện ngày đặc biệt thứ @index." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 11 | Giá phòng | Lỗi | Bật giá bao gồm VAT nhưng thiếu giá sau thuế | "Chưa nhập giá theo ngày / block / thời gian sử dụng / khung giờ sau thuế" | "**Chưa nhập giá sau thuế** theo hình thức tính giá đang chọn." **[cần Dev xác nhận hiển thị đúng 1 hình thức (ngày/block/thời gian sử dụng/khung giờ) đang thiếu thay vì liệt kê cả 4]** |
| 12 | Giá phòng | Lỗi | Thiếu thời gian hoặc giá Block | "Thời gian Block không được để trống" · "Giá theo Block không được để trống" | "**Thời gian Block** không được để trống." · "**Giá theo Block** không được để trống." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 13 | Giá phòng | Lỗi | Lỗi giá theo thời gian sử dụng (trống / không tăng dần) | "Thời gian hoặc giá theo thời gian sử dụng không được để trống" · "Giá theo thời gian sử dụng, thời gian của dòng sau phải lớn hơn thời gian của dòng trước" | "**Thời gian hoặc giá theo thời gian sử dụng** không được để trống." · "**Thời gian của dòng sau phải lớn hơn dòng trước**." (giữ ý câu gốc, chỉ thêm in đậm và rút gọn câu 2 cho vừa độ dài) |
| 14 | Giá phòng | Lỗi | Lỗi khung giờ (trống / từ giờ == đến giờ / giao nhau) | "Thời gian hoặc giá theo khung giờ không được để trống" · "...thời gian từ giờ không được trùng với thời gian đến đến" · "...khung giờ của các dòng không được có khoảng chung" | "**Thời gian hoặc giá theo khung giờ** không được để trống." · "**Giờ bắt đầu và giờ kết thúc không được trùng nhau**." (sửa lỗi lặp chữ "đến đến" trong câu gốc) · "**Khung giờ giữa các dòng không được trùng nhau**." |
| 15 | Đặt bàn F&B | Lỗi | Số lượng người ≤ 0 hoặc để trống | "Số lượng người phải lớn hơn 0" | "**Số lượng người phải lớn hơn 0**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 16 | Đặt bàn F&B | Xác nhận | Huỷ / Xoá lịch hẹn đặt bàn | "Bạn có chắc muốn huỷ lịch hẹn này?" · "Bạn có chắc muốn xoá lịch hẹn này?" | "Xác nhận **huỷ lịch hẹn này**?" · "Xác nhận **xoá lịch hẹn này**?" (bỏ "Bạn có chắc muốn") |
| 17 | Đặt phòng | Xác nhận | Xoá lịch đặt phòng / Xoá 1 phòng khỏi lịch đặt | "Bạn có chắc muốn xóa lịch đặt phòng này không?" · "Bạn có thực sự muốn xóa phòng này không?" | "Xác nhận **xoá lịch đặt phòng này**?" · "Xác nhận **xoá phòng này khỏi lịch đặt**?" (bỏ "Bạn") |
| 18 | Đặt phòng | Cảnh báo | Đổi giờ check-in/out làm trùng lịch phòng đã chọn | "Phòng bạn chọn đã được đặt trong thời gian này. Vui lòng chọn phòng khác hoặc đổi thời gian." | "Phòng này **trùng lịch đặt khác**. Vui lòng **chọn phòng khác hoặc đổi giờ**." (bỏ "bạn chọn", rút gọn cho vừa độ dài) |
| 19 | Đặt phòng | Lỗi | Xoá lịch đặt khi bookedRoomId == null | "Phòng được chọn có reservation id là null!" | "**Không xác định được phòng cần xoá**. Vui lòng **tải lại trang và thử lại**." (bỏ mã thô "reservation id", "null"; bỏ dấu chấm than) **[cần Dev xác nhận nguyên nhân cụ thể — có thể do dữ liệu phòng bị lỗi đồng bộ]** |

*(Không thêm khối nâng cấp Toast → Popup cho FR-09: các dòng Lỗi ở đây đều là quy tắc cấu hình giá/dữ liệu bắt buộc, không có một tính năng khác giải quyết thay; STT 18 có thể là ứng viên nếu Dev xác nhận màn đặt phòng cho xem nhanh lịch phòng đang trùng, nhưng hiện chưa có tài liệu nào xác nhận tính năng đó tồn tại nên không đưa vào để tránh bịa.)*
