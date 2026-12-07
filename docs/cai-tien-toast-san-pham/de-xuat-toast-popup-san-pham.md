# Đề xuất nội dung Toast/Popup — Nghiệp vụ Sản phẩm & Nguyên vật liệu

**Nguồn:** `srs-product-material.md` (module `easypos-product-material`, 313 toast/popup). Làm theo cùng khung với trang [Đề xuất nội dung Toast/Popup — Nghiệp vụ Bán hàng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=64533159).

**Mục tiêu:** Một thông báo lỗi tốt cần trả lời ngắn gọn 3 câu hỏi: (1) Chuyện gì vừa xảy ra — bằng ngôn ngữ người dùng, không phải mã lỗi kỹ thuật; (2) Vì sao (nếu biết) — nêu đúng nguyên nhân nghiệp vụ; (3) Giờ phải làm gì — hướng dẫn hành động cụ thể, ngắn gọn. Khung này do PO đề xuất, **chưa chốt chính thức** với Product/Design/CTO — tài liệu này là bước soạn đề xuất cụ thể theo khung đó cho riêng nghiệp vụ Sản phẩm & Nguyên vật liệu.

**Nguyên tắc đề xuất ở đây** (bộ chuẩn áp dụng cho mọi câu trong tài liệu):

* **Người đọc:** chủ hộ kinh doanh ngoài 40 tuổi, không quen dùng máy tính, chỉ liếc toast 1–3 giây. Đọc lướt một lần phải hiểu ngay (1) việc gì không thực hiện được / chuyện gì xảy ra và (2) cần làm gì. Không dùng thuật ngữ kỹ thuật (id, request, định dạng, đồng bộ, CSDL, batch...).
* **Giọng văn trang trọng, lịch sự, dễ hiểu** (theo mục "Tham khảo phần mềm khác & chuẩn giọng văn" bên dưới):
  * Câu đầy đủ, có đối tượng rõ ràng; không câu cụt, không khẩu ngữ.
  * Mẫu câu chuẩn: lỗi chặn thao tác "**Không thể [làm việc] [đối tượng]** do [nguyên nhân]."; lỗi hệ thống "**[Việc] không thành công**. Vui lòng **thử lại** hoặc liên hệ tổng đài."; quy tắc dữ liệu "**[Trường] không được vượt quá N ký tự**." / "**[Đối tượng] đã tồn tại trên hệ thống**."; thiếu dữ liệu "Vui lòng **nhập/chọn [trường]**."; thành công "**[Việc] [đối tượng] thành công**."
  * Dùng "Vui lòng"; không dùng "Hãy", "bạn", dấu chấm than, mẫu "Chưa [làm] được…"; không dùng khẩu ngữ ("rồi", "lạ", "đi", "chưa xong", "không còn", "bị sai"). Không đổ lỗi cho người dùng.
* **Không bịa hoặc che nguyên nhân:** lỗi kỹ thuật người dùng không tự gây ra vẫn nêu đúng việc không thực hiện được, nguyên nhân thật bằng lời thường và hành động khớp nguyên nhân (hết phiên → đăng nhập lại; không nhận ra đối tượng đang sửa → tải lại trang và mở lại; nhầm là bản ghi đã có → tải lại trang và tạo mới).
* **Hướng dẫn cụ thể, không thừa:** hành động phải cụ thể (không "Vui lòng kiểm tra lại" chung chung); bỏ vế đuôi hiển nhiên ("rồi lưu lại", "rồi thử lại"); câu quy tắc đã tự nói cách sửa thì không thêm "Vui lòng".
* **Độ dài:** toast lỗi/cảnh báo 8–12 chữ, tối đa 15; toast thành công 3–6 chữ, tối đa 8; lỗi dòng file import 4–10 chữ, tối đa 15; nội dung popup tối đa 25 chữ, nhãn nút tối đa 5 chữ. Cần giải thích dài hơn thì nâng thành popup.
* **In đậm:** in đậm **lý do** và **hướng dẫn** (việc người dùng cần làm) — đây là phần người dùng cần nhất; KHÔNG in đậm vế báo sự việc ("Không thể…", "… không thành công") vì người dùng vừa thao tác nên đã biết. Hướng dẫn in đậm trọn cụm (vd "Vui lòng **tải lại trang và mở lại phiếu**"). Câu quy tắc tự là hướng dẫn thì in đậm quy tắc (vd "**Giá bán phải lớn hơn 0**"). Tối đa 2 cụm/câu, không in đậm cả câu. Ví dụ: "Không thể lưu kho do **hết phiên đăng nhập**. Vui lòng **đăng nhập lại**." Lỗi theo dòng khi import Excel (FR-13 STT 5–40) hiển thị trong file kết quả nên **không in đậm** và không thêm "Vui lòng".
* **Ưu tiên giữ câu gốc:** câu gốc đã rõ nghĩa, đúng, đủ ngắn thì **giữ nguyên câu gốc**, chỉ thêm in đậm (ghi chú "giữ nguyên câu gốc"). Chỉ viết lại khi câu gốc có lỗi thật: mã thô, sai nghĩa, mơ hồ, thiếu hướng dẫn, sai chính tả, lộ thuật ngữ kỹ thuật. **Không thêm quy tắc/nguyên nhân không có trong SRS** — chỗ cần thêm thì ghi **[cần Dev bổ sung…]**. **Giữ đúng thuật ngữ trên màn hình** (vd "đơn vị tính chuyển đổi", "tiền tố", "Kích hoạt lại").
* **Câu dùng chung:** các tình huống lặp lại (hết phiên, không tìm thấy, trùng mã/tên, còn đơn hàng chưa hoàn thành, lô không đủ tồn kho, thiếu quyền, lỗi hệ thống) dùng đúng một mẫu câu ở cả tài liệu Sản phẩm và Kho; các mã dùng chung với nghiệp vụ Bán hàng giữ cùng ý với trang Bán hàng. Các mã khác nhau nhưng cùng nội dung dùng chung 1 câu và ghi chú đề nghị Dev hợp nhất.
* **Placeholder và ghi chú:** giữ nguyên `{0}`, `{1}`... của bản gốc; chỗ cần thêm dữ liệu mới ghi **[cần Dev trả thêm dữ liệu]**. Sửa các câu sai chính tả/sai nhãn trong `srs-product-material.md` ("Mã vạch **cửa** thuộc tính", "nhóm **bàn** kèm", "thực **hiên**", "**phầm** mềm", "Theo dõi **đơn hàng**" cho trường theo dõi tồn kho). Thống nhất thuật ngữ: "danh mục", "mã sản phẩm phụ (mã 2)", "giá nhập", "đơn vị tính chuyển đổi", "IMEI/Serial".
* **Nâng cấp Toast → Popup có nút hành động:** chỗ nào đang chỉ báo "không làm được X" nhưng hệ thống đã có sẵn một tính năng KHÁC (đã tài liệu hoá trong `srs-product-material.md`) giải quyết đúng nhu cầu thật của người dùng, thì thay bằng popup có 1–2 nút hành động (tiêu đề "Thông báo", lý do ngắn, rồi nút hành động thay vì chỉ có "Đóng"). Các khối này nằm cuối mỗi mục FR có áp dụng (FR-01, FR-02, FR-03, FR-05, FR-08, FR-13, FR-15, FR-16), không bịa thêm tính năng mới.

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
| Nội dung popup | 15–20 chữ | 25 chữ | Lý do bị chặn + gợi ý; hành động nằm ở nút |

* **Trang trọng nhưng dễ hiểu:** dùng từ chuẩn mực của phần mềm ("không thể", "không thành công", "không hợp lệ" kèm lý do, "đã tồn tại", "bắt buộc", "vượt quá", "không đủ", "chưa hoàn thành", "đã bị xoá") thay cho khẩu ngữ ("chưa … được", "lạ", "rồi", "đi", "chưa xong", "không còn", "cái khác", "bị sai"); tránh thuật ngữ kỹ thuật (id, request, định dạng, đồng bộ, CSDL).
* Dùng "Vui lòng", không dùng "Hãy", không dùng "bạn"; không dấu chấm than; không đổ lỗi ("Bạn đã nhập sai" → "Số lượng không hợp lệ").

**Nguồn:** [Sapo – lỗi nhập file đơn hàng](https://help.sapo.vn/xu-ly-loi-thuong-gap-khi-nhap-file-don-hang-tren-sapo-omniai) · [Sapo – lỗi đăng bán đa sàn](https://help.sapo.vn/cac-van-de-thuong-gap-khi-dang-ban-san-pham-da-san) · [Sapo – lỗi đồng bộ kho](https://help.sapo.vn/cac-van-de-thuong-gap-khi-dong-bo-kho-va-gia-giua-sapo-va-san-tmdt) · [KiotViet – quản lý hàng hoá trong kho](https://www.kiotviet.vn/huong-dan-su-dung-kiotviet/fnb-hang-hoa/quan-ly-hang-hoa-trong-kho-hang/) · [MISA eShop – cảnh báo xuất quá tồn](https://helpeshop.misa.vn/kb/tai-sao-da-nhap-kho-nhung-khi-ban-hang-van-canh-bao-xuat-qua-so-ton) · [Material Design – Snackbars](https://material.io/components/snackbars) · [Shopify Polaris – Toast](https://polaris.shopify.com/components/deprecated/toast) · [Shopify Polaris – Error messages](https://polaris.shopify.com/content/error-messages) · [Google – Set the right tone](https://developers.google.com/tech-writing/error-messages/set-tone) · [Microsoft – Error message guidelines](https://learn.microsoft.com/en-us/windows/win32/debug/error-message-guidelines) · [Workday – Error and alert messages](https://canvas.workday.com/content/ui-text/error-alert-messages)

---

FR-01 — Tạo & Sửa sản phẩm (CORE)
---------------------------------

| STT | Mã lỗi | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | `PRODUCT_NAME_NOT_NULL` | Tên sản phẩm để trống | "Tên sản phẩm không được để trống" | "**Tên sản phẩm** không được để trống." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 2 | `PRODUCT_NAME_MUST_NOT_EMPTY` | Tên sản phẩm rỗng (validate request) | "Tên sản phẩm không được để trống" | Dùng chung câu với STT 1 (đề nghị Dev hợp nhất 2 mã). |
| 3 | `PRODUCT_NAME_INVALID` | Tên sản phẩm chứa ký tự không hợp lệ | "Tên sản phẩm không hợp lệ" | "**Tên sản phẩm chứa ký tự không hợp lệ** (@, #, %)." **[cần Dev xác nhận danh sách ký tự bị chặn]** |
| 4 | `PRODUCT_NAME_MAX_LENGTH_INVALID` | Tên sản phẩm vượt quá 500 ký tự | "Trường tên vượt quá 500 ký tự." | "**Tên sản phẩm không được vượt quá 500 ký tự**." |
| 5 | `PRODUCT_CODE_NOT_NULL` | Mã sản phẩm để trống | "Mã sản phẩm không được để trống" | "**Mã sản phẩm** không được để trống." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 6 | `PRODUCT_CODE_INVALID` | Mã sản phẩm chứa ký tự không hợp lệ | "Mã sản phẩm không hợp lệ" | "**Mã sản phẩm chứa ký tự không hợp lệ**." **[cần Dev xác nhận danh sách ký tự bị chặn]** |
| 7 | `PRODUCT_CODE_DUPLICATED` | Trùng mã sản phẩm với sản phẩm khác | "Trùng mã sản phẩm" | "**Mã sản phẩm đã tồn tại trên hệ thống**. Vui lòng **nhập mã khác**." |
| 8 | `PRODUCT_CODE2_EMPTY` | Mã sản phẩm 2 để trống (khi bắt buộc) | "Mã sản phẩm không được để trống" (dễ nhầm với mã chính) | "**Mã sản phẩm phụ (mã 2)** không được để trống." (câu gốc dễ nhầm với mã chính) |
| 9 | `PRODUCT_CODE2_EXISTS` | Trùng mã sản phẩm 2 | "Trùng mã sản phẩm" (dễ nhầm với mã chính) | "**Mã sản phẩm phụ đã tồn tại trên hệ thống**. Vui lòng **nhập mã khác**." |
| 10 | `PRODUCT_CODE2_MAX_LENGTH` | Mã sản phẩm 2 vượt quá 50 ký tự | "Mã sản phẩm 2 không được vượt quá 50 ký tự" | "**Mã sản phẩm phụ (mã 2) không được vượt quá 50 ký tự**." (đồng bộ ý với trang Bán hàng FR-01 STT 68) |
| 11 | `PRODUCT_BARCODE_DUPLICATED` | Trùng mã vạch sản phẩm | "Trùng mã vạch sản phẩm" | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-01). |
| 12 | `PRODUCT_BARCODE_INVALID_FORMAT` | Mã vạch chứa ký tự đặc biệt | "Mã vạch chỉ được chứa số và chữ cái" | "**Mã vạch chỉ được chứa số và chữ cái**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 13 | `PRODUCT_BARCODE_LENGTH_INVALID` | Mã vạch vượt quá 50 ký tự | "Mã vạch có độ dài tối đa là 50 ký tự" | "**Mã vạch có độ dài tối đa là 50 ký tự**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 14 | `PRODUCT_SCALE_BARCODE_LENGTH_MUST_BE_5` | Mã vạch cân khác 5 ký tự | "PRODUCT\_SCALE\_BARCODE\_LENGTH\_MUST\_BE\_5" (mã thô) | "**Mã vạch cân phải gồm đúng 5 ký tự**." |
| 15 | `PRODUCT_OUT_PRICE_MUST_NOT_EMPTY` | Giá bán để trống | "Giá bán không được để trống" | "**Giá bán** không được để trống." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 16 | `PRODUCT_OUT_PRICE_INVALID` | Giá bán ≤ 0 | "Giá bán sản phẩm phải lớn hơn 0" | "**Giá bán sản phẩm phải lớn hơn 0**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 17 | `PRODUCT_IN_PRICE_TOO_LARGE` | Giá bán vượt ngưỡng cho phép | "Giá bán quá lớn" | "**Giá bán vượt quá mức cho phép**. Vui lòng **nhập số tiền nhỏ hơn**." **[cần Dev xác nhận: tên mã là IN\_PRICE (giá nhập) nhưng câu lại nói giá bán]** |
| 18 | `PRODUCT_PURCHASE_PRICE_INVALID` | Giá mua/nhập không hợp lệ | "Giá mua không hợp lệ" | "**Giá nhập không hợp lệ**." **[cần Dev bổ sung lý do cụ thể]** (sửa "Giá mua" → "Giá nhập" cho thống nhất) |
| 19 | `PRODUCT_PURCHASE_PRICE_TOO_LARGE` | Giá nhập vượt ngưỡng | "Giá nhập quá lớn" | "**Giá nhập vượt quá mức cho phép**. Vui lòng **nhập số tiền nhỏ hơn**." **[cần Dev bổ sung mức tối đa vào câu]** |
| 20 | `PRODUCT_UNIT_MUST_NOT_EMPTY` | Đơn vị tính để trống | "Đơn vị không được để trống" | "**Đơn vị tính** không được để trống." |
| 21 | `PRODUCT_UNIT_ID_MUST_NOT_EMPTY` | Mã đơn vị tính để trống | "Mã đơn vị không được để trống" | "Không thể lưu sản phẩm. Vui lòng **chọn lại đơn vị tính**." |
| 22 | `PRODUCT_ID_NOT_NULL` | Id sản phẩm để trống (khi sửa) | "Id sản phẩm không được để trống" | "Không thể lưu sản phẩm. Vui lòng **tải lại trang và mở lại sản phẩm**." |
| 23 | `PRODUCT_NOT_FOUND` | Sản phẩm không tồn tại (khi sửa) | "Không tìm thấy thông tin sản phẩm" | "**Sản phẩm không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 24 | `PRODUCT_VAT_RATE_INVALID` | Thuế suất > 100 | "Thuế suất có giá trị tối đa là 100" | "**Thuế suất không được vượt quá 100%**." |
| 25 | `PRODUCT_IS_INVENTORY_MUST_NOT_EMPTY` | Chưa chọn trạng thái theo dõi tồn kho (câu toast sai nhãn) | "Theo dõi **đơn hàng** không được để trống" | "Vui lòng **chọn trạng thái theo dõi tồn kho**." |
| 26 | `PRODUCT_INVENTORY_COUNT_NULL` | Bật theo dõi tồn nhưng không nhập số lượng | "Số lượng tồn kho không được để trống khi theo dõi tồn kho" | "**Số lượng tồn kho** không được để trống khi theo dõi tồn kho." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 27 | `PRODUCT_IN_PRICE_NULL` | Bật theo dõi tồn nhưng không nhập giá nhập | "Giá nhập không được để trống khi theo dõi tồn kho" | "**Giá nhập** không được để trống khi theo dõi tồn kho." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 28 | `PRODUCT_MIN_QUANTITY_INVALID` | Tồn tối thiểu > tồn kho hiện tại | "Số lượng tồn tối thiểu không được lớn hơn Số lượng tồn kho" | "**Số lượng tồn tối thiểu không được lớn hơn số lượng tồn kho**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 29 | `PRODUCT_ENABLE_TRACKING_ERROR` | Bật tồn kho cho sản phẩm đã có ĐVT chuyển đổi | "Không bật tồn kho với sản phẩm có đơn vị tính chuyển đổi" | "Không thể bật tồn kho cho **sản phẩm có đơn vị tính chuyển đổi**." |
| 30 | `PRODUCT_ENABLE_TRACKING_INVALID` | Sản phẩm đã bật tồn kho, thao tác trùng | "Sản phẩm này đã bật theo dõi tồn kho" | "**Sản phẩm đã bật theo dõi tồn kho**." |
| 31 | `PRODUCT_ENABLE_TRACKING_FALSE` | Sản phẩm chưa bật tồn kho, thao tác yêu cầu tồn | "Sản phẩm này chưa bật theo dõi tồn kho" | "**Sản phẩm chưa bật theo dõi tồn kho**." |
| 32 | `PRODUCT_INVENTORY_TRACKING_ERROR` | Sản phẩm đã bật tồn, không cho tắt | "Sản phẩm đã bật theo dõi tồn kho không được phép chuyển trạng thái" | "Không thể tắt theo dõi tồn kho **sau khi đã bật**." |
| 33 | `PRODUCT_GROUP_NOT_FOUND` | Danh mục gắn vào không tồn tại | "Không tìm thấy danh mục" | "**Danh mục không tồn tại hoặc đã bị xoá**. Vui lòng **chọn danh mục khác**." |
| 34 | `PRODUCT_MATERIAL_INVALID` | Định lượng nguyên vật liệu không hợp lệ | "Định lượng nguyên vật liệu không hợp lệ" | "**Định lượng nguyên vật liệu không hợp lệ**." **[cần Dev bổ sung lý do cụ thể]** |
| 35 | `PRODUCT_MATERIAL_NOT_DELETE` | Xoá liên kết NVL nhưng còn đơn đang xử lý | "Không thể xoá liên kết với Nguyên vật liệu này do còn đơn hàng đang xử lý" | "Không thể gỡ nguyên vật liệu do **còn đơn hàng chưa hoàn thành**." |
| 36 | `PRODUCT_NOT_NULL` | Sản phẩm để trống (validate) | "Sản phẩm không được để trống" | "Vui lòng **chọn sản phẩm**." |
| 37 | `PRODUCT_INVALID` | Sản phẩm không hợp lệ (validate tổng quát) | "Sản phẩm {0} không hợp lệ" | "**Sản phẩm {0} không hợp lệ**." **[cần Dev bổ sung lý do cụ thể]** |
| 38 | `BATCH_CONVERSION_UNIT_IN_VALID` | Sản phẩm là ĐVT chuyển đổi, không thể bật tồn | "Sản phẩm là đơn vị tính chuyển đổi không thể bật tồn kho" | "**Chỉ bật tồn kho ở đơn vị tính chính**." **[cần PO xác nhận hướng xử lý]** |
| 39 | `MEDICINE_PRODUCT_INVALID` | Thông tin thuốc không hợp lệ (nhà thuốc) | "Thông tin thuốc không hợp lệ" | "**Thông tin thuốc không hợp lệ**." **[cần Dev bổ sung trường thông tin bị sai]** |
| 40 | `EXCEPTION_ERROR` | Lỗi hệ thống không xác định | "EXCEPTION\_ERROR" (mã thô) | "**Hệ thống đang gặp sự cố**. Vui lòng **thử lại hoặc liên hệ tổng đài**." |

### FR-01 — Thuộc tính & Biến thể

| STT | Mã lỗi | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | `ATTRIBUTE_ID_NOT_NULL` | Id thuộc tính trống | "ID thuộc tính không được để trống" | "Không thể lưu thuộc tính. Vui lòng **tải lại trang và mở lại sản phẩm**." |
| 2 | `ATTRIBUTE_NAME_NOT_NULL` | Tên thuộc tính trống | "Tên thuộc tính không được để trống" | "**Tên thuộc tính** không được để trống." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 3 | `ATTRIBUTE_NOT_FOUND` | Thuộc tính không tồn tại | "Thuộc tính không tồn tại" | "**Thuộc tính không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 4 | `DUPLICATE_ATTRIBUTE` | Thuộc tính trùng nhau | "Thuộc tính không được trùng nhau" | "**Thuộc tính không được trùng nhau**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 5 | `IN_CORRECT_ATTRIBUTE_NAME` | Tên thuộc tính không khớp | "Tên thuộc tính không trùng khớp" | "**Thuộc tính biến thể không khớp với sản phẩm**. Vui lòng **chọn lại thuộc tính**." |
| 6 | `ATTRIBUTE_MAX_SIZE` | Vượt quá 5 thuộc tính/sản phẩm | "Chỉ được tạo tối đa 5 thuộc tính cho 1 sản phẩm" | "**Chỉ được tạo tối đa 5 thuộc tính cho 1 sản phẩm**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 7 | `ATTRIBUTE_NOT_DELETE` | Thuộc tính đang liên kết sản phẩm | "Tồn tại sản phẩm liên kết với Thuộc tính này, tạm thời không thể xoá" | "Không thể xoá thuộc tính do **đang được sản phẩm sử dụng**." |
| 8 | `ATTRIBUTE_LIST_INVALID` | Danh sách thuộc tính không hợp lệ | "Danh sách thuộc tính không hợp lệ" | "**Danh sách thuộc tính không hợp lệ**." **[cần Dev bổ sung lý do cụ thể]** |
| 9 | `DUPLICATE_VARIANT_NAME` | Tên biến thể trùng | "Biến thể không được trùng nhau" | "**Biến thể không được trùng nhau**. Vui lòng **xoá biến thể trùng**." |
| 10 | `VARIANT_PRODUCT_LIST_INVALID` | Danh sách biến thể không hợp lệ | "Danh sách sản phẩm không hợp lệ" (sai đối tượng) | "**Thông tin biến thể chưa đầy đủ**." **[cần Dev xác nhận điều kiện chặn]** |
| 11 | `VARIANT_INFOS_INVALID` | Thông tin biến thể thiếu/sai | "Danh sách thông tin biến thể không hợp lệ. Vui lòng cung cấp danh sách thuộc tính hợp lệ cho từng biến thể sản phẩm." | "**Biến thể chưa chọn đủ thuộc tính**." |
| 12 | `BARCODE_DUPLICATE_VARIANT_PRODUCT` | Mã vạch biến thể trùng sản phẩm khác (câu toast sai chính tả) | "Mã vạch **cửa** thuộc tính đã tồn tại ở sản phẩm khác" | **Nâng cấp thành Popup có nút hành động** (dùng chung khối mẫu với FR-01 STT 11). |
| 13 | `INVENTORY_DETAIL_INVALID` | Tồn kho theo kho không hợp lệ | "Thông tin tồn kho theo kho không hợp lệ" | "**Số lượng tồn theo kho không hợp lệ**." **[cần Dev bổ sung lý do cụ thể]** |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-01)

**STT 11 & Biến thể STT 12 — Trùng mã vạch với sản phẩm khác**

* Tiêu đề: "Thông báo"
* Nội dung: "**Mã vạch {mã vạch} đã tồn tại trên hệ thống**. Vui lòng **tạo mã vạch mới hoặc xem sản phẩm đang dùng mã này**." **[cần Dev trả thêm mã vạch bị trùng]**
* Nút hành động: **"Tạo mã vạch mới"** (dùng Cấu hình mã vạch tự động — FR-15 — điền mã vạch mới vào ô; chỉ hiện khi cửa hàng đã bật tự sinh mã vạch)
* Nút phụ: "Xem sản phẩm trùng mã" (mở sản phẩm đang giữ mã vạch để kiểm tra, có thể đó là sản phẩm tạo trùng cần xoá)

*(Lưu ý: nút phụ cần Dev trả thêm id sản phẩm đang giữ mã vạch trong response; nếu chưa trả được thì chỉ hiện nút "Tạo mã vạch mới" + "Đóng". FR-05 STT 11 — mã vạch ĐVT chuyển đổi trùng sản phẩm khác — dùng chung khối này.)*

FR-02 — Xoá sản phẩm (CORE)
---------------------------

| STT | Mã lỗi | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | — (Popup xác nhận) | Người dùng bấm nút Xoá | "Bạn có chắc chắn muốn xoá sản phẩm này?" | "Xác nhận **xoá sản phẩm {tên sản phẩm}**?" — thêm tên để tránh xoá nhầm khi thao tác trên danh sách. **[cần PO xác nhận xoá cứng hay xoá mềm; nếu xoá cứng nên thêm "Sản phẩm đã xoá không thể khôi phục."]** |
| 2 | `PRODUCT_NOT_DELETE` | Sản phẩm đã có đơn hàng hoặc chứng từ nhập/xuất kho | "Sản phẩm không thể xóa do đã có đơn hàng hoặc giao dịch nhập/xuất kho liên quan." | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-02). |
| 3 | `PRODUCT_NOT_DELETE_2` | Sản phẩm đang gắn với vòi bơm (xăng dầu) | "Sản phẩm {0} đang gắn với vòi bơm, tạm thời không thể xóa" | "Không thể xoá {0} do **sản phẩm đang gắn với vòi bơm**." |
| 4 | `PRODUCT_NOT_DELETE_4` | Sản phẩm đã phát sinh chứng từ Nhập/Xuất kho | "Sản phẩm {0} đã phát sinh chứng từ Nhập/Xuất kho, không thể xóa" | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-02) — cùng khối với STT 2. |
| 5 | `PRODUCT_DEFAULT_NOT_DELETE` | Sản phẩm mặc định của hệ thống | "Sản phẩm không thể xóa!" | "Không thể xoá **sản phẩm mặc định của hệ thống**." |
| 6 | `PRODUCT_NOT_DELETE_USING_BY_COMBO` | Sản phẩm đang được sử dụng trong combo | "Sản phẩm không thể xóa do đang được sử dụng trong combo." | **Nâng cấp thành Popup có 2 nút hành động** (xem khối mẫu cuối mục FR-02). |
| 7 | `PRODUCT_IN_GROUP_CANNOT_DELETE` | Sản phẩm trong nhóm bán kèm, còn đơn đang xử lý | "Không thể hủy liên kết với nhóm bán kèm {0} do còn đơn hàng đang xử lý" | "Không thể xoá sản phẩm do **nhóm {0} còn đơn hàng chưa hoàn thành**." |
| 8 | `PRODUCT_IN_TOPPING_CANNOT_DELETE` | Sản phẩm là topping, còn đơn đang xử lý | "Không thể hủy liên kết với sản phẩm {0} do còn đơn hàng đang xử lý" | "Không thể xoá sản phẩm do **sản phẩm {0} còn đơn hàng chưa hoàn thành**." |
| 9 | `PRODUCT_IN_TOPPING_GROUP_CANNOT_DELETE` | Sản phẩm là topping cuối cùng trong nhóm (câu toast sai chính tả) | "{0} là sản phẩm bán cuối cùng thuộc nhóm **bàn** kèm {1}, không thể bỏ" | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-02). |
| 10 | `PRICE_LIST_PRODUCT_NOT_DELETE` | Sản phẩm nằm trong bảng giá chung | "Không thể xoá sản phẩm trong bảng giá chung" | "Không thể xoá sản phẩm do **đang thuộc bảng giá chung**." |
| 11 | `WARRANTY_TICKET_USED` | Sản phẩm có phiếu bảo hành đã sử dụng | "Thất bại. Sản phẩm có phiếu bảo hành đã sử dụng" | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-02) — cùng khối với STT 2, 4. |
| 12 | `PRODUCT_NOT_FOUND` | Sản phẩm không tồn tại (đã xoá trước đó) | "Không tìm thấy thông tin sản phẩm" | "**Sản phẩm không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-02)

Nhu cầu thật của người dùng khi bấm Xoá thường là "không muốn thấy sản phẩm này trên màn bán nữa". Với sản phẩm đã có lịch sử giao dịch, hệ thống đã có sẵn **Ngừng kinh doanh (FR-03)** đáp ứng đúng nhu cầu đó mà vẫn giữ lịch sử — nên gợi ý thẳng thay vì chỉ báo "không xoá được".

**STT 2, 4 & 11 — Sản phẩm đã phát sinh đơn hàng / chứng từ kho / phiếu bảo hành đã dùng**

* Tiêu đề: "Thông báo"
* Nội dung: "Sản phẩm {0} **đã có giao dịch** nên không thể xoá. Để ẩn khỏi màn hình bán hàng, vui lòng chọn **Ngừng kinh doanh**."
* Nút hành động: **"Ngừng kinh doanh"** (chạy thao tác Ngừng kinh doanh của FR-03 cho đúng sản phẩm này)
* Nút phụ: "Đóng"

*(Lưu ý: STT 2 và 11 hiện chưa có `{0}` — cần Dev trả thêm tên sản phẩm khi xoá nhiều sản phẩm cùng lúc. Nếu Ngừng kinh doanh bị chặn tiếp do còn đơn đang xử lý thì hiển thị câu của FR-03 STT 1.)*

**STT 6 — Sản phẩm đang là thành phần của combo**

* Tiêu đề: "Thông báo"
* Nội dung: "Sản phẩm **đang thuộc combo {tên combo}** nên không thể xoá. Vui lòng **gỡ khỏi combo trước hoặc chọn Ngừng kinh doanh**." **[cần Dev trả thêm tên/id combo]**
* Nút hành động: **"Mở combo"** (mở màn sửa combo — FR-06 — để gỡ sản phẩm ra khỏi combo, sau đó xoá lại)
* Nút phụ: "Ngừng kinh doanh" (FR-03 — nếu chỉ cần ẩn khỏi màn bán mà vẫn giữ combo)

**STT 9 — Sản phẩm là sản phẩm cuối cùng trong nhóm bán kèm**

* Tiêu đề: "Thông báo"
* Nội dung: "Không thể xoá {0} do **đây là sản phẩm cuối cùng của nhóm bán kèm {1}**. Vui lòng **thêm sản phẩm khác hoặc xoá nhóm**."
* Nút hành động: **"Mở nhóm bán kèm"** (mở màn sửa nhóm bán kèm {1} — FR-07 — để thêm sản phẩm khác vào nhóm hoặc xoá cả nhóm)
* Nút phụ: "Đóng"

FR-03 — Thay đổi trạng thái sản phẩm
------------------------------------

| STT | Mã lỗi | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | `PRODUCT_NOT_UN_BUSINESS` | Ngừng kinh doanh nhưng sản phẩm có đơn đang xử lý | "Sản phẩm {0} có đơn hàng đang xử lý, không thể Ngừng kinh doanh" | "Không thể ngừng kinh doanh {0} do **còn đơn hàng chưa hoàn thành**." |
| 2 | `PRODUCT_DELETED` | Sản phẩm đã bị xoá trước đó | "Sản phẩm đã bị xóa." | "**Sản phẩm không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 3 | `PRODUCT_OUT_OF_BUSINESS` | Sản phẩm đã ngừng kinh doanh | "Sản phẩm đã ngừng kinh doanh." | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-03). |
| 4 | `PRODUCT_NAME_OUT_OF_BUSINESS` | Sản phẩm cụ thể đã ngừng kinh doanh | "Sản phẩm {0} đã ngừng kinh doanh" | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-03) — cùng khối với STT 3. |
| 5 | `PRODUCT_NAME_NOT_SELLABLE` | Sản phẩm chưa bật bán trực tiếp | "Sản phẩm {0} chưa bật bán trực tiếp" | "**Sản phẩm {0} chưa bật bán trực tiếp**. Vui lòng **bật tại trang sản phẩm**." |
| 6 | `PRODUCT_NOT_EXIST` | Sản phẩm không tồn tại | "Sản phẩm không tồn tại." | "**Sản phẩm không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-03)

**STT 3 & 4 — Thao tác trên sản phẩm đang Ngừng kinh doanh**

* Tiêu đề: "Thông báo"
* Nội dung: "Sản phẩm {0} **đang ngừng kinh doanh** nên không thể bán hoặc chỉnh sửa. Vui lòng chọn **Kích hoạt lại** để tiếp tục."
* Nút hành động: **"Kích hoạt lại"** (chạy thao tác Kích hoạt lại của FR-03; chỉ hiện nếu người dùng có quyền sửa sản phẩm — nếu không có quyền thì thay bằng câu "Vui lòng liên hệ chủ cửa hàng để kinh doanh lại sản phẩm")
* Nút phụ: "Đóng"

*(STT 3 hiện chưa có `{0}` — cần Dev trả thêm tên sản phẩm, hoặc hợp nhất về mã STT 4.)*

FR-04 — Quản lý danh mục/nhóm sản phẩm
--------------------------------------

| STT | Mã lỗi | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | `PRODUCT_GROUP_NOT_BLANK` | Tên danh mục trống | "Tên danh mục trống" | "**Tên danh mục** không được để trống." |
| 2 | `PRODUCT_GROUP_NAME_GROUP_MAX_LENGTH` | Tên danh mục vượt quá ký tự cho phép | "Tên nhóm sản phẩm vượt quá độ dài cho phép" | "**Tên danh mục vượt quá độ dài cho phép**." **[cần Dev bổ sung số ký tự tối đa vào câu]** |
| 3 | `DESCRIPTION_PRODUCT_GROUP_MAX_LENGTH` | Mô tả danh mục quá dài | "Mô tả vượt quá độ dài cho phép" | "**Mô tả danh mục vượt quá độ dài cho phép**." |
| 4 | `PRODUCT_GROUP_DUPLICATE` | Trùng mã danh mục | "Mã danh mục đã trùng" | "**Mã danh mục đã tồn tại trên hệ thống**. Vui lòng **nhập mã khác**." |
| 5 | `PRODUCT_GROUP_DUPLICATE_NAME` | Trùng tên danh mục | "Tên danh mục đã tồn tại" | "**Tên danh mục đã tồn tại trên hệ thống**. Vui lòng **đặt tên khác**." |
| 6 | `PRODUCT_GROUP_NOT_FOUND` | Danh mục không tồn tại | "Không tìm thấy danh mục" | "**Danh mục không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 7 | `PRODUCT_GROUP_NOT_EXISTS` | Loại sản phẩm không tồn tại | "Loại sản phẩm không tồn tại" | "**Loại sản phẩm không tồn tại hoặc đã bị xoá**. Vui lòng **chọn loại khác**." |
| 8 | `PRODUCT_GROUP_EXCEED_MAX_LEVEL` | Vượt quá số cấp danh mục cho phép | "Vượt quá số cấp nhóm cho phép" | "**Danh mục vượt quá số cấp cho phép**." **[cần Dev bổ sung số cấp tối đa vào câu]** |
| 9 | `PRODUCT_GROUP_IS_MAX_LEVEL` | Danh mục cha đã ở cấp con tối đa | "Nhóm sản phẩm không thể thêm hoặc sửa do đã đạt cấp con tối đa" | "**Danh mục đã đạt cấp con tối đa**. Vui lòng **chọn danh mục cha khác**." |
| 10 | `PRODUCT_GROUP_PARENT_CANNOT_BE_ITSELF` | Danh mục cha là chính nó | "Nhóm sản phẩm cha không thể là chính nó." | "Danh mục cha **không được trùng với danh mục đang sửa**." |
| 11 | `PRODUCT_GROUP_NOT_BE_ITSELF` | Danh mục cha là chính nó (validate khác) | "Nhóm sản phẩm cha không thể là chính nó" | Dùng chung câu với STT 10 (đề nghị Dev hợp nhất 2 mã). |
| 12 | `PRODUCT_GROUP_MUST_HAVE_PARENT_ABOVE` | Danh mục không có danh mục cha (khi cấp > 1) | "Nhóm sản phẩm không có nhóm chính" | "Vui lòng **chọn danh mục cha** cho danh mục con." |
| 13 | `PRODUCT_GROUP_PARENT_DUPLICATE_NAME` | Trùng tên danh mục con trong cùng danh mục cha | "Tên nhóm sản phẩm không được trùng" | "**Tên danh mục đã tồn tại trong danh mục cha**. Vui lòng **đặt tên khác**." |
| 14 | `PRODUCT_GROUP_IS_PARENT` | Danh mục đang là cha, không gán được cho SP | "Không thể gán nhóm chính cho sản phẩm" | "Không thể gán sản phẩm vào danh mục cha. Vui lòng **chọn danh mục con**." |
| 15 | `GROUP_ID_NOT_NULL` | Id danh mục trống | "Id nhóm sản phẩm không được bỏ trống" | "Không thể lưu danh mục. Vui lòng **tải lại trang và mở lại danh mục**." |
| 16 | `PRODUCT_GROUP_EMPTY` | Danh sách loại sản phẩm trống trên hệ thống | "Danh sách loại sản phẩm trống trên hệ thống EasyPos" | "**Hệ thống chưa có loại sản phẩm**. Vui lòng **liên hệ tổng đài**." |

FR-05 — Quản lý đơn vị tính (CORE)
----------------------------------

| STT | Mã lỗi | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | `UNIT_NAME_NOT_NULL` | Tên đơn vị trống | "Tên đơn vị không được bỏ trống" | "**Tên đơn vị tính** không được để trống." |
| 2 | `UNIT_NAME_IS_EXISTED` | Tên đơn vị đã tồn tại | "Đơn vị tính đã tồn tại" | "**Đơn vị tính đã tồn tại trên hệ thống**. Vui lòng **chọn trong danh sách**." |
| 3 | `UNIT_NAME_IS_NOT_VALID` | ĐVT chính trống khi có ĐVT chuyển đổi | "Sản phẩm có đơn vị tính chuyển đổi thì đơn vị tính chính không được để trống" | "Vui lòng **chọn đơn vị tính chính**." |
| 4 | `CONVERSION_UNIT_IS_NOT_VALID` | Có ĐVT chính nhưng thiếu danh sách ĐVT chuyển đổi | "Sản phẩm có đơn vị tính chính thì cũng cần đưa vào danh sách đơn vị tính chuyển đổi" | "**Danh sách đơn vị tính chuyển đổi thiếu đơn vị tính chính**." **[cần Dev xác nhận đúng ý nghĩa điều kiện]** |
| 5 | `CONVERSION_UNIT_NAME_EMPTY` | Chưa chọn ĐVT chuyển đổi | "Vui lòng chọn đơn vị tính chuyển đổi" | "Vui lòng **chọn đơn vị tính chuyển đổi**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 6 | `CONVERSION_RATE_MUST_NOT_EMPTY` | Giá trị quy đổi ≤ 0 | "Giá trị quy đổi phải lớn hơn 0" | "**Giá trị quy đổi phải lớn hơn 0**." |
| 7 | `CONVERSION_RATE_INVALID` | Tỷ lệ chuyển đổi sai format | "Tỷ lệ chuyển đổi chỉ chấp nhận số thập phân lẻ 2 chữ số" (dễ hiểu nhầm "lẻ 2 chữ số") | "**Giá trị quy đổi chỉ được có tối đa 2 chữ số sau dấu phẩy**." |
| 8 | `CONVERSION_OUT_PRICE_INVALID` | Giá bán ĐVT chuyển đổi trống | "Vui lòng nhập giá bán" | "Vui lòng **nhập giá bán cho đơn vị tính chuyển đổi**." |
| 9 | `DUPLICATE_CONVERSION_UNIT` | Các ĐVT chuyển đổi trùng nhau | "Các đơn vị tính chuyển đổi không được trùng nhau" | "**Đơn vị tính chuyển đổi không được trùng nhau**. Vui lòng **xoá dòng trùng**." |
| 10 | `DUPLICATE_CONVERSION_UNIT_BARCODE` | Mã vạch các ĐVT trùng nhau | "Mã vạch các đơn vị tính không được trùng nhau" | "**Mã vạch các đơn vị tính không được trùng nhau**." |
| 11 | `DUPLICATE_CONVERSION_UNIT_BARCODE_EXIST_IN_OTHER_PRODUCT` | Mã vạch ĐVT chuyển đổi trùng sản phẩm khác | "Mã vạch của đơn vị tính chuyển đổi đã tồn tại trong sản phẩm khác" | **Nâng cấp thành Popup có nút hành động** — dùng chung khối mẫu mã vạch trùng của FR-01 STT 11. |
| 12 | `DUPLICATE_WITH_UNIT` | ĐVT chuyển đổi trùng ĐVT chính | "Các đơn vị tính chuyển đổi không được trùng đơn vị tính chính" | "**Đơn vị tính chuyển đổi không được trùng đơn vị tính chính**." |
| 13 | `MAIN_UNIT_IS_NOT_VALID` | Nhiều hơn 1 ĐVT chính | "Mỗi sản phẩm chỉ có 1 đơn vị tính chính" | "**Mỗi sản phẩm chỉ có 1 đơn vị tính chính**." |
| 14 | `MAIN_UNIT_IS_NOT_MATCH` | ĐVT chính không khớp | "Đơn vị tính chính không trùng khớp" | "**Đơn vị tính chính không khớp dữ liệu đã lưu**. Vui lòng **tải lại trang**." |
| 15 | `UNIT_IS_NOT_VALID` | Danh sách ĐVT không hợp lệ | "Danh sách đơn vị tính không hợp lệ" | "**Danh sách đơn vị tính không hợp lệ**." **[cần Dev bổ sung lý do cụ thể]** |
| 16 | `UNIT_NOT_FOUND` | Đơn vị tính không tìm thấy | "Không tìm thấy mã đơn vị" | "**Đơn vị tính không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 17 | `UNIT_CAN_NOT_CHANGE` | Sản phẩm có đơn đang xử lý | "Sản phẩm {0} có đơn hàng đang xử lý, không thể cập nhật đơn vị tính" | "Không thể đổi đơn vị tính của {0} do **còn đơn hàng chưa hoàn thành**." |
| 18 | `UNIT_IMPORT_CAN_NOT_CHANGE` | Sản phẩm không cho cập nhật ĐVT (import) | "Sản phẩm không thể cập nhật đơn vị tính" | "Không thể đổi đơn vị tính qua file. Vui lòng **đổi tại trang sản phẩm**." **[cần Dev xác nhận lý do chặn]** |
| 19 | `PRODUCT_UNIT_NOT_FOUND` | Đơn vị tính không tồn tại | "Đơn vị tính không tồn tại" | Dùng chung câu với STT 16. |
| 20 | `PRODUCT_UNIT_CANNOT_DELETE` | Đơn vị tính đã xoá trước đó | "Đơn vị tính đã bị xóa trước đó" | "**Đơn vị tính đã bị xoá trước đó**. Vui lòng **tải lại trang**." |
| 21 | `PRODUCT_UNIT_CANNOT_DELETE_2` | Đơn vị tính còn đơn đang xử lý | "Đơn vị tính không thể xóa do còn đơn hàng đang xử lý" | "Không thể xoá đơn vị tính do **còn đơn hàng chưa hoàn thành**." |
| 22 | `PRODUCT_UNIT_CANNOT_DELETE_3` | Đơn vị tính đang liên kết ĐVT chuyển đổi sản phẩm khác | "Không thể xóa đơn vị tính này do đang có liên kết với đơn vị tính chuyển đổi của sản phẩm {0}" | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-05). |
| 23 | `PRODUCT_UNIT_CANNOT_UPDATE` | Đơn vị tính không thể sửa do đơn đang xử lý | "Đơn vị tính không thể sửa do còn đơn hàng đang xử lý" | "Không thể sửa đơn vị tính do **còn đơn hàng chưa hoàn thành**." |
| 24 | `PRODUCT_UNIT_NOT_DELETE` | Xoá ĐVT chính khi đã có ĐVT chuyển đổi | "Đơn vị tính chính không được phép xóa khi đã phát sinh đơn vị tính chuyển đổi" | "Không thể xoá đơn vị tính chính khi **còn đơn vị tính chuyển đổi**." |
| 25 | `PRODUCT_PRODUCT_UNIT_NOT_DELETE` | ĐVT đã phát sinh chứng từ | "Đơn vị tính đã phát sinh chứng từ, không thể xóa" | "Không thể xoá đơn vị tính do **đã có giao dịch bán hoặc nhập/xuất kho**." |
| 26 | `PRODUCT_UNIT_NOT_UPDATE` | Sản phẩm đã phát sinh chứng từ | "Sản phẩm đã phát sinh chứng từ, không thể thay đổi đơn vị tính" | "Không thể đổi đơn vị tính do **sản phẩm đã có giao dịch**." |
| 27 | `PRODUCT_CONVERSION_UNIT_NOT_FOUND` | ĐVT chuyển đổi không tồn tại | "Đơn vị tính chuyển đổi không tồn tại" | "**Đơn vị tính chuyển đổi đã bị xoá**. Vui lòng **tải lại trang**." |
| 28 | `ID_CREATE_CONVERSION_NULL` | Thêm mới ĐVT chuyển đổi mà truyền id (câu kỹ thuật, sai chính tả) | "Khi **thực hiên** thêm mới đơn vị tính chuyển đổi thì không được truyền id" | "Không thể thêm đơn vị tính chuyển đổi. Vui lòng **tải lại trang**." |
| 29 | `PRODUCT_UNIT_SAVE_ALL_ERROR` | Lỗi khi lưu danh sách ĐVT | "Lưu danh sách đơn vị sản phẩm lỗi" | "Lưu đơn vị tính không thành công. Vui lòng **thử lại sau**." |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-05)

**STT 22 — Đơn vị tính đang được dùng làm ĐVT chuyển đổi của sản phẩm khác**

* Tiêu đề: "Thông báo"
* Nội dung: "Không thể xoá đơn vị tính này do **sản phẩm {0} đang dùng để quy đổi**. Vui lòng **gỡ đơn vị này khỏi {0}**."
* Nút hành động: **"Mở sản phẩm {0}"** (mở màn sửa sản phẩm — FR-01 — để gỡ đơn vị tính chuyển đổi này, sau đó xoá lại)
* Nút phụ: "Đóng"

*(Cần Dev trả thêm id sản phẩm {0} để mở đúng sản phẩm; nếu nhiều sản phẩm cùng liên kết thì nên trả danh sách.)*

FR-06 — Quản lý Combo
---------------------

| STT | Mã lỗi | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | `COMBO_NAME_NOT_BLANK` | Tên combo trống | "Tên combo không được để trống." | "**Tên combo** không được để trống." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 2 | `COMBO_NAME_TOO_SHORT` | Tên combo quá ngắn | "Tên combo quá ngắn." | "**Tên combo quá ngắn**. Vui lòng **nhập tên dài hơn**." **[cần Dev bổ sung số ký tự tối thiểu vào câu]** |
| 3 | `COMBO_MUST_HAVE_AT_LEAST_ONE_GROUP` | Combo không có nhóm nào | "Combo phải có ít nhất một nhóm." | "**Combo phải có ít nhất 1 nhóm sản phẩm**." |
| 4 | `COMBO_GROUP_NAME_NOT_NULL` | Tên nhóm combo trống | "Tên nhóm combo không được để trống." | "**Tên nhóm combo** không được để trống." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 5 | `COMBO_GROUP_NAME_NOT_BLANK` | Tên nhóm combo rỗng | "Tên nhóm combo không được để trống." | Dùng chung câu với STT 4 (đề nghị Dev hợp nhất 2 mã). |
| 6 | `COMBO_FIELD_CANNOT_BLANK` | Trường bắt buộc của combo trống | "Trường combo không được để trống." | "**Combo còn thiếu thông tin bắt buộc**. Vui lòng **điền các ô có dấu \***." **[cần Dev trả thêm tên ô bị thiếu]** |
| 7 | `PRODUCT_LIST_NOT_NULL` | Danh sách sản phẩm trong nhóm combo null | "Danh sách sản phẩm không được để trống." | "**Nhóm trong combo chưa có sản phẩm**." |
| 8 | `PRODUCT_LIST_NOT_EMPTY` | Danh sách sản phẩm rỗng | "Danh sách sản phẩm không được rỗng." | Dùng chung câu với STT 7 (đề nghị Dev hợp nhất 2 mã). |
| 9 | `CREATE_COMBO_REQUEST_INVALID` | Request tạo combo không hợp lệ | "Yêu cầu tạo combo không hợp lệ." | "**Thông tin combo không hợp lệ**. Vui lòng **kiểm tra tên, nhóm và sản phẩm**." |
| 10 | `UPDATE_COMBO_FAILED` | Cập nhật combo thất bại | "Cập nhật combo thất bại." | "Cập nhật combo không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 11 | `PRODUCT_NOT_FOUND` | Sản phẩm trong combo không tồn tại | "Không tìm thấy thông tin sản phẩm" | "**Combo có sản phẩm đã bị xoá**. Vui lòng **gỡ sản phẩm đó khỏi combo**." |
| 12 | `PRODUCT_NOT_FOUND_WITH_PPUID` | Sản phẩm không tìm thấy theo PPU ID | "Không tìm thấy sản phẩm với PPU ID." (thuật ngữ kỹ thuật) | "**Sản phẩm trong combo thiếu đơn vị tính**. Vui lòng **chọn lại đơn vị tính**." **[cần Dev xác nhận PPU = đơn vị tính của sản phẩm]** |
| 13 | `BAD_REQUEST` | Request không hợp lệ | "BAD\_REQUEST" (mã thô) | "Không thể lưu combo. Vui lòng **kiểm tra tên, nhóm và sản phẩm**." |

FR-07 — Quản lý nhóm bán kèm (Topping)
--------------------------------------

| STT | Mã lỗi | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | `TOPPING_GROUP_NAME_NOT_NULL` | Tên nhóm bán kèm trống | "Tên nhóm bán kèm không được để trống" | "**Tên nhóm bán kèm** không được để trống." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 2 | `TOPPING_GROUP_ID_NOT_NULL` | Id nhóm bán kèm trống | "Id nhóm bán kèm không được để trống" | "Không thể lưu nhóm bán kèm. Vui lòng **tải lại trang và mở lại nhóm**." |
| 3 | `TOPPING_ID_NOT_NULL` | Id sản phẩm/nhóm bán kèm trống | "Id sản phẩm bán kèm/nhóm bán kèm không được để trống" | Dùng chung câu với STT 2. |
| 4 | `TOPPING_PRODUCT_NOT_NULL` | Danh sách sản phẩm trong nhóm trống | "Danh sách sản phẩm không được để trống" | "**Nhóm bán kèm chưa có sản phẩm**." |
| 5 | `TOPPING_PRODUCT_NOT_NULL_CODE` | Danh sách sản phẩm trống (kèm context; thiếu khoảng trắng) | "Danh sách {0}sản phẩm không được để trống" | "**Danh sách {0} sản phẩm đang trống**. Vui lòng **thêm sản phẩm**." **[cần Dev xác nhận {0} điền gì và thêm khoảng trắng sau {0}]** |
| 6 | `TOPPING_GROUP_NOT_FOUND` | Nhóm bán kèm không tồn tại | "Không tìm thấy nhóm bán kèm" | "**Nhóm bán kèm không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 7 | `DUPLICATE_TOPPING_PRODUCT_NAME_CODE` | Tên nhóm bán kèm đã tồn tại | "Tên nhóm bán kèm đã tồn tại" | "**Tên nhóm bán kèm đã tồn tại trên hệ thống**. Vui lòng **đặt tên khác**." |
| 8 | `DUPLICATE_TOPPING_PRODUCT_ID_CODE` | Sản phẩm bán kèm trùng trong nhóm | "Các sản phẩm bán kèm trong một nhóm không được trùng nhau" | "**Sản phẩm không được trùng trong nhóm bán kèm**. Vui lòng **xoá dòng trùng**." |
| 9 | `TOPPING_LIST_INVALID` | Danh sách sản phẩm bán kèm không hợp lệ | "Danh sách sản phẩm bán kèm không hợp lệ" | "**Danh sách sản phẩm bán kèm không hợp lệ**." **[cần Dev bổ sung lý do cụ thể]** |
| 10 | `TOPPING_GROUP_LIST_INVALID_CODE` | Danh sách nhóm bán kèm không hợp lệ | "Danh sách nhóm sản phẩm bán kèm không hợp lệ" | "**Danh sách nhóm bán kèm không hợp lệ**." **[cần Dev bổ sung lý do cụ thể]** |
| 11 | `TOPPING_ITSELF_CODE` | Sản phẩm tự bán kèm chính nó | "Sản phẩm không thể bán kèm cùng chính nó" | "**Sản phẩm không thể bán kèm chính nó**." |
| 12 | `TOPPING_ITSELF_GROUP_CODE` | Sản phẩm bán kèm nhóm chứa chính nó | "Sản phẩm không thể bán kèm cùng các nhóm bán kèm chứa chính nó" | "**Nhóm bán kèm đang chứa chính sản phẩm này**. Vui lòng **chọn nhóm khác**." |
| 13 | `PRODUCT_TOPPING_IN_VALID` | Danh sách sản phẩm bán kèm không hợp lệ | "Danh sách sản phẩm bán kèm không hợp lệ" | Dùng chung câu với STT 9 (đề nghị Dev hợp nhất 2 mã). |
| 14 | `PRODUCT_TOPPING_CANNOT_DELETE` | Xoá sản phẩm khỏi nhóm nhưng còn đơn đang xử lý | "Không thể xóa sản phẩm {0} khỏi nhóm bán kèm do còn đơn hàng đang xử lý" | "Không thể gỡ {0} khỏi nhóm do **còn đơn hàng chưa hoàn thành**." |
| 15 | `PRODUCT_TOPPING_CANNOT_UPDATE` | Sửa sản phẩm nhưng còn đơn đang xử lý | "Không thể sửa sản phẩm {0} do còn đơn hàng đang xử lý" | "Không thể sửa {0} do **còn đơn hàng chưa hoàn thành**." |
| 16 | `TOPPING_GROUP_CANNOT_DELETE` | Xoá nhóm nhưng còn đơn đang xử lý | "Không thể xóa nhóm bán kèm {0} do còn đơn hàng đang xử lý" | "Không thể xoá nhóm {0} do **còn đơn hàng chưa hoàn thành**." |
| 17 | `TOPPING_GROUP_CANNOT_UPDATE` | Sửa tên nhóm nhưng còn đơn đang xử lý | "Không thể sửa tên nhóm bán kèm {0} do còn đơn hàng đang xử lý" | "Không thể đổi tên nhóm {0} do **còn đơn hàng chưa hoàn thành**." |
| 18 | `MISSING_REQUIRED_GROUP_CODE` | Sản phẩm bắt buộc bán kèm nhưng chưa chọn topping (câu thiếu tên sản phẩm) | "Sản phẩm  bắt buộc phải bán cùng sản phẩm bán kèm. Vui lòng kiểm tra lại" | "Sản phẩm **{0} bắt buộc có sản phẩm bán kèm**." (cùng ý với trang Bán hàng FR-01 STT 44 — đề nghị cập nhật trang Bán hàng theo câu này) |
| 19 | `TOPPING_GROUP_CREATE_SUCCESS` | Tạo nhóm bán kèm thành công | "Tạo nhóm bán kèm thành công" | "**Tạo nhóm bán kèm thành công**." (giữ nguyên câu, chỉ thêm in đậm) |
| 20 | `TOPPING_GROUP_UPDATE_SUCCESS` | Cập nhật nhóm bán kèm thành công | "Cập nhật nhóm bán kèm thành công" | "**Cập nhật nhóm bán kèm thành công**." (giữ nguyên câu, chỉ thêm in đậm) |
| 21 | `TOPPING_GROUP_DELETE_SUCCESS` | Xoá nhóm bán kèm thành công | "Xoá nhóm bán kèm thành công" | "**Xoá nhóm bán kèm thành công**." (giữ nguyên câu, chỉ thêm in đậm) |

FR-08 — Quản lý lô hàng & hạn dùng
----------------------------------

| STT | Mã lỗi | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | `LOT_NO_NOT_BLANK` | Số lô trống | "Số lô không được để trống" | "**Số lô** không được để trống." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 2 | `LOT_NO_MAX_LENGTH` | Số lô vượt quá 50 ký tự | "Số lô không được vượt quá 50 ký tự" | "**Số lô không được vượt quá 50 ký tự**." |
| 3 | `LOT_NO_DUPLICATE` | Trùng số lô | "Số lô đã tồn tại" | "**Số lô đã tồn tại trên hệ thống**. Vui lòng **nhập số lô khác**." |
| 4 | `LOT_NO_NOT_FOUND` | Số lô không tồn tại | "Số lô không tồn tại" | "**Số lô không tồn tại hoặc đã bị xoá**. Vui lòng **chọn lại số lô**." |
| 5 | `LOT_NO_NOT_NULL` | Sản phẩm quản lý lô chưa chọn lô | "Vui lòng bổ sung lô hàng cho sản phẩm {0}" | "Vui lòng **bổ sung lô hàng** cho sản phẩm {0}." (giữ nguyên câu gốc, chỉ thêm in đậm — trùng câu trang Bán hàng FR-01 STT 51) |
| 6 | `LOT_HAS_TRANSACTIONS_CANNOT_DELETE` | Số lô đã phát sinh giao dịch | "Số lô đã phát sinh giao dịch, không được xóa" | "Không thể xoá lô hàng do **đã có giao dịch bán hoặc nhập/xuất kho**." |
| 7 | `CANNOT_UN_TICK_LOT_NO` | Bỏ theo dõi lô nhưng đã phát sinh giao dịch | "Sản phẩm đã có giao dịch phát sinh. Không thể bỏ theo dõi Số lô, hạn dùng" | "Không thể tắt theo dõi lô do **sản phẩm đã có giao dịch**." |
| 8 | `MATERIAL_NOT_USE_BATCH` | Bật lô cho nguyên vật liệu | "Chưa hỗ trợ quản lý số lô, hạn dùng cho nguyên vật liệu" | "**Nguyên vật liệu chưa hỗ trợ quản lý lô, hạn dùng**." |
| 9 | `NOT_ADD_PRODUCT_WITH_BATCH_EXPIRED` | Thêm số lượng vào lô hết hạn | "Không thể thêm số lượng vào lô hàng đã hết hạn" | **Nâng cấp thành Popup có 2 nút hành động** (xem khối mẫu cuối mục FR-08). |
| 10 | `MFG_DATE_EXCEED_EXP_DATE` | Ngày sản xuất > hạn sử dụng | "Ngày sản xuất không được vượt quá hạn sử dụng" | "**Ngày sản xuất không được sau hạn sử dụng**." |
| 11 | `EXPIRY_WARNING_VALUE_NOT_NULL` | Thời gian cảnh báo hạn dùng trống | "Thời gian cảnh báo không được để trống" | "**Thời gian cảnh báo** không được để trống." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 12 | `EXPIRY_WARNING_VALUE_POSITIVE_OR_ZERO` | Thời gian cảnh báo âm | "Thời gian cảnh báo không được âm" | "**Thời gian cảnh báo không được âm**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 13 | `EXPIRY_WARNING_VALUE_MAX_DAYS` | Thời gian cảnh báo > 36000 ngày | "Thời gian cảnh báo không được vượt quá 36000 ngày" | "**Thời gian cảnh báo không được vượt quá 36000 ngày**." |
| 14 | `EXPIRY_WARNING_VALUE_MAX_MONTHS` | Thời gian cảnh báo > 1200 tháng | "Thời gian cảnh báo không được vượt quá 1200 tháng" | "**Thời gian cảnh báo không được vượt quá 1200 tháng**." |
| 15 | `EXPIRY_WARNING_VALUE_MAX_YEARS` | Thời gian cảnh báo > 100 năm | "Thời gian cảnh báo không được vượt quá 100 năm" | "**Thời gian cảnh báo không được vượt quá 100 năm**." |
| 16 | `EXPIRY_WARNING_UNIT_NOT_NULL` | Đơn vị thời gian cảnh báo trống | "Đơn vị thời gian cảnh báo không được để trống" | "**Đơn vị thời gian cảnh báo** không được để trống." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 17 | `EXPIRY_WARNING_UNIT_BETWEEN_VALUE` | Đơn vị cảnh báo ngoài khoảng [1,3] | "Đơn vị thời gian cảnh báo phải nằm trong khoảng [1,3]" (giá trị kỹ thuật) | "Vui lòng **chọn đơn vị cảnh báo là Ngày, Tháng hoặc Năm**." (câu gốc lộ giá trị kỹ thuật [1,3]) |
| 18 | `BATCH_OVER_STOCK` | Lô không đủ tồn (xuất kho) | "Sản phẩm [{0} - {1}]: Số lô [{2}] không đủ số lượng tồn kho" | "Sản phẩm {0} - {1}, **lô {2} không đủ tồn kho**. Vui lòng **chọn lô khác**." (cùng ý với trang Bán hàng FR-01 STT 54) |
| 19 | `BATCH_OVER_STOCK_2` | Lô không đủ tồn (cần chọn lô khác) | "Sản phẩm [{0}]: Số lô [{1}] không đủ số lượng tồn, vui lòng chọn lô khác và nhập số lượng để xoá" ("để xoá" gây khó hiểu) | "Sản phẩm {0}, **lô {1} không đủ tồn kho**. Vui lòng **chọn lô khác**." **[cần Dev xác nhận ngữ cảnh "để xoá"]** |
| 20 | `BATCH_OVER_STOCK_3` | Lô không đủ tồn kho (biến thể 3) | "Sản phẩm [{0}]: Số lô [{1}] không đủ số lượng tồn kho" | Dùng chung câu với STT 19 (đề nghị Dev hợp nhất các mã `BATCH_OVER_STOCK_*`). |
| 21 | `BATCH_ID_NOT_NULL` | Chưa chọn lô hàng | "Vui lòng chọn lô hàng cho sản phẩm [{0}]" | "Vui lòng **chọn lô hàng** cho sản phẩm {0}." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 22 | `BATCH_NOT_FOUND` | Lô không tìm thấy | "Lô [{0}] không tìm thấy" | "**Lô {0} không tồn tại hoặc đã bị xoá**. Vui lòng **chọn lô khác**." |
| 23 | `BATCH_INVALID` | Lô không hợp lệ | "Lô không hợp lệ" | "**Lô không hợp lệ**. Vui lòng **chọn lô khác**." **[cần Dev bổ sung lý do cụ thể]** |
| 24 | `CANNOT_UPDATE_INITIAL_BATCH` | Phiếu khởi tạo đã phân bổ lô | "Không thể sửa phiếu khởi tạo của sản phẩm đã thực hiện phân bổ lô hàng" | "Không thể sửa phiếu tồn đầu do **số lượng đã được chia vào lô**." |
| 25 | `ALLOCATION_BATCH_QUANTITY_INVALID` | Số lượng phân bổ lô không hợp lệ | "Số lượng phân bổ lô không hợp lệ" | "**Số lượng phân bổ lô không hợp lệ**." **[cần Dev bổ sung lý do cụ thể]** |
| 26 | `ERROR_BATCH_REQUIRED_ALLOCATION` | Sản phẩm có lô nhưng chưa phân bổ (thuật ngữ "batch") | "Sản phẩm có quản lý lô nhưng chưa chọn batch, cần phân bổ đủ số lượng" | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-08). |
| 27 | `ERROR_PRODUCT_BATCH_REQUIRED` | Chưa chọn lô cho sản phẩm quản lý lô | "Vui lòng chọn lô cho sản phẩm có quản lý lô" | "Vui lòng **chọn lô** cho sản phẩm có quản lý lô." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 28 | `ERROR_COMBO_PRODUCT_BATCH_REQUIRED` | Sản phẩm thành phần combo chưa chọn lô | "Vui lòng chọn lô cho sản phẩm thành phần trong combo" | "Vui lòng **chọn lô** cho sản phẩm thành phần trong combo." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 29 | `ERROR_PRODUCT_BATCH_DETAIL_MISMATCH` | Danh sách lô không khớp thông tin hiện có | "Danh sách lô của sản phẩm không khớp với thông tin lô hiện có, vui lòng kiểm tra lại" | "**Thông tin lô không khớp với dữ liệu đã lưu**. Vui lòng **tải lại trang**." |
| 30 | `CREATE_BATCH_QR_UNSUPPORTED` | Tạo QR cho lô không hỗ trợ | "Tính năng tạo danh sách qr không hỗ trợ" | "**Lô hàng này chưa hỗ trợ tạo mã QR**." |
| 31 | `COMPANY_USING_BATCH_NOT_SUPPORTED` | Công ty dùng lô kiểu cũ, chưa hỗ trợ kết nối (câu sai chính tả, quá dài) | "Phần mềm POS đã có dữ liệu cũ quản lý theo Số lô, tính năng này chưa hỗ trợ kết nối với **phầm** mềm kế toán. Vui lòng liên hệ bộ phận hỗ trợ" | "**Phần mềm kế toán chưa hỗ trợ số lô**. Vui lòng **liên hệ tổng đài**." |
| 32 | `UPDATE_PHARMA_PRODUCT_NOT_USE_BATCH` | Sản phẩm chưa bật lô, không cập nhật dữ liệu dược | "Tồn tại sản phẩm chưa bật cấu hình lô, không được phép cập nhật dữ liệu" | "Không thể cập nhật dữ liệu dược do **có thuốc chưa bật quản lý lô**." |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-08)

**STT 9 — Thêm số lượng vào lô đã hết hạn**

* Tiêu đề: "Thông báo"
* Nội dung: "Không thể nhập thêm vào lô {số lô} do **lô đã hết hạn**. Vui lòng **tạo lô mới hoặc chọn lô khác**." **[cần Dev trả thêm số lô]**
* Nút hành động: **"Tạo lô mới"** (mở thao tác tạo số lô của FR-08 cho đúng sản phẩm đang nhập, để khai số lô và hạn dùng mới cho số hàng này)
* Nút phụ: "Chọn lô khác" (quay lại danh sách lô còn hạn của sản phẩm)

**STT 26 — Sản phẩm quản lý lô nhưng chưa phân bổ đủ số lượng vào lô**

* Tiêu đề: "Thông báo"
* Nội dung: "**Sản phẩm {0} chưa được chia đủ số lượng vào các lô.** Vui lòng **chia số lượng vào lô** trước khi tiếp tục." **[cần Dev trả thêm tên sản phẩm]**
* Nút hành động: **"Chia vào lô ngay"** (mở màn phân bổ lô của FR-08 cho đúng sản phẩm)
* Nút phụ: "Đóng"

*(Mã này cũng chặn ở luồng Huỷ đơn — trang Bán hàng FR-05 STT 12. Nếu UX duyệt popup này thì nên áp dụng chung cho cả hai màn.)*

FR-09 — Quản lý IMEI/Serial
---------------------------

| STT | Mã lỗi | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | `SERIAL_IMEI_INVALID` | IMEI/Serial không hợp lệ | "Serial/IMEI không hợp lệ" | "**IMEI/Serial chứa ký tự không hợp lệ** (@, #, %)." **[cần Dev xác nhận danh sách ký tự bị chặn]** |
| 2 | `IMEI_SERIAL_LIST_INVALID` | Danh sách IMEI/Serial không hợp lệ | "Danh sách imei/serial không hợp lệ" | Dùng chung câu với STT 1. |
| 3 | `SERIAL_IMEI_REQUEST_CONFLICT` | IMEI/Serial trùng lặp trong request | "Có Serial/IMEI bị trùng lặp trong request" (thuật ngữ kỹ thuật) | "**IMEI/Serial bị nhập trùng**. Vui lòng **xoá số bị trùng**." |
| 4 | `SERIAL_IMEI_EXISTED` | IMEI/Serial đã tồn tại | "Đã tồn tại Serial/IMEI" | "**IMEI/Serial đã tồn tại trên hệ thống**. Vui lòng **kiểm tra số vừa nhập**." |
| 5 | `SERIAL_IMEI_EXISTED_IN_SYSTEM` | IMEI/Serial đã tồn tại trong hệ thống | "IMEI/Serial đã tồn tại trong hệ thống" | Dùng chung câu với STT 4 (đề nghị Dev hợp nhất 2 mã). |
| 6 | `SERIAL_IMEI_QUANTITY_EXCEEDED` | Số lượng IMEI/Serial vượt quá số lượng có thể nhập | "Số lượng Serial/IMEI vượt quá số lượng có thể nhập" | "**Số IMEI/Serial nhiều hơn số lượng sản phẩm**. Vui lòng **xoá bớt IMEI/Serial**." |
| 7 | `SERIAL_IMEI_QUANTITY_INVALID` | Số lượng ≤ 0 khi nhập IMEI/Serial | "Số lượng phải lớn hơn 0 khi nhập IMEI/Serial" | "**Số lượng phải lớn hơn 0** khi nhập IMEI/Serial." |
| 8 | `SERIAL_IMEI_WAREHOUSE_REQUIRED` | Chưa chọn kho khi nhập IMEI/Serial | "Phải chọn kho khi nhập IMEI/Serial" | "Vui lòng **chọn kho** trước khi nhập IMEI/Serial." |
| 9 | `SERIAL_IMEI_EXCEED_QUANTITY` | Số IMEI/Serial vượt quá tồn kho | "Số IMEI/Serial vượt quá số lượng tồn của kho" | "**Số IMEI/Serial vượt quá số lượng tồn kho**. Vui lòng **xoá bớt IMEI/Serial**." |
| 10 | `SERIAL_IMEI_DUPLICATE_IN_WAREHOUSE` | IMEI/Serial trùng trong cùng kho | "IMEI/Serial bị trùng trong cùng kho" | "**IMEI/Serial đã tồn tại trong kho**. Vui lòng **kiểm tra số vừa nhập**." |
| 11 | `SERIAL_IMEI_DUPLICATE_BETWEEN_WAREHOUSE` | IMEI/Serial trùng giữa các kho | "IMEI/Serial bị trùng giữa các kho" | "**IMEI/Serial đang thuộc kho khác**. Vui lòng **kiểm tra số vừa nhập**." |
| 12 | `SERIAL_IMEI_INVALID_SELL_EXIST` | IMEI/Serial đã bán, không bán lại được | "Mã serial/imei {0} đã bán không thể bán lại" | "**IMEI/Serial {0} đã được bán**. Vui lòng **chọn IMEI/Serial khác**." |
| 13 | `SERIAL_IMEI_MUST_EQUAL_QUANTITY` | Số lượng IMEI phải bằng số lượng tồn kho | "Số lượng IMEI nhập vào phải đúng bằng số lượng tồn kho" | "**Số IMEI/Serial phải bằng số lượng tồn kho**." |
| 14 | `SERIAL_IMEI_NOT_EXISTED_IN_SYSTEM` | IMEI/Serial không có trong hệ thống | "IMEI/Serial {0} không tồn tại trong hệ thống" | "**IMEI/Serial {0} không tồn tại trên hệ thống**. Vui lòng **kiểm tra số vừa nhập**." |
| 15 | `PRODUCTS_MISSING_SERIAL_IMEI` | Có sản phẩm thiếu IMEI/Serial | "Có sản phẩm thiếu Serial/IMEI" | "**Có sản phẩm chưa nhập đủ IMEI/Serial**. Vui lòng **bổ sung IMEI/Serial**." **[nên trả thêm tên sản phẩm thiếu]** |
| 16 | `SERIAL_IMEI_SOLD_NOT_DELETABLE` | IMEI/Serial đã bán, không xoá được | "Mã serial/imei {0} đã bán không thể xóa" | "Không thể xoá IMEI/Serial {0} do **đã được bán**." |

FR-10 — Quản lý bảo hành
------------------------

| STT | Mã lỗi | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | `WARRANTY_CODE_EXISTED` | Mã bảo hành đã tồn tại | "Mã bảo hành đã tồn tại trong hệ thống" | "**Mã bảo hành đã tồn tại trên hệ thống**. Vui lòng **nhập mã khác**." |
| 2 | `WARRANTY_NOT_FOUND` | Không tìm thấy mã bảo hành | "Không tìm thấy mã bảo hành" | "**Bảo hành không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 3 | `WARRANTY_CANNOT_DELETE_HAS_SOLD_PRODUCTS` | Bảo hành đã có sản phẩm bán ra | "Không thể xóa bảo hành vì đã có sản phẩm được bán" | "Không thể xoá bảo hành do **đã có sản phẩm được bán**." |
| 4 | `CREATE_WARRANTY_SUCCESS` | Tạo bảo hành thành công | "CREATE\_WARRANTY\_SUCCESS" (mã thô) | "**Tạo bảo hành thành công**." |
| 5 | `UPDATE_WARRANTY_SUCCESS` | Cập nhật bảo hành thành công | "UPDATE\_WARRANTY\_SUCCESS" (mã thô) | "**Cập nhật bảo hành thành công**." |
| 6 | `DELETE_WARRANTY_SUCCESS` | Xoá bảo hành thành công | "DELETE\_WARRANTY\_SUCCESS" (mã thô) | "**Xoá bảo hành thành công**." |
| 7 | `DELETE_LIST_WARRANTY_SUCCESS` | Xoá danh sách bảo hành thành công | "DELETE\_LIST\_WARRANTY\_SUCCESS" (mã thô) | "**Xoá các bảo hành đã chọn thành công**." |

FR-11 — Quản lý liệu trình
--------------------------

| STT | Mã lỗi | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | `TREATMENT_NOT_FOUND` | Liệu trình không tồn tại | "Không tìm thấy liệu trình" | "**Liệu trình không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 2 | `TREATMENT_CONTENT_IS_NULL` | Nội dung liệu trình trống | "Nội dung liệu trình trống hoặc chưa khởi tạo" | "Vui lòng **nhập nội dung liệu trình**." |
| 3 | `TREATMENT_HAS_EXPIRED` | Liệu trình đã hết hạn | "Liệu trình đã hết hạn" | "**Liệu trình đã hết hạn sử dụng**." |
| 4 | `TREATMENT_ALREADY_COMPLETED` | Liệu trình đã hoàn thành | "Liệu trình đã hoàn thành" | "**Liệu trình đã sử dụng hết số buổi**." |
| 5 | `TREATMENT_NOT_YET_VALID` | Liệu trình chưa đến hạn sử dụng | "Liệu trình chưa đến hạn sử dụng" | "**Liệu trình chưa đến ngày bắt đầu sử dụng**." |
| 6 | `TREATMENT_SESSIONS_EXCEEDED` | Số buổi liệu trình vượt giới hạn | "Số buổi liệu trình vượt quá giới hạn cho phép" | "**Số buổi vượt quá số buổi của liệu trình**." |
| 7 | `TREATMENT_DETAIL_NOT_FOUND` | Chi tiết liệu trình không tìm thấy | "Không tìm thấy chi tiết liệu trình" | "**Buổi liệu trình không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 8 | `TREATMENT_DETAIL_NOT_BELONG_TO_PARENT` | Chi tiết liệu trình sai liệu trình cha | "Chi tiết liệu trình không thuộc liệu trình cha được chọn" | "**Buổi đã chọn không thuộc liệu trình này**. Vui lòng **chọn lại buổi**." |
| 9 | `TREATMENT_NOT_BELONG_TO_BILL` | Liệu trình không thuộc hoá đơn | "Liệu trình không thuộc hóa đơn được chọn" | "**Liệu trình không thuộc hoá đơn này**. Vui lòng **chọn đúng hoá đơn**." |
| 10 | `TREATMENT_ID_REQUIRED` | ID liệu trình trống | "ID liệu trình là bắt buộc" | "Không thể lưu liệu trình. Vui lòng **tải lại trang và mở lại liệu trình**." |
| 11 | `TREATMENT_TYPE_INVALID` | Loại liệu trình không hợp lệ | "Loại liệu trình không hợp lệ" | "**Loại liệu trình không hợp lệ**. Vui lòng **chọn lại loại liệu trình**." |
| 12 | `INVALID_TREATMENT_DETAIL_ID` | ID chi tiết liệu trình không hợp lệ | "ID chi tiết liệu trình không hợp lệ" | Dùng chung câu với STT 10. |
| 13 | `CREATE_TREATMENT_PRODUCT_REQUEST_FAILURE` | Tạo yêu cầu sản phẩm liệu trình thất bại | "Tạo yêu cầu sản phẩm liệu trình thất bại" | "Tạo liệu trình không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 14 | `SAVE_TREATMENT_FAILURE` | Lưu liệu trình thất bại | "Lưu liệu trình thất bại" | "Lưu liệu trình không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 15 | `CANNOT_RETURN_BILL_WITH_USED_TREATMENT` | Trả hoá đơn nhưng liệu trình đã dùng | "Không thể trả hóa đơn vì liệu trình đã được sử dụng" | Dùng thống nhất khối popup đã đề xuất ở trang Bán hàng — FR-08 STT 1 & 19 (nút "Bỏ sản phẩm khỏi phiếu"). |
| 16 | `CANNOT_CANCEL_BILL_WITH_USED_TREATMENT` | Huỷ hoá đơn nhưng liệu trình đã dùng | "Không thể hủy hóa đơn vì liệu trình đã được sử dụng" | "Không thể huỷ đơn do **liệu trình đã được sử dụng**." (cùng ý với trang Bán hàng FR-05 STT 6) |
| 17 | `CANNOT_IMPORT_WAREHOUSE_TREATMENT` | Nhập kho sản phẩm liệu trình | "Không thể nhập kho với sản phẩm là liệu trình" | "Không thể nhập kho sản phẩm liệu trình. Vui lòng **gỡ khỏi phiếu nhập**." |

FR-12 — Quản lý phiếu sản xuất
------------------------------

| STT | Mã lỗi | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | `PRODUCTION_NOT_FOUND` | Sản phẩm sản xuất không tồn tại | "Sản phẩm sản xuất không tồn tại" | "**Sản phẩm sản xuất đã bị xoá**. Vui lòng **chọn sản phẩm khác**." |
| 2 | `PRODUCTION_CODE_EXISTED` | Mã phiếu sản xuất đã tồn tại | "Mã phiếu sản xuất đã tồn tại" | "**Mã phiếu sản xuất đã tồn tại trên hệ thống**. Vui lòng **nhập mã khác**." |
| 3 | `PRODUCTION_DATE_GREATER_THAN_NOW` | Ngày sản xuất > ngày hiện tại | "Ngày sản xuất không được lớn hơn ngày hiện tại" | "**Ngày sản xuất không được sau ngày hiện tại**." |
| 4 | `MUST_HAVE_LEAST_ONE_MANUFACTURED_PRODUCT` | Phiếu sản xuất không có sản phẩm nào | "Phiếu sản xuất phải có ít nhất một sản phẩm sản xuất" | "**Phiếu sản xuất chưa có sản phẩm**. Vui lòng **thêm sản phẩm**." |
| 5 | `PRODUCTION_MUST_HAVE_LEAST_ONE_MATERIAL` | Sản phẩm thiếu NVL | "Sản phẩm {0} phải có ít nhất một nguyên vật liệu" | "Sản phẩm **{0} chưa có nguyên vật liệu**. Vui lòng **thêm nguyên vật liệu**." |
| 6 | `QUOTA_PRODUCT_HAVE_LEAST_ONE_MATERIAL` | Sản phẩm định mức thiếu NVL phân bổ | "Sản phẩm định mức {0} phải có ít nhất một nguyên vật liệu được phân bổ" | "Sản phẩm định mức **{0} chưa có nguyên vật liệu**." |
| 7 | `MATERIAL_CANNOT_BE_SAME_AS_PRODUCED_PRODUCT` | NVL trùng sản phẩm sản xuất | "Nguyên vật liệu {0} không được trùng với sản phẩm sản xuất" | "**Nguyên vật liệu {0} trùng với sản phẩm sản xuất**." |
| 8 | `MATERIAL_EXCEED_QUANTITY` | NVL vượt tồn kho | "Nguyên vật liệu {0} vượt quá số lượng tồn kho" | "**Nguyên vật liệu {0} không đủ tồn kho**. Vui lòng **giảm số lượng sản xuất**." |
| 9 | `PRODUCTION_ORDER_ID_NOT_EXISTS` | ID phiếu sản xuất không tồn tại | "ID phiếu sản xuất không tồn tại" | "**Phiếu sản xuất không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 10 | `PRODUCTION_ORDER_NOT_DELETE` | Tồn kho hiện tại < số lượng tạo từ phiếu | "Không thể xóa phiếu sản xuất vì số lượng tồn kho hiện tại của sản phẩm {0} nhỏ hơn số lượng được tạo từ phiếu sản xuất này." | "Không thể xoá phiếu sản xuất do **{0} đã được bán hoặc xuất kho**." |
| 11 | `PRODUCTION_ORDER_NOT_UPDATE` | Tồn kho hiện tại < số lượng tạo từ phiếu (khi sửa) | "Không thể cập nhật phiếu sản xuất vì số lượng tồn kho hiện tại của sản phẩm {0} nhỏ hơn số lượng được tạo từ phiếu sản xuất này." | "Không thể sửa phiếu sản xuất do **{0} đã được bán hoặc xuất kho**." |
| 12 | `PRODUCTION_ORDER_CREATE_SUCCESS` | Tạo phiếu sản xuất thành công | "Tạo phiếu sản xuất thành công" | "**Tạo phiếu sản xuất thành công**." (giữ nguyên câu, chỉ thêm in đậm) |
| 13 | `PRODUCTION_ORDER_UPDATE_SUCCESS` | Cập nhật phiếu sản xuất thành công | "Cập nhật phiếu sản xuất thành công" | "**Cập nhật phiếu sản xuất thành công**." (giữ nguyên câu, chỉ thêm in đậm) |
| 14 | `PRODUCTION_ORDER_DELETE_SUCCESS` | Xoá phiếu sản xuất thành công | "Xóa phiếu sản xuất thành công" | "**Xoá phiếu sản xuất thành công**." (giữ nguyên câu, chỉ thêm in đậm) |

FR-13 — Import/Export sản phẩm qua Excel
----------------------------------------

*(STT 5–40 là lỗi theo dòng — hiển thị cạnh từng dòng trong file Excel kết quả, nên giữ dạng nhãn ngắn và **không in đậm**.)*

| STT | Mã lỗi | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | `PRODUCT_IMPORT_EXCEL_FAIL` | Import sản phẩm thất bại (tổng quát) | "Nhập sản phẩm thất bại" | "Nhập file không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 2 | `PRODUCT_IMPORT_EXCEL_ERROR` | Danh sách sản phẩm trong file không hợp lệ | "Danh sách sản phẩm không hợp lệ" | "**File có dòng không hợp lệ**. Vui lòng **xem cột lỗi trong file kết quả**." |
| 3 | `PRODUCT_IMPORT_INVALID_TYPE_ERROR` | File không đúng định dạng | "Tệp không hợp lệ" | "**File không đúng mẫu**. Vui lòng **tải file mẫu** để nhập." |
| 4 | `EXCEL_FILE_EXCEEDS_1000_ROWS_LIMIT` | File vượt quá 1000 dòng | "File vượt quá giới hạn 1000 dòng. Vui lòng chia nhỏ file và import từng phần" | "**File vượt quá 1000 dòng**. Vui lòng **chia thành nhiều file nhỏ**." |
| 5 | `EXCEL_FILE_PRODUCT_NAME_BLANK` | Tên sản phẩm trống trong file | "Tên sản phẩm trống" | "Tên sản phẩm trống" (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 6 | `EXCEL_FILE_PRODUCT_NAME_TOO_LONG` | Tên sản phẩm vượt quá ký tự cho phép | "Tên sản phẩm vượt quá số ký tự cho phép" | "Tên sản phẩm vượt quá 500 ký tự" (dùng đúng giới hạn của FR-01 STT 4). |
| 7 | `EXCEL_FILE_PRODUCT_NAME_INVALID` | Tên sản phẩm không hợp lệ | "Sản phẩm không hợp lệ" | "Tên sản phẩm không hợp lệ" **[cần Dev bổ sung lý do cụ thể]** |
| 8 | `EXCEL_FILE_PRODUCT_CODE_BLANK` | Mã sản phẩm trống | "Mã sản phẩm trống" | "Mã sản phẩm trống" (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 9 | `EXCEL_FILE_PRODUCT_CODE_NULL` | Mã hàng trống | "Mã hàng trống" | "Mã sản phẩm trống" (đổi "Mã hàng" → "Mã sản phẩm" cho thống nhất; đề nghị hợp nhất với STT 8) |
| 10 | `EXCEL_FILE_PRODUCT_CODE_INVALID` | Mã hàng không hợp lệ | "Mã hàng không hợp lệ" | "Mã sản phẩm không hợp lệ" (đổi "Mã hàng" → "Mã sản phẩm") |
| 11 | `EXCEL_FILE_PRODUCT_CODE_INVALID_2` | Mã sản phẩm không tồn tại | "Mã sản phẩm không tồn tại" | "Mã sản phẩm không tồn tại" (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 12 | `EXCEL_FILE_PRODUCT_CODE_INVALID_3` | Mã sản phẩm không khớp | "Mã sản phẩm không khớp" | "Mã sản phẩm không khớp với sản phẩm trên hệ thống" |
| 13 | `EXCEL_FILE_PRODUCT_CODE2_BLANK` | Mã sản phẩm 2 trống | "Mã sản phẩm trống" (dễ nhầm với mã chính) | "Mã sản phẩm phụ (mã 2) trống" (câu gốc dễ nhầm với mã chính) |
| 14 | `EXCEL_FILE_PRODUCT_CODE2_DUPLICATE` | Trùng mã sản phẩm 2 trong file | "Trùng mã sản phẩm" (dễ nhầm với mã chính) | "Trùng mã sản phẩm phụ (mã 2)" (câu gốc dễ nhầm với mã chính) |
| 15 | `EXCEL_FILE_PRODUCT_BAR_CODE_DUPLICATE` | Trùng mã vạch trong file | "Trùng mã vạch sản phẩm" | "Trùng mã vạch với dòng khác trong file" |
| 16 | `EXCEL_FILE_PRODUCT_BAR_CODE_INVALID` | Mã vạch không hợp lệ | "Mã vạch sản phẩm không hợp lệ" | "Mã vạch chỉ chứa chữ và số, tối đa 50 ký tự" (theo quy tắc FR-01 STT 12–13). |
| 17 | `EXCEL_FILE_PRODUCT_SALE_PRICE_NULL` | Giá bán trống | "Giá bán trống" | "Giá bán trống" (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 18 | `EXCEL_FILE_UNIT_NULL` | Đơn vị tính trống | "Đơn vị tính trống" | "Đơn vị tính trống" (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 19 | `EXCEL_FILE_UNIT_INVALID` | Đơn vị tính không hợp lệ | "Đơn vị tính không hợp lệ" | "Đơn vị tính không hợp lệ" (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 20 | `EXCEL_FILE_UNIT_PRICE_NULL` | Đơn giá trống | "Đơn giá trống" | "Đơn giá trống" (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 21 | `EXCEL_FILE_UNIT_PRICE_INVALID` | Đơn giá không hợp lệ | "Đơn giá không hợp lệ" | "Đơn giá không hợp lệ" (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 22 | `EXCEL_FILE_PRODUCT_GROUP_NOT_EXISTS` | Danh mục trong file không tồn tại | "Nhóm sản phẩm không tồn tại" | "Nhóm sản phẩm không tồn tại" (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 23 | `EXCEL_FILE_PRODUCT_INVALID` | Sản phẩm và ĐVT không khớp | "Sản phẩm và Đơn vị tính không khớp" | "Sản phẩm và đơn vị tính không khớp" (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 24 | `EXCEL_FILE_PRODUCT_OVER_STOCK` | Số lượng vượt tồn kho | "Số lượng vượt quá số lượng tồn kho" | "Số lượng vượt quá số lượng tồn kho" (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 25 | `EXCEL_FILE_PRODUCT_INVENTORY_TRACKING_INVALID` | Sản phẩm chưa bật theo dõi tồn | "Sản phẩm chưa bật theo dõi tồn kho" | "Sản phẩm chưa bật theo dõi tồn kho" (giữ nguyên câu) |
| 26 | `EXCEL_FILE_PRODUCT_STATUS_FALSE` | Sản phẩm đã ngừng kinh doanh | "Sản phẩm đã ngừng kinh doanh" | "Sản phẩm đã ngừng kinh doanh" (giữ nguyên câu) |
| 27 | `EXCEL_FILE_PRODUCT_CODE_NOT_EXIST_IN_COMPANY` | Mã sản phẩm không tồn tại trong chi nhánh | "Mã sản phẩm không tồn tại trong chi nhánh này" | "Mã sản phẩm không tồn tại trong chi nhánh này" (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 28 | `EXCEL_FILE_PRODUCT_NOT_EXIST_IN_COMPANY` | Sản phẩm không tồn tại trong chi nhánh | "Sản phẩm không tồn tại trong chi nhánh này" | "Sản phẩm không tồn tại trong chi nhánh này" (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 29 | `EXCEL_FILE_PRODUCT_NAME_CODE_MISMATCH` | Tên và mã sản phẩm không khớp | "Tên sản phẩm và mã sản phẩm không khớp nhau" | "Tên sản phẩm và mã sản phẩm không khớp nhau" (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 30 | `EXCEL_FILE_PRODUCT_NOT_BELONG_TO_COMPANY` | Sản phẩm không thuộc chi nhánh | "Sản phẩm không thuộc chi nhánh này" | "Sản phẩm không thuộc chi nhánh này" (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 31 | `EXCEL_FILE_PRODUCT_SPECIAL_INVALID` | Loại hàng đặc trưng chưa bật cấu hình | "Loại hàng hóa đặc trưng không khả dụng. Vui lòng bật cấu hình Sử dụng hàng hóa đặc trưng" | "Chưa bật \"Sử dụng hàng hoá đặc trưng\" trong Cài đặt" |
| 32 | `EXCEL_FILE_PRODUCT_CAREER_TAX_NAME` | Nhóm ngành nghề tính thuế không tồn tại | "Không tồn tại nhóm ngành nghề tính thuế" | "Nhóm ngành nghề tính thuế không tồn tại" |
| 33 | `EXCEL_FILE_PRODUCT_INVENTORY_CANNOT_UPDATE` | Không được cập nhật số lượng tồn | "Không được cập nhật số lượng tồn kho" | "Không thể cập nhật tồn kho của sản phẩm này qua file" **[cần Dev bổ sung lý do chặn]** |
| 34 | `EXCEL_FILE_PRODUCT_ON_HAND_INVENTORY_HAS_CHANGE` | Điều chỉnh số lượng tồn → tự tạo phiếu nhập/xuất (Cảnh báo) | "Bạn đang điều chỉnh số lượng tồn kho của sản phẩm. Hệ thống sẽ tự động tạo phiếu nhập/xuất kho tương ứng với số lượng chênh lệch." | **Nâng cấp thành Popup xác nhận** (xem khối mẫu cuối mục FR-13). |
| 35 | `EXCEL_FILE_PRODUCT_HAVE_BATCH_CANNOT_UPDATE_INVENTORY` | Sản phẩm có lô, không cập nhật số lượng tồn | "Sản phẩm có quản lý lô không được phép cập nhật số lượng tồn kho" | "Sản phẩm có quản lý lô không được phép cập nhật số lượng tồn kho" (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 36 | `EXCEL_FILE_PRODUCT_VARIANT` | Cập nhật sản phẩm có biến thể bằng file | "Không thể cập nhật sản phẩm có biến thể bằng File" | "Không thể cập nhật sản phẩm có biến thể bằng file" (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 37 | `EXCEL_FILE_PRODUCT_QUOTA` | Cập nhật thành phẩm định mức bằng file | "Không thể cập nhật thành phẩm định mức bằng File" | "Không thể cập nhật thành phẩm định mức bằng file" (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 38 | `EXCEL_FILE_PRODUCT_MANUFACTORY` | Cập nhật sản phẩm sản xuất bằng file | "Không thể cập nhật sản phẩm sản xuất bằng File" | "Không thể cập nhật sản phẩm sản xuất bằng file" (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 39 | `EXCEL_FILE_PRODUCT_MANUFACTORY_RS` | Nhập kho sản phẩm sản xuất | "Không thể nhập kho sản phẩm sản xuất" | "Sản phẩm sản xuất nhập kho qua phiếu sản xuất, không qua file" (FR-12). |
| 40 | `EXCEL_FILE_PRODUCT_TOPPING_INVALID` | Sản phẩm chưa có topping | "Lỗi do chưa có sản phẩm bán kèm" | "Chưa khai báo sản phẩm bán kèm" |
| 41 | `PRODUCT_IMPORT_VALIDATE_SUCCESS` | Kiểm tra file thành công | "Kiểm tra tệp thành công" | "**Kiểm tra file thành công**." |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-13)

**STT 34 — File làm thay đổi số lượng tồn kho, hệ thống sẽ tự tạo phiếu nhập/xuất**

Đây là thao tác có hệ quả lên sổ kho (tự sinh chứng từ) nên nên hỏi xác nhận thay vì chỉ hiện cảnh báo trôi qua.

* Tiêu đề: "Xác nhận cập nhật tồn kho"
* Nội dung: "**File sẽ cập nhật số tồn kho của {n} sản phẩm.** Hệ thống sẽ **tự tạo phiếu nhập/xuất** cho phần chênh lệch." **[cần Dev trả thêm số sản phẩm {n}]**
* Nút hành động: **"Đồng ý nhập"**
* Nút phụ: "Xem lại file"

FR-14 — Quản lý ảnh sản phẩm
----------------------------

| STT | Mã lỗi | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | `IMAGE_PROCESSING_ERROR` | Xử lý ảnh lỗi | "Xử lý ảnh sản phẩm có lỗi" | "Xử lý ảnh không thành công. Vui lòng **thử lại hoặc chọn ảnh khác**." |
| 2 | `IMAGE_NOT_FOUND` | Ảnh không tìm thấy | "Không tìm thấy ảnh sản phẩm" | "**Ảnh không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 3 | `PRODUCT_MUST_HAVE_AT_LEAST_ONE_IMAGE` | Sản phẩm phải có tối thiểu 1 ảnh | "Sản phẩm phải có ít nhất 1 ảnh" | "**Sản phẩm phải có ít nhất 1 ảnh**. Vui lòng **thêm ảnh khác trước**." |
| 4 | `VERSION_UPDATE_IMAGE_NOT_VALID` | Ảnh không hợp lệ (xung đột phiên bản) | "Ảnh không hợp lệ" | "**Ảnh vừa được cập nhật ở nơi khác**. Vui lòng **tải lại trang**." |
| 5 | `ERROR_INVALID_UPLOADED_IMAGE` | Ảnh tải lên không hợp lệ hoặc vượt số lượng | "Hình ảnh tải lên không hợp lệ. Vui lòng kiểm tra lại số lượng hình ảnh được phép tải lên." | "**Ảnh không hợp lệ hoặc vượt quá số lượng cho phép**." **[cần Dev bổ sung số ảnh tối đa và loại ảnh cho phép]** |

FR-15 — Cấu hình mã vạch tự động
--------------------------------

| STT | Mã lỗi | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | `BARCODE_AUTO_ENABLE_INVALID` | Trạng thái tự sinh mã vạch không hợp lệ | "Trạng thái tự động sinh mã vạch không hợp lệ." | "Lưu cài đặt tự tạo mã vạch không thành công. Vui lòng **thử lại**." |
| 2 | `BARCODE_PREFIX_LENGTH_INVALID` | Tiền tố không đúng độ dài 1–6 | "Tiền tố mã vạch phải có từ 1 đến 6 ký tự." | "**Tiền tố mã vạch phải có từ 1 đến 6 ký tự**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 3 | `BARCODE_EAN13_PREFIX_INVALID` | Tiền tố EAN13 chứa chữ cái | "Tiền tố EAN13 chỉ được chứa chữ số." | "**Tiền tố EAN13 chỉ được chứa chữ số**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 4 | `BARCODE_CODE128_PREFIX_INVALID` | Tiền tố CODE128 chứa ký tự đặc biệt | "Tiền tố CODE128 chỉ được chứa chữ và số." | "**Tiền tố CODE128 chỉ được chứa chữ và số**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 5 | `BARCODE_LENGTH_INVALID` | Độ dài CODE128 ngoài 5–50 | "Độ dài CODE128 phải nhập số từ 5 đến 50." | "**Độ dài CODE128 phải từ 5 đến 50 ký tự**." |
| 6 | `BARCODE_COUNTER_LENGTH_INVALID` | Độ dài mã ≤ độ dài tiền tố | "Độ dài mã phải lớn hơn độ dài tiền tố." | "**Độ dài mã phải lớn hơn độ dài tiền tố**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 7 | `BARCODE_COUNTER_INVALID` | Bộ đếm mã vạch hiện tại sai | "Bộ đếm mã vạch hiện tại không hợp lệ." | "**Số thứ tự mã vạch không hợp lệ**. Vui lòng **liên hệ tổng đài**." |
| 8 | `BARCODE_COUNTER_OVERFLOW` | Bộ đếm vượt quá cấu hình | "Bộ đếm mã vạch đã vượt quá độ dài cấu hình." | **Nâng cấp thành Popup có 2 nút hành động** (xem khối mẫu cuối mục FR-15). |
| 9 | `BARCODE_TYPE_INVALID` | Loại mã vạch không hợp lệ | "Loại mã vạch không hợp lệ." | "**Loại mã vạch không hợp lệ**. Vui lòng **chọn EAN13 hoặc CODE128**." |
| 10 | `BARCODE_DEFAULT_CONFIG_MISSING` | Thiếu cấu hình barcode mẫu | "Thiếu cấu hình barcode mẫu ở công ty mặc định." (câu kỹ thuật) | "**Chưa có cài đặt mã vạch mặc định**. Vui lòng **liên hệ tổng đài**." |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-15)

**STT 8 — Mã vạch tự sinh đã dùng hết dải số theo độ dài cấu hình**

* Tiêu đề: "Thông báo"
* Nội dung: "**Mã vạch tự tạo đã dùng hết số theo độ dài hiện tại.** Vui lòng **tăng độ dài mã vạch hoặc tự nhập mã vạch**."
* Nút hành động: **"Mở cài đặt mã vạch"** (đi thẳng tới màn FR-15 để tăng độ dài mã hoặc đổi tiền tố)
* Nút phụ: "Tự nhập mã vạch" (đóng popup, để người dùng tự nhập mã vạch cho sản phẩm đang tạo — FR-01)

*(Nút "Mở cài đặt mã vạch" chỉ hiện nếu người dùng có quyền cấu hình; nếu không có quyền thì chỉ hiện nút phụ kèm câu "Vui lòng liên hệ chủ cửa hàng để tăng độ dài mã vạch".)*

FR-16 — Kiểm kê tồn kho
-----------------------

| STT | Mã lỗi | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | `INVENTORY_CHECK_NOT_FOUND` | Phiếu kiểm kê không tồn tại | "Phiếu kiểm kê không tồn tại" | "**Phiếu kiểm kê không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 2 | `INVENTORY_CHECK_PROCESSED` | Phiếu đã xử lý, không thao tác được | "Phiếu kiểm kê đã được xử lý, không thể thao tác" | "Không thể sửa hoặc xoá phiếu do **phiếu kiểm kê đã được cân bằng**." |
| 3 | `INVENTORY_CHECK_CREATE_ID_INVALID` | Tạo mới mà truyền id | "Tạo mới phiếu kiểm kê không được truyền id" (câu kỹ thuật) | "Không thể tạo phiếu kiểm kê. Vui lòng **tải lại trang và tạo mới**." |
| 4 | `INVENTORY_CHECK_ID_NOT_NULL` | Id phiếu kiểm kê trống | "Id phiếu kiểm kê không được để trống" | "Không thể lưu phiếu kiểm kê. Vui lòng **tải lại trang và mở lại phiếu**." |
| 5 | `INVENTORY_CHECK_WAREHOUSE_INVALID` | Kho kiểm kê không tồn tại hoặc ngừng hoạt động | "Kho kiểm kê không tồn tại hoặc đã ngừng hoạt động" | "Kho kiểm kê **đã ngừng hoạt động hoặc bị xoá**. Vui lòng **chọn kho khác**." |
| 6 | `INVENTORY_CHECK_DATE_INVALID` | Ngày kiểm kê > ngày hiện tại | "Ngày kiểm kê không được lớn hơn ngày hiện tại" | "**Ngày kiểm kê không được sau ngày hiện tại**." |
| 7 | `INVENTORY_CHECK_DATE_RANGE_INVALID` | Từ ngày > đến ngày | "Từ ngày không được lớn hơn đến ngày" | "**\"Từ ngày\" không được sau \"Đến ngày\"**." |
| 8 | `INVENTORY_CHECK_ITEM_DUPLICATE` | Sản phẩm kiểm kê bị trùng | "Sản phẩm kiểm kê bị trùng" | "**Sản phẩm không được trùng trong phiếu kiểm kê**. Vui lòng **xoá dòng trùng**." |
| 9 | `INVENTORY_CHECK_ITEM_INVALID` | Sản phẩm kiểm kê không hợp lệ | "Sản phẩm kiểm kê không hợp lệ" | "**Có sản phẩm không thể kiểm kê**. Vui lòng **xoá dòng đó khỏi phiếu**." **[cần Dev xác nhận điều kiện chặn]** |
| 10 | `INVENTORY_CHECK_PRINT_ROW_TEMPLATE_MISSING` | Mẫu in thiếu dòng sản phẩm | "Mẫu in phiếu kiểm kê thiếu phần dòng sản phẩm" | "**Mẫu in thiếu danh sách sản phẩm**. Vui lòng **liên hệ tổng đài**." |
| 11 | `INVENTORY_CHECK_RS_INOUTWARD_NOT_DELETABLE` | Phiếu nhập/xuất sinh từ kiểm kê không xoá được | "Phiếu nhập/xuất sinh từ phiếu kiểm kê không được phép xóa" | **Nâng cấp thành Popup có 2 nút hành động** (xem khối mẫu cuối mục FR-16). |
| 12 | `INVENTORY_CHECK_RS_INOUTWARD_NOT_EDITABLE` | Phiếu nhập/xuất sinh từ kiểm kê không sửa được | "Phiếu nhập/xuất sinh từ phiếu kiểm kê không được phép sửa" | **Nâng cấp thành Popup có 2 nút hành động** (xem khối mẫu cuối mục FR-16) — cùng khối với STT 11. |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-16)

**STT 11 & 12 — Sửa/xoá phiếu nhập/xuất được sinh tự động từ phiếu kiểm kê**

* Tiêu đề: "Thông báo"
* Nội dung: "Không thể sửa hoặc xoá phiếu do **phiếu được tạo từ kiểm kê**. Để điều chỉnh tồn kho, vui lòng **tạo phiếu kiểm kê mới**."
* Nút hành động: **"Tạo phiếu kiểm kê mới"** (mở màn tạo phiếu kiểm kê — FR-16 — cho đúng kho của phiếu này)
* Nút phụ: "Xem phiếu kiểm kê gốc" (mở phiếu kiểm kê đã sinh ra phiếu nhập/xuất này)

*(Cần PO xác nhận "tạo phiếu kiểm kê mới" đúng là cách nghiệp vụ dùng để điều chỉnh lại tồn sau khi đã xử lý kiểm kê; nút phụ cần Dev trả thêm id phiếu kiểm kê gốc.)*

Toast/Popup chung (không gắn FR cụ thể)
---------------------------------------

| STT | Mã lỗi | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | `BAD_REQUEST` | Request sai format tổng quát | "BAD\_REQUEST" (mã thô) | "Không thể thực hiện thao tác. Vui lòng **tải lại trang**." |
| 2 | `UNAUTHORIZED` | Chưa đăng nhập hoặc hết phiên | "UNAUTHORIZED" (mã thô) | "**Phiên đăng nhập đã hết hạn**. Vui lòng **đăng nhập lại**." |
| 3 | `UNAUTHORIZED_BY_CHECK` | Không có quyền thao tác | "UNAUTHORIZED\_BY\_CHECK" (mã thô) | "**Tài khoản chưa có quyền thao tác này**. Vui lòng **liên hệ chủ cửa hàng**." |
| 4 | `INTERNAL_SERVER` | Lỗi hệ thống | "INTERNAL\_SERVER" (mã thô) | "**Hệ thống đang gặp sự cố**. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 5 | `EXCEPTION_ERROR` | Lỗi không xác định | "EXCEPTION\_ERROR" (mã thô) | "**Hệ thống đang gặp sự cố**. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 6 | `ID_MUST_NOT_NULL` | Thiếu ID bắt buộc | "ID\_MUST\_NOT\_NULL" (mã thô) | Dùng chung câu với STT 1. |
| 7 | `ID_INVALID` | ID không hợp lệ | "ID\_INVALID" (mã thô) | "**Mục đã chọn không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 8 | `EMPLOYEE_DEACTIVATED_AT_COMPANY` | Nhân viên bị vô hiệu hoá | "EMPLOYEE\_DEACTIVATED\_AT\_COMPANY" (mã thô) | "**Tài khoản đã bị khoá tại cửa hàng**. Vui lòng **liên hệ chủ cửa hàng**." |
| 9 | `ERROR_CALL_MEDICINE` | Lỗi gọi hệ thống thuốc Quốc gia | "Có lỗi phát sinh khi gọi sang hệ thống thuốc Quốc gia" | "Không thể kết nối hệ thống Dược Quốc gia. Vui lòng **thử lại sau**." |

---

Kết quả rà soát
---------------

Toàn bộ 313 dòng và 11 khối popup đã được rà theo bộ chuẩn ở mục "Nguyên tắc đề xuất ở đây" (đọc như chủ hộ kinh doanh ngoài 40 tuổi + kiểm tra văn phong trang trọng), và kiểm tra tự động bằng script.

| Chỉ số | Kết quả |
| --- | --- |
| Số câu toast có nội dung | 281 |
| Độ dài trung bình / dài nhất | 10,9 / 15 chữ (kể cả lỗi dòng Excel) |
| Toast thành công | 11 câu, dài nhất 8 chữ |
| Nội dung popup | tối đa 25 chữ; nhãn nút tối đa 5 chữ |
| Mẫu "Chưa … được", "Hãy", "bạn", dấu "!", khẩu ngữ, thuật ngữ kỹ thuật | 0 |
| Lỗi dòng Excel (FR-13 STT 5–40) có in đậm hoặc "Vui lòng" | 0 |

**Các từ/cụm đã thay chính:**

| Từ/cụm cũ | Thay bằng |
| --- | --- |
| "Chưa lưu/xoá/sửa… được" | "**Không thể lưu/xoá/sửa [đối tượng]**…" |
| "Chưa [việc] được. Vui lòng hoàn thành các đơn của…" | "**Không thể [việc] [đối tượng]** do còn đơn hàng chưa hoàn thành." |
| "Chưa lưu được… Vui lòng thử lại" (lỗi không rõ lý do) | "**[Việc] không thành công**. Vui lòng **thử lại** hoặc liên hệ tổng đài." |
| "không được để trống" | "Vui lòng **nhập/chọn [trường]**." |
| "Trùng mã…", "đã có rồi" | "**Mã [đối tượng] đã tồn tại trên hệ thống**. Vui lòng **nhập mã khác**." |
| "Không tìm thấy…", "không còn" | "**[Đối tượng] không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| "bị trùng" | "không được trùng nhau" |
| "ký tự lạ… xoá đi", "ký tự đặc biệt" | "chứa ký tự không hợp lệ (@, #, %)" |
| "quá dài", "tối đa N ký tự" | "không được vượt quá N ký tự" |
| "vì …" | "do …" |
| "bộ đếm" | "số thứ tự mã vạch" |
| "trên màn sản phẩm" | "tại trang sản phẩm" |
| "Bạn chưa có quyền…", "nhờ chủ cửa hàng" | "**Tài khoản chưa có quyền thao tác này**. Vui lòng **liên hệ chủ cửa hàng**." |
