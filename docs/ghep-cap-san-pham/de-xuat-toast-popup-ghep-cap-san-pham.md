# Đề xuất nội dung Toast/Popup — Nghiệp vụ Ghép cặp sản phẩm sàn TMĐT ↔ POS

**Nguồn:** `docs/ghep-cap-san-pham/srs-ghep-cap-san-pham.md` (dựng từ code `easyposecommerce`, 08/12/2026, ~60 toast/popup). Làm theo cùng khung với trang [Đề xuất nội dung Toast/Popup — Nghiệp vụ Bán hàng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=64533159), bản đề xuất cho Sản phẩm, Kho, Đơn hàng (Web/Mobile) và Bán hàng (Mobile).

**Phạm vi:** toàn bộ 7 chức năng của màn Ghép cặp sản phẩm — Đồng bộ sản phẩm sàn (FR-01), Danh sách & chi tiết sản phẩm đã đồng bộ (FR-02, không phát sinh toast), Gợi ý khớp sản phẩm (FR-03, không phát sinh toast), Ghép cặp sản phẩm API `pairing-v2` (FR-04, luồng chính), Ghép cặp sản phẩm API `pairing` v1 cũ (FR-05), Huỷ ghép cặp sản phẩm (FR-06), Xoá biến thể đồng bộ (FR-07).

**Mục tiêu:** Một thông báo lỗi tốt cần trả lời ngắn gọn 3 câu hỏi: (1) Chuyện gì vừa xảy ra — bằng ngôn ngữ người dùng, không phải mã lỗi kỹ thuật; (2) Vì sao (nếu biết) — nêu đúng nguyên nhân nghiệp vụ; (3) Giờ phải làm gì — hướng dẫn hành động cụ thể, ngắn gọn. Khung này do PO đề xuất, **chưa chốt chính thức** với Product/Design/CTO — tài liệu này là bước soạn đề xuất cụ thể theo khung đó cho riêng nghiệp vụ Ghép cặp sản phẩm.

**Nguyên tắc đề xuất ở đây** (bộ chuẩn hợp nhất, áp dụng cho mọi câu trong tài liệu):

* **Người đọc:** nhân viên vận hành sàn TMĐT tại hộ kinh doanh/cửa hàng, không chuyên kỹ thuật, chỉ liếc toast 1–3 giây. Đọc lướt một lần phải hiểu ngay (1) việc gì không thực hiện được, (2) vì sao, (3) phải làm gì.
* **Giọng văn trang trọng, lịch sự, dễ hiểu** (chuẩn phần mềm như Sapo/KiotViet — xem mục tham khảo bên dưới):
  * Câu đầy đủ, có đối tượng rõ ràng; không câu cụt, không thiếu chủ ngữ.
  * Mẫu câu: lỗi chặn thao tác "**Không thể [làm việc] [đối tượng]** do [nguyên nhân]."; lỗi hệ thống "**[Việc] không thành công**. Vui lòng **thử lại** hoặc liên hệ **kỹ thuật**."; thiếu dữ liệu bắt buộc "Vui lòng **nhập/chọn [trường]**."; thành công "**[Việc] [đối tượng] thành công**."
  * Không dùng: "Hãy", "bạn", dấu chấm than, khẩu ngữ; không đổ lỗi cho người dùng.
  * Không dùng thuật ngữ kỹ thuật (JWT, comId, request, DTO, exception, mapping, token…). Giữ đúng thuật ngữ nghiệp vụ đang dùng trên màn Ghép cặp sản phẩm: "ghép cặp", "huỷ ghép cặp", "sản phẩm sàn", "sản phẩm POS", "biến thể", "gian hàng", "sàn" (Shopee/TikTok/Lazada), "đồng bộ".
* **Nội dung:** không bịa hoặc che nguyên nhân — lỗi kỹ thuật người dùng không tự gây ra vẫn nêu đúng việc không thực hiện được + nguyên nhân thật bằng lời thường + hành động khớp nguyên nhân. **Toàn bộ câu tiếng Anh hardcode (chưa qua bản dịch — đặc biệt 12/13 câu của FR-06) đã được dịch sang tiếng Việt, không giữ nguyên tiếng Anh.** Với các lỗi kỹ thuật/giao diện thuần tuý (request thiếu trường, dữ liệu không nhất quán — không phải do người dùng tự thao tác sai), hướng dẫn là "tải lại trang"/"thử lại" thay vì yêu cầu người dùng tự sửa dữ liệu họ không kiểm soát được. Giữ nguyên placeholder `{danh sách mã}`, `{sku}`, `{tên sản phẩm}`, `{số lượng}`…
* **Độ dài** (đếm theo chữ): toast lỗi/cảnh báo 8–12 chữ, tối đa 15; toast thành công 3–6 chữ, tối đa 8; nội dung popup tối đa 25 chữ.
* **In đậm:** in đậm **lý do** và **hướng dẫn** (việc người dùng cần làm); KHÔNG in đậm vế báo sự việc ("Không thể…"). Tối đa 2 cụm/câu.
* **Ưu tiên giữ câu gốc:** câu gốc TIẾNG VIỆT đã rõ nghĩa, đúng, đủ ngắn thì **giữ nguyên câu gốc**, chỉ thêm in đậm (ghi chú "giữ nguyên câu gốc, chỉ thêm in đậm"). Câu tiếng Anh thì KHÔNG áp dụng quy tắc này — bắt buộc viết lại bằng tiếng Việt.
* **Câu dùng chung:** nhiều câu ở FR-05 trùng ý với FR-04 (cùng domain ghép cặp) dùng chung đúng một câu, ghi "Dùng chung câu với FR-04 STT x".
* **Chưa nâng cấp Toast → Popup:** rà soát không thấy case nào có tính năng thay thế THẬT đã tài liệu hoá để gắn nút hành động cụ thể (khác với Bán hàng/Sản phẩm/Kho/Đơn hàng) — các case tiềm năng (FR-05 STT 4, FR-06 STT 9) chỉ cần thêm thông tin cụ thể hơn trong câu chữ, không đủ điều kiện để nâng cấp thành popup có nút điều hướng, xem ghi chú cuối tài liệu.

## Tham khảo phần mềm khác & chuẩn giọng văn

**Phần mềm trong nước** (câu hiển thị thật, trích từ trang trợ giúp):

| Phần mềm | Ví dụ câu thông báo | Số chữ |
| --- | --- | --- |
| Sapo | "Mã đơn hàng đã tồn tại trên hệ thống" | 9 |
| Sapo | "Mã đơn hàng không được vượt quá 50 ký tự" | 10 |
| Sapo | "Tên sản phẩm là bắt buộc" | 5 |
| Sapo | "Có vấn đề xảy ra trong quá trình cập nhật dữ liệu sản phẩm sang đối tác Tiki. Vui lòng thử lại sau!" | 23 |
| KiotViet | "Vui lòng nhập địa chỉ truy cập cửa hàng" | 9 |

* **Độ dài:** khoảng 90 câu tiếng Việt của Sapo và KiotViet có **trung bình ~9 chữ, trung vị 9 chữ**; câu dài nhất ~20–23 chữ là trường hợp hiếm.
* **Giọng văn:** trang trọng, ngắn, không đại từ ("bạn"); dùng "Vui lòng", không dùng "Hãy"; gần như không có dấu chấm than.
* **Điểm yếu của họ (không học theo):** đa số chỉ nêu quy tắc, ít khi nói cách xử lý; nhiều lỗi từ đối tác hiện nguyên tiếng Anh/mã thô — đây đúng là vấn đề mà tài liệu này đang sửa cho Ghép cặp sản phẩm (12 câu tiếng Anh của FR-06).

**Hướng dẫn thiết kế quốc tế:**

* Material Design (Google): snackbar/toast **1 dòng**, dòng lý tưởng **40–60 ký tự** (~9–13 chữ tiếng Việt); việc rủi ro cao/cần quyết định thì dùng hộp thoại (popup), không dùng toast.
* Google (tech writing), Microsoft, Workday: chỉ cho người dùng **cách sửa**, không chỉ nêu lỗi; giọng bình tĩnh, lịch sự, không đổ lỗi cho người dùng, không viết hoa toàn bộ, không dùng dấu chấm than.

**Chuẩn áp dụng cho tài liệu này:**

| Loại | Độ dài mục tiêu | Tối đa | Mẫu câu |
| --- | --- | --- | --- |
| Toast lỗi/cảnh báo | 8–12 chữ | 15 chữ | "**Không thể [làm việc] [đối tượng]** do [nguyên nhân]." |
| Toast thành công | 3–6 chữ | 8 chữ | "**[Việc] [đối tượng] thành công**." |
| Nội dung popup | 15–20 chữ | 25 chữ | Lý do bị chặn + gợi ý hành động |

**Nguồn:** [Sapo – lỗi nhập file đơn hàng](https://help.sapo.vn/xu-ly-loi-thuong-gap-khi-nhap-file-don-hang-tren-sapo-omniai) · [KiotViet – quản lý hàng hoá trong kho](https://www.kiotviet.vn/huong-dan-su-dung-kiotviet/fnb-hang-hoa/quan-ly-hang-hoa-trong-kho-hang/) · [Material Design – Snackbars](https://material.io/components/snackbars) · [Google – Set the right tone](https://developers.google.com/tech-writing/error-messages/set-tone) · [Microsoft – Error message guidelines](https://learn.microsoft.com/en-us/windows/win32/debug/error-message-guidelines) · [Workday – Error and alert messages](https://canvas.workday.com/content/ui-text/error-alert-messages)

---

FR-01 — Đồng bộ sản phẩm sàn
-------------------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Cảnh báo | Gian hàng đang có 1 lượt đồng bộ khác chạy (khoá Redis còn hiệu lực, TTL 10 phút) | "Hệ thống đang đồng bộ sản phẩm cho gian hàng này, vui lòng thử lại sau." | "Gian hàng này **đang đồng bộ**, vui lòng **thử lại sau**." |
| 2 | Lỗi | `platform` không khớp Shopee/TikTok/Lazada | "Nền tảng không được hỗ trợ." | "Không thể đồng bộ do **sàn không được hỗ trợ**." |
| 3 | Lỗi (câu không cố định) | Lỗi bất kỳ trong luồng chính | *(không có câu cố định — hệ thống hiện hiển thị nguyên văn lỗi kỹ thuật tuỳ từng tình huống)* | Nguyên tắc: nếu hệ thống không có sẵn câu nghiệp vụ tương ứng, phải hiện câu dự phòng lịch sự, không hiển thị câu lỗi kỹ thuật gốc. Câu dự phòng: "Đồng bộ không thành công. Vui lòng **thử lại** hoặc liên hệ **kỹ thuật**." |
| 4 | Thông báo | Đồng bộ xong, không có sản phẩm mới (không phải lỗi) | "Đồng bộ đã hoàn tất. Không có sản phẩm mới nào." | "Đồng bộ đã hoàn tất. **Không có sản phẩm mới nào**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 5 | Lỗi | Riêng Lazada: gian hàng có hơn 10.000 sản phẩm (chưa hỗ trợ phân trang kiểu date-scrolling) | "Gian hàng có hơn 10.000 sản phẩm. Phase hiện tại chưa hỗ trợ Lazada date-scrolling pagination." | "Không thể đồng bộ do **gian hàng vượt quá 10.000 sản phẩm**." (bỏ thuật ngữ kỹ thuật "Phase", "date-scrolling pagination") |
| 6 | Lỗi hệ thống (⚠️ tiếng Anh) | Lỗi tạo/đẩy task log vào hàng đợi | "Cannot create task log for syncProduct" | "Đồng bộ không thành công. Vui lòng **thử lại** hoặc liên hệ **kỹ thuật**." (dùng chung mẫu câu hệ thống với STT 3) |

FR-02 — Danh sách & chi tiết sản phẩm đã đồng bộ
----------------------------------------------------

*Không phát sinh toast lỗi hiển thị cho người dùng ở 2 API thuần đọc dữ liệu này — mọi lỗi parse dữ liệu (hình ảnh, giá, tên biến thể) chỉ ghi log phía server, không hiện toast. **[Cần xác nhận với FE: có tự hiện toast "Không tải được dữ liệu" khi response rỗng/field null không, hay coi là bình thường — ngoài phạm vi backend của tài liệu này.]***

FR-03 — Gợi ý khớp sản phẩm
------------------------------

*Không phát sinh toast lỗi hiển thị cho người dùng — đây là API chỉ đọc/gợi ý. Lỗi parse cấu hình chỉ ghi log, dùng cấu hình mặc định. **[Cần xác nhận: hành vi "âm thầm dùng cấu hình mặc định" khi parse lỗi có đúng ý đồ không, hay cần báo cho người dùng biết gợi ý đang dựa trên cấu hình mặc định chứ không phải cấu hình thật của cửa hàng.]***

FR-04 — Ghép cặp sản phẩm (API `pairing-v2` — luồng chính)
----------------------------------------------------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | Danh sách ghép cặp rỗng | "Danh sách ghép cặp không được để trống." | "Vui lòng **chọn ít nhất một sản phẩm** để ghép cặp." |
| 2 | Lỗi | `comId` không hợp lệ (lỗi kỹ thuật, thường do phiên đăng nhập có vấn đề) | "Thông tin công ty không hợp lệ." | "Thông tin công ty **không hợp lệ**, vui lòng **tải lại trang**." |
| 3 | Lỗi | Request con null (lỗi giao diện/kỹ thuật) | "Thông tin ghép cặp không hợp lệ." | "Thông tin ghép cặp **không hợp lệ**, vui lòng **tải lại trang**." |
| 4 | Lỗi | `comId` lệch giữa các request trong cùng danh sách (lỗi giao diện/kỹ thuật) | "Các sản phẩm ghép cặp phải thuộc cùng một công ty." | "Các sản phẩm **không thuộc cùng một công ty**, vui lòng **tải lại trang**." |
| 5 | Lỗi | `syncProductId` không hợp lệ | "Sản phẩm đã đồng bộ không hợp lệ." | "Sản phẩm sàn **không còn hợp lệ**, vui lòng **tải lại danh sách**." |
| 6 | Lỗi | `shopId` rỗng (lỗi giao diện/kỹ thuật) | "Thông tin gian hàng không hợp lệ." | "Thông tin gian hàng **không hợp lệ**, vui lòng **tải lại trang**." |
| 7 | Lỗi | `platform` rỗng (lỗi giao diện/kỹ thuật) | "Thông tin sàn không hợp lệ." | "Thông tin sàn **không hợp lệ**, vui lòng **tải lại trang**." |
| 8 | Lỗi | `itemId` rỗng (lỗi giao diện/kỹ thuật) | "Mã sản phẩm trên sàn không được để trống." | "Mã sản phẩm trên sàn **không được để trống**, vui lòng **tải lại trang**." |
| 9 | Lỗi | `pairings` rỗng/null | "Danh sách ghép cặp không được để trống." | Dùng chung câu với STT 3: "Thông tin ghép cặp **không hợp lệ**, vui lòng **tải lại trang**." |
| 10 | Lỗi | 1 dòng pairing null (lỗi giao diện/kỹ thuật) | "Thông tin ghép cặp không hợp lệ." | Dùng chung câu với STT 3. |
| 11 | Lỗi | `method` không hợp lệ (lỗi giao diện/kỹ thuật) | "Hình thức xử lý không hợp lệ." | "Hình thức xử lý **không hợp lệ**, vui lòng **tải lại trang**." |
| 12 | Lỗi | CREATE: `pairCode` dài hơn 50 ký tự | "Mã HH sau ghép không được vượt quá 50 ký tự." | "Mã hàng hoá sau ghép **không được vượt quá 50 ký tự**." (viết đầy đủ "HH" thành "hàng hoá", giữ gần nguyên câu gốc) |
| 13 | Lỗi | `pairName` để trống | "Tên hàng hoá ở POS không được để trống." | "Tên hàng hoá ở POS **không được để trống**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 14 | Lỗi | `inventoryTracking` không được gửi | "Thông tin theo dõi tồn kho không được để trống." | "Vui lòng **chọn có theo dõi tồn kho hay không**." |
| 15 | Lỗi | Thiếu đơn vị tính chính | "Đơn vị tính chính không được để trống." | "Đơn vị tính chính **không được để trống**, vui lòng **tải lại trang**." |
| 16 | Lỗi | Thiếu tên đơn vị tính chính | "Tên đơn vị tính chính không được để trống." | "Tên đơn vị tính chính **không được để trống**, vui lòng **tải lại trang**." |
| 17 | Lỗi | Mã sản phẩm (`code2`) trùng | "Mã sản phẩm đã tồn tại: {danh sách mã trùng}" | "Mã sản phẩm **đã tồn tại**: {danh sách mã trùng}. Vui lòng **đổi mã khác**." |
| 18 | Lỗi | Không tìm thấy sản phẩm đã đồng bộ thuộc đúng công ty | "Không tìm thấy sản phẩm đã đồng bộ của công ty để ghép cặp." | "Không tìm thấy **sản phẩm đã đồng bộ**, vui lòng **tải lại trang**." |
| 19 | Lỗi | Gian hàng/sàn không khớp dữ liệu đã đồng bộ | "Gian hàng hoặc sàn không khớp với sản phẩm đã đồng bộ." | "Gian hàng hoặc sàn **không khớp dữ liệu đồng bộ**, vui lòng **tải lại trang**." |
| 20 | Lỗi | CREATE: model sàn đã được ghép từ trước | "Biến thể này đã được ghép cặp, không thể tạo mới lại." | "Biến thể này **đã được ghép cặp**, không thể **tạo mới lại**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 21 | Lỗi | CREATE: mã sản phẩm dự kiến trùng sản phẩm POS khác đang active | "Mã sản phẩm đã tồn tại: {sku}" | Dùng chung câu với STT 17: "Mã sản phẩm **đã tồn tại**: {sku}. Vui lòng **đổi mã khác**." |
| 22 | Lỗi | CREATE không áp dụng được do đã ghép theo kiểu "từng biến thể riêng" | "Sản phẩm sàn này đã ghép biến thể với từng sản phẩm POS riêng, không dùng được hình thức Tạo mới. Hãy hủy ghép cặp trước." | "Không thể tạo mới do **sản phẩm sàn đã ghép biến thể riêng từng sản phẩm POS**. Vui lòng **hủy ghép cặp trước**." (nội dung dài, nên hiển thị dạng popup) |
| 23 | Lỗi | CREATE: không tìm thấy sản phẩm POS đã liên kết trước đó | "Không tìm thấy sản phẩm POS đã liên kết." | "Không tìm thấy **sản phẩm POS đã liên kết**, vui lòng **tải lại trang**." |
| 24 | Lỗi | PARING: chưa chọn sản phẩm POS | "Vui lòng chọn sản phẩm POS để ghép cặp." | "Vui lòng **chọn sản phẩm POS** để ghép cặp." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 25 | Lỗi | PARING: combo không hợp lệ | "Sản phẩm combo không hợp lệ hoặc thành phần combo chưa có đơn vị tính." | "Sản phẩm combo **không hợp lệ** hoặc thành phần combo **chưa có đơn vị tính**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 26 | Lỗi | PARING: không tìm thấy sản phẩm POS theo id đã chọn | "Không tìm thấy sản phẩm POS để ghép cặp." | "Không tìm thấy **sản phẩm POS** để ghép cặp, vui lòng **tải lại trang**." |
| 27 | Lỗi | PARING: không tìm thấy biến thể sàn | "Không tìm thấy biến thể sàn để ghép cặp." | "Không tìm thấy **biến thể sàn** để ghép cặp, vui lòng **tải lại trang**." |
| 28 | Lỗi | PARING: sản phẩm POS chưa có đơn vị tính chính | "Sản phẩm POS \"{tên sản phẩm}\" chưa có đơn vị tính chính để ghép biến thể." | "Sản phẩm POS \"{tên sản phẩm}\" **chưa có đơn vị tính chính** để ghép biến thể." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 29 | Lỗi | PARING: đơn vị tính không thuộc sản phẩm POS đã chọn | "Đơn vị tính đã chọn không thuộc sản phẩm POS \"{tên sản phẩm}\"." | "Đơn vị tính đã chọn **không thuộc sản phẩm POS** \"{tên sản phẩm}\"." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 30 | Lỗi (⚠️ tiếng Anh) | Thiếu thông tin công ty trong phiên đăng nhập | "Company information is missing from token" | Dùng chung câu với STT 2: "Thông tin công ty **không hợp lệ**, vui lòng **tải lại trang**." |
| 31 | Lỗi hệ thống (câu không cố định) | Lỗi parse JSON tên biến thể nội bộ (HTTP 500) | *(không có câu cố định — hiện nguyên văn message lỗi parse gốc)* | Nguyên tắc: hiện câu dự phòng lịch sự, không hiện câu lỗi kỹ thuật gốc. Câu dự phòng: "Thao tác không thành công. Vui lòng **thử lại** hoặc liên hệ **kỹ thuật**." |
| 32 | Thông báo | Ghép cặp thành công | "Ghép cặp thành công: {số lượng}, thất bại: 0" | "Ghép cặp **thành công**: {số lượng}." (bỏ ", thất bại: 0" — ở luồng thành công giá trị này luôn là 0, giữ lại gây hiểu nhầm không cần thiết) |

FR-05 — Ghép cặp sản phẩm (API `pairing` — v1, cũ)
--------------------------------------------------------

*(API cũ — chưa xác nhận FE còn gọi hay đã chuyển hẳn sang `pairing-v2`, xem Phụ lục câu hỏi mở #1 của SRS)*

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | `pairName` rỗng/toàn khoảng trắng | "Tên hàng hoá ở POS không được để trống." | Dùng chung câu với FR-04 STT 13: "Tên hàng hoá ở POS **không được để trống**." |
| 2 | Lỗi | Mã ghép (`pairCode`) trùng lặp trong cùng request đang gửi | "Mã sản phẩm bị trùng lặp trong yêu cầu: {danh sách mã}" | "Không thể ghép cặp do **mã sản phẩm bị trùng lặp**: {danh sách mã}." |
| 3 | Lỗi | Mã ghép trùng với dữ liệu đã có sẵn | "Mã sản phẩm đã tồn tại: {danh sách mã}" | Dùng chung câu với FR-04 STT 17/21: "Không thể ghép cặp do **mã sản phẩm đã tồn tại**: {danh sách mã}." |
| 4 | Lỗi | Biến thể trùng tên trong cùng sản phẩm | "Biến thể đã bị trùng. Vui lòng xóa biến thể bị trùng tại màn Ghép cặp sản phẩm trước khi tiếp tục." | "Không thể ghép cặp do **biến thể trùng tên**. Vui lòng **xoá biến thể trùng**." *(có thể nâng cấp — xem ghi chú cuối tài liệu)* |
| 5 | Lỗi (câu không cố định) | Lỗi từ bên trong `EcommerceHandler` riêng từng sàn — chưa đọc sâu được nội dung cụ thể | *(thông điệp lỗi riêng theo từng sàn — chưa xác định được nội dung cụ thể trong lượt rà soát này)* | Nguyên tắc: nếu sàn trả về thông điệp rõ nghĩa, dịch sang tiếng Việt theo đúng mẫu lỗi chuẩn; nếu không, dùng câu dự phòng ở STT 6. |
| 6 | Lỗi (câu dự phòng) | Lỗi khác không có message cụ thể | "Lỗi khi ghép cặp sản phẩm" | "Ghép cặp sản phẩm không thành công. Vui lòng **thử lại** hoặc liên hệ **kỹ thuật**." |
| 7 | Thông báo | Ghép cặp thành công | "Ghép cặp sản phẩm thành công" | "Ghép cặp sản phẩm thành công." (giữ nguyên câu gốc — cùng tinh thần FR-04 STT 32, nhưng không nêu số lượng vì ghép từng cái một) |

FR-06 — Huỷ ghép cặp sản phẩm
---------------------------------

**⚠️ Lưu ý quan trọng:** toàn bộ 12 toast lỗi của FR-06 hiện đang **hardcode bằng tiếng Anh**, không qua bản dịch — khác hẳn các FR khác của màn này. Cần PO/Dev xác nhận đây là thiếu sót cần việt hoá (không phải hành vi cố ý) trước khi phát hành rộng. Toàn bộ câu đề xuất bên dưới là bản dịch tiếng Việt lần đầu cho các câu này.

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi ⚠️EN | Danh sách request huỷ ghép rỗng/null | "Invalid unpairing request" | "Không thể huỷ ghép cặp do **chưa chọn sản phẩm cần huỷ**." |
| 2 | Lỗi ⚠️EN | Thiếu thông tin công ty trong phiên đăng nhập | "Company information is missing from token" | "Huỷ ghép cặp không thành công. Vui lòng **thử lại** hoặc liên hệ **kỹ thuật**." |
| 3 | Lỗi ⚠️EN | 1 mục trong danh sách null hoặc thiếu gian hàng | "Invalid shop or sync product/variant IDs" | "Không thể huỷ ghép cặp do **thiếu thông tin gian hàng**." |
| 4 | Lỗi ⚠️EN | 1 mục không có cả 2 danh sách id cần huỷ | "Invalid shop or sync product/variant IDs" | Dùng chung câu với STT 3 (nội dung hiển thị gốc giống hệt nhau). |
| 5 | Lỗi ⚠️EN | `syncProductId` null hoặc bị lặp | "Duplicate or invalid sync product ID" | "Không thể huỷ ghép cặp do **thông tin sản phẩm sàn không hợp lệ**." |
| 6 | Lỗi ⚠️EN | `syncVariantId` null hoặc bị lặp | "Duplicate or invalid sync variant ID" | "Không thể huỷ ghép cặp do **thông tin biến thể sàn không hợp lệ**." |
| 7 | Lỗi ⚠️EN | (cấp biến thể) Biến thể không khớp đúng công ty/gian hàng | "Sync variant does not belong to the company or shop" | "Không thể huỷ ghép cặp do **biến thể không thuộc gian hàng này**." |
| 8 | Lỗi ⚠️EN | (cấp biến thể) Không tìm thấy liên kết sản phẩm sàn↔POS | "E-commerce product mapping was not found for sync variant" | "Không thể huỷ ghép cặp do **chưa tìm thấy liên kết ghép cặp**." |
| 9 | Lỗi ⚠️EN | (cấp biến thể) Tìm thấy nhiều hơn 1 liên kết khớp (lỗi dữ liệu hệ thống) | "E-commerce product mapping is ambiguous" | "Huỷ ghép cặp không thành công. Vui lòng **thử lại** hoặc liên hệ **kỹ thuật**." *(có thể nâng cấp — xem ghi chú cuối tài liệu, vì đây là lỗi dữ liệu nghiêm trọng hơn các lỗi khác)* |
| 10 | Lỗi ⚠️EN | (cấp biến thể) Không tìm thấy liên kết biến thể sàn↔POS | "E-commerce variant mapping was not found" | "Không thể huỷ ghép cặp do **chưa tìm thấy liên kết biến thể**." |
| 11 | Lỗi ⚠️EN | (cấp sản phẩm) Sản phẩm không khớp đúng công ty/gian hàng | "Sync product does not belong to the company or shop" | "Không thể huỷ ghép cặp do **sản phẩm không thuộc gian hàng này**." |
| 12 | Lỗi ⚠️EN | (cấp sản phẩm) Sản phẩm chưa từng được ghép cặp mà vẫn gọi huỷ | "Only paired products can be unpaired" | "Không thể huỷ ghép cặp do **sản phẩm chưa được ghép cặp**." |
| 13 | Thông báo | Huỷ ghép cặp thành công | "Hủy ghép cặp sản phẩm thành công" | "Hủy ghép cặp sản phẩm thành công." (giữ nguyên câu gốc, chỉ thêm in đậm) |

FR-07 — Xoá biến thể đồng bộ
--------------------------------

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi ⚠️EN | Danh sách id cần xoá rỗng/null | "Invalid ids" | "Không thể xoá do **chưa chọn biến thể cần xoá**." |
| 2 | Thông báo | Xoá thành công | "Xóa các biến thể đồng bộ thành công" | "Xóa các biến thể đồng bộ thành công." (giữ nguyên câu gốc, chỉ thêm in đậm) |

---

## Ghi chú rủi ro / lỗi logic cần Dev-PO xác nhận (ngoài phạm vi câu chữ)

* **FR-06 toàn bộ 12 câu hardcode tiếng Anh:** cần xác nhận đây là thiếu sót hay cố ý (ví dụ do FR-06 ít gặp hơn, chưa kịp việt hoá) — xem Phụ lục câu hỏi mở #3 của SRS.
* **FR-04/FR-05 nhiều lỗi kỹ thuật/giao diện (request null, dữ liệu không nhất quán)** không phải do người dùng gây ra nhưng vẫn hiện toast yêu cầu người dùng xử lý — về lâu dài nên tách hẳn 2 tầng thông báo (lỗi hệ thống vs lỗi do người dùng) thay vì dùng chung 1 kiểu toast.
* **FR-05 (API `pairing` v1):** chưa xác nhận FE còn gọi API này hay đã chuyển hẳn sang `pairing-v2` — nếu không còn dùng, đề xuất đánh dấu legacy/không bảo trì thay vì tiếp tục duy trì 2 bộ câu song song dễ lệch nhau.
* **FR-07 (Xoá biến thể đồng bộ):** xoá cứng không kiểm tra trạng thái đã ghép — rủi ro để lại mapping "mồ côi" nếu xoá nhầm biến thể đang có liên kết. Xem Phụ lục câu hỏi mở #5 của SRS; nếu Dev xác nhận đây là rủi ro thật, nên cân nhắc chặn xoá biến thể đang có mapping thay vì chỉ cảnh báo qua câu chữ.

## Ghi chú — các STT không nâng cấp popup dù có gắn cờ cân nhắc

**FR-05 STT 4** (biến thể trùng tên) và **FR-06 STT 9** (mapping nhập nhằng) được cân nhắc nâng cấp Toast → Popup có nút hành động nhưng **không đủ điều kiện**: SRS nguồn chưa tài liệu hoá một tính năng cụ thể nào (ví dụ màn "Xem danh sách biến thể trùng") để gắn nút điều hướng trực tiếp — nâng cấp thật sự cần Dev bổ sung thêm thông tin trả về (ví dụ tên/mã các biến thể đang trùng) trước khi có thể thiết kế nút hành động cụ thể. Giữ dạng toast, chỉ cải thiện câu chữ như trong bảng ở trên.
