# Đề xuất nội dung Toast/Popup — Nghiệp vụ Đơn hàng (Mobile)

**Nguồn:** `docs/don-hang/mobile/srs-don-hang-mobile.html` (SRS Nghiệp vụ Đơn hàng — EasyPOS Mobile App/Flutter, mục 4.1 → 4.6 — Danh mục Toast/Dialog/Popup của FR-01 Thay thế đơn hàng, FR-02 Huỷ đơn hàng, FR-03 Xoá đơn hàng, FR-04 Gộp/Tách đơn (và Huỷ gộp/Huỷ tách), FR-05 Trả hàng, FR-06 Danh sách & Chi tiết đơn hàng). Đây là **bản Mobile**, chạy song song với bản Web **`docs/don-hang/de-xuat-toast-popup-don-hang.md`** (cùng domain Đơn hàng, route `/bill`) — hai tài liệu dùng chung một khung đề xuất; câu nào trùng tình huống giữa Web và Mobile thì dùng chung đúng câu đã viết bên Web để giữ nhất quán trải nghiệm hai nền tảng.

**Phạm vi:** chỉ gồm thao tác hậu bán hàng trên App Mobile/Tablet (Flutter) — Thay thế đơn (kể cả "Thay thế về 0"), Huỷ một đơn (chưa hoàn thành/đã hoàn thành/phiếu trả) kèm Thông báo sai sót HĐĐT, Xoá đơn (đã huỷ/offline), Gộp đơn, Tách đơn, Huỷ gộp đơn, Huỷ tách đơn, Trả hàng, Huỷ phiếu trả, Danh sách & Chi tiết đơn hàng. Tạo đơn hàng (CORE), loại hình kinh doanh đặc thù, đơn giao hàng, Khu vực/Bàn/Phòng, Thanh toán (FR-08 → FR-13 bên Web) không lặp lại ở đây — xem SRS Nghiệp vụ Bán hàng Mobile và bản đề xuất toast Bán hàng Mobile (`docs/ban-hang/mobile/de-xuat-toast-popup-mobile.md`).

**Mục tiêu:** Một thông báo lỗi tốt cần trả lời ngắn gọn 3 câu hỏi: (1) Chuyện gì vừa xảy ra — bằng ngôn ngữ người dùng, không phải mã lỗi/locale key kỹ thuật; (2) Vì sao (nếu biết) — nêu đúng nguyên nhân nghiệp vụ; (3) Giờ phải làm gì — hướng dẫn hành động cụ thể, ngắn gọn. Khung này do PO đề xuất, **chưa chốt chính thức** với Product/Design/CTO — tài liệu này là bước soạn đề xuất cụ thể theo khung đó cho riêng bản Mobile của màn Đơn hàng.

**Nguyên tắc đề xuất ở đây** (bộ chuẩn hợp nhất, áp dụng cho mọi câu trong tài liệu — copy từ bản Web Đơn hàng để giữ nhất quán hai nền tảng):

* **Người đọc:** chủ hộ kinh doanh (HKD) ngoài 40 tuổi, dùng điện thoại, không quen máy tính, chỉ liếc toast 1–3 giây. Đọc lướt một lần phải hiểu ngay (1) việc gì không thực hiện được / chuyện gì xảy ra, (2) phải làm gì.
* **Giọng văn trang trọng, lịch sự, dễ hiểu** (chuẩn phần mềm như Sapo/KiotViet — xem mục tham khảo bên dưới):
  * Câu đầy đủ, có đối tượng rõ ràng; không câu cụt, không thiếu chủ ngữ.
  * Mẫu câu: lỗi chặn thao tác "**Không thể [làm việc] [đối tượng]** do [nguyên nhân]."; lỗi hệ thống "**[Việc] không thành công**. Vui lòng **thử lại** hoặc liên hệ tổng đài."; thiếu dữ liệu bắt buộc "Vui lòng **nhập/chọn [trường]**."; thành công "**[Việc] [đối tượng] thành công**."
  * Không dùng: mẫu "Chưa [làm] được…", "Hãy", "bạn", dấu chấm than, khẩu ngữ ("rồi", "lạ", "đi", "chưa xong", "không còn", "bị sai", "cái khác", "nhờ"); không đổ lỗi cho người dùng.
  * Không dùng thuật ngữ kỹ thuật (id, locale key, request, `response.reason`, đồng bộ (sync) nếu có thể tránh, CSDL, comId…). Giữ đúng thuật ngữ đang dùng trên màn Đơn hàng: "đơn hàng", "gộp đơn/tách đơn", "huỷ gộp/huỷ tách", "hoá đơn điện tử (HĐĐT)/EasyInvoice (EI)", "cơ quan thuế (CQT)", "thông báo sai sót (04/SS)", "phiếu trả hàng", "dư nợ/ghi nợ", "ngoại tuyến (offline)/đồng bộ".
* **Nội dung:** không bịa hoặc che nguyên nhân — lỗi kỹ thuật người dùng không tự gây ra vẫn nêu đúng việc không thực hiện được + nguyên nhân thật bằng lời thường + hành động khớp nguyên nhân. Hướng dẫn phải là hành động cụ thể, không "Vui lòng kiểm tra lại" chung chung. Giữ nguyên placeholder kiểu `@idOrder`, `@code`, `@productName`, `@error`, `@quantity`, `@count`, `@mb`… (App Mobile dùng cú pháp `@xxx` thay vì `{0}` như bản Web); chỗ cần thêm dữ liệu ghi **[cần Dev trả thêm …]**. Những chỗ đang **im lặng** được đề xuất bổ sung toast; những chỗ **câu sai ngữ cảnh/mơ hồ/thiếu nguyên nhân/mã thô** được viết lại đúng ngữ cảnh thật, không chỉ sửa chữ.
* **Độ dài** (đếm theo chữ): toast lỗi/cảnh báo 8–12 chữ, tối đa 15; toast thành công 3–6 chữ, tối đa 8; nội dung popup tối đa 25 chữ. Cần giải thích dài hơn thì nâng thành popup.
* **In đậm:** in đậm **lý do** và **hướng dẫn** (việc người dùng cần làm); KHÔNG in đậm vế báo sự việc ("Không thể…", "… không thành công"). Tối đa 2 cụm/câu, không in đậm cả câu.
* **Ưu tiên giữ câu gốc:** câu gốc đã rõ nghĩa, đúng, đủ ngắn thì **giữ nguyên câu gốc**, chỉ thêm in đậm (ghi chú "giữ nguyên câu gốc, chỉ thêm in đậm"). Chỉ viết lại khi câu gốc có lỗi thật: mã thô, sai nghĩa, mơ hồ, thiếu hướng dẫn, sai chính tả, lộ thuật ngữ kỹ thuật. **Không thêm quy tắc/nguyên nhân không có trong SRS.**
* **Câu dùng chung:** các câu trùng tình huống trong cùng FR, giữa các FR trong tài liệu này, hoặc **trùng với một câu đã viết trong bản Web Đơn hàng** (`docs/don-hang/de-xuat-toast-popup-don-hang.md`) thì dùng đúng một câu — ghi "Dùng chung câu với STT x" (cùng tài liệu) hoặc "Dùng chung câu với SRS Web, mục FR-x STT x" (khác tài liệu).
* **Nâng cấp Toast → Popup có nút hành động:** chỉ áp dụng khi hệ thống đã có sẵn một tính năng KHÁC (đã tài liệu hoá) giải quyết đúng nhu cầu thật, không bịa thêm tính năng mới.
* **Cấu trúc:** cột "Nội dung hiện tại" giữ nguyên văn SRS (bỏ LocaleKey/ghi chú kỹ thuật trong ngoặc); "Dùng chung câu với STT x" nghĩa là dùng đúng câu đề xuất của STT đó.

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
| Nội dung popup | 15–20 chữ | 25 chữ | Lý do bị chặn + gợi ý; hành động nằm ở nút (nhãn nút ≤5 chữ) |

* **Trang trọng nhưng dễ hiểu:** dùng từ chuẩn mực của phần mềm ("không thể", "không thành công", "đã tồn tại", "là bắt buộc", "không được vượt quá", "không đủ", "chưa hoàn thành", "không tồn tại hoặc đã bị xoá"; "không hợp lệ" chỉ khi kèm lý do hoặc hướng xử lý) thay cho khẩu ngữ; tránh thuật ngữ kỹ thuật (id, request, định dạng, đồng bộ, CSDL, batch).
* Dùng "Vui lòng", không dùng "Hãy", không dùng "bạn"; không dấu chấm than; không đổ lỗi ("Bạn đã nhập sai" → "Số lượng không hợp lệ").

**Nguồn:** [Sapo – lỗi nhập file đơn hàng](https://help.sapo.vn/xu-ly-loi-thuong-gap-khi-nhap-file-don-hang-tren-sapo-omniai) · [KiotViet – quản lý hàng hoá trong kho](https://www.kiotviet.vn/huong-dan-su-dung-kiotviet/fnb-hang-hoa/quan-ly-hang-hoa-trong-kho-hang/) · [Material Design – Snackbars](https://material.io/components/snackbars) · [Shopify Polaris – Toast](https://polaris.shopify.com/components/deprecated/toast) · [Google – Set the right tone](https://developers.google.com/tech-writing/error-messages/set-tone) · [Microsoft – Error message guidelines](https://learn.microsoft.com/en-us/windows/win32/debug/error-message-guidelines) · [Workday – Error and alert messages](https://canvas.workday.com/content/ui-text/error-alert-messages)

---

FR-01 — Thay thế đơn hàng (Replace Order)
-------------------------------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 1.1 | Xác nhận | Bấm nút "Thay thế" trên màn tạo đơn thay thế | "Bạn có muốn tiếp tục Thay thế đơn hàng @idOrder ? Đơn hàng sẽ được thay thế khi hóa đơn thay thế hợp lệ. Lưu ý: Đơn hàng Thay thế có thể tiếp tục Thay thế." | "Xác nhận thay thế đơn hàng @idOrder? Đơn chỉ được thay thế khi **hóa đơn thay thế hợp lệ**." (bỏ "Bạn"; ghi chú phụ "đơn Thay thế có thể tiếp tục được thay thế" không phải điều kiện chặn ngay lúc này — đề xuất chuyển thành dòng chú thích nhỏ dưới nút thay vì nhét vào câu chính để không vượt quá độ dài popup khuyến nghị) |
| 1.2 | UI / Auto | Tick checkbox "Thay thế về 0" | Checkbox: "Thay thế về 0" · Dòng ghi chú tự sinh: "Thay thế cho đơn hàng <mã đơn>" | (giữ nguyên — đây là nhãn checkbox và dòng ghi chú hệ thống tự điền, không phải thông báo lỗi/cảnh báo, đã đủ rõ nghĩa) |
| 1.3 | Lỗi | Không có quyền 0708 (`replaceOrder`) | "Bạn không có quyền truy cập chức năng này" | "Không thể thực hiện thao tác do **không đủ quyền truy cập**." (bỏ "Bạn"; Mobile đã hiện toast nêu rõ nguyên nhân ngay, không đăng xuất âm thầm như hành vi tương ứng bên Web — xem SRS Web mục FR-00 STT 5) |
| 1.4 | Lỗi | Lỗi kết nối/lỗi nghiệp vụ từ BE khi lưu đơn thay thế | "Không thể kết nối tới máy chủ / Quý khách vui lòng kiểm tra lại kết nối mạng" hoặc `response.reason` từ BE | "Mất kết nối internet, vui lòng **kiểm tra lại đường truyền và thử lại sau**." (áp dụng mẫu lỗi mất mạng dùng chung toàn hệ thống) — các lỗi nghiệp vụ còn lại khi lưu đơn thay thế (tồn kho, lô, IMEI, voucher hết hạn, mã CQT…) dùng chung validate của màn Tạo đơn hàng. *(Ngoài phạm vi tài liệu này — xem SRS Bán hàng Mobile.)* |

FR-02 — Huỷ đơn hàng (Cancel Bill)
-------------------------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 2.1 | Xác nhận | Xác nhận huỷ đơn (thường/trả hàng) | "Bạn có chắc chắn huỷ đơn hàng này?" | Dùng chung câu với SRS Web, mục FR-04 STT 4.1 → "Có chắc chắn muốn hủy đơn hàng này không?" · Hủy bỏ / Hủy đơn hàng (giữ nguyên câu gốc, bỏ "Bạn") |
| 2.2 | Xác nhận (rủi ro — xem ghi chú cuối tài liệu) | Huỷ đơn đã phát hành HĐĐT (hoá đơn chưa bị khoá) | "Bạn có chắc chắn huỷ đơn hàng này? Hủy đơn hàng đồng thời hủy hóa đơn đã phát hành. Bạn vui lòng làm thông báo sai sót trên trang web Hóa đơn điện tử!" | "Có chắc chắn hủy đơn hàng này không? Hủy đơn **đồng thời hủy luôn hóa đơn đã phát hành**. Vui lòng **lập thông báo sai sót trên trang Hóa đơn điện tử**." (bỏ "Bạn", bỏ dấu chấm than) |
| 2.3 | Lỗi | Gửi Thông báo sai sót nhưng để trống Tỉnh/TP | "Tỉnh thành không được để trống!" | Dùng chung câu với SRS Web, mục FR-05 STT 5.8 → "Vui lòng **chọn tỉnh/thành**." |
| 2.4 | Xác nhận | Xác nhận gửi Thông báo sai sót | "Bạn có chắc chắn muốn huỷ đơn hàng này? (Hệ thống sẽ tự động hủy hóa đơn sau khi thông báo sai sót được CQT chấp thuận)" | "Có chắc chắn muốn hủy đơn hàng này không? **Hệ thống sẽ tự động hủy hóa đơn sau khi thông báo sai sót được cơ quan thuế (CQT) chấp thuận**." (bỏ "Bạn", chỉ thêm in đậm cho phần ghi chú) |
| 2.5 | Cảnh báo | Đơn đang đồng bộ/xử lý | "Đang xử lý" | "Đơn hàng **đang được xử lý**. Vui lòng **thử lại sau giây lát**." (câu gốc chỉ 2 chữ, chưa đủ ý — bổ sung hướng dẫn) |
| 2.6 | Cảnh báo | Chặn huỷ đơn online / sync lỗi khi offline | "Chức năng này không khả dụng trong chế độ offline" · "Chức năng không khả dụng trong chế độ ngoại tuyến" | "Chức năng này **không dùng được khi đang ngoại tuyến**. Vui lòng **kết nối mạng để sử dụng**." (gộp 2 câu trùng ý thành 1, giữ đúng thuật ngữ "ngoại tuyến" đang dùng trên App) |
| 2.7 | Lỗi | Không có quyền 0704 (`cancelOrder`) | "Bạn không có quyền truy cập chức năng này" | Dùng chung câu với FR-01 STT 1.3. |
| 2.8 | Thông báo | Kết quả API huỷ / Thông báo sai sót | Hiển thị trực tiếp `result.reason` / `res.message.joinMessages` từ Backend | Giữ nguyên cơ chế hiển thị đúng nguyên nhân thật từ hệ thống khi có; trường hợp không đọc được nguyên nhân cụ thể (mã thô/rỗng) thì thay bằng: "Thao tác **không thành công**. Vui lòng **thử lại** hoặc liên hệ tổng đài." — không hiện mã thô cho người dùng. |

FR-03 — Xoá đơn hàng (Delete Bill)
-------------------------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 3.1 | Xác nhận | Bấm nút "Xoá đơn hàng" | "Bạn có chắc muốn xoá đơn hàng @code này không?" | "Có chắc chắn muốn xoá đơn hàng @code này không?" · Hủy bỏ / Xóa đơn hàng (bỏ "Bạn", theo đúng cách đã áp dụng ở SRS Web mục FR-06 STT 6.1) |
| 3.2 | Thông báo | Xoá đơn thành công (online/chi tiết/sync) | "Xóa đơn hàng thành công" | Dùng chung câu với SRS Web, mục FR-06 STT 6.3 (phần thành công) → "**Xoá đơn hàng thành công**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 3.3 | Thông báo | Xoá đơn offline tại danh sách khi đang mất mạng | "Đã xoá đơn. Sẽ đồng bộ lên server khi có mạng" | "**Đã xoá đơn hàng**. Dữ liệu sẽ **đồng bộ lên hệ thống khi có mạng**." (giữ ý gốc, đổi "server" thành "hệ thống" cho đúng giọng văn không thuật ngữ kỹ thuật) |
| 3.4 | Lỗi (lộ lý do kỹ thuật) | Xoá đơn offline thất bại (đơn giản/kèm lý do) | "Xóa đơn hàng thất bại" · "Xóa đơn hàng thất bại: @error" | "Xóa đơn hàng **không thành công**. Vui lòng **thử lại**." · Trường hợp có lý do cụ thể: "Xóa đơn hàng không thành công do **@error**." **[cần Dev xác nhận @error luôn là câu tiếng Việt dễ hiểu đã được dịch sẵn, không phải mã lỗi/exception kỹ thuật thô]** |
| 3.5 | Lỗi | Thiếu `companyId` hoặc `orderId` | "Không tìm thấy đơn hàng" | "Không thể xoá đơn hàng do **đơn hàng không tồn tại**." |
| 3.6 | Cảnh báo | Đơn đang đồng bộ / chặn xoá đơn server hoặc sync lỗi khi offline | "Đang xử lý" · "Chức năng này không khả dụng trong chế độ offline" | Dùng chung câu với STT 2.5 (đang xử lý) và STT 2.6 (không khả dụng khi ngoại tuyến). |
| 3.7 | Lỗi | Không có quyền 0709 (`deleteCancelledOrder`) / Lỗi BE `dataFalse` | "Bạn không có quyền truy cập chức năng này" hoặc `dataFalse.first.error` | Dùng chung câu với FR-01 STT 1.3 (thiếu quyền); trường hợp có lý do cụ thể từ `dataFalse.first.error`, hiển thị đúng nguyên nhân thật đó, không để trống nội dung toast. |

FR-04 — Gộp / Tách đơn, Huỷ gộp / Huỷ tách
----------------------------------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 4.1 | Lỗi (Gộp) | Chọn < 2 đơn để gộp | "Vui lòng chọn ít nhất hai đơn hàng để gộp đơn" | "Vui lòng **chọn ít nhất hai đơn hàng** để gộp đơn." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 4.2 | Xác nhận (Gộp) | Bấm "Gộp đơn" sau khi chọn ≥ 2 đơn | "Gộp đơn hàng đồng thời sẽ hủy tất cả giảm giá đơn hàng, phụ thu và các chương trình khuyến mại" | Dùng chung câu với SRS Web, mục FR-01 STT 1.4 → Tiêu đề: "Cảnh báo gộp đơn hàng". Nội dung: "Gộp đơn hàng đồng thời sẽ **hủy tất cả giảm giá, phụ thu và các chương trình khuyến mại** của đơn hàng." Nút: Hủy bỏ / Đồng ý |
| 4.3 | Xác nhận (Tách) | Bấm "Tách đơn" ở danh sách đơn | "Tách đơn hàng đồng thời sẽ hủy tất cả giảm giá đơn hàng, phụ thu và các chương trình khuyến mại" | Dùng chung câu với SRS Web, mục FR-02 STT 2.2 → Tiêu đề: "Cảnh báo tách đơn". Nội dung: "Tách đơn hàng đồng thời sẽ **hủy tất cả giảm giá, phụ thu và các chương trình khuyến mại** của đơn hàng." Nút: Hủy bỏ / Đồng ý |
| 4.4 | Lỗi (Tách) | Bấm thêm đơn tách khi không còn SP dư | "Không còn sản phẩm nào để tách" | Dùng chung câu với SRS Web, mục FR-02 STT 2.3 → "Không còn **sản phẩm để tách**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 4.5 | Lỗi (Tách) | Bấm xoá đơn tách khi chỉ còn 2 đơn | "Phải có ít nhất 2 đơn hàng" | "Không thể xoá do **đơn tách phải có ít nhất 2 đơn hàng**." |
| 4.6 | Lỗi (Tách) | Có đơn tách chưa chọn SP nào | "Cần chọn ít nhất một sản phẩm để thực hiện tách đơn" | "Đơn tách **cần có ít nhất một sản phẩm**." (giữ gần nguyên câu gốc, chỉ thêm in đậm) |
| 4.7 | Lỗi (Tách) | SP gốc chưa được phân bổ đủ 100% số lượng | "Sản phẩm @productName chưa phân bổ đủ số lượng" | "Sản phẩm @productName **chưa phân bổ đủ số lượng**. Vui lòng **tách hết số lượng** trước khi xác nhận." |
| 4.8 | Xác nhận (Tách) | Xác nhận gửi yêu cầu tách đơn | "Bạn muốn tách đơn @code thành @count đơn chứ?" | "Xác nhận tách đơn @code thành **@count đơn**?" (bỏ "Bạn", rút gọn câu hỏi) |
| 4.9 | Thông báo (Tách) | Tách đơn thành công | "Tách đơn hàng @code thành công" | "**Tách đơn hàng @code thành công**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 4.10 | Xác nhận (Huỷ gộp/Huỷ tách) | Bấm "Hủy gộp đơn" / "Hủy tách đơn" | "Bạn có muốn hủy gộp đơn hàng @code ?" · "Bạn có muốn hủy tách đơn hàng @code ?" | "Xác nhận **hủy gộp** đơn hàng @code?" · "Xác nhận **hủy tách** đơn hàng @code?" (bỏ "Bạn") |

FR-05 — Trả hàng, Huỷ phiếu trả & Huỷ & Tạo lại
---------------------------------------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 5.1 | Lỗi | Đơn đã trả hết hàng trước đó | "Không thể trả hàng do sản phẩm của đơn hàng đã được trả hết trước đó!" | "Không thể trả hàng do **sản phẩm đã được trả hết** trước đó." (bỏ dấu chấm than; cùng nguyên nhân với SRS Web, mục FR-07 STT 7.2) |
| 5.2 | Cảnh báo | Đơn còn dư nợ (`debt != 0`) | "Đơn hàng của bạn còn dư nợ, vui lòng thanh toán trước khi trả hàng!" | Dùng chung câu với SRS Web, mục FR-07 STT 7.1 → "Không thể trả hàng do **đơn hàng còn dư nợ**. Vui lòng **thanh toán trước**." |
| 5.3 | Xác nhận | HĐ đã phát hành nhưng trạng thái thuế không hợp lệ/đang kiểm tra | "Đơn hàng này có trạng thái thái hóa đơn là không hợp lệ. Trả đơn hàng thì sinh ra đơn hàng mới? Bạn có muốn tiếp tục?" | Dùng chung câu với SRS Web, mục FR-07 STT 7.5 → Pop-up "Trả đơn hàng" — "Trạng thái hoá đơn của đơn hàng này không hợp lệ. Trả hàng **sẽ tạo đơn hàng mới**. Có muốn tiếp tục không?" · Hủy bỏ / Tiếp tục (sửa lỗi lặp chữ "thái thái" trong câu gốc) |
| 5.4 | Xác nhận | Đơn chưa đẩy lên HĐĐT | "Đơn hàng này chưa được đẩy lên hóa đơn. Nếu bạn trả hàng thì đơn hàng này bị hủy đi. Bạn có muốn tiếp tục không?" | Dùng chung câu với SRS Web, mục FR-07 STT 7.3 → Pop-up "Trả đơn hàng" — "Đơn hàng chưa đẩy lên hoá đơn. Nếu trả hàng, đơn hàng này **sẽ bị huỷ**. Có muốn tiếp tục không?" · Hủy bỏ / Tiếp tục |
| 5.5 | Xác nhận | Đơn có hoá đơn mới tạo lập trên EasyInvoice | "Đơn hàng đã tồn tại hóa đơn mới tạo lập trên hệ thống HĐĐT EasyInvoice. Nếu bạn trả hàng thì đơn hàng này bị hủy đi. Bạn có muốn tiếp tục không?" | Dùng chung câu với SRS Web, mục FR-07 STT 7.4 → Pop-up "Trả đơn hàng" — "Đơn hàng đã có hoá đơn nháp trên EasyInvoice (EI). Nếu trả hàng, đơn hàng này **sẽ bị huỷ**. Có muốn tiếp tục không?" · Hủy bỏ / Tiếp tục |
| 5.6 | Xác nhận | Xác nhận trả hàng trước khi mở màn hoàn tiền | "Bạn chắc chắn muốn trả hàng. Đơn hàng trả hàng sẽ thành công khi hóa đơn điều chỉnh hợp lệ" | "Xác nhận **trả hàng**. Giao dịch hoàn tất khi **hóa đơn điều chỉnh hợp lệ**." (bỏ "Bạn", viết thành câu rõ ràng hơn) |
| 5.7 | Thông báo | Trả hàng thành công | "Trả hàng thành công" | "**Trả hàng thành công**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 5.8 | Cảnh báo | Chưa trả đủ số lượng tối thiểu sản phẩm khuyến mại | "Do hàng trả không đủ điều kiện khuyến mại, phải trả tối thiểu @quantity sản phẩm khuyến mại" | "Phải trả tối thiểu **@quantity sản phẩm khuyến mại** kèm theo, do **hàng trả không đủ điều kiện khuyến mại**." (giữ ý gốc, chỉ thêm in đậm) |
| 5.9 | Cảnh báo | Trả sản phẩm khuyến mại/topping khi chưa trả sản phẩm chính | "Phải trả sản phẩm "@product" trước khi trả sản phẩm khuyến mại của nó" | "Phải trả sản phẩm **@product** trước khi trả **sản phẩm khuyến mại** đi kèm." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 5.10 | Cảnh báo | Đơn không còn đủ điều kiện CTKM → thu hồi toàn bộ quà | "Đơn hàng không còn đủ điều kiện áp dụng CTKM, toàn bộ sản phẩm khuyến mại sẽ được thu hồi" | "Đơn hàng không còn đủ điều kiện áp dụng **CTKM**; toàn bộ sản phẩm khuyến mại sẽ được **thu hồi**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 5.11 | Lỗi | Chưa chọn sản phẩm nào để trả | "Vui lòng chọn ít nhất một sản phẩm để trả hàng" | "Vui lòng **chọn ít nhất một sản phẩm** để trả hàng." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 5.12 | Lỗi (câu mơ hồ, thiếu nguyên nhân) | Voucher trả không hợp lệ (tổng voucher loại 100 + 300 > 1) | "Không thể trả hàng" | "Không thể trả hàng do **áp dụng nhiều hơn một voucher loại giảm giá/quà tặng**." (câu gốc không nêu nguyên nhân — viết lại đúng theo quy tắc `BR-app-08-004` đã ghi trong SRS: chặn trả khi tổng voucher type 100 + 300 > 1) |
| 5.13 | Lỗi | Sản phẩm quản lý lô chưa chọn lô nhập lại | "Sản phẩm "@productName" chưa chọn lô" | "Sản phẩm @productName **chưa chọn lô hàng**. Vui lòng **chọn lô** để tiếp tục." |
| 5.14 | Xác nhận | Bấm "Hủy đơn hàng" trên phiếu trả | "Bạn có chắc chắn huỷ đơn hàng này?" | Dùng chung câu với FR-02 STT 2.1. |

FR-06 — Danh sách đơn hàng & Chi tiết đơn hàng
----------------------------------------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 6.1 | Banner cảnh báo | Có hoá đơn lỗi hôm qua/hôm nay trên Danh sách đơn | "Ngày @yesterday và ngày @today có @count hóa đơn lỗi Xem chi tiết" · "Ngày @today có @count hóa đơn lỗi Xem chi tiết" | "Ngày @yesterday và @today có **@count hoá đơn lỗi**." · "Ngày @today có **@count hoá đơn lỗi**." · Liên kết riêng: "Xem chi tiết" (tách câu báo và liên kết hành động thay vì dính liền một câu dài) |
| 6.2 | Lỗi | Bấm "Xem hóa đơn nháp" khi chưa kết nối EasyInvoice | "Bạn không thể xem trước hóa đơn" | "Không thể xem trước hóa đơn do **chưa kết nối EasyInvoice (EI)**." (nêu đúng nguyên nhân thật đã biết — SRS ghi rõ điều kiện kích hoạt là `!isEIConnected` — thay vì câu chung chung "Bạn không thể…") |
| 6.3 | Lỗi | Thanh toán đơn chưa hoàn thành có CTKM hết hạn/thay đổi | "Khuyến mại đã thay đổi, một số ưu đãi không còn hợp lệ" | "Một số **khuyến mại không còn hợp lệ**. Vui lòng **kiểm tra lại đơn hàng**." |
| 6.4 | Thông báo | Thanh toán/Trả nợ thành công (fallback chung) | "Thanh toán thành công" | "**Thanh toán thành công**." (giữ nguyên câu gốc, chỉ thêm in đậm; dùng chung cho cả trả nợ khi không có câu riêng) |
| 6.5 | Lỗi | Lỗi kết nối máy chủ khi đồng bộ một đơn từ Chi tiết | "Lỗi kết nối máy chủ" | "Không thể đồng bộ đơn hàng do **lỗi kết nối máy chủ**. Vui lòng **thử lại**." |
| 6.6 | Trạng thái rỗng | Danh sách đơn trống / 3 tab Đồng bộ Offline trống | "Không có đơn hàng nào" · "Không có đơn hàng chờ đồng bộ" · "Không có đơn hàng đang đồng bộ" · "Không có đơn hàng lỗi đồng bộ" | (giữ nguyên câu gốc, chỉ thêm in đậm nếu cần — đây là nhãn trạng thái rỗng, không phải thông báo lỗi/cảnh báo) |

---

## Ghi chú rủi ro / vấn đề cần Dev–PO xác nhận (ngoài phạm vi câu chữ)

* **FR-02 STT 2.2:** cảnh báo huỷ đơn khi hoá đơn đã phát hành (nhưng chưa bị khoá) đang hướng dẫn người dùng tự lập thông báo sai sót **trên website** Hóa đơn điện tử, trong khi App đã có sẵn màn Thông báo sai sót nội bộ (`ErrorNotiPage`) dùng cho trường hợp hoá đơn bị khoá (`BR-app-05-003`). Cần Dev/PO xác nhận có nên thống nhất một lối xử lý trong App cho cả hai trường hợp (đưa cả trường hợp này vào luồng Thông báo sai sót nội bộ) thay vì để người dùng tự thao tác ngoài App.
* **FR-03 STT 3.4:** nội dung `@error` trong toast "Xóa đơn hàng thất bại: @error" hiển thị trực tiếp lý do từ hàng đợi xoá offline — cần Dev xác nhận `@error` luôn là câu tiếng Việt dễ hiểu đã được dịch sẵn, không phải mã lỗi/exception kỹ thuật thô trước khi đưa vào `vi_VN.json`.
* **FR-04:** SRS Mobile không ghi nhận điều kiện chặn gộp/tách khi đơn đã gắn đơn vị vận chuyển (điều kiện này có ở bản Web, SRS Web mục FR-01 STT 1.3 / FR-02 STT 2.1: "Đơn hàng đã chọn đơn vị vận chuyển, không thể gộp/tách đơn"). Cần Dev/BA xác nhận Mobile có đang thiếu kiểm tra tương đương hay cố ý không áp dụng do Mobile không có luồng giao hàng riêng cho đơn F&B (phạm vi gộp/tách trên App).
* **FR-05 STT 5.12:** câu gốc "Không thể trả hàng" không nêu nguyên nhân thật, vi phạm nguyên tắc không được để câu mơ hồ — đã viết lại theo đúng điều kiện `BR-app-08-004` đã ghi trong SRS (chặn khi tổng voucher loại 100 + 300 > 1); cần Dev xác nhận đây đúng là nguyên nhân duy nhất kích hoạt thông báo này trước khi đưa vào code.
* **FR-06 STT 6.1:** banner cảnh báo hoá đơn lỗi đang gộp câu báo và liên kết hành động "Xem chi tiết" thành một câu dài liền mạch — đề xuất tách riêng phần liên kết để không vượt quá độ dài khuyến nghị và rõ ràng hơn về phần nào là nội dung, phần nào là hành động.

## Ghi chú — không có case nâng cấp Toast → Popup có nút hành động trong phạm vi tài liệu này

Rà soát toàn bộ FR-01 → FR-06 (Thay thế, Huỷ, Xoá, Gộp/Tách, Trả hàng, Danh sách & Chi tiết) không có case nào đủ điều kiện nâng cấp Toast → Popup có nút hành động theo quy tắc đã nêu ở đầu tài liệu: không có tình huống nào đang chỉ báo "không làm được X" mà App đã có sẵn một tính năng KHÁC đúng nghĩa để gắn nút điều hướng. Khối nâng cấp popup "Mở cấu hình hoá đơn điện tử" đã áp dụng bên bản Web thuộc phạm vi Thanh toán (FR-08/FR-10), nằm ngoài phạm vi Đơn hàng của tài liệu này — không lặp lại ở đây.
