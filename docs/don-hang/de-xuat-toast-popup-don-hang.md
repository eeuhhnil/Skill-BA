# Đề xuất nội dung Toast/Popup — Nghiệp vụ Đơn hàng

**Nguồn:** `srs-don-hang-toast-popup.md` (màn Đơn hàng — route `/bill`, ~166 toast/popup). Làm theo cùng khung với trang [Đề xuất nội dung Toast/Popup — Nghiệp vụ Bán hàng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=64533159), bản đề xuất cho Sản phẩm (`docs/cai-tien-toast-san-pham/de-xuat-toast-popup-san-pham.md`), Kho (`docs/cai-tien-toast-kho/de-xuat-toast-popup-kho.md`) và Mobile (`docs/ban-hang/mobile/de-xuat-toast-popup-mobile.md`).

**Phạm vi:** chỉ gồm thao tác trên màn Đơn hàng (chọn tất cả, gộp/tách đơn, huỷ gộp/huỷ tách, huỷ một đơn, huỷ nhiều đơn và 04/SS, xoá đơn, trả hàng, thanh toán một đơn, thanh toán ghi nợ/trả nợ, thanh toán nhiều đơn, QR hàng loạt, Excel, chi tiết/sửa/sao chép/thay thế). Lỗi khi lưu đơn ở màn Bán hàng và trong pop-up thanh toán dùng chung đã có ở đề xuất Bán hàng, không lặp lại ở đây.

**Mục tiêu:** Một thông báo lỗi tốt cần trả lời ngắn gọn 3 câu hỏi: (1) Chuyện gì vừa xảy ra — bằng ngôn ngữ người dùng, không phải mã lỗi kỹ thuật; (2) Vì sao (nếu biết) — nêu đúng nguyên nhân nghiệp vụ; (3) Giờ phải làm gì — hướng dẫn hành động cụ thể, ngắn gọn. Khung này do PO đề xuất, **chưa chốt chính thức** với Product/Design/CTO — tài liệu này là bước soạn đề xuất cụ thể theo khung đó cho riêng màn Đơn hàng.

**Nguyên tắc đề xuất ở đây** (bộ chuẩn hợp nhất, áp dụng cho mọi câu trong tài liệu):

* **Người đọc:** chủ hộ kinh doanh (HKD) ngoài 40 tuổi, không quen máy tính, chỉ liếc toast 1–3 giây. Đọc lướt một lần phải hiểu ngay (1) việc gì không thực hiện được / chuyện gì xảy ra, (2) phải làm gì.
* **Giọng văn trang trọng, lịch sự, dễ hiểu** (chuẩn phần mềm như Sapo/KiotViet — xem mục tham khảo bên dưới):
  * Câu đầy đủ, có đối tượng rõ ràng; không câu cụt, không thiếu chủ ngữ.
  * Mẫu câu: lỗi chặn thao tác "**Không thể [làm việc] [đối tượng]** do [nguyên nhân]."; lỗi hệ thống "**[Việc] không thành công**. Vui lòng **thử lại** hoặc liên hệ tổng đài."; thiếu dữ liệu bắt buộc "Vui lòng **nhập/chọn [trường]**."; thành công "**[Việc] [đối tượng] thành công**."
  * Không dùng: mẫu "Chưa [làm] được…", "Hãy", "bạn", dấu chấm than, khẩu ngữ ("rồi", "lạ", "đi", "chưa xong", "không còn", "bị sai", "cái khác", "nhờ"); không đổ lỗi cho người dùng.
  * Không dùng thuật ngữ kỹ thuật (id, request, định dạng, đồng bộ, CSDL, batch, comId…). Giữ đúng thuật ngữ đang dùng trên màn Đơn hàng: "đơn hàng", "gộp đơn/tách đơn", "huỷ gộp/huỷ tách", "hoá đơn điện tử (HĐĐT)/EasyInvoice (EI)", "cơ quan thuế (CQT)", "thông báo sai sót (04/SS)", "phiếu trả hàng", "vận đơn/đơn vị vận chuyển", "dư nợ/ghi nợ", "liệu trình", "lô hàng".
* **Nội dung:** không bịa hoặc che nguyên nhân — lỗi kỹ thuật người dùng không tự gây ra vẫn nêu đúng việc không thực hiện được + nguyên nhân thật bằng lời thường + hành động khớp nguyên nhân. Hướng dẫn phải là hành động cụ thể, không "Vui lòng kiểm tra lại" chung chung. Giữ nguyên placeholder `{0}`, `{mã}`, `{tên}`, `{N}`…; chỗ cần thêm dữ liệu ghi **[cần Dev trả thêm …]**. Những chỗ đang **im lặng** (không hiện gì khi lỗi) được đề xuất bổ sung toast; những chỗ **câu sai ngữ cảnh/sai nguyên nhân/mã thô** được viết lại đúng ngữ cảnh thật, không chỉ sửa chữ.
* **Độ dài** (đếm theo chữ): toast lỗi/cảnh báo 8–12 chữ, tối đa 15; toast thành công 3–6 chữ, tối đa 8; nội dung popup tối đa 25 chữ, nhãn nút tối đa 5 chữ. Cần giải thích dài hơn thì nâng thành popup.
* **In đậm:** in đậm **lý do** và **hướng dẫn** (việc người dùng cần làm); KHÔNG in đậm vế báo sự việc ("Không thể…", "… không thành công"). Tối đa 2 cụm/câu, không in đậm cả câu.
* **Ưu tiên giữ câu gốc:** câu gốc đã rõ nghĩa, đúng, đủ ngắn thì **giữ nguyên câu gốc**, chỉ thêm in đậm (ghi chú "giữ nguyên câu gốc"). Chỉ viết lại khi câu gốc có lỗi thật: mã thô, sai nghĩa, mơ hồ, thiếu hướng dẫn, sai chính tả, lộ thuật ngữ kỹ thuật. **Không thêm quy tắc/nguyên nhân không có trong SRS**.
* **Câu dùng chung:** các câu trùng tình huống trong cùng FR hoặc giữa các FR (vd FR-01 và FR-02 cùng kiểm tra vận chuyển; FR-08 và FR-10 cùng lỗi cấu hình hoá đơn điện tử) dùng đúng một câu, ghi "Dùng chung câu với STT x".
* **Nâng cấp Toast → Popup có nút hành động:** chỗ nào đang chỉ báo "không làm được X" nhưng hệ thống đã có sẵn một tính năng KHÁC (đã tài liệu hoá trong `srs-don-hang-toast-popup.md`) giải quyết đúng nhu cầu thật của người dùng, thì thay bằng popup (tiêu đề "Thông báo", mô tả ngắn lý do bị chặn, 1–2 nút hành động cụ thể). Áp dụng cho FR-08 (và dùng chung với FR-10), không bịa thêm tính năng mới. Các lỗi về vận đơn/vận chuyển, khoá tạm thời 3–5 phút không có lối ra nào khác ngoài chờ/liên hệ hãng nên giữ dạng toast, chỉ sửa câu chữ.
* **Cấu trúc:** cột "Nội dung hiện tại" giữ nguyên văn SRS (bỏ phần ghi chú/lưu ý trong ngoặc); "Dùng chung câu với STT x" nghĩa là dùng đúng câu đề xuất của STT đó.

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

FR-00 — Quy tắc hiển thị thông báo chung
-----------------------------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | Request ghi dữ liệu bị BE từ chối | Toast đỏ "Thông báo" + câu của BE / mã thô | **Nguyên tắc đề xuất** (không phải một câu cụ thể): luôn ưu tiên hiển thị câu lỗi gốc đã được dịch sang tiếng Việt, đúng mẫu câu quy định ("Không thể [thao tác] do [nguyên nhân].") và đúng thuật ngữ nghiệp vụ màn Đơn hàng. Nếu hệ thống không có bản dịch phù hợp hoặc chỉ trả về mã thô/câu kỹ thuật, thay bằng câu dự phòng lịch sự kiểu "Thao tác không thành công, vui lòng **thử lại**." — tuyệt đối không hiển thị mã thô hoặc câu tiếng Anh cho người dùng. |
| 2 | Lỗi (im lặng) | Request GET lỗi | *(không hiện gì)* | **Nguyên tắc đề xuất**: không nên im lặng khi tải dữ liệu thất bại, vì người dùng sẽ hiểu nhầm là không có dữ liệu hoặc hệ thống bị treo. Đề xuất luôn hiển thị toast dạng "Không thể **tải dữ liệu**, vui lòng **thử lại**." khi thao tác xem/tải danh sách hoặc chi tiết đơn hàng thất bại. |
| 3 | Lỗi + Thông báo (sai) | BE trả 200 kèm cờ thất bại | Toast đỏ của BE + toast xanh của chức năng | **Nguyên tắc đề xuất**: khi kết quả trả về có cờ báo thất bại thật đi kèm, hệ thống phải đọc đúng cờ kết quả trước khi quyết định thông báo, chỉ hiển thị một toast đúng với kết quả thật (toast lỗi), không hiển thị đồng thời toast thành công của chức năng gây hiểu lầm cho người dùng. |
| 4 | Lỗi | Lỗi hệ thống | "Lỗi hệ thống" | Thao tác không thành công. Vui lòng **thử lại** hoặc **liên hệ tổng đài**. |
| 5 | Lỗi (không câu) | Thiếu quyền chức năng | *(bị đăng xuất)* | Không thể **thực hiện thao tác** do **không đủ quyền**, vui lòng đăng nhập lại. |
| 6 | Pop-up | Hết phiên / hết gói / công ty bị xoá | Pop-up đăng nhập lại | Tiêu đề: "Phiên đăng nhập đã kết thúc". Nội dung: Phiên làm việc đã kết thúc, vui lòng **đăng nhập lại** để tiếp tục sử dụng. Nút: Đăng nhập lại |
| 7 | Lỗi | Mất mạng | "Mất kết nối internet, vui lòng kiểm tra lại đường truyền và thử lại sau." | Mất kết nối internet, vui lòng **kiểm tra lại đường truyền và thử lại sau**. (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 8 | Lỗi | Quá nhiều yêu cầu | "Bạn đang thực hiện quá nhiều yêu cầu trong thời gian ngắn. Vui lòng thử lại sau." | Thao tác được gửi quá nhiều trong thời gian ngắn. Vui lòng **thử lại sau**. |
| 9 | Xác nhận | Bật quản lý ca, chưa vào ca | Pop-up "Thông tin vào ca" · Hủy bỏ / Xác nhận | Tiêu đề: "Thông tin vào ca" (giữ nguyên). Nội dung: Vui lòng **vào ca** trước khi thực hiện thao tác bán hàng. Nút: Hủy bỏ / Xác nhận vào ca |

FR-01 — Chọn tất cả, Gộp đơn
-------------------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 1.1 | Cảnh báo | Chọn tất cả khi danh sách rỗng | "Danh sách đơn hàng trống" | Danh sách đơn hàng **trống**, không có đơn hàng để chọn. |
| 1.2 | Lỗi (câu sai ngữ cảnh) | Gộp > 50 đơn | "Không được huỷ quá 50 đơn hàng đã hoàn thành!" | Không thể **gộp quá 50 đơn hàng** trong một lần. (sửa đúng ngữ cảnh gộp đơn, câu gốc đang bị copy nhầm từ chức năng huỷ đơn) |
| 1.3 | Cảnh báo | Có đơn đã gắn vận chuyển | "Đơn hàng đã chọn đơn vị vận chuyển, không thể gộp/tách đơn" | Không thể gộp/tách đơn do đơn hàng đã **chọn đơn vị vận chuyển**. |
| 1.4 | Xác nhận | Qua các kiểm tra trên | Pop-up "Cảnh báo gộp đơn hàng" — "Gộp đơn hàng đồng thời sẽ hủy tất cả giảm giá, phụ thu đơn hàng và các chương trình khuyến mại" · Hủy bỏ / Đồng ý | Tiêu đề: "Cảnh báo gộp đơn hàng" (giữ nguyên). Nội dung: Gộp đơn hàng đồng thời sẽ **hủy tất cả giảm giá, phụ thu và các chương trình khuyến mại** của đơn hàng. Nút: Hủy bỏ / Đồng ý (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 1.5 | Lỗi | Thiếu trường request | "Đơn đích không được để trống" · "Trạng thái đơn nguồn không được để trống" | Vui lòng **chọn đơn hàng đích** trước khi gộp đơn. / Đơn hàng nguồn **không hợp lệ**, vui lòng **chọn lại**. |
| 1.6 | Lỗi | Đơn nguồn không còn chưa hoàn thành / có món bếp đã trả | "Đơn hàng không được hủy" | Không thể **hủy đơn hàng** do đơn đã **hoàn thành hoặc có món đã trả**. |
| 1.7 | Lỗi (thiếu tham số) | Đơn nguồn đã gộp | "Đơn hàng {0} đã được gộp, hiện không thể thay đổi" | Đơn hàng {0} đã được **gộp**, hiện không thể **thay đổi**. **[cần Dev trả đúng mã đơn hàng vào {0}, không để hiển thị nguyên ký tự thô]** |
| 1.8 | Lỗi | Phiếu đặt chỗ đã xoá | "Phiếu đặt chỗ không tồn tại" | Không thể gộp đơn do **phiếu đặt chỗ không còn tồn tại**. |
| 1.9 | Lỗi | Lưu đơn đích / nguồn lỗi | "Cập nhật đơn đích thất bại" · "Hủy đơn nguồn thất bại" | Cập nhật đơn đích thất bại, vui lòng **thử lại**. / Hủy đơn nguồn thất bại, vui lòng **thử lại**. |
| 1.10 | Lỗi | Vi phạm luật tạo đơn (tồn kho, lô, IMEI…) | Câu lỗi của tạo đơn | *(Ngoài phạm vi tài liệu này — xem SRS Bán hàng)* |
| 1.11 | Lỗi (mã thô) | Huỷ vận đơn của đơn nguồn lỗi | Lý do của hãng (mã thô) · "Dữ liệu gửi lên không hợp lệ" | Hủy vận đơn **không thành công** do lỗi từ đơn vị vận chuyển. **[cần Dev dịch mã thô/lý do kỹ thuật của hãng vận chuyển sang câu nghiệp vụ, không hiển thị nguyên văn mã thô cho người dùng]** |

FR-02 — Tách đơn
-------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 2.1 | Cảnh báo | Đơn gắn vận chuyển | "Đơn hàng đã chọn đơn vị vận chuyển, không thể gộp/tách đơn" | Dùng chung câu với FR-01 STT 1.3. |
| 2.2 | Xác nhận | Qua kiểm tra vận chuyển | Pop-up "Cảnh báo tách đơn" — "Tách đơn hàng đồng thời sẽ hủy tất cả giảm giá, phụ thu và các chương trình khuyến mại" · Đồng ý | Tiêu đề: "Cảnh báo tách đơn" (giữ nguyên). Nội dung: Tách đơn hàng đồng thời sẽ **hủy tất cả giảm giá, phụ thu và các chương trình khuyến mại** của đơn hàng. Nút: Hủy bỏ / Đồng ý (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 2.3 | Cảnh báo | Thêm đơn con khi đã chia hết | "Không còn sản phẩm để tách" | Không còn **sản phẩm để tách**. (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 2.4 | Cảnh báo | Tăng quá số lượng gốc | "Số lượng vượt quá số lượng cho phép" | Không thể tăng do **vượt quá số lượng sản phẩm gốc**. |
| 2.5 | Cảnh báo | < 2 đơn con | "Vui lòng chọn ít nhất 2 đơn hàng để tách" | Vui lòng chọn **ít nhất 2 đơn hàng** để tách. (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 2.6 | Cảnh báo (lỗi đã biết) | Chưa chia hết số lượng | "Vui lòng tách hết số lượng sản phẩm ở đơn gốc" | Vui lòng **tách hết số lượng sản phẩm** ở đơn gốc trước khi xác nhận. **[Lỗi logic cần Dev sửa — không chỉ là câu chữ]** cảnh báo này chỉ chặn ở lần kiểm tra đầu; lần kiểm tra thứ hai hệ thống vẫn gửi yêu cầu tách dù chưa chia hết số lượng — cần chặn nhất quán ở mọi lần kiểm tra. |
| 2.7 | Cảnh báo | Đơn con rỗng | "Đơn hàng không hợp lệ" | Không thể tách do có **đơn hàng con trống**. |
| 2.8 | Thông báo (lỗi đã biết) | API trả 200 | "Tách đơn hàng thành công" | Tách đơn thành công. **[Lỗi logic cần Dev sửa]** thông báo này hiện ngay khi API trả HTTP 200 mà chưa đọc cờ kết quả thật, có thể hiện đồng thời toast thành công và toast lỗi thật — cần đọc đúng cờ kết quả trước khi hiển thị, theo nguyên tắc tại FR-00 STT 3. |
| 2.9 | Pop-up | Sản phẩm IMEI / thêm khách | Pop-up chọn IMEI/Serial · Pop-up thêm khách hàng | *(Ngoài phạm vi tài liệu này)* |
| 2.10 | Lỗi (không câu) | Thiếu quyền Tách đơn | *(bị đăng xuất)* | Dùng chung nội dung với FR-00 STT 5. |
| 2.11 | Lỗi | Thiếu trường request | "Id đơn hàng không được để trống" · "Id công ty không được bỏ trống" · câu tiếng Anh mặc định | Không thể tách đơn do **thiếu thông tin đơn hàng**. **[cần Dev gộp các lỗi thiếu trường kỹ thuật thành một câu nghiệp vụ duy nhất, luôn có bản dịch tiếng Việt]** |
| 2.12 | Lỗi | < 2 đơn sau tách | "Dữ liệu gửi lên không hợp lệ" | Không thể tách do **số đơn hàng sau tách không hợp lệ**. |
| 2.13 | Lỗi | Đơn gốc mất / đổi trạng thái | "Không tìm thấy đơn hàng" · "Trạng thái đơn hàng không hợp lệ" | Không tìm thấy **đơn hàng cần tách**, vui lòng **tải lại danh sách**. / Trạng thái đơn hàng **không hợp lệ** để tách, vui lòng **tải lại trang**. |
| 2.14 | Lỗi | Vi phạm luật tạo đơn | Câu lỗi của tạo đơn | *(Ngoài phạm vi tài liệu này — xem SRS Bán hàng)* |

FR-03 — Huỷ gộp đơn / Huỷ tách đơn
-------------------------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 3.1 | Lỗi | Mất thông tin liên kết | "Đơn hàng sau gộp đã bị xóa không thể hủy gộp đơn" · "Đơn hàng sau tách đã bị xóa không thể hủy tách đơn" | Không thể **hủy gộp đơn** do đơn hàng sau gộp đã **bị xóa**. / Không thể **hủy tách đơn** do đơn hàng sau tách đã **bị xóa**. |
| 3.2 | Xác nhận | Có thông tin liên kết | Pop-up "Hủy gộp đơn hàng" — "Hủy gộp đơn sẽ hủy đơn hàng {mã} đồng thời khôi phục lại các đơn hàng (…)" / Pop-up "Hủy tách đơn hàng" — "Hủy tách đơn hàng sẽ hủy đơn hàng (…) đồng thời khôi phục lại đơn hàng {mã}" · Hủy bỏ / Đồng ý | Tiêu đề: "Hủy gộp đơn hàng" (giữ nguyên). Nội dung: Hủy gộp đơn sẽ **hủy đơn hàng {mã}** đồng thời **khôi phục các đơn hàng đã gộp**. Nút: Hủy bỏ / Đồng ý — Tiêu đề: "Hủy tách đơn hàng" (giữ nguyên). Nội dung: Hủy tách đơn sẽ **hủy các đơn hàng đã tách** đồng thời **khôi phục đơn hàng {mã}**. Nút: Hủy bỏ / Đồng ý |
| 3.2b | Lỗi (im lặng — lỗi đã biết) | Thông tin liên kết sai định dạng (pop-up ở STT 3.2 không mở ra) | *(không hiện gì)* | **[cần Dev xử lý]** khi thông tin liên kết sai định dạng, hệ thống hiện đang im lặng không mở pop-up xác nhận, người dùng không biết thao tác không thực hiện được. Đề xuất bổ sung toast: Không thể **hủy gộp/tách đơn** do **dữ liệu liên kết không hợp lệ**. |
| 3.3 | Thông báo (lỗi đã biết) | API trả 200 | "Hủy gộp đơn thành công" · "Hủy tách đơn thành công" | Hủy gộp đơn thành công. / Hủy tách đơn thành công. **[Lỗi logic cần Dev sửa]** câu này hiện đang viết cứng và hiện ra kể cả khi hệ thống báo thất bại — cần đọc đúng cờ kết quả thật trước khi hiển thị, theo nguyên tắc tại FR-00 STT 3. |
| 3.4 | Lỗi (không câu) | Thiếu quyền | *(bị đăng xuất)* | Dùng chung nội dung với FR-00 STT 5. |
| 3.5 | Lỗi | Đơn khác công ty | "Không tìm thấy đơn hàng" | Không tìm thấy **đơn hàng này**, vui lòng **tải lại danh sách**. |
| 3.6 | Lỗi | Sai trạng thái | "Trạng thái đơn hàng không hợp lệ" | Không thể **hủy gộp/tách đơn** do **trạng thái đơn hàng không hợp lệ**. |
| 3.7 | Lỗi (gây hiểu lầm) | Đơn con đã đổi trạng thái | "Đơn hàng {mã đơn con} đã hoàn thành không được phép hủy tách đơn" | Không thể **hủy tách đơn** do đơn hàng {mã} đã **thay đổi trạng thái**. (câu gốc ghi "đã hoàn thành" nhưng thực tế đơn con đã HUỶ cũng bị chặn bởi câu này; câu đề xuất dùng "đã thay đổi trạng thái" để đúng với cả hai trường hợp) |

FR-04 — Huỷ một đơn
-----------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 4.1 | Xác nhận | Nhánh A (đơn chưa hoàn thành / phiếu trả) | Pop-up "Hủy đơn hàng" — "Bạn có chắc chắn muốn hủy đơn hàng này không?" · Hủy bỏ / Hủy đơn hàng | Có chắc chắn muốn hủy đơn hàng này không? · Hủy bỏ / Hủy đơn hàng (giữ nguyên câu gốc, bỏ "Bạn") |
| 4.2 | Thông báo | Nhánh A thành công | "Huỷ đơn hàng thành công." · "Cập nhật thành công!" | Thống nhất một câu dùng chung cho cả hai trường hợp (phiếu trả và đơn chưa hoàn thành): "**Huỷ đơn hàng thành công**." (bỏ câu "Cập nhật thành công!" vì sai ngữ cảnh) |
| 4.3 | Lỗi (im lặng) | Lấy trạng thái hoá đơn lỗi (mạng, EasyInvoice chậm/gián đoạn, chưa cấu hình tài khoản EI) | *(không hiện gì)* | Hủy đơn hàng không thành công. Vui lòng **thử lại** hoặc **liên hệ tổng đài**. |
| 4.4 | Lỗi | EI trả 401 (sai tài khoản kết nối hoá đơn) | "Thông tin tài khoản kết nối hóa đơn không hợp lệ. Vui lòng cập nhật để tiếp tục hủy đơn hàng. Tại đây" | Không thể hủy đơn hàng do **tài khoản kết nối hóa đơn không hợp lệ**. Vui lòng **cập nhật** để tiếp tục hủy đơn. Tại đây (giữ liên kết "Tại đây" như bản gốc) |
| 4.5 | Lỗi | Hoá đơn hợp lệ đã phát hành | "Đơn hàng có hóa đơn hợp lệ, không được phép hủy đơn hàng" | Không thể hủy đơn hàng do **hóa đơn đã hợp lệ**. Nếu cần hủy, vui lòng **lập thông báo sai sót (04/SS)** ở danh sách đơn. |
| 4.6 | Lỗi | Hoá đơn chờ CQT | "Đơn hàng có hóa đơn đã phát hành, không thể hủy đơn hàng" | Không thể hủy đơn hàng do **hóa đơn đang chờ xử lý từ cơ quan thuế**. Nếu cần hủy, vui lòng **lập 04/SS** ở danh sách đơn. |
| 4.7 | Xác nhận | Hoá đơn bị CQT từ chối (vẫn huỷ được nhưng hoá đơn giữ nguyên) | Pop-up "Hủy đơn hàng" — "Bạn có chắc chắn muốn hủy đơn hàng này không?" | Pop-up "Hủy đơn hàng" — "Có chắc chắn muốn hủy đơn hàng này không? **Hóa đơn hiện tại sẽ được giữ nguyên.**" · Hủy bỏ / Hủy đơn hàng |
| 4.8 | Pop-up | Hoá đơn chưa phát hành | Pop-up thanh toán chế độ huỷ (chọn cách hoàn tiền) | *(Ngoài phạm vi tài liệu này)* |
| 4.9 | Xác nhận | Sau khi chọn hoàn tiền | Pop-up "Thông báo" — "Bạn có chắc chắn muốn huỷ đơn hàng này?" (+ "(Hệ thống sẽ tự động hủy đơn hàng, giữ nguyên hóa đơn hiện tại)" khi CQT từ chối) · Hủy bỏ / Xác nhận | "Có chắc chắn muốn hủy đơn hàng này không?" (giữ nguyên câu gốc, chỉ thêm in đậm cho ghi chú khi CQT từ chối: "**Hệ thống sẽ tự động hủy đơn hàng, giữ nguyên hóa đơn hiện tại**.") · Hủy bỏ / Xác nhận |
| 4.10 | Thông báo | Huỷ đơn hoàn thành thành công | "Huỷ đơn hàng thành công." | Dùng chung câu với STT 4.2. |
| 4.11 | Lỗi | Đơn hết chưa hoàn thành / món bếp đã trả | "Đơn hàng không được hủy" | Không thể hủy đơn hàng do **đơn đã được xử lý tại bếp**. |
| 4.12 | Lỗi (thiếu tham số {0}) | Đơn đã gộp | "Đơn hàng {0} đã được gộp, hiện không thể thay đổi" | Không thể thay đổi đơn hàng {0} do **đã được gộp**. |
| 4.13 | Lỗi | Huỷ vận đơn lỗi | "Đơn vị vận chuyển đã lấy hàng, không thể hủy vận đơn" · "Không tìm thấy thông tin đơn vị vận chuyển" · "Đã ngắt kết nối trước đó" · "Hủy vận đơn thất bại" · lý do hãng (mã thô) | Không thể hủy vận đơn do **đơn vị vận chuyển đã lấy hàng**. / Không thể hủy vận đơn do **không tìm thấy thông tin đơn vị vận chuyển**. / Không thể hủy vận đơn do **đơn vị vận chuyển đã ngắt kết nối**. / Hủy vận đơn không thành công. Vui lòng **thử lại** hoặc **liên hệ tổng đài**. / (mã thô lý do hãng) → Không thể hủy vận đơn do **đơn vị vận chuyển báo lỗi**. Vui lòng **thử lại sau**. *(Đã cân nhắc nâng cấp thành popup nhưng không có tính năng thay thế nào trong app — xử lý vận đơn phải làm việc trực tiếp với hãng vận chuyển, nên giữ dạng toast.)* |
| 4.14 | Thông báo (sai màu — lỗi đã biết) | Đơn không tồn tại | Toast xanh "Đơn hàng không tồn tại" | Đổi thành toast màu **đỏ** (lỗi), không phải thành công: Không thể hủy đơn hàng do **đơn hàng không tồn tại**. |
| 4.15 | Lỗi | Thiếu/sai thông tin hoàn tiền | "Thông tin thanh toán không được bỏ trống" · "Tên phương thức thanh toán không được vượt quá 50 ký tự" | Vui lòng **nhập thông tin thanh toán**. · Tên phương thức thanh toán **tối đa 50 ký tự**. |
| 4.16 | Lỗi (rủi ro quy trình) | Liệu trình đã dùng | "Không thể hủy hóa đơn vì liệu trình đã được sử dụng" | Không thể hủy đơn hàng do **liệu trình đã được sử dụng**. |
| 4.17 | Lỗi + Thông báo (2 toast, lỗi đã biết) | Sai trạng thái / huỷ lại trong 3 phút | Toast đỏ + toast xanh "Đơn hàng không tồn tại" | Gộp thành một toast lỗi duy nhất, đúng nguyên nhân thật (không hiện toast xanh sai): Không thể hủy đơn hàng do **yêu cầu hủy trước đó đang được xử lý**. |
| 4.18 | Lỗi (mã thô) | Phiếu bảo hành đã dùng | `WARRANTY_TICKET_USED: <tên sản phẩm>` | Không thể hủy đơn hàng do **phiếu bảo hành của {tên sản phẩm} đã được sử dụng**. |
| 4.19 | Lỗi | Hoá đơn thay thế đang chờ CQT | "Đơn hàng không được hủy" | Không thể hủy đơn hàng do **hóa đơn thay thế đang chờ cơ quan thuế**. |
| 4.20 | Lỗi (lộ từ "batch") | Chưa phân bổ đủ lô | "Sản phẩm có quản lý lô nhưng chưa chọn batch, cần phân bổ đủ số lượng" | Vui lòng **chọn đủ lô** cho sản phẩm có quản lý lô. |
| 4.21 | Lỗi (câu sai nguyên nhân) | Kiểm tra hoá đơn với EI lỗi | "Hủy đơn hàng thất bại. Hóa đơn nháp của đơn hàng chưa xóa được do hệ thống hóa đơn tạm thời gián đoạn. Vui lòng thử lại sau ít phút." | Hủy đơn hàng không thành công. Vui lòng **thử lại sau ít phút**. |
| 4.22 | Lỗi | Hoá đơn hợp lệ/đã phát hành (trạng thái đổi giữa lúc FE kiểm tra và lúc huỷ) | "Đơn hàng có hóa đơn hợp lệ, không được phép hủy đơn hàng" · "Đơn hàng có hóa đơn đã phát hành, không được phép hủy đơn hàng" | Dùng chung câu với STT 4.5/4.6 (áp dụng đúng câu theo loại hóa đơn tương ứng). |
| 4.23 | Lỗi | EI trả 401 (BE) | "Thông tin tài khoản kết nối hóa đơn không hợp lệ… Tại đây" | Dùng chung câu với STT 4.4. |
| 4.24 | Lỗi (rủi ro thứ tự xử lý) | Huỷ vận đơn ở hãng lỗi (đơn hoàn thành) | Như 4.13 | Dùng chung câu với STT 4.13. |
| 4.25 | Lỗi | Lỗi bất kỳ lúc lưu (kho, công nợ, IMEI, hạng thẻ…) | "Lỗi hệ thống" | Hủy đơn hàng không thành công. Vui lòng **thử lại** hoặc **liên hệ tổng đài**. |
| 4.26 | Lỗi (im lặng) | Huỷ lại phiếu trả trong 3 phút | *(không hiện gì)* | Không thể hủy phiếu trả do **đang xử lý yêu cầu hủy trước đó**. |
| 4.27 | Lỗi | Phiếu trả không thuộc công ty / đã huỷ | "Không tìm thấy đơn hàng" | Không tìm thấy phiếu trả do **không thuộc công ty hoặc đã bị hủy**. |
| 4.28 | Lỗi | Hoá đơn của phiếu trả đã phát hành | "Trạng thái hóa đơn không hợp lệ" | Không thể hủy phiếu trả do **hóa đơn đã được phát hành**. |
| 4.29 | Lỗi | Phiếu nhà thuốc đã đồng bộ CSDL Dược Quốc gia | "Phiếu đã được đồng bộ lên Cơ sở dữ liệu Dược Quốc gia thành công nên không thể thực hiện xóa." | Không thể xóa phiếu do **đã đồng bộ lên Cơ sở dữ liệu Dược Quốc gia**. |

FR-05 — Huỷ nhiều đơn và Thông báo sai sót 04/SS
----------------------------------------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 5.1 | Lỗi (câu sai ngữ cảnh ở tab "Đang xử lý") | > 50 đơn | "Không được huỷ quá 50 đơn hàng đã hoàn thành!" | Không thể hủy quá 50 đơn hàng cùng lúc. (áp dụng chung cho cả 2 tab, bỏ chữ "đã hoàn thành" và dấu chấm than) |
| 5.2 | Xác nhận (nút dễ hiểu nhầm) | Bấm Hủy | Pop-up "Thông báo" — < 5 đơn: "Bạn có chắc chắn muốn huỷ các đơn hàng này không ?"; ≥ 5 đơn: "Bạn đã chọn N Đơn hàng vui lòng nhập N để hủy" + ô nhập · Thoát / Hủy bỏ | < 5 đơn: "Có chắc chắn muốn hủy các đơn hàng này không?" — ≥ 5 đơn: "Đã chọn {N} đơn hàng. Vui lòng **nhập {N}** để xác nhận hủy." + ô nhập. Nút: đổi "Hủy bỏ" (vốn là nút xác nhận, dễ nhầm với "thoát") thành **"Xác nhận"** · giữ "Thoát". |
| 5.3 | Lỗi (im lặng) | Mở từ URL chưa bấm tab | *(không hiện gì)* | Vui lòng **chọn tab** trước khi hủy đơn. *(Không có tính năng thay thế để nâng cấp popup — chỉ cần bổ sung toast này thay vì im lặng.)* |
| 5.4 | Thông báo (có thể sai — lỗi đã biết) | Tab Đang xử lý, API 200 | "Hủy các đơn hàng đang xử lý thành công" | Đã gửi yêu cầu hủy đơn hàng đang xử lý. (tránh khẳng định chắc chắn "thành công" khi hệ thống chưa xác nhận đúng kết quả thật — xem ghi chú kỹ thuật cho Dev cuối tài liệu) |
| 5.5 | Lỗi (2 toast) | Tab Đang xử lý, API lỗi | Toast BE + "Hủy các đơn hàng đang xử lý không thành công" | Gộp thành một toast duy nhất: Hủy đơn hàng không thành công. Vui lòng **thử lại** hoặc **liên hệ tổng đài**. |
| 5.6 | Pop-up kết quả | Tab Hoàn thành xong | "Chi tiết huỷ đơn" — Dữ liệu được xử lý / thành công / không thành công; bảng "Mã đơn hàng \| Nguyên nhân" · Thoát / Tạo thông báo | (giữ nguyên câu gốc, chỉ thêm in đậm nếu cần) |
| 5.7 | Pop-up form (nút "Lưu" gây hiểu nhầm; thiếu dấu * bắt buộc) | Bấm Tạo thông báo | "Thông báo sai sót dữ liệu" — Tỉnh/thành theo ĐKKD, Ngày tạo lập, Lý do; "Lưu ý: Đơn hàng sẽ được huỷ sau khi được cơ quan thuế chấp nhận" · Hủy bỏ / Lưu | "Thông báo sai sót dữ liệu" — Tỉnh/thành theo ĐKKD *, Ngày tạo lập *, Lý do * (thêm dấu * đánh dấu trường bắt buộc); "Lưu ý: **Đơn hàng sẽ được hủy sau khi được cơ quan thuế chấp nhận**." · Nút: Hủy bỏ / **Gửi** (đổi tên nút "Lưu" thành "Gửi" vì bản chất là gửi thông báo đi, không phải lưu nháp) |
| 5.8 | Lỗi | Thiếu trường 04/SS | "Tỉnh/thành không để trống" · "Nội dung lý do không để trống" · "Thời gian không để trống" · "Tỉnh/thành không hợp lệ" | Vui lòng **chọn tỉnh/thành**. · Vui lòng **nhập lý do**. · Vui lòng **chọn ngày tạo lập**. · Tỉnh/thành không hợp lệ. Vui lòng **chọn lại**. |
| 5.9 | Lỗi (trong bảng kết quả) | Hoá đơn chờ/không hợp lệ | "Đơn hàng đã hoàn thành nhưng hóa đơn phát hành không có trạng thái hợp lệ" | Hóa đơn phát hành **chưa ở trạng thái hợp lệ**. |
| 5.10 | Lỗi (trong bảng) | Hoá đơn nháp | "Hóa đơn mới tạo lập chưa hỗ trợ hủy nhiều" | Hóa đơn mới tạo lập **chưa hỗ trợ hủy nhiều đơn**. (giữ gần nguyên câu gốc, chỉ thêm in đậm) |
| 5.11 | Lỗi (trong bảng) | Hoá đơn hợp lệ | "Đơn hàng đã hoàn thành có hóa đơn phát hành hợp lệ, cần làm thông báo sai sót" | Hóa đơn phát hành hợp lệ, **cần lập thông báo sai sót (04/SS)**. |
| 5.12 | Lỗi (mã thô) | Đơn đang được huỷ ở request khác (khoá 5 phút) | `BILL_CANCEL_PROCESSING` | Không thể hủy do **đang xử lý yêu cầu hủy khác**. Vui lòng **thử lại sau**. *(Khoá tạm thời 5 phút không có lối ra nào khác ngoài chờ — không nâng cấp popup.)* |
| 5.13 | Lỗi | Hoá đơn ký token | "Với trường hợp hóa đơn ký được ký bằng token, Quý khách vui lòng lên trang hóa đơn để tạo thông báo sai sót" | Hóa đơn ký bằng token. Vui lòng **lập thông báo sai sót trên trang hóa đơn**. |
| 5.14 | Lỗi (lỗi đã biết; lỗi chính tả "đon") | Danh sách 04/SS không hợp lệ | "Danh sách đơn hàng không hợp lệ" · "Không tìm thấy hóa đon" · "Trạng thái hóa đơn không hợp lệ" | Danh sách đơn hàng không hợp lệ. Vui lòng **chọn lại từng đơn**. (gợi ý chọn tay thay vì dùng "chọn tất cả", vì "chọn tất cả" có thể gửi nhầm danh sách) · Không tìm thấy hóa đơn. (sửa lỗi chính tả "đon" → "đơn") · Trạng thái hóa đơn **không hợp lệ**. |
| 5.15 | Lỗi | Thiếu cấu hình | "Không tìm thấy thông tin cấu hình" · "Loại hình kinh doanh không tồn tại" · "Dịch vụ này không tồn tại" · "Lỗi hệ thống" | Không tìm thấy cấu hình hệ thống. Vui lòng **liên hệ tổng đài**. · Loại hình kinh doanh không hợp lệ. Vui lòng **liên hệ tổng đài**. · Dịch vụ không khả dụng. Vui lòng **liên hệ tổng đài**. · Có lỗi hệ thống. Vui lòng **thử lại** hoặc **liên hệ tổng đài**. |
| 5.16 | Thông báo | Gửi 04/SS thành công | "Gửi thông báo sai sót thành công" | (giữ nguyên câu gốc, chỉ thêm in đậm nếu cần) |

FR-06 — Xoá đơn
-------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 6.1 | Xác nhận | Xoá một đơn | Pop-up "Xóa đơn hàng" — "Bạn có chắc chắn muốn xóa đơn hàng này không?" · Hủy bỏ / Xóa đơn hàng | Pop-up "Xóa đơn hàng" — "Có chắc chắn muốn xóa đơn hàng này không?" · Hủy bỏ / Xóa đơn hàng (bỏ "Bạn") |
| 6.2 | Lỗi | Đơn còn hoá đơn / gọi EI lỗi | "Đơn hàng đã có số hoá đơn, không thể xoá" | Không thể xoá đơn hàng do **liên quan đến hoá đơn điện tử**. (câu bao quát hơn, vì câu gốc "đã có số hoá đơn" không đúng với các trường hợp hoá đơn nháp còn trên EI, không dùng EI, hoặc gọi EI lỗi) |
| 6.3 | Thông báo / Lỗi | Kết quả xoá một đơn | "Xoá đơn hàng thành công" · "Xoá đơn hàng thất bại" (toast xanh) · toast đỏ "undefined" | Thành công: Xoá đơn hàng thành công. (giữ nguyên câu gốc) — Thất bại thật (đang hiện sai màu xanh): **Xoá đơn hàng không thành công**. Vui lòng **thử lại** hoặc liên hệ tổng đài. — cần hiển thị toast màu đỏ, không phải xanh. Hoá đơn nháp đã mất trên EI (đang hiện "undefined"): **Không thể xoá đơn hàng** do **hoá đơn điện tử đã thay đổi**. — phải hiện rõ nguyên nhân thay vì để trống. |
| 6.4 | Xác nhận (key chưa dịch) | Xoá ≥ 5 đơn | Pop-up "Thông báo" — "Bạn đã chọn N global.info.order vui lòng nhập N để xoá" · Thoát / Xóa | Pop-up "Thông báo" — "Đã chọn {N} đơn hàng. Vui lòng **nhập {N} để xác nhận xoá**." · Thoát / Xóa |
| 6.5 | Pop-up kết quả | Xoá nhiều xong | "Kết quả xử lý" — Số chứng từ được xử lý / thành công / không thành công; cột "Ghi chú đơn hàng" | Pop-up "Kết quả xử lý" — Số chứng từ được xử lý / thành công / không thành công; đổi tên cột "Ghi chú đơn hàng" thành "**Nguyên nhân không xoá được**" để đúng với nội dung hiển thị, tránh hiểu lầm đây là ghi chú của đơn hàng. |
| 6.6 | Lỗi (2 toast) | Xoá nhiều lỗi HTTP | Toast BE + toast đỏ rỗng | Dùng chung câu với STT 6.3 (toast lỗi): **Xoá đơn hàng không thành công**. Vui lòng **thử lại** hoặc liên hệ tổng đài. — không để trống nội dung toast. |
| 6.7 | Lỗi (không câu) | Thiếu quyền Xoá | *(bị đăng xuất, không hiện gì)* | **Không thể xoá đơn hàng** do **không đủ quyền thực hiện**. (cần hiện toast này trước khi chuyển về màn đăng nhập, không để im lặng) |
| 6.8 | Lỗi | Nhà thuốc: đã đồng bộ Dược QG | "Phiếu đã được đồng bộ lên Cơ sở dữ liệu Dược Quốc gia thành công nên không thể thực hiện xóa." | Không thể xoá phiếu do **đã đồng bộ Cơ sở dữ liệu Dược Quốc gia**. |

FR-07 — Trả hàng
-------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 7.1 | Cảnh báo | Đơn còn nợ | "Đơn hàng của bạn còn dư nợ, vui lòng thanh toán trước khi trả hàng!" | Không thể trả hàng do **đơn hàng còn dư nợ**. Vui lòng **thanh toán trước**. |
| 7.2 | Cảnh báo | Đã trả hết | "Đơn hàng đã trả hàng tất cả" | Không thể trả hàng do **đơn hàng đã được trả hết**. |
| 7.3 | Xác nhận | Chưa có hoá đơn, hoặc hoá đơn trạng thái 0 chưa đẩy lên EI | Pop-up "Trả đơn hàng" — "Đơn hàng này chưa được đẩy lên hóa đơn. Nếu bạn trả hàng thì đơn hàng này bị hủy đi. Bạn có muốn tiếp tục không?" | Pop-up "Trả đơn hàng" — "Đơn hàng chưa đẩy lên hoá đơn. Nếu trả hàng, đơn hàng này **sẽ bị huỷ**. Có muốn tiếp tục không?" · Hủy bỏ / Tiếp tục |
| 7.4 | Xác nhận | Hoá đơn nháp đã có trên EI | Pop-up "Trả đơn hàng" — "Đơn hàng đã tồn tại hóa đơn mới tạo lập trên hệ thống HĐĐT EasyInvoice. Nếu bạn trả hàng thì đơn hàng này bị hủy đi…" | Pop-up "Trả đơn hàng" — "Đơn hàng đã có hoá đơn nháp trên EasyInvoice (EI). Nếu trả hàng, đơn hàng này **sẽ bị huỷ**. Có muốn tiếp tục không?" · Hủy bỏ / Tiếp tục |
| 7.5 | Xác nhận (lỗi chính tả) | Hoá đơn đã phát hành/điều chỉnh, CQT chưa có kết quả hoặc từ chối | Pop-up "Trả đơn hàng" — "Đơn hàng này có trạng thái thái hóa đơn là không hợp lệ. Trả đơn hàng thì sinh ra đơn hàng mới! Bạn có muốn tiếp tục?" | Pop-up "Trả đơn hàng" — "Trạng thái hoá đơn của đơn hàng này không hợp lệ. Trả hàng **sẽ tạo đơn hàng mới**. Có muốn tiếp tục không?" · Hủy bỏ / Tiếp tục |
| 7.6 | Lỗi (im lặng) | Lấy dữ liệu lỗi / trạng thái hoá đơn khác | *(không hiện gì)* | **Mở màn trả hàng không thành công**. Vui lòng **thử lại** hoặc liên hệ tổng đài. |
| 7.7 | Lỗi | Trả quá số lượng | "Số lượng trả của sản phẩm {tên} vượt quá số lượng ở đơn hàng" | Không thể trả sản phẩm {tên} do **vượt quá số lượng đơn hàng**. |
| 7.8 | Lỗi | Sai / mất khách | "Khách hàng không trùng với khách hàng của hóa đơn gốc" · "Không tìm thấy thông tin khách hàng" | Không thể trả hàng do **khách hàng không khớp hoá đơn gốc**. · Không thể trả hàng do **không tìm thấy thông tin khách hàng**. |
| 7.9 | Lỗi | Chưa chọn lô | "Vui lòng chọn lô cho sản phẩm có quản lý lô" · "… sản phẩm thành phần trong combo" | Vui lòng **chọn lô hàng** cho sản phẩm có quản lý lô. (giữ nguyên câu gốc, chỉ thêm in đậm) · Vui lòng **chọn lô hàng** cho sản phẩm thành phần trong combo. |
| 7.10 | Lỗi | Liệu trình đã dùng | "Không thể trả hóa đơn vì liệu trình đã được sử dụng" | Không thể trả hoá đơn do **liệu trình đã được sử dụng**. |
| 7.11 | Lỗi (rủi ro) | Vận đơn GoShip đang/đã giao | "Chỉ trả hàng khi trạng thái là Đơn mới, Chờ lấy hàng, Lấy hàng hoặc Đã chuyển hoàn" · "Hủy vận đơn thất bại" | Không thể trả hàng do **vận đơn không ở trạng thái Đơn mới, Chờ lấy hàng, Lấy hàng hoặc Đã chuyển hoàn**. · Huỷ vận đơn không thành công. Vui lòng **thử lại** hoặc liên hệ tổng đài. |
| 7.12 | Lỗi | Đơn từ hoá đơn CQT | "Không thể điều chỉnh hóa đơn được lấy từ cơ quan thuế" | Không thể điều chỉnh hóa đơn do **được lấy từ cơ quan thuế (CQT)**. (giữ gần nguyên câu gốc, chỉ thêm in đậm) |
| 7.13 | Lỗi | Đơn/cấu hình/voucher không hợp lệ | "Đơn hàng không tồn tại" · "Thông tin cấu hình không hợp lệ" · "Thông tin voucher tại công ty không tồn tại" · "Lỗi hệ thống" | Không thể trả hàng do **đơn hàng không tồn tại**. · Không thể trả hàng do **cấu hình không hợp lệ**. · Không thể trả hàng do **voucher của công ty không tồn tại**. · Trả hàng không thành công. Vui lòng **thử lại** hoặc liên hệ tổng đài. |
| 7.14 | Lỗi | Thiếu hoàn tiền/hoá đơn/ĐVT | "Phương thức thanh toán không hợp lệ hoặc để trống" · "Không tìm thấy hóa đon" · "Sản phẩm X không hợp lệ" | Không thể trả hàng do **phương thức hoàn tiền không hợp lệ hoặc để trống**. · Không thể trả hàng do **không tìm thấy hoá đơn**. · Không thể trả hàng do **sản phẩm {tên} không hợp lệ**. **[cần Dev trả tên sản phẩm, không hiển thị mã thô]** |

FR-08 — Thanh toán một đơn
------------------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 8.1 | Lỗi | Thiếu tiền tố mã CQT | "Cần mã CQT cấp để thanh toán" | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-08). |
| 8.2 | Thông báo + Pop-up | Thanh toán xong | "Thanh toán đơn hàng thành công" → pop-up in hoá đơn | Thanh toán đơn hàng thành công. (giữ nguyên câu gốc) → pop-up in hoá đơn |
| 8.3 | Lỗi | Sai trường thanh toán | "Phương thức thanh toán không hợp lệ hoặc để trống" · "Thời điểm thanh toán không được bỏ trống" · "Số tiền chỉ được phép tối đa 15 số nguyên và 6 số thập phân" · "Tên phương thức thanh toán không được vượt quá 50 ký tự" | Không thể thanh toán do **phương thức thanh toán không hợp lệ hoặc để trống**. · Vui lòng **chọn thời điểm thanh toán**. · Không thể thanh toán do **số tiền vượt quá giới hạn cho phép**. · Không thể thanh toán do **tên phương thức quá dài**. |
| 8.4 | Lỗi | Đơn mất/đổi trạng thái | "Không tìm thấy đơn hàng" · "Không tìm thấy id đơn hàng" · "Trạng thái đơn hàng không hợp lệ" | Không tìm thấy đơn hàng. Vui lòng **tải lại**. · Không thể thanh toán do **đơn hàng đã được cập nhật**. Vui lòng **tải lại**. (thực chất do người khác vừa thao tác trên cùng đơn) · Không thể thanh toán do **đơn hàng đã đổi trạng thái**. Vui lòng **tải lại**. |
| 8.5 | Lỗi | Cấu hình HĐĐT dở | "Thông tin kết nối Hóa đơn điện tử (VTE) chưa đầy đủ ({các ô})" · "Vui lòng hoàn thiện cấu hình thông tin hóa đơn ({các ô}) trước khi thực hiện thanh toán." | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-08). |
| 8.6 | Lỗi | Ăn uống chưa chọn nguồn tiền | "Phương thức thanh toán không hợp lệ hoặc để trống" | Vui lòng **chọn nguồn tiền thanh toán**. (tách riêng khỏi câu dùng chung ở STT 8.3 vì nguyên nhân khác) |
| 8.7 | Lỗi | Khách lẻ dùng thẻ | "Thanh toán qua thẻ không áp dụng cho Khách hàng mặc định" | Thanh toán qua thẻ **không áp dụng cho khách hàng mặc định**. (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 8.8 | Lỗi | ĐVT/SP/khách thay đổi sau khi lưu tạm | "Sản phẩm {0} đã cập nhật đơn vị tính. Vui lòng Chỉnh sửa hoặc Huỷ đơn hàng." · "Không thể hoàn thành đơn nếu khách hàng hoặc sản phẩm đã xóa" | Sản phẩm {0} đã đổi đơn vị tính. Vui lòng **chỉnh sửa** hoặc **huỷ đơn**. · Không thể thanh toán do **khách hàng hoặc sản phẩm đã bị xoá**. |
| 8.9 | Lỗi | Cấu hình lô đổi sau khi lưu tạm | "Sản phẩm "{0}" yêu cầu chọn lô hàng nhưng bạn chưa chọn lô." · "Sản phẩm "{0}" không áp dụng quản lý theo lô nhưng bạn đã chọn lô." | Vui lòng **chọn lô hàng** cho sản phẩm "{0}". · Sản phẩm "{0}" không quản lý theo lô, vui lòng **bỏ chọn lô**. |
| 8.10 | Lỗi | Hết tồn (không cho bán âm) | "Sản phẩm {Tên - ĐVT (tồn: X)} vượt quá số lượng tồn kho" | Không thể thanh toán do **sản phẩm {Tên - ĐVT (tồn: X)} vượt quá tồn kho**. |
| 8.11 | Lỗi | IMEI không hợp lệ | "IMEI/Serial [..] không tồn tại trong hệ thống" · "Mã serial/imei {0} đã bán không thể bán lại" | Không thể thanh toán do **IMEI/Serial {0} không tồn tại**. · Không thể bán lại do **mã IMEI/Serial {0} đã bán**. |
| 8.12 | Lỗi | Đã có hoá đơn (2 người cùng thao tác) | "Hóa đơn đã tồn tại" | Không thể thanh toán do **hoá đơn đã được tạo**. Vui lòng **tải lại**. |
| 8.13 | Lỗi | Gửi vận chuyển lỗi (hãng từ chối tạo vận đơn) | "Đơn đã được lưu nhưng gửi vận chuyển thất bại. Vui lòng vào sửa đơn, kiểm tra lại thông tin vận chuyển và thanh toán lại" · "Không tạo được đơn vận chuyển" · "Chỉ sửa được đơn khi trạng thái là Đơn mới, Chờ lấy hàng hoặc Lấy hàng" | Đơn đã lưu nhưng gửi vận chuyển thất bại. Vui lòng **kiểm tra vận chuyển**. · Tạo đơn vận chuyển không thành công. Vui lòng **thử lại** hoặc liên hệ tổng đài. · Chỉ sửa đơn khi trạng thái là **Đơn mới, Chờ lấy hàng hoặc Lấy hàng**. |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-08)

Nhu cầu thật khi gặp 2 lỗi dưới đây là "đi hoàn thiện cấu hình hoá đơn điện tử" — một thao tác ở màn Cấu hình khác, không phải lỗi dữ liệu của riêng đơn hàng này. Hệ thống đã có sẵn màn **Cấu hình hoá đơn điện tử** nên gợi ý thẳng đường đi thay vì chỉ báo chặn.

**STT 8.1 — Thiếu tiền tố mã CQT**

* Tiêu đề: "Thông báo"
* Nội dung: "Không thể thanh toán do **thiếu mã số thuế của cơ quan thuế (CQT)** cho ký hiệu máy tính tiền. Vui lòng **cập nhật cấu hình hoá đơn điện tử**."
* Nút hành động: **"Mở cấu hình hoá đơn điện tử"** (mở màn Cấu hình hoá đơn điện tử)
* Nút phụ: "Đóng"

**STT 8.5 — Cấu hình HĐĐT chưa đầy đủ**

* Tiêu đề: "Thông báo"
* Nội dung: "Không thể thanh toán do **thông tin kết nối hoá đơn điện tử (VTE) chưa đầy đủ** ({các ô còn thiếu}). Vui lòng **hoàn thiện cấu hình** trước khi thanh toán." **[cần Dev trả thêm danh sách ô còn thiếu]**
* Nút hành động: **"Mở cấu hình hoá đơn điện tử"**
* Nút phụ: "Đóng"

*(Dùng chung khối này với FR-10 STT 10.10 — cùng điều kiện, cùng màn Cấu hình hoá đơn điện tử, chỉ khác là xảy ra khi thanh toán hàng loạt.)*

FR-09 — Thanh toán ghi nợ nhiều đơn, Trả nợ một đơn
---------------------------------------------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 9.1 | Lỗi | Không có đơn còn nợ được chọn | "Vui lòng chọn ít nhất một đơn hàng ghi nợ" | Vui lòng **chọn ít nhất một đơn hàng ghi nợ**. (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 9.2 | Xác nhận | Có đơn hợp lệ | Pop-up "Xác nhận thanh toán" — Số đơn / Tổng tiền / Còn nợ · Hủy / Thanh toán | (giữ nguyên nội dung popup — đã rõ nghĩa). **[cần Dev khoá nút "Thanh toán" trong lúc đang xử lý để tránh bấm trùng 2 lần — vấn đề kỹ thuật, ngoài phạm vi nội dung chữ]** |
| 9.3 | Cảnh báo | Tổng nợ ≤ 0 | "Không có công nợ cần thanh toán" | Không có khoản nợ nào cần thanh toán. |
| 9.4 | Thông báo (có thể sai) | API trả thành công | "Thanh toán thành công {N} đơn hàng ghi nợ!" | Đã xử lý thanh toán {N} đơn hàng ghi nợ. **[cần Dev/BE trả đúng số đơn thành công thật, không phải số đơn đã chọn — và cho FE đọc danh sách đơn thất bại để hiển thị, không chỉ khẳng định "thành công"]** |
| 9.5 | Lỗi (2 toast) | 200 + cờ thất bại | Toast BE + "[object Object]" | Giữ nguyên toast đầu (nêu lý do thật). Bỏ toast thứ hai không đọc được, gộp còn: Một số đơn hàng ghi nợ **thanh toán không thành công**. Vui lòng **kiểm tra lại danh sách**. |
| 9.6 | Lỗi (2 toast) | Lỗi HTTP: thiếu danh sách, số tiền âm/rỗng | Toast BE ("Danh sách đơn ghi nợ không được để trống" · "Số tiền khách thanh toán nợ không hợp lệ / không được để trống") + "Có lỗi xảy ra khi thanh toán nhiều đơn hàng" | Danh sách đơn ghi nợ **không được để trống**. / Số tiền khách thanh toán nợ **không hợp lệ** (hoặc **không được để trống**). (giữ nguyên 2 câu nêu lý do thật, chỉ thêm in đậm) Bỏ toast chung chung thứ hai; chỉ dùng câu dự phòng khi không xác định được lý do cụ thể: Thanh toán nhiều đơn hàng không thành công. Vui lòng **thử lại**. |
| 9.7 | Lỗi (câu sai nguyên nhân) | Trả nợ một đơn: tiền mặt/CK và tiền thẻ đều = 0 | "Hình thức thanh toán không hợp lệ" | Không thể trả nợ do **chưa nhập số tiền thanh toán**. |
| 9.8 | Lỗi | Sai trạng thái/hết nợ/quá dư nợ | "Trạng thái đơn hàng không hợp lệ" · "Đơn hàng không nợ" · "Số tiền trả lớn hơn số tiền nợ" | Không thể thanh toán do **trạng thái đơn hàng đã thay đổi**. · Không thể trả nợ do **đơn hàng đã hết nợ**. · Không thể trả nợ do **số tiền trả vượt quá dư nợ**. |

FR-10 — Thanh toán nhiều đơn chưa hoàn thành
--------------------------------------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 10.1 | Lỗi | > 50 đơn | "Không được thanh toán quá 50 đơn hàng cùng lúc!" | Không thể thanh toán do **vượt quá 50 đơn mỗi lần**. |
| 10.2 | Pop-up | Bấm Thanh toán | "Thanh toán các đơn chưa hoàn thành" — chọn nguồn tiền · Hủy / Thanh toán (N đơn) | *(Ngoài phạm vi tài liệu này)* |
| 10.3 | Lỗi (lộ tên biến kỹ thuật) | Mất thông tin công ty trong phiên | "Thiếu thông tin công ty (comId)" | Phiên làm việc không hợp lệ. Vui lòng **đăng nhập lại**. |
| 10.4 | Cảnh báo | Danh sách rỗng | "Vui lòng chọn ít nhất một đơn hàng" | Vui lòng **chọn ít nhất một đơn hàng**. (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 10.5 | Cảnh báo | Chưa chọn/thiếu nguồn tiền | "Vui lòng chọn phương thức thanh toán (nguồn tiền)" | Trường hợp chưa chọn: Vui lòng **chọn phương thức thanh toán (nguồn tiền)**. (giữ nguyên câu gốc, chỉ thêm in đậm) — Trường hợp cửa hàng chưa cấu hình nguồn tiền loại đó: Cửa hàng **chưa có phương thức thanh toán phù hợp**. Vui lòng liên hệ **quản lý** để cấu hình nguồn tiền. **[cần Dev phân biệt 2 nguyên nhân để hiển thị đúng câu tương ứng, hiện đang dùng chung một câu]** |
| 10.6 | Cảnh báo | Thiếu phương thức/hình thức | "Vui lòng nhập phương thức thanh toán hóa đơn" · "Vui lòng chọn hình thức thanh toán" · "Vui lòng nhập hình thức thanh toán khác" | Vui lòng **nhập tên phương thức thanh toán khác**. / Vui lòng **chọn hình thức thanh toán**. (giữ nguyên câu gốc, chỉ thêm in đậm) / Vui lòng **nhập hình thức thanh toán khác**. (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 10.7 | Pop-up thông báo | BE nhận việc, xử lý nền | "Đang xử lý đơn" — "Hệ thống đang xử lý đơn hàng của bạn. Vui lòng chờ trong giây lát." + đường dẫn Đơn hàng → Đang xử lý (tự đóng 10 giây) | "Đang xử lý đơn" — Hệ thống đang xử lý đơn hàng. Vui lòng **chờ trong giây lát**, hoặc xem tiến trình tại Đơn hàng → Đang xử lý. (bỏ chữ "của bạn") |
| 10.8 | Lỗi (2 toast) | BE từ chối ngay | Toast BE + "[object Object]" · Toast BE + "Có lỗi xảy ra khi thanh toán" | Giữ nguyên toast nêu lý do thật từ hệ thống (nếu có). Gộp toast dự phòng còn lại thành một câu, bỏ "[object Object]": Thanh toán không thành công. Vui lòng **thử lại** hoặc liên hệ tổng đài. |
| 10.9 | Lỗi | "Chọn tất cả" theo bộ lọc nhưng không còn đơn khớp | "Đơn hàng không tồn tại" | Không có đơn hàng phù hợp bộ lọc. Vui lòng **chọn lại**. |
| 10.10 | Lỗi | Cấu hình HĐĐT dở | "Thông tin kết nối Hóa đơn điện tử (VTE) chưa đầy đủ…" | Dùng chung khối nâng cấp với FR-08 STT 8.5 (popup "Mở cấu hình hoá đơn điện tử"). |
| 10.11 | Lỗi (màn tiến trình riêng) | Từng đơn lỗi khi xử lý nền | Các lỗi như FR-08 8.4/8.8/8.10/8.12; "Mã cơ quan thế không tồn tại"; "Tài khoản không tồn tại"; "Bill not found: billId=…", "Original request data is missing in MongoDB" | Các lỗi trùng FR-08 dùng chung nội dung tương ứng. — "Mã cơ quan thế không tồn tại" (sửa lỗi chính tả "thế"→"thuế"): Không thể lập hoá đơn do **ký hiệu máy tính tiền chưa được cấp mã số thuế**. Vui lòng liên hệ **tổng đài**. — "Tài khoản không tồn tại": Không thể xử lý đơn do **tài khoản hoá đơn điện tử chưa được cấu hình**. Vui lòng liên hệ **quản lý**. — "Bill not found": Không thể xử lý đơn do **không tìm thấy thông tin đơn hàng**. Vui lòng liên hệ **tổng đài**. — "Original request data is missing": Không thể xử lý đơn do **thiếu dữ liệu đơn hàng gốc**. Vui lòng liên hệ **tổng đài**. |

FR-11 — Thanh toán kết xuất QR hàng loạt
-----------------------------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 11.1 | Lỗi | Không có đơn hợp lệ được chọn | "Vui lòng chọn ít nhất một đơn hàng chưa thanh toán" | Vui lòng **chọn ít nhất một đơn hàng chưa thanh toán**. (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 11.2 | Xác nhận | Có đơn hợp lệ | Pop-up "Xác nhận thanh toán BANK hàng loạt" — Ngân hàng nhận thanh toán · N đơn hàng · Tổng tiền · Đóng / Tạo QR BANK | *(Ngoài phạm vi tài liệu này)* |
| 11.3 | Lỗi | > 100 đơn | "Chỉ cho phép thanh toán tối đa 100 đơn/lần!" | Không thể thanh toán do **vượt quá 100 đơn mỗi lần**. |
| 11.4 | Lỗi | Chưa liên kết BIDV | "Vui lòng liên kết tài khoản BIDV trước khi thực hiện tác vụ" | Không thể tạo QR do **chưa liên kết tài khoản BIDV**. |
| 11.5 | Lỗi (lộ "billId") | Một đơn trong lô lỗi (lô xử lý tất-cả-hoặc-không) | "Có lỗi trong batch: Lỗi tạo QR cho billId=X: …" + "Có lỗi xảy ra" | Không thể tạo QR hàng loạt do **một đơn gặp lỗi**. |
| 11.6 | Thông báo | Thành công | "Tạo QR {ngân hàng} thành công" → "Đang kết xuất PDF, vui lòng chờ" → "Tạo PDF các QR thành công" | Tạo QR {ngân hàng} thành công. → Đang kết xuất PDF, vui lòng chờ. → Tạo PDF các QR thành công. (giữ nguyên câu gốc) |
| 11.7 | Lỗi | Trình duyệt chặn tab | "Vui lòng cho phép trình duyệt mở tab in" | Vui lòng **cho phép trình duyệt mở tab in**. (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 11.8 | Lỗi | Lỗi mẫu in/tạo QR | "Lỗi khi lấy HTML preview" · "Không có nội dung PDF để tạo" · "Có lỗi xảy ra khi tạo QR" | Không thể xem trước hoá đơn. Vui lòng **thử lại**. · Không thể tạo PDF do **không có dữ liệu QR**. · Tạo QR không thành công. Vui lòng **thử lại**. |

FR-12 — Xuất Excel, Xem trước hoá đơn, Nhập Excel, Gói dịch vụ
--------------------------------------------------------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 12.1 | Cảnh báo | Danh sách rỗng | "Không có dữ liệu để xuất file!" | Không thể xuất Excel do **không có dữ liệu**. |
| 12.2 | Pop-up thông báo | > 500 dòng, xuất nền | "Xuất File" — "Hệ thống đang xử lý xuất file, bạn vui lòng chờ trong giây lát. Sau khi xử lý xong bạn có thể tải file bằng cách vào: tài khoản → lịch sử đồng bộ (Xem tại đây) hoặc tại phần thông báo." | "Xuất Excel" — Hệ thống đang xử lý xuất Excel. Vui lòng chờ, sau đó tải file tại mục **Lịch sử xuất file** (Tài khoản) hoặc **Thông báo**. (bỏ chữ "bạn", đổi "lịch sử đồng bộ" thành "Lịch sử xuất file" vì "đồng bộ" là thuật ngữ kỹ thuật) |
| 12.3 | Lỗi (im lặng) | Lỗi HTTP khi xuất | *(không hiện gì)* | Trường hợp bị khoá do công ty đang có người khác xuất file trong 30 giây: Không thể xuất Excel do **đang có người khác xuất file**. Vui lòng **thử lại sau**. — Trường hợp lỗi khác: Xuất Excel không thành công. Vui lòng **thử lại** hoặc liên hệ tổng đài. |
| 12.4 | Lỗi (câu sai nguyên nhân) | Mất mạng | "Đang có tiến trình xuất file. Vui lòng thử lại sau!" | Không thể xuất Excel do **mất kết nối mạng**. Vui lòng **thử lại**. |
| 12.5 | Cảnh báo | Tab mới bị chặn (xem trước hoá đơn) | "Popup bị chặn. File đã được tải xuống." | Trình duyệt chặn cửa sổ xem trước. File **đã tải xuống**. |
| 12.6 | Lỗi | PDF rỗng | "Dữ liệu PDF không hợp lệ" | Không thể tạo PDF do **dữ liệu không hợp lệ**. Vui lòng **thử lại**. |
| 12.7 | Lỗi | Lỗi xem trước (nhiều nguyên nhân gộp chung 1 câu) | "Bạn không thể xem trước hóa đơn" | Không thể xem trước hoá đơn. Vui lòng **thử lại** hoặc **liên hệ tổng đài**. (bỏ chữ "Bạn") |
| 12.8 | Pop-up | Nhập Excel | Pop-up nhập Excel · pop-up chọn kho (nút "Tiếp tục") | *(Ngoài phạm vi tài liệu này)* |
| 12.9 | Pop-up thông tin | Bấm link dải cảnh báo sắp hết số hoá đơn | "Thông tin gói dịch vụ" — Gói đang dùng/Ngày bắt đầu/kết thúc/Số ngày còn lại; "Vui lòng liên hệ 19003369 để được hỗ trợ" | *(Ngoài phạm vi tài liệu này)* |
| 12.10 | Lỗi (im lặng) | Tải danh sách/tổng tiền lỗi | *(không hiện gì — bảng giữ dữ liệu cũ)* | Tải dữ liệu không thành công. Vui lòng **tải lại trang**. (dữ liệu cũ trên bảng vẫn được giữ nguyên) |

FR-13 — Chi tiết đơn, Sửa / Sao chép / Thay thế
-------------------------------------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 13.1 | Lỗi | Lấy lịch sử giao hàng lỗi (hiện ngay khi mở chi tiết đơn) | Toast đỏ "Thông báo" + câu của BE | Không thể tải lịch sử giao hàng. Vui lòng **thử lại**. (tiêu đề "Thông báo" quá chung chung; nên cân nhắc hiện dạng cảnh báo trong khu vực lịch sử giao hàng thay vì toast nổi, vì lỗi này xảy ra ngay khi mở màn, trước khi người dùng thao tác) |
| 13.2 | Thông báo | Bấm đồng bộ, API 200 | "Đồng bộ lịch sử giao hàng thành công" | Đã gửi yêu cầu cập nhật lịch sử giao hàng. (không khẳng định "thành công" khi hệ thống chưa kiểm tra cờ kết quả thật; đổi "đồng bộ" vì là thuật ngữ kỹ thuật) |
| 13.3 | Xác nhận + Thông báo | Đơn có vận đơn đang tạo/đang giao | Pop-up "Xác nhận giao hàng" — "Bạn có chắc chắn muốn xác nhận đơn hàng đã giao thành công không?" · Hủy bỏ / Đồng ý → "Xác nhận giao hàng thành công" | "Xác nhận giao hàng" — "Xác nhận đơn hàng đã giao thành công?" · Hủy bỏ / Đồng ý (bỏ chữ "Bạn") → Xác nhận giao hàng thành công. (giữ nguyên) |
| 13.4 | Lỗi (2 toast) | Xác nhận giao lỗi | Toast BE + "Xác nhận giao hàng thất bại" | Giữ nguyên toast nêu lý do thật từ hệ thống (nếu có). Gộp toast còn lại: Xác nhận giao hàng không thành công. Vui lòng **thử lại**. |
| 13.5 | Xác nhận | Chưa vào ca | Pop-up "Thông tin vào ca" · Hủy bỏ / Xác nhận | Dùng chung nội dung với FR-00 STT 9. |
| 13.6 | Cảnh báo | Thay thế đơn còn nợ | "Đơn hàng của bạn còn dư nợ, vui lòng thanh toán trước khi thay thế!" | Không thể thay thế đơn hàng do **còn dư nợ**. Vui lòng **thanh toán trước**. (bỏ chữ "Bạn") |
| 13.7 | Chuyển màn/Pop-up | Sửa/Sao chép/Thay thế/In lại | Chuyển sang màn Bán hàng · pop-up in | *(Ngoài phạm vi tài liệu này)* |

---

## Ghi chú rủi ro / lỗi logic cần Dev xử lý (ngoài phạm vi câu chữ)

Các điểm dưới đây không chỉ là vấn đề nội dung hiển thị — cần Dev xem lại luồng xử lý:

* **FR-02 STT 2.6:** cảnh báo "chưa tách hết số lượng" chỉ chặn ở lần kiểm tra đầu; lần kiểm tra thứ hai vẫn gửi yêu cầu tách dù chưa chia hết số lượng. Cần chặn nhất quán ở mọi lần kiểm tra.
* **FR-02 STT 2.8, FR-03 STT 3.3, FR-05 STT 5.4:** toast "thành công" hiện ngay khi API trả HTTP 200 mà không đọc cờ kết quả thật, có thể hiện đồng thời với toast lỗi thật. Cần đọc đúng cờ kết quả trước khi hiển thị (theo nguyên tắc chung ở FR-00 STT 3).
* **FR-03 STT 3.2b:** khi dữ liệu liên kết gộp/tách sai định dạng, pop-up xác nhận không mở ra và không báo gì — người dùng không biết thao tác không thực hiện được.
* **FR-04 STT 4.16:** hệ thống xoá liệu trình TRƯỚC khi kiểm tra các điều kiện huỷ khác. Nếu huỷ thất bại ở bước sau, liệu trình đã mất không khôi phục được — đề nghị đổi thứ tự: kiểm tra đủ điều kiện huỷ xong mới xoá liệu trình.
* **FR-04 STT 4.24, FR-07 STT 7.11:** huỷ vận đơn ở hãng chạy TRƯỚC khi kiểm tra hoá đơn/điều kiện khác. Nếu bị chặn ở bước kiểm tra sau đó, vận đơn đã mất ở hãng vận chuyển rồi — đề nghị đổi thứ tự kiểm tra tương tự.
* **FR-04 STT 4.17, 4.26:** khoá 3 phút giữa 2 lần huỷ được đặt TRƯỚC khi kiểm tra và không nhả khi lỗi — huỷ lại ngay sau một lần lỗi sẽ luôn báo sai (đơn không tồn tại / không báo gì), dù lần đầu có thể chỉ do lỗi mạng tạm thời.
* **FR-05 STT 5.4:** BE hiện luôn trả mã thành công (200) cho thao tác huỷ đơn "Đang xử lý" dù thực tế có thể thất bại, khiến toast xanh có thể sai sự thật. Đề nghị BE trả đúng trạng thái thực tế để FE hiển thị đúng.
* **FR-05 STT 5.14:** khi dùng "chọn tất cả" để lập 04/SS, FE gửi nhầm danh sách (danh sách gửi đi là các đơn bị loại trừ, không phải danh sách cần xử lý) — có thể gửi nhầm đơn hoặc báo lỗi sai. Đề nghị Dev sửa logic gửi danh sách; tạm thời đề xuất hướng dẫn người dùng chọn tay từng đơn.
* **FR-09 STT 9.2:** nút "Thanh toán" không khoá lại trong lúc hệ thống đang xử lý, có thể bị bấm trùng gửi 2 lần.
* **FR-09 STT 9.4:** số {N} trong toast "Thanh toán thành công {N} đơn hàng ghi nợ!" đang đếm số đơn đã CHỌN, không phải số đơn trả nợ THÀNH CÔNG thật — các đơn lỗi bị đưa vào danh sách thất bại âm thầm mà FE không đọc.
* **FR-10 STT 10.5:** câu cảnh báo "Vui lòng chọn phương thức thanh toán" dùng chung cho cả 2 nguyên nhân khác nhau — người dùng chưa chọn, HOẶC cửa hàng chưa cấu hình nguồn tiền loại đó. Cần phân biệt được để hiển thị đúng câu tương ứng.

## Ghi chú — các STT không nâng cấp popup dù có gắn cờ cân nhắc

Khi rà soát, các STT sau được cân nhắc nâng cấp Toast → Popup có nút hành động nhưng **không đủ điều kiện** (không có tính năng thay thế cụ thể trong app để gắn nút, hoặc chỉ là khoá tạm thời chờ hệ thống tự xử lý): FR-01 STT 1.11, FR-04 STT 4.13/4.24 (xử lý vận đơn phải làm việc với hãng vận chuyển bên ngoài app), FR-05 STT 5.3 (chỉ cần bổ sung toast thay vì im lặng), FR-05 STT 5.12 (khoá tạm 5 phút, chỉ có thể chờ). Các STT này giữ dạng toast, chỉ sửa nội dung câu chữ như trong bảng ở trên.
