# Đề xuất nội dung Toast/Popup — Nghiệp vụ Kho

**Nguồn:** `srs-warehouse.md` (module `warehouse-service`, 282 toast/popup). Làm theo cùng khung với trang [Đề xuất nội dung Toast/Popup — Nghiệp vụ Bán hàng](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=64533159) và bản đề xuất cho Sản phẩm (`docs/cai-tien-toast-san-pham/de-xuat-toast-popup-san-pham.md`).

**Mục tiêu:** Một thông báo lỗi tốt cần trả lời ngắn gọn 3 câu hỏi: (1) Chuyện gì vừa xảy ra — bằng ngôn ngữ người dùng, không phải mã lỗi kỹ thuật; (2) Vì sao (nếu biết) — nêu đúng nguyên nhân nghiệp vụ; (3) Giờ phải làm gì — hướng dẫn hành động cụ thể, ngắn gọn. Khung này do PO đề xuất, **chưa chốt chính thức** với Product/Design/CTO — tài liệu này là bước soạn đề xuất cụ thể theo khung đó cho riêng nghiệp vụ Kho.

**Nguyên tắc đề xuất ở đây** (bộ chuẩn hợp nhất, áp dụng cho mọi câu trong tài liệu):

* **Người đọc:** chủ hộ kinh doanh (HKD) ngoài 40 tuổi, không quen máy tính, chỉ liếc toast 1–3 giây. Đọc lướt một lần phải hiểu ngay (1) việc gì không thực hiện được / chuyện gì xảy ra, (2) phải làm gì.
* **Giọng văn trang trọng, lịch sự, dễ hiểu** (chuẩn phần mềm như Sapo/KiotViet — xem mục tham khảo bên dưới):
  * Câu đầy đủ, có đối tượng rõ ràng; không câu cụt, không thiếu chủ ngữ.
  * Mẫu câu: lỗi chặn thao tác "**Không thể [làm việc] [đối tượng]** do [nguyên nhân]."; lỗi hệ thống "**[Việc] không thành công**. Vui lòng **thử lại** hoặc liên hệ tổng đài."; quy tắc dữ liệu "**[Trường] không được vượt quá N ký tự**." / "**[Đối tượng] đã tồn tại trên hệ thống**."; thiếu dữ liệu bắt buộc "Vui lòng **nhập/chọn [trường]**."; thành công "**[Việc] [đối tượng] thành công**."
  * Không dùng: mẫu "Chưa [làm] được…", "Hãy", "bạn", dấu chấm than, khẩu ngữ ("rồi", "lạ", "đi", "chưa xong", "không còn", "bị sai", "cái khác", "nhờ"); không đổ lỗi cho người dùng. "Chưa" chỉ dùng cho trạng thái dữ liệu (vd "Sản phẩm {0} chưa chọn lô").
  * Không dùng thuật ngữ kỹ thuật (id, request, định dạng, đồng bộ, CSDL, batch, maxlength…). Thống nhất thuật ngữ: "phiếu nhập/xuất kho" (thay "chứng từ"/"đơn nhập/xuất hàng"), "mã sản phẩm" (thay "mã hàng"), "kho chuyển đi / kho nhận", "giá vốn", "IMEI/Serial", "đơn vị tính chuyển đổi", "ký tự".
* **Nội dung:** không bịa hoặc che nguyên nhân — lỗi kỹ thuật người dùng không tự gây ra vẫn nêu đúng việc không thực hiện được + nguyên nhân thật bằng lời thường + hành động khớp nguyên nhân (thiếu thông tin cửa hàng → hết phiên đăng nhập → đăng nhập lại; thiếu mã phiếu khi sửa → tải lại trang và mở lại phiếu). Hướng dẫn phải là hành động cụ thể, không "Vui lòng kiểm tra lại" chung chung. Bỏ vế đuôi hiển nhiên ("rồi lưu lại", "rồi thử lại"); chỉ giữ bước người dùng không tự nghĩ ra. Giữ nguyên placeholder `{0}`, `{1}`…; chỗ cần thêm dữ liệu ghi **[cần Dev trả thêm …]**.
* **Độ dài** (đếm theo chữ): toast lỗi/cảnh báo 8–12 chữ, tối đa 15; toast thành công 3–6 chữ, tối đa 8; lỗi dòng file import 4–10 chữ, tối đa 15; nội dung popup tối đa 25 chữ, nhãn nút tối đa 5 chữ. Cần giải thích dài hơn thì nâng thành popup.
* **In đậm:** in đậm **lý do** và **hướng dẫn** (việc người dùng cần làm) — đây là phần người dùng cần nhất; KHÔNG in đậm vế báo sự việc ("Không thể…", "… không thành công") vì người dùng vừa thao tác nên đã biết. Hướng dẫn in đậm trọn cụm (vd "Vui lòng **tải lại trang và mở lại phiếu**"). Câu quy tắc tự là hướng dẫn thì in đậm quy tắc (vd "**Giá bán phải lớn hơn 0**"). Tối đa 2 cụm/câu, không in đậm cả câu. Ví dụ: "Không thể lưu kho do **hết phiên đăng nhập**. Vui lòng **đăng nhập lại**." Lỗi theo dòng khi import (FR-01 STT 18–26, FR-06 STT 7–61, FR-07 STT 3–17) hiển thị trong file kết quả nên **không in đậm, không "Vui lòng"**.
* **Ưu tiên giữ câu gốc:** câu gốc đã rõ nghĩa, đúng, đủ ngắn thì **giữ nguyên câu gốc**, chỉ thêm in đậm (ghi chú "giữ nguyên câu gốc"). Chỉ viết lại khi câu gốc có lỗi thật: mã thô, sai nghĩa, mơ hồ, thiếu hướng dẫn, sai chính tả, lộ thuật ngữ kỹ thuật. **Không thêm quy tắc/nguyên nhân không có trong SRS** — chỗ cần thêm thì ghi **[cần Dev bổ sung…]**. **Giữ đúng thuật ngữ trên màn hình** (vd "đơn vị tính chuyển đổi", "tiền tố", "Kích hoạt lại").
* **Câu dùng chung:** các câu trùng tình huống với trang Bán hàng và Sản phẩm (hết phiên đăng nhập, không tồn tại, trùng mã, không đủ tồn, lô, IMEI/Serial, bật theo dõi tồn kho, phiếu sinh từ kiểm kê) dùng đúng một câu ở cả hai tài liệu.
* **Nâng cấp Toast → Popup có nút hành động:** chỗ nào đang chỉ báo "không làm được X" nhưng hệ thống đã có sẵn một tính năng KHÁC (đã tài liệu hoá trong `srs-warehouse.md` hoặc `srs-product-material.md`) giải quyết đúng nhu cầu thật của người dùng, thì thay bằng popup (tiêu đề "Thông báo", mô tả ngắn lý do bị chặn, 1–2 nút hành động cụ thể). Các khối này nằm cuối mỗi mục FR có áp dụng (FR-01, FR-02, FR-05, FR-06, FR-08), không bịa thêm tính năng mới.
* **Cấu trúc:** cột "Nội dung hiện tại" giữ nguyên văn SRS; "Dùng chung câu với STT x" nghĩa là dùng đúng câu đề xuất của STT đó.

*(Lưu ý: `srs-warehouse.md` không có cột mã lỗi như SRS Sản phẩm, nên các bảng dưới đây tham chiếu theo STT + điều kiện kích hoạt.)*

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

FR-01 — Quản lý danh mục kho (P1)
---------------------------------

| STT | Thao tác | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Thêm kho | Id công ty rỗng | "Id công ty không được bỏ trống" | "Không thể lưu kho do **hết phiên đăng nhập**. Vui lòng **đăng nhập lại**." |
| 2 | Thêm kho | Tên kho để trống | "Tên kho hàng trống" | "**Tên kho** không được để trống." |
| 3 | Thêm kho | Mã kho đã tồn tại trong công ty | "Mã kho đã tồn tại" | "**Mã kho đã tồn tại trên hệ thống**. Vui lòng **nhập mã khác**." |
| 4 | Thêm kho | Tên kho đã tồn tại trong công ty | "Tên kho hàng đã tồn tại" | "**Tên kho đã tồn tại trên hệ thống**. Vui lòng **đặt tên khác**." |
| 5 | Thêm kho | Tạo kho thành công | "Tạo mới thành công!" | "**Tạo kho thành công**." |
| 6 | Sửa kho | Kho không tồn tại | "Kho hàng không tồn tại" | "**Kho không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 7 | Sửa kho | Mã kho mới trùng kho khác | "Mã kho đã tồn tại" | Dùng chung câu với STT 3. |
| 8 | Sửa kho | Tên kho mới trùng kho khác | "Tên kho hàng đã tồn tại" | Dùng chung câu với STT 4. |
| 9 | Sửa kho | Cập nhật trạng thái/bán trực tiếp cho kho mặc định | "Kho mặc định không được cập nhật trạng thái hoặc bán trực tiếp" | "Không thể ngừng hoạt động hoặc tắt bán trực tiếp **đối với kho mặc định**." |
| 10 | Sửa kho | Ngừng hoạt động kho đang có đơn hàng chưa xử lý | "Kho {0} có đơn hàng chưa xử lý. Vui lòng cập nhật hoặc huỷ đơn hàng trước khi ngừng hoạt động kho" | "Không thể ngừng hoạt động kho {0} do **còn đơn hàng chưa hoàn thành**." |
| 11 | Sửa kho | Cập nhật kho thành công | "Cập nhật thành công!" | "**Cập nhật kho thành công**." |
| 12 | Xoá kho | Xoá kho mặc định | "Kho mặc định không được xoá" | "**Kho mặc định không được xoá**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 13 | Xoá kho | Kho còn sản phẩm tồn kho | "Kho hàng có sản phẩm còn tồn kho" | **Nâng cấp thành Popup có 2 nút hành động** (xem khối mẫu cuối mục FR-01). |
| 14 | Xoá kho | Kho đã phát sinh chứng từ nhập/xuất | "Kho hàng đã phát sinh chứng từ" | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-01). |
| 15 | Import kho | Danh sách import rỗng | "Danh sách kho hàng trống" | "**File chưa có kho nào**. Vui lòng **điền ít nhất 1 kho** vào file." |
| 16 | Import kho | File import không đúng định dạng | "File import không hợp lệ" | "**File không đúng mẫu**. Vui lòng **tải file mẫu** để nhập." |
| 17 | Import kho | Không có kho hợp lệ trong file | "Không có kho hàng hợp lệ" | "**Không có kho hợp lệ để nhập**. Vui lòng **xem cột báo lỗi** trong file." |
| 18 | Import kho (dòng) | Tên kho để trống | "Tên kho không được để trống" | "Tên kho không được để trống" (giữ nguyên câu gốc) |
| 19 | Import kho (dòng) | Trùng tên kho trong file | "Trùng tên kho hàng" | "Tên kho trùng với dòng khác trong file" |
| 20 | Import kho (dòng) | Mã kho trống khi cập nhật | "Mã kho không được để trống khi cập nhật kho hàng" | "Mã kho không được để trống khi cập nhật kho" |
| 21 | Import kho (dòng) | Trùng mã kho trong file | "Trùng mã kho hàng" | "Mã kho trùng với dòng khác trong file" |
| 22 | Import kho (dòng) | Số điện thoại sai định dạng | "Số điện thoại không hợp lệ" | "Số điện thoại không hợp lệ" (giữ nguyên câu gốc) |
| 23 | Import kho (dòng) | Mã kho không tồn tại (cập nhật) | "Không tìm thấy mã kho hàng" | "Không tìm thấy mã kho" |
| 24 | Import kho (dòng) | Cập nhật trạng thái kho mặc định | "Không thể thay đổi trạng thái hoặc ẩn bán trực tiếp kho mặc định" | "Không thể ngừng hoạt động hoặc tắt bán trực tiếp đối với kho mặc định" |
| 25 | Import kho (dòng) | Tên kho đã tồn tại trong hệ thống | "Tên kho hàng đã tồn tại" | "Tên kho đã tồn tại trên hệ thống" (phân biệt với STT 19 — trùng trong file). |
| 26 | Import kho (dòng) | Mã kho đã tồn tại trong hệ thống | "Mã kho hàng đã tồn tại" | "Mã kho đã tồn tại trên hệ thống" (phân biệt với STT 21 — trùng trong file). |
| 27 | Import kho | Import danh sách kho thành công | "Nhập danh sách kho hàng thành công" | "**Nhập danh sách kho thành công**." |
| 28 | Import kho | Validate file thành công | "Kiểm tra danh sách kho hàng thành công" | "**Kiểm tra file thành công**." |
| 29 | Chung | Lỗi hệ thống bất kỳ | "Lỗi hệ thống" | "**Hệ thống đang gặp sự cố**. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 30 | Chung | Phiên đăng nhập hết hạn | "Phiên đăng nhập đã hết hạn" | "**Phiên đăng nhập đã hết hạn**. Vui lòng **đăng nhập lại**." |
| 31 | Chung | Công ty không tồn tại | "Công ty không tồn tại" | "**Không tìm thấy thông tin cửa hàng**. Vui lòng **đăng nhập lại**." |
| 32 | Chung | Công ty không khớp người dùng đang đăng nhập | "Công ty không khớp với công ty của người dùng đang đăng nhập" | "**Cửa hàng không khớp với tài khoản đang đăng nhập**. Vui lòng **đăng nhập lại**." |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-01)

Nhu cầu thật khi bấm Xoá kho thường là "không dùng kho này nữa". Hệ thống đã có sẵn **Chuyển kho (FR-04)** để chuyển hết hàng còn tồn và **Ngừng hoạt động kho** (sửa trạng thái kho — FR-01 STT 9, 10) để ẩn kho mà vẫn giữ lịch sử — nên gợi ý thẳng thay vì chỉ báo "không thể xoá".

**STT 13 — Kho còn sản phẩm tồn kho**

* Tiêu đề: "Thông báo"
* Nội dung: "Không thể xoá kho {tên kho} do **kho vẫn còn hàng tồn**. Vui lòng **chuyển hết hàng sang kho khác** trước khi xoá." **[cần Dev trả thêm tên kho]**
* Nút hành động: **"Chuyển kho"** (mở phiếu chuyển kho — FR-04 — với kho chuyển đi là kho này)
* Nút phụ: "Ngừng hoạt động kho" (giữ nguyên hàng và lịch sử, chỉ ẩn kho khỏi thao tác)

**STT 14 — Kho đã phát sinh chứng từ nhập/xuất**

* Tiêu đề: "Thông báo"
* Nội dung: "Không thể xoá kho {tên kho} do **kho đã có phiếu nhập/xuất**. Nếu không dùng kho này nữa, vui lòng **ngừng hoạt động kho**." **[cần Dev trả thêm tên kho]**
* Nút hành động: **"Ngừng hoạt động kho"** (chạy thao tác cập nhật trạng thái kho của FR-01)
* Nút phụ: "Đóng"

*(Nếu Ngừng hoạt động bị chặn tiếp do kho còn đơn hàng chưa hoàn thành thì hiển thị câu của STT 10. Hai khối này không áp dụng cho kho mặc định — kho mặc định đã bị chặn từ STT 12.)*

FR-02 — Tạo/sửa phiếu nhập kho (P1)
-----------------------------------

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- |
| 1 | Loại chứng từ để trống | "Loại giao dịch không để trống" | "**Không xác định được loại phiếu**. Vui lòng **tải lại trang và lập lại phiếu**." |
| 2 | Loại chứng từ không hợp lệ (không phải 1=nhập hoặc 2=xuất) | "Loại giao dịch không hợp lệ" | Dùng chung câu với STT 1. |
| 3 | Loại chứng từ không được hỗ trợ | "Loại chứng từ chỉ nhận 1 (nhập kho) hoặc 2 (xuất kho)" (lộ giá trị kỹ thuật) | Dùng chung câu với STT 1 (đề nghị Dev hợp nhất STT 1–3). |
| 4 | Chưa chọn kho và công ty chưa có kho mặc định | "Không xác định được kho của chứng từ nhập/xuất: chưa chọn kho và công ty chưa có kho mặc định" | "Vui lòng **chọn kho** cho phiếu." |
| 5 | Kho không tồn tại trong công ty | "Không tìm thấy kho có id={0} trong công ty" (lộ id) | "**Kho đã chọn không tồn tại hoặc đã bị xoá**. Vui lòng **chọn kho khác**." |
| 6 | Số chứng từ không hợp lệ | "Số chứng từ nhập/xuất kho không hợp lệ: chứng từ mới phải được cấp số, chứng từ cập nhật giữ nguyên số đã phát hành" (câu kỹ thuật) | "Không thể lưu phiếu do **số phiếu không hợp lệ**. Vui lòng **tải lại trang**." |
| 7 | Mã chứng từ không hợp lệ | "Chứng từ nhập/xuất kho không hợp lệ" | "**Mã phiếu không hợp lệ**. Vui lòng **tải lại trang và mở lại phiếu**." |
| 8 | Id chứng từ để trống (khi cập nhật) | "Id chứng từ không để trống" | "Không thể lưu phiếu. Vui lòng **tải lại trang và mở lại phiếu**." |
| 9 | Phiếu nhập kho có nợ — không cho sửa | "Phiếu nhập kho có nợ không cho phép chỉnh sửa" | "Không thể chỉnh sửa phiếu do **phiếu còn công nợ nhà cung cấp**." |
| 10 | Thiếu dữ liệu phiếu nguồn | "Thiếu dữ liệu phiếu nguồn để lập chứng từ nhập/xuất kho" | "**Không tìm thấy đơn hàng hoặc phiếu gốc**. Vui lòng **tải lại trang**." |
| 11 | Thời gian để trống | "Thời gian không để trống" | "**Ngày lập phiếu** không được để trống." |
| 12 | Thời gian không hợp lệ | "Thời gian không hợp lệ" | "**Ngày lập phiếu không hợp lệ**. Vui lòng **chọn lại ngày**." |
| 13 | Tổng tiền hàng để trống | "Tổng tiền hàng không để trống" | "Không thể tính tổng tiền phiếu. Vui lòng **tải lại trang và nhập lại phiếu**." |
| 14 | Tổng tiền chiết khấu để trống | "Tổng tiền chiết khấu không để trống" | Dùng chung câu với STT 13. |
| 15 | Tổng tiền chi phí phát sinh để trống | "Tổng tiền chi phí phát sinh không để trống" | Dùng chung câu với STT 13. |
| 16 | Tổng tiền thanh toán để trống | "Tổng tiền thanh toán không để trống" | Dùng chung câu với STT 13. |
| 17 | Tổng tiền thanh toán không hợp lệ | "Tổng tiền thanh toán không hợp lệ" | "**Tổng tiền phiếu không đúng**. Vui lòng **kiểm tra số lượng, đơn giá, chiết khấu**." |
| 18 | Số tiền đã trả để trống | "Số tiền đã trả không được để trống" | "Vui lòng **nhập số tiền đã trả** (chưa trả thì nhập 0)." |
| 19 | Số tiền đã thanh toán lớn hơn tổng tiền | "Số tiền đã thanh toán không được phép lớn hơn tổng tiền" | "**Số tiền đã trả không được lớn hơn tổng tiền**." |
| 20 | Tổng tiền nợ để trống | "Tổng tiền nợ không được để trống" | Dùng chung câu với STT 13. |
| 21 | Số tiền nợ tính sai | "Số tiền nợ không chính xác" | "**Số tiền nợ không đúng**. Vui lòng **nhập lại số tiền đã trả**." |
| 22 | Hình thức thanh toán để trống | "Hình thức thanh toán không để trống" | "**Hình thức thanh toán** không được để trống." |
| 23 | Ghi chú vượt quá 250 ký tự | "Ghi chú của chứng từ nhập/xuất kho không được vượt quá 250 ký tự" | "**Ghi chú không được vượt quá 250 ký tự**." |
| 24 | Danh sách dòng hàng rỗng | "Danh sách dòng hàng của chứng từ nhập/xuất kho không được để trống" | "**Phiếu chưa có sản phẩm nào**. Vui lòng **thêm sản phẩm**." |
| 25 | Dòng hàng thiếu sản phẩm/đơn vị tính | "Sản phẩm và đơn vị tính trên dòng chứng từ không được để trống" | "Vui lòng **chọn sản phẩm và đơn vị tính** cho tất cả các dòng." |
| 26 | Dòng hàng thiếu tên sản phẩm | "Tên sản phẩm trên dòng chứng từ không được để trống" | "**Có dòng thiếu thông tin sản phẩm**. Vui lòng **chọn lại sản phẩm**." |
| 27 | Dòng hàng thiếu mã sản phẩm | "Mã sản phẩm trên dòng chứng từ không được để trống" | Dùng chung câu với STT 26. |
| 28 | Số lượng để trống | "Số lượng không được để trống" | "**Số lượng** không được để trống." |
| 29 | Số lượng âm | "Số lượng trên dòng chứng từ nhập/xuất kho phải lớn hơn hoặc bằng 0" | "**Số lượng không được âm**." |
| 30 | Đơn giá để trống | "Đơn giá trên dòng chứng từ không được để trống" | "**Đơn giá** không được để trống." |
| 31 | Thành tiền sản phẩm để trống | "Thành tiền trên dòng chứng từ không được để trống" | "Không thể tính thành tiền. Vui lòng **nhập lại số lượng, đơn giá**." |
| 32 | Tiền chiết khấu sản phẩm để trống | "Tiền chiết khấu sản phẩm không để trống" | Dùng chung câu với STT 31. |
| 33 | Tiền chi phí sản phẩm để trống | "Tiền chi phí phát sinh sản phẩm không để trống" | Dùng chung câu với STT 31. |
| 34 | Tổng tiền dòng hàng để trống | "Tổng tiền thanh toán cho sản phẩm không để trống" | Dùng chung câu với STT 31. |
| 35 | Tổng tiền dòng hàng (có lô) âm | "Tổng tiền thanh toán cho sản phẩm lô hàng {0} phải lớn hơn hoặc bằng 0" | "**Tổng tiền lô {0} không được âm**. Vui lòng **giảm chiết khấu** của lô này." |
| 36 | Danh sách sản phẩm không hợp lệ | "Danh sách sản phẩm không hợp lệ" | "**Danh sách sản phẩm không hợp lệ**." **[cần Dev bổ sung lý do cụ thể]** |
| 37 | Danh sách sản phẩm và đơn vị tính không khớp | "Danh sách sản phẩm và đơn vị tính không hợp lệ" | "**Đơn vị tính không thuộc sản phẩm**. Vui lòng **chọn lại đơn vị tính**." |
| 38 | Sản phẩm có theo dõi lô nhưng chưa chọn lô | "Vui lòng bổ sung lô hàng cho sản phẩm {0}" | "Vui lòng **bổ sung lô hàng** cho sản phẩm {0}." (giữ nguyên câu gốc, chỉ thêm in đậm — trùng câu trang Bán hàng FR-01 STT 51) |
| 39 | Lô hàng không tồn tại | "Thông tin lô hàng không tồn tại trong hệ thống" | "**Lô đã chọn không tồn tại hoặc đã bị xoá**. Vui lòng **chọn lô khác**." |
| 40 | Nhập kho vào lô đã hết hạn | "Không được nhập kho vào lô đã hết hạn" | **Nâng cấp thành Popup có 2 nút hành động** (xem khối mẫu cuối mục FR-02). |
| 41 | Sản phẩm là đơn vị chuyển đổi — không bật tồn kho | "Sản phẩm là đơn vị tính chuyển đổi không thể bật tồn kho" | "**Chỉ bật tồn kho được ở đơn vị tính gốc**. Vui lòng **bật tồn kho ở đơn vị tính gốc trong tab Đơn vị**." (dùng chung câu với trang Sản phẩm FR-01 STT 38) |
| 42 | Sửa phiếu điều chỉnh tồn do hệ thống sinh | "Không được sửa phiếu điều chỉnh tồn kho do hệ thống sinh" | "Không thể sửa phiếu điều chỉnh tồn do **phiếu được hệ thống tạo tự động**." |
| 43 | Sửa phiếu sinh từ kiểm kê | "Không được sửa phiếu nhập/xuất do cân bằng kiểm kê sinh ra" | **Nâng cấp thành Popup có 2 nút hành động** — dùng chung khối mẫu cuối mục FR-05. |
| 44 | Phiếu đã đồng bộ Dược Quốc gia — không sửa | "Phiếu đã được đồng bộ lên Cơ sở dữ liệu Dược Quốc gia thành công nên không thể thực hiện cập nhật" | "Không thể sửa phiếu do **phiếu đã gửi lên hệ thống Dược Quốc gia**." |
| 45 | Không tìm thấy khách hàng | "Không tìm thấy thông tin khách hàng" | "**Khách hàng không tồn tại hoặc đã bị xoá**. Vui lòng **chọn lại khách hàng**." |
| 46 | Đơn hàng nguồn không tồn tại | "Đơn hàng không tồn tại" | "**Đơn hàng gốc không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 47 | Không lưu được chứng từ | "Không lưu được chứng từ nhập/xuất kho" | "Lưu phiếu không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 48 | Tạo phiếu nhập kho thành công | "Tạo mới chứng từ nhập/xuất kho thành công" | "**Tạo phiếu nhập/xuất kho thành công**." |
| 49 | Cập nhật phiếu nhập kho thành công | "Cập nhật chứng từ nhập/xuất kho thành công" | "**Cập nhật phiếu nhập/xuất kho thành công**." |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-02)

**STT 40 — Nhập kho vào lô đã hết hạn**

* Tiêu đề: "Thông báo"
* Nội dung: "Không thể nhập thêm vào lô {số lô} do **lô đã hết hạn**. Vui lòng **tạo lô mới hoặc chọn lô khác**." **[cần Dev trả thêm số lô]**
* Nút hành động: **"Tạo lô mới"** (mở thao tác Thêm lô — FR-09 — cho đúng sản phẩm trên dòng, để khai số lô và hạn dùng mới)
* Nút phụ: "Chọn lô khác" (quay lại danh sách lô còn hạn của sản phẩm)

*(Dùng chung khối với trang Sản phẩm FR-08 STT 9 để hai màn hiển thị giống nhau.)*

FR-03 — Tạo/sửa phiếu xuất kho (P1)
-----------------------------------

*(Phiếu xuất kho dùng chung toàn bộ đề xuất của FR-02; bảng dưới đây chỉ gồm các toast riêng của xuất kho.)*

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- |
| 1 | Sản phẩm vượt quá tồn kho (cửa hàng không cho bán âm) | "Sản phẩm {0} vượt quá số lượng tồn kho" | "Sản phẩm **{0} không đủ tồn kho**. Vui lòng **giảm số lượng**." (cùng ý với trang Bán hàng FR-01 STT 52) |
| 2 | Sản phẩm không đủ tồn kho | "Sản phẩm không đủ tồn kho để thực hiện giao dịch" | "**Sản phẩm không đủ tồn kho để xuất**. Vui lòng **giảm số lượng**." **[nên trả thêm tên sản phẩm]** |
| 3 | Lô không đủ tồn kho | "Sản phẩm [{0} - {1}]: Số lô [{2}] không đủ số lượng tồn kho" | "Sản phẩm {0} - {1}, **lô {2} không đủ tồn kho**. Vui lòng **chọn lô khác**." (cùng ý với trang Bán hàng FR-01 STT 54) |
| 4 | Lô không đủ tồn (cần chọn lô khác) | "Sản phẩm [{0}]: Số lô [{1}] không đủ số lượng tồn, vui lòng chọn lô khác và nhập số lượng để xoá" ("để xoá" gây khó hiểu) | "Sản phẩm {0}, **lô {1} không đủ tồn kho**. Vui lòng **chọn lô khác**." (dùng chung câu với trang Sản phẩm FR-08 STT 19) |
| 5 | Lô không đủ tồn kho (dạng 3) | "Sản phẩm [{0}]: Số lô [{1}] không đủ số lượng tồn kho" | Dùng chung câu với STT 4 (đề nghị Dev hợp nhất các dạng lô không đủ tồn). |
| 6 | Chưa chọn lô cho sản phẩm theo dõi lô | "Vui lòng chọn lô hàng cho sản phẩm [{0}]" | "Vui lòng **chọn lô hàng** cho sản phẩm {0}." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 7 | Lô không tìm thấy | "Lô [{0}] không tìm thấy" | "**Lô {0} không tồn tại hoặc đã bị xoá**. Vui lòng **chọn lô khác**." |
| 8 | Sản phẩm không có trong kho | "Sản phẩm {0} không có trong kho {1}" | "Sản phẩm **{0} không có trong kho {1}**. Vui lòng **chọn kho khác**." |
| 9 | Sản phẩm + lô không có trong kho | "Sản phẩm [{0}], lô hàng [{2}] không có trong kho [{1}]" | "Sản phẩm {0}, **lô {2} không có trong kho {1}**. Vui lòng **chọn lô khác**." |
| 10 | Mô tả giao dịch kho vượt 250 ký tự | "Mô tả giao dịch kho không được vượt quá 250 kí tự" | "**Mô tả không được vượt quá 250 ký tự**." |
| 11 | Xoá phiếu điều chỉnh tồn do hệ thống sinh | "Không được xoá phiếu điều chỉnh tồn kho do hệ thống sinh" | "Không thể xoá phiếu điều chỉnh tồn do **phiếu được hệ thống tạo tự động**." |
| 12 | Xoá phiếu sinh từ kiểm kê | "Không được xoá phiếu nhập/xuất do cân bằng kiểm kê sinh ra" | **Nâng cấp thành Popup có 2 nút hành động** — dùng chung khối mẫu cuối mục FR-05. |
| 13 | Phiếu đã đồng bộ Dược Quốc gia — không xoá | "Phiếu đã được đồng bộ lên Cơ sở dữ liệu Dược Quốc gia thành công nên không thể thực hiện xóa" | "Không thể xoá phiếu do **phiếu đã gửi lên hệ thống Dược Quốc gia**." |
| 14 | Trạng thái thanh toán không hợp lệ | "Trạng thái thanh toán không hợp lệ" | "**Trạng thái thanh toán không hợp lệ**. Vui lòng **tải lại trang**." **[cần xác nhận điều kiện chặn]** |
| 15 | Phiếu nhập kho không còn nợ | "Phiếu nhập kho không còn nợ" | "Không thể thanh toán nợ do **phiếu nhập kho đã được trả đủ**." |
| 16 | Xoá phiếu thành công | "Xóa đơn nhập/xuất hàng thành công" | "**Xoá phiếu nhập/xuất kho thành công**." |

FR-04 — Chuyển kho
------------------

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- |
| 1 | Kho chuyển đi trống | "Id kho hàng trống" | "Vui lòng **chọn kho chuyển đi**." |
| 2 | Kho nhận để trống | "Không được để trống kho luân chuyển" | "Vui lòng **chọn kho nhận**." |
| 3 | Kho chuyển đi và kho nhận giống nhau | "Kho chuyển đi và kho nhận phải khác nhau" | "**Kho chuyển đi và kho nhận phải khác nhau**. Vui lòng **chọn lại kho nhận**." |
| 4 | Số lượng chuyển kho không hợp lệ | "Số lượng luân chuyển kho không hợp lệ" | "**Số lượng chuyển kho phải lớn hơn 0 và không vượt quá tồn kho ở kho chuyển đi**." (xác nhận điều kiện chặn qua bài CSKH `docs/cai-tien-toast-kho/Danh sách lỗi Sản phẩm và Kho.md` STT 90) |
| 5 | Sản phẩm là đơn vị chuyển đổi — không cho chuyển kho | "Sản phẩm {0}({1}) là đơn vị tính chuyển đổi, không được phép luân chuyển kho" | "Không thể chuyển kho {0} theo đơn vị {1} do **chỉ chuyển kho được theo đơn vị tính gốc**. Vui lòng **chọn lại sản phẩm theo đơn vị tính gốc**." (xác nhận hướng xử lý qua bài CSKH STT 86 — sau khi chuyển theo ĐVT gốc, tồn các ĐVT chuyển đổi tự cập nhật theo quy đổi) |
| 6 | Sản phẩm vượt tồn kho chuyển | "Sản phẩm {0} vượt quá số lượng tồn kho" | "Sản phẩm **{0} không đủ tồn ở kho chuyển đi**. Vui lòng **giảm số lượng**." |
| 7 | Lô không đủ tồn kho chuyển | "Sản phẩm [{0} - {1}]: Số lô [{2}] không đủ số lượng tồn kho" | "Sản phẩm {0} - {1}, **lô {2} không đủ tồn kho**. Vui lòng **chọn lô khác**." |

FR-05 — Xoá phiếu nhập/xuất/chuyển kho
--------------------------------------

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- |
| 1 | Id phiếu để trống | "Id chứng từ nhập/xuất kho không được để trống" | "Không thể xoá phiếu. Vui lòng **tải lại trang và chọn lại phiếu**." |
| 2 | Phiếu không tồn tại | "Không tìm thấy chứng từ nhập/xuất kho có id={0}" (lộ id) | "**Phiếu không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 3 | Phiếu điều chỉnh tồn do hệ thống sinh | "Không được xoá phiếu điều chỉnh tồn kho do hệ thống sinh" | Dùng chung câu với FR-03 STT 11. |
| 4 | Phiếu sinh từ cân bằng kiểm kê | "Không được xoá phiếu nhập/xuất do cân bằng kiểm kê sinh ra" | **Nâng cấp thành Popup có 2 nút hành động** (xem khối mẫu cuối mục FR-05). |
| 5 | Phiếu đã đồng bộ Dược Quốc gia | "Phiếu đã được đồng bộ lên Cơ sở dữ liệu Dược Quốc gia thành công nên không thể thực hiện xóa" | Dùng chung câu với FR-03 STT 13. |
| 6 | Xoá phiếu thành công | "Xóa đơn nhập/xuất hàng thành công" | Dùng chung câu với FR-03 STT 16. |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-05)

**STT 4 (và FR-02 STT 43, FR-03 STT 12) — Sửa/xoá phiếu nhập/xuất được sinh tự động từ cân bằng kiểm kê**

* Tiêu đề: "Thông báo"
* Nội dung: "Không thể sửa hoặc xoá phiếu do **phiếu được tạo từ kiểm kê**. Để điều chỉnh tồn kho, vui lòng **tạo phiếu kiểm kê mới**."
* Nút hành động: **"Tạo phiếu kiểm kê mới"** (mở màn tạo nháp kiểm kê — FR-08 — cho đúng kho của phiếu này)
* Nút phụ: "Xem phiếu kiểm kê gốc" (mở phiếu kiểm kê đã sinh ra phiếu nhập/xuất này)

*(Khối này là bản duy nhất cho tính năng Kiểm kê — trước đây bị ghi trùng thêm một lần ở `docs/cai-tien-toast-san-pham/de-xuat-toast-popup-san-pham.md` FR-16 STT 11 & 12 với nội dung gần như giống hệt; đã gộp về đây, bên Sản phẩm chỉ còn trỏ sang. **Cần xác nhận** "tạo phiếu kiểm kê mới" đúng là cách nghiệp vụ dùng để điều chỉnh lại tồn; nút phụ cần Dev trả thêm mã phiếu kiểm kê gốc.)*

FR-06 — Import phiếu nhập/xuất kho từ Excel
-------------------------------------------

*(STT 7–61 là lỗi theo dòng — hiển thị cạnh từng dòng trong file kết quả, nên giữ dạng nhãn ngắn, không in đậm, không "Vui lòng".)*

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- |
| 1 | File không đúng định dạng | "Tệp không hợp lệ" | "**File không đúng mẫu**. Vui lòng **tải file mẫu** để nhập." (dùng chung câu với trang Sản phẩm FR-13 STT 3) |
| 2 | File có tham chiếu ngoài | "File Excel có tham chiếu ngoài" | **Nâng cấp thành Popup** (xem khối mẫu cuối mục FR-06) — hướng dẫn sửa file dài, toast không đọc kịp. |
| 3 | File không đúng template phiên bản mới | "Vui lòng tải tệp mẫu phiên bản mới nhất!" | **Nâng cấp thành Popup có nút hành động** (xem khối mẫu cuối mục FR-06). |
| 4 | Đang có tiến trình import khác | "Bạn đang có tiến trình khác đang chạy. Vui lòng thử lại sau" | "**Một file khác đang được nhập**. Vui lòng **thử lại sau ít phút**." |
| 5 | Không lưu được phiếu nào | "Không lưu được phiếu nào từ file Excel" | "**Không có phiếu nào được lưu**. Vui lòng **xem cột báo lỗi** trong file." |
| 6 | Danh sách không hợp lệ | "Danh sách không hợp lệ" | "**File có dòng không hợp lệ**. Vui lòng **xem cột báo lỗi** trong file." |
| 7 | Số chứng từ trống | "Số chứng từ trống" | "Số chứng từ trống" (giữ nguyên câu gốc) |
| 8 | Số chứng từ không hợp lệ | "Số chứng từ không hợp lệ" | "Số chứng từ không hợp lệ" **[cần Dev bổ sung lý do cụ thể]** |
| 9 | Số chứng từ vượt 18 ký tự | "Số chứng từ tối đa 18 ký tự" | "Số chứng từ tối đa 18 ký tự" (giữ nguyên câu gốc) |
| 10 | Số chứng từ trùng | "Số chứng từ đã tồn tại" | "Số chứng từ đã tồn tại" (giữ nguyên câu gốc) |
| 11 | Ngày chứng từ trống | "Ngày chứng từ trống" | "Ngày chứng từ trống" (giữ nguyên câu gốc) |
| 12 | Ngày chứng từ không hợp lệ | "Ngày chứng từ không hợp lệ" | "Ngày chứng từ không hợp lệ" **[cần Dev bổ sung lý do cụ thể]** |
| 13 | Ngày chứng từ nhỏ hơn ngày khởi tạo kho sản phẩm | "Ngày chứng từ không được nhỏ hơn ngày của phiếu khởi tạo kho sản phẩm" | "Ngày chứng từ không được trước ngày khởi tạo kho của sản phẩm" |
| 14 | Dữ liệu không khớp dòng thông tin chung | "Dữ liệu không khớp với dòng Thông tin chung" | "Thông tin không khớp với dòng Thông tin chung của cùng số chứng từ" |
| 15 | Mã khách hàng không tồn tại | "Mã khách hàng không tồn tại" | "Mã khách hàng không tồn tại" (giữ nguyên câu gốc) |
| 16 | Khách hàng không tồn tại | "Khách hàng không tồn tại" | "Khách hàng không tồn tại" (giữ nguyên câu gốc) |
| 17 | Mã khách hàng trống | "Mã khách hàng trống" | "Mã khách hàng trống" (giữ nguyên câu gốc) |
| 18 | Chiết khấu không hợp lệ | "Chiết khấu không hợp lệ" | "Chiết khấu không hợp lệ" (giữ nguyên câu gốc) |
| 19 | Chiết khấu phiếu lớn hơn tổng tiền + chi phí | "Chiết khấu phiếu không được lớn hơn tổng tiền hàng và chi phí" | "Chiết khấu phiếu không được lớn hơn tổng tiền hàng và chi phí" (giữ nguyên câu) |
| 20 | Chi phí phát sinh không hợp lệ | "Chi phí phát sinh không hợp lệ" | "Chi phí phát sinh không hợp lệ" (giữ nguyên câu gốc) |
| 21 | Định dạng giảm giá không đúng | "Cột định dạng giảm giá không đúng" | "Cột kiểu giảm giá chỉ nhận % hoặc số tiền" **[cần xác nhận các giá trị hợp lệ]** |
| 22 | Giảm giá % chỉ cho 1 giá trị | "Cột giảm giá chỉ được phép nhập một giá trị" | "Cột giảm giá chỉ được phép nhập một giá trị" (giữ nguyên câu gốc) |
| 23 | Giảm giá âm | "Giảm giá không được phép nhỏ hơn 0" | "Giảm giá không được phép nhỏ hơn 0" (giữ nguyên câu gốc) |
| 24 | Giảm giá % vượt 100% | "Giảm giá (%) không được phép vượt quá 100%" | "Giảm giá (%) không được phép vượt quá 100%" (giữ nguyên câu gốc) |
| 25 | Giảm giá lớn hơn thành tiền | "Giảm giá không được phép lớn hơn thành tiền" | "Giảm giá không được phép lớn hơn thành tiền" (giữ nguyên câu gốc) |
| 26 | Định dạng số không đúng | "Định dạng số không đúng" | "Ô này chỉ được nhập số" |
| 27 | Tên sản phẩm trống | "Tên sản phẩm trống" | "Tên sản phẩm trống" (giữ nguyên câu gốc) |
| 28 | Mã hàng không hợp lệ | "Mã hàng không hợp lệ" | "Mã sản phẩm không hợp lệ" (đổi "Mã hàng" → "Mã sản phẩm") |
| 29 | Mã hàng trống | "Mã hàng trống" | "Mã sản phẩm trống" (đổi "Mã hàng" → "Mã sản phẩm") |
| 30 | Sản phẩm và đơn vị tính không khớp | "Sản phẩm và Đơn vị tính không khớp" | "Sản phẩm và đơn vị tính không khớp" (giữ nguyên câu gốc) |
| 31 | Sản phẩm chưa bật theo dõi tồn kho | "Sản phẩm chưa bật theo dõi tồn kho" | "Sản phẩm chưa bật theo dõi tồn kho" (giữ nguyên câu) |
| 32 | Sản phẩm không hợp lệ | "Sản phẩm không hợp lệ" | "Sản phẩm không hợp lệ" **[cần Dev bổ sung lý do cụ thể]** |
| 33 | Không thể nhập kho sản phẩm sản xuất | "Không thể nhập kho sản phẩm sản xuất" | "Sản phẩm sản xuất phải nhập kho qua phiếu sản xuất" (dùng chung câu với trang Sản phẩm FR-13 STT 39) |
| 34 | Đơn vị tính không hợp lệ | "Đơn vị tính không hợp lệ" | "Đơn vị tính không hợp lệ" (giữ nguyên câu gốc) |
| 35 | Sản phẩm không có trong kho | "Sản phẩm không có trong kho" | "Sản phẩm không có trong kho" (giữ nguyên câu gốc) |
| 36 | Sản phẩm đã ngừng kinh doanh | "Sản phẩm đã ngừng kinh doanh" | "Sản phẩm đã ngừng kinh doanh" (giữ nguyên câu) |
| 37 | Số lượng trống | "Số lượng trống" | "Số lượng trống" (giữ nguyên câu gốc) |
| 38 | Số lượng không hợp lệ | "Số lượng không hợp lệ" | "Số lượng không hợp lệ" (giữ nguyên câu gốc) |
| 39 | Số lượng vượt tồn kho (xuất kho) | "Số lượng vượt quá số lượng tồn kho" | "Số lượng vượt quá số lượng tồn kho" (giữ nguyên câu) |
| 40 | Vượt quá số lượng cho phép | "Vượt quá số lượng cho phép" | "Số lượng vượt quá mức cho phép" **[cần Dev bổ sung giới hạn cụ thể vào câu]** |
| 41 | Đơn giá trống | "Đơn giá trống" | "Đơn giá trống" (giữ nguyên câu gốc) |
| 42 | Đơn giá không hợp lệ | "Đơn giá không hợp lệ" | "Đơn giá không hợp lệ" (giữ nguyên câu gốc) |
| 43 | Thuế suất không hợp lệ | "Vui lòng chọn mức thuế suất hợp lệ trong danh sách" | "Vui lòng chọn mức thuế suất hợp lệ trong danh sách" (giữ nguyên câu gốc) |
| 44 | Định dạng thuế suất không hợp lệ | "Định dạng thuế suất không hợp lệ" | "Thuế suất không đúng, cần chọn theo danh sách trong file mẫu" |
| 45 | Thành tiền trống | "Thành tiền trống" | "Thành tiền trống" (giữ nguyên câu gốc) |
| 46 | Thành tiền không hợp lệ | "Thành tiền không hợp lệ" | "Thành tiền không hợp lệ" (giữ nguyên câu gốc) |
| 47 | Mã lô trống (sản phẩm theo dõi lô) | "Mã lô không để trống với sản phẩm theo dõi Số lô" | "Mã lô không được để trống với sản phẩm quản lý lô" |
| 48 | Lượng hàng lô trống | "Lượng hàng không để trống với sản phẩm theo dõi Số lô" | "Số lượng theo lô không được để trống với sản phẩm quản lý lô" |
| 49 | Mã lô không tồn tại | "Mã lô hàng không tồn tại" | "Mã lô hàng không tồn tại" (giữ nguyên câu gốc) |
| 50 | Lô đã hết hạn | "Không thể nhập kho vào lô đã hết hạn" | "Không thể nhập kho vào lô đã hết hạn" (giữ nguyên câu) |
| 51 | Lô hàng không hợp lệ | "Lô hàng không hợp lệ" | "Lô hàng không hợp lệ" (giữ nguyên câu gốc) |
| 52 | Ngày sản xuất không hợp lệ | "Ngày sản xuất không hợp lệ" | "Ngày sản xuất không hợp lệ" (giữ nguyên câu gốc) |
| 53 | Hạn sử dụng không hợp lệ | "Hạn sử dụng không hợp lệ" | "Hạn sử dụng không hợp lệ" (giữ nguyên câu gốc) |
| 54 | Nguồn tiền không còn hoạt động | "Nguồn tiền '{0}' không còn hoạt động" | "Nguồn tiền '{0}' không còn hoạt động" (giữ nguyên câu gốc) |
| 55 | Nguồn tiền chưa tồn tại | "Nguồn tiền '{0}' chưa tồn tại trong hệ thống" | "Nguồn tiền '{0}' chưa tồn tại trong hệ thống" (giữ nguyên câu gốc) |
| 56 | Hình thức thanh toán Điểm hoặc Thẻ | "Không được import đơn hàng với hình thức thanh toán là Điểm hoặc Thẻ khách hàng" | "Phiếu nhập từ file không được thanh toán bằng Điểm hoặc Thẻ khách hàng" (sửa "đơn hàng" → "phiếu") |
| 57 | Sản phẩm có quản lý lô — không được cập nhật tồn kho | "Sản phẩm có quản lý lô không được phép cập nhật số lượng tồn kho" | "Sản phẩm có quản lý lô không được phép cập nhật số lượng tồn kho" (giữ nguyên câu gốc) |
| 58 | Kho hàng không tồn tại trong chi nhánh | "Kho hàng không tồn tại trong chi nhánh này" | "Kho hàng không tồn tại trong chi nhánh này" (giữ nguyên câu gốc) |
| 59 | Mã kho không tồn tại | "Mã kho không tồn tại trong chi nhánh này" | "Mã kho không tồn tại trong chi nhánh này" (giữ nguyên câu) |
| 60 | Không tìm thấy kho mặc định | "Không tìm thấy kho mặc định của chi nhánh" | "Chi nhánh chưa có kho mặc định, cần nhập mã kho trên dòng" |
| 61 | Không thể import thành phẩm chứa NVL theo dõi lô | "Không thể import thành phẩm chứa nguyên vật liệu theo dõi số lô" | "Thành phẩm có nguyên vật liệu quản lý lô không hỗ trợ nhập từ file" |
| 62 | Validate file thành công | "Kiểm tra tệp thành công" | "**Kiểm tra file thành công**." |
| 63 | Lưu phiếu thành công | "Tạo mới thành công!" | "**Nhập phiếu từ file thành công**." |
| 64 | Dữ liệu đang xử lý (async) | "Dữ liệu đang được xử lý" | "**Hệ thống đang xử lý file**. Vui lòng **đợi trong giây lát**." |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-06)

**STT 3 — File đang dùng mẫu cũ**

Câu hiện tại đã yêu cầu "tải tệp mẫu phiên bản mới nhất" nhưng không có đường tắt — người dùng phải tự đi tìm nút tải mẫu.

* Tiêu đề: "Thông báo"
* Nội dung: "Không thể nhập file do **file đang dùng mẫu cũ**. Vui lòng **tải file mẫu mới và chép dữ liệu sang file đó**."
* Nút hành động: **"Tải file mẫu mới"** (tải đúng mẫu phiếu nhập/xuất kho hiện hành)
* Nút phụ: "Đóng"

**STT 2 — File lấy số liệu từ một file Excel khác**

Cách sửa gồm 3 bước thao tác trên Excel, toast không đủ chỗ và không đọc kịp.

* Tiêu đề: "Thông báo"
* Nội dung: "Không thể nhập file do **file đang lấy số liệu từ file Excel khác**. Vui lòng **dán lại các ô dạng \"Chỉ giá trị\"**."
* Hướng dẫn ngắn (hiện ngay dưới nội dung): "1. Chọn các ô có công thức, bấm Sao chép. 2. Bấm chuột phải, chọn Dán đặc biệt → Chỉ giá trị. 3. Lưu file và nhập lại."
* Nút hành động: **"Chọn file khác"** (mở lại hộp chọn file để nhập file đã sửa)
* Nút phụ: "Đóng"

FR-07 — Import phiếu nhập kho từ XML
------------------------------------

*(STT 3–17 là lỗi theo dòng — không in đậm, không "Vui lòng".)*

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- |
| 1 | File không đúng định dạng | "File không đúng định dạng" | "**File không phải hoá đơn điện tử XML**. Vui lòng **chọn đúng file hoá đơn**." |
| 2 | Không thể xử lý file XML | "Không thể xử lý file XML" | "Không thể đọc file hoá đơn XML. Vui lòng **chọn file hoá đơn khác**." |
| 3 | Số chứng từ trống hoặc trùng | "Số chứng từ không được để trống hoặc trùng lặp" | "Số chứng từ trống hoặc trùng với phiếu khác" |
| 4 | Ngày không hợp lệ hoặc sai format | "Ngày không hợp lệ hoặc sai định dạng (dd/MM/yyyy)" | "Ngày phải theo dạng ngày/tháng/năm (vd 05/12/2026)" |
| 5 | Không có nhà cung cấp (thực chất là cảnh báo) | "Không có nhà cung cấp. Mặc định là khách lẻ, bạn có thể thay đổi" | "Chưa có nhà cung cấp, hệ thống tạm dùng khách lẻ" (đề nghị chuyển loại từ "Lỗi" sang "Cảnh báo" vì vẫn cho tiếp tục) |
| 6 | Tên sản phẩm trống | "Tên sản phẩm không được bỏ trống" | "Tên sản phẩm không được để trống" |
| 7 | Sản phẩm không còn hoạt động | "Sản phẩm không còn trong trạng thái hoạt động" | "Sản phẩm đã ngừng kinh doanh" (thống nhất với FR-06 STT 36) |
| 8 | Đơn vị tính không hợp lệ | "Đơn vị tính của sản phẩm không hợp lệ" | "Đơn vị tính của sản phẩm không hợp lệ" (giữ nguyên câu gốc) |
| 9 | Sản phẩm chưa có số lô/hạn dùng (khi bắt buộc) | "Sản phẩm chưa có số lô hạn dùng" | "Sản phẩm quản lý lô nhưng chưa có số lô, hạn dùng" |
| 10 | Sản phẩm không bật theo dõi tồn kho | "Sản phẩm không bật theo dõi tồn kho" | "Sản phẩm chưa bật theo dõi tồn kho" (thống nhất với FR-06 STT 31) |
| 11 | Sản phẩm không sử dụng lô | "Sản phẩm không sử dụng lô" | "Sản phẩm không quản lý lô, cần bỏ thông tin lô" |
| 12 | Số lô/hạn dùng không khớp hệ thống | "Số lô hạn dùng không khớp với số lô hạn dùng của hệ thống" | "Số lô hoặc hạn dùng không khớp với hệ thống" |
| 13 | Lô của sản phẩm không hợp lệ | "Lô của sản phẩm không hợp lệ" | "Lô của sản phẩm không hợp lệ" (giữ nguyên câu gốc) |
| 14 | Lô không tồn tại trong kho | "Lô không tồn tại trong kho" | "Lô không tồn tại trong kho" (giữ nguyên câu gốc) |
| 15 | Sản phẩm không tồn tại trong hệ thống | "Sản phẩm không tồn tại trong hệ thống" | "Sản phẩm không tồn tại trong hệ thống" (giữ nguyên câu gốc) |
| 16 | Đơn vị tính không tồn tại | "Đơn vị tính không tồn tại trong hệ thống" | "Đơn vị tính không tồn tại trong hệ thống" (giữ nguyên câu gốc) |
| 17 | Dữ liệu số vượt giới hạn (15 số nguyên, 6 thập phân) | "Yêu cầu maxlength = 15 số nguyên và 6 chữ số thập phân" (thuật ngữ kỹ thuật) | "Số nhập tối đa 15 chữ số trước và 6 chữ số sau dấu phẩy" |

FR-08 — Kiểm kê kho
-------------------

| STT | Thao tác | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Tạo nháp | Truyền id khi tạo mới | "Tạo mới phiếu kiểm kê không được truyền id" (câu kỹ thuật) | "Không thể tạo phiếu kiểm kê. Vui lòng **tải lại trang và tạo mới**." (dùng chung câu với trang Sản phẩm FR-16 STT 3) |
| 2 | Tạo nháp | Công ty để trống | "Công ty của phiếu kiểm kê không được để trống" | "Không thể tạo phiếu do **hết phiên đăng nhập**. Vui lòng **đăng nhập lại**." |
| 3 | Tạo nháp | Kho để trống | "Kho kiểm kê không được để trống" | "**Kho kiểm kê** không được để trống." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 4 | Tạo nháp | Kho không tồn tại hoặc ngừng hoạt động | "Kho kiểm kê không tồn tại hoặc đã ngừng hoạt động" | "Kho kiểm kê **đã ngừng hoạt động hoặc bị xoá**. Vui lòng **chọn kho khác**." |
| 5 | Tạo nháp | Ngày kiểm kê để trống | "Ngày kiểm kê không được để trống" | "**Ngày kiểm kê** không được để trống." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 6 | Tạo nháp | Ngày kiểm kê > ngày hiện tại | "Ngày kiểm kê không được lớn hơn ngày hiện tại" | "**Ngày kiểm kê không được sau ngày hiện tại**." |
| 7 | Tạo/Sửa | Ghi chú vượt 500 ký tự | "Ghi chú phiếu kiểm kê tối đa 500 ký tự" | "**Ghi chú phiếu kiểm kê tối đa 500 ký tự**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 8 | Tạo/Sửa | Phiếu không có sản phẩm nào | "Phiếu kiểm kê phải có ít nhất một sản phẩm" | "**Phiếu kiểm kê phải có ít nhất một sản phẩm**." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 9 | Tạo/Sửa | Sản phẩm kiểm kê để trống | "Sản phẩm kiểm kê không được để trống" | "**Sản phẩm kiểm kê** không được để trống." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 10 | Tạo/Sửa | Đơn vị tính sản phẩm để trống | "Đơn vị tính sản phẩm kiểm kê không được để trống" | "**Đơn vị tính** sản phẩm kiểm kê không được để trống." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 11 | Tạo/Sửa | Sản phẩm kiểm kê bị trùng | "Sản phẩm kiểm kê bị trùng" | "**Có sản phẩm bị trùng trong phiếu**. Vui lòng **xoá dòng bị trùng**." |
| 12 | Tạo/Sửa | Sản phẩm kiểm kê không hợp lệ | "Sản phẩm kiểm kê không hợp lệ" | "**Có sản phẩm không thể kiểm kê**. Vui lòng **xoá dòng đó khỏi phiếu**." **[cần xác nhận điều kiện chặn]** |
| 13 | Tạo/Sửa | Mã, tên sản phẩm hoặc lý do vượt độ dài | "Mã, tên sản phẩm hoặc lý do kiểm kê vượt quá độ dài cho phép" | "**Lý do kiểm kê quá dài**. Vui lòng **rút gọn lý do**." **[cần Dev bổ sung giới hạn ký tự; mã/tên sản phẩm do hệ thống điền nên người dùng chỉ sửa được lý do]** |
| 14 | Tạo/Sửa | Không sinh được mã phiếu không trùng | "Không sinh được mã phiếu kiểm kê không trùng, vui lòng thử lại" | "Lưu phiếu không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 15 | Sửa | Id phiếu để trống | "Id phiếu kiểm kê không được để trống" | "Không thể lưu phiếu kiểm kê. Vui lòng **tải lại trang và mở lại phiếu**." |
| 16 | Sửa | Phiếu không tồn tại | "Phiếu kiểm kê không tồn tại" | "**Phiếu kiểm kê không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 17 | Sửa | Phiếu đã được xử lý (cân bằng rồi) | "Phiếu kiểm kê đã được xử lý, không thể thao tác" | "Không thể sửa hoặc xoá phiếu do **phiếu kiểm kê đã được cân bằng**." |
| 18 | Tra cứu | Từ ngày > đến ngày | "Từ ngày không được lớn hơn đến ngày" | "**\"Từ ngày\" không được sau \"Đến ngày\"**." |
| 19 | Cân bằng | Phiếu chưa có sản phẩm nào được kiểm | "Phiếu kiểm kê chưa có sản phẩm nào được kiểm" | "Không thể cân bằng phiếu do **chưa nhập số lượng thực tế**." |
| 20 | Cân bằng | Đang cân bằng (request khác chạy trước) | "Phiếu kiểm kê đang được cân bằng" | "**Phiếu đang được cân bằng**. Vui lòng **đợi trong giây lát**." |
| 21 | Cân bằng | Chi tiết phiếu thay đổi trong lúc cân bằng | "Chi tiết phiếu kiểm kê đã thay đổi trong lúc cân bằng, vui lòng thử lại" | **Nâng cấp thành Popup có 2 nút hành động** (xem khối mẫu cuối mục FR-08). |
| 22 | Cân bằng | Tồn kho thay đổi trong lúc cân bằng | "Tồn kho đã thay đổi trong lúc cân bằng, vui lòng thử lại" | **Nâng cấp thành Popup có 2 nút hành động** (xem khối mẫu cuối mục FR-08) — cùng khối với STT 21. |
| 23 | In phiếu | Không tìm thấy mẫu in | "Không tìm thấy mẫu in" | "**Không tìm thấy mẫu in phiếu kiểm kê**. Vui lòng **liên hệ tổng đài**." |
| 24 | In phiếu | Mẫu in thiếu phần dòng sản phẩm | "Mẫu in phiếu kiểm kê thiếu phần dòng sản phẩm" | "**Mẫu in thiếu danh sách sản phẩm**. Vui lòng **liên hệ tổng đài**." |
| 25 | Tạo nháp | Tạo phiếu kiểm kê thành công | "Tạo mới thành công!" | "**Tạo phiếu kiểm kê thành công**." |
| 26 | Sửa | Cập nhật phiếu kiểm kê | "Cập nhật thành công!" | "**Cập nhật phiếu kiểm kê thành công**." |

### Đề xuất nâng cấp Toast → Popup có lựa chọn hành động (FR-08)

**STT 21 & 22 — Chi tiết phiếu hoặc tồn kho thay đổi trong lúc cân bằng**

Câu hiện tại chỉ yêu cầu "thử lại", nhưng nếu cân bằng lại ngay với số tồn cũ trên màn hình thì chênh lệch có thể không còn đúng. Người dùng cần xem số liệu mới trước khi quyết định.

* Tiêu đề: "Thông báo"
* Nội dung: "Không thể cân bằng phiếu do **số liệu phiếu hoặc tồn kho vừa thay đổi**. Vui lòng **tải lại phiếu** để xem số liệu mới."
* Nút hành động: **"Tải lại phiếu"** (lấy số tồn hệ thống mới nhất để đối chiếu lại chênh lệch)
* Nút phụ: "Cân bằng lại" (cân bằng ngay với số hiện tại)

*(**Cần xác nhận** có nên chỉ giữ nút "Tải lại phiếu" để buộc người dùng xem lại chênh lệch trước khi cân bằng, tránh cân bằng sai.)*

FR-09 — Quản lý lô hàng (P1)
----------------------------

| STT | Thao tác | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- | --- |
| 1 | Thêm lô | Id công ty trống | "Id công ty không được bỏ trống" | "Không thể lưu lô hàng do **hết phiên đăng nhập**. Vui lòng **đăng nhập lại**." |
| 2 | Thêm lô | Số lô để trống | "Số lô không được để trống" | "**Số lô** không được để trống." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 3 | Thêm lô | Số lô vượt 50 ký tự | "Số lô không được vượt quá 50 ký tự" | "**Số lô không được vượt quá 50 ký tự**." |
| 4 | Thêm lô | Số lô đã tồn tại | "Thông tin lô hàng đã tồn tại trong hệ thống" | "**Số lô đã tồn tại trên hệ thống**. Vui lòng **nhập số lô khác**." (cùng ý với trang Sản phẩm FR-08 STT 3) |
| 5 | Thêm lô | Hạn sử dụng để trống | "Hạn sử dụng không được để trống" | "**Hạn sử dụng** không được để trống." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 6 | Thêm lô | Ngày sản xuất > hạn sử dụng | "Ngày sản xuất không được vượt quá hạn sử dụng" | "**Ngày sản xuất không được sau hạn sử dụng**." |
| 7 | Thêm lô | Thời gian cảnh báo để trống | "Thời gian cảnh báo không được để trống" | "**Thời gian cảnh báo** không được để trống." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 8 | Thêm lô | Thời gian cảnh báo âm | "Thời gian cảnh báo không được âm" | "**Thời gian cảnh báo không được âm**." |
| 9 | Thêm lô | Đơn vị thời gian cảnh báo để trống | "Đơn vị thời gian cảnh báo không được để trống" | "**Đơn vị thời gian cảnh báo** không được để trống." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 10 | Thêm lô | Đơn vị cảnh báo ngoài khoảng [1,3] | "Đơn vị thời gian cảnh báo phải nằm trong khoảng [1,3]" (giá trị kỹ thuật) | "Vui lòng **chọn đơn vị cảnh báo là Ngày, Tháng hoặc Năm**." (câu gốc lộ giá trị kỹ thuật [1,3]; dùng chung câu với trang Sản phẩm FR-08 STT 17) |
| 11 | Thêm lô | Thời gian cảnh báo vượt 36000 ngày | "Thời gian cảnh báo không được vượt quá 36000 ngày" | "**Thời gian cảnh báo không được vượt quá 36000 ngày**." |
| 12 | Thêm lô | Thời gian cảnh báo vượt 1200 tháng | "Thời gian cảnh báo không được vượt quá 1200 tháng" | "**Thời gian cảnh báo không được vượt quá 1200 tháng**." |
| 13 | Thêm lô | Thời gian cảnh báo vượt 100 năm | "Thời gian cảnh báo không được vượt quá 100 năm" | "**Thời gian cảnh báo không được vượt quá 100 năm**." |
| 14 | Thêm lô | Tạo lô thành công | "Tạo mới thành công!" | "**Tạo lô hàng thành công**." |
| 15 | Sửa lô | Lô không tìm thấy | "Không tìm thấy lô/số" | "**Lô hàng không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 16 | Sửa lô | Số lô không tồn tại | "Số lô không tồn tại" | Dùng chung câu với STT 15 (đề nghị Dev hợp nhất 2 mã). |
| 17 | Sửa lô | Cập nhật lô thành công | "Cập nhật thành công!" | "**Cập nhật lô hàng thành công**." |
| 18 | Xoá lô | Lô đã phát sinh giao dịch | "Số lô đã phát sinh giao dịch, không được xóa" | "Không thể xoá lô hàng do **lô đã được nhập, xuất hoặc bán**." |
| 19 | Xoá lô | Lô không tìm thấy | "Không tìm thấy lô/số" | Dùng chung câu với STT 15. |
| 20 | Xoá lô | Xoá lô thành công | "Xóa lô thành công" | "**Xoá lô hàng thành công**." |
| 21 | Xoá lô | Lô không hợp lệ | "Lô không hợp lệ" | "Không thể xoá lô hàng này. Vui lòng **tải lại trang**." **[cần Dev bổ sung lý do cụ thể]** |

FR-10 — Bật theo dõi tồn kho
----------------------------

*(Thống nhất câu với trang Sản phẩm FR-01 cho các mã `PRODUCT_ENABLE_TRACKING_*`.)*

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- |
| 1 | Id sản phẩm để trống | "Id sản phẩm không được để trống" | "Không thể bật tồn kho. Vui lòng **tải lại trang và mở lại sản phẩm**." |
| 2 | ID công ty để trống | "ID công ty không được để trống" | "Không thể bật tồn kho do **hết phiên đăng nhập**. Vui lòng **đăng nhập lại**." |
| 3 | Sản phẩm không tìm thấy | "Không tìm thấy thông tin sản phẩm" | "**Sản phẩm không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 4 | Sản phẩm đã bật theo dõi tồn kho | "Sản phẩm này đã bật theo dõi tồn kho" | "**Sản phẩm đã bật theo dõi tồn kho**." (dùng chung câu với trang Sản phẩm) |
| 5 | Sản phẩm chưa bật theo dõi tồn kho | "Sản phẩm này chưa bật theo dõi tồn kho" | "**Sản phẩm chưa bật theo dõi tồn kho**." (dùng chung câu với trang Sản phẩm) |
| 6 | Sản phẩm có đơn vị chuyển đổi — không bật được | "Không bật tồn kho với sản phẩm có đơn vị tính chuyển đổi" | "Không thể bật tồn kho cho **sản phẩm có đơn vị tính chuyển đổi**." |
| 7 | Số lượng tồn kho để trống | "Số lượng tồn kho không được để trống" | "**Số lượng tồn kho** không được để trống." |
| 8 | Giá nhập để trống | "Giá nhập không được để trống" | "**Giá nhập** không được để trống." (giữ nguyên câu gốc, chỉ thêm in đậm) |
| 9 | Số lượng âm | "Số lượng không được âm" | "**Số lượng tồn không được âm**." |
| 10 | Theo dõi tồn kho để trống (câu toast sai nhãn) | "Theo dõi **đơn hàng** không được để trống" | "Vui lòng **chọn trạng thái theo dõi tồn kho**." |
| 11 | Sản phẩm đã bật tồn kho — không chuyển trạng thái | "Sản phẩm đã bật theo dõi tồn kho không được phép chuyển trạng thái" | "Không thể tắt theo dõi tồn kho **sau khi đã bật**." |
| 12 | Bật tồn kho thành công | "Cập nhật thông tin sản phẩm thành công" | "**Bật theo dõi tồn kho thành công**." |

FR-11 — Tính giá vốn (COGS)
---------------------------

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- |
| 1 | Danh sách sản phẩm rỗng | "Danh sách sản phẩm không được rỗng." | "Vui lòng **chọn sản phẩm** để tính giá vốn." |
| 2 | Không có dữ liệu xử lý | "Không có dữ liệu được xử lý" | "**Không có số liệu để tính giá vốn** trong kỳ đã chọn." (đề nghị chuyển loại từ "Lỗi" sang "Thông báo") |
| 3 | Lỗi hệ thống | "Lỗi hệ thống" | "Tính giá vốn không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 4 | Tính giá vốn thành công | "Tính giá xuất kho thành công" | "**Tính giá vốn thành công**." (thống nhất thuật ngữ với tên chức năng) |

FR-12 — Ghép kho EasyBooks
--------------------------

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- |
| 1 | Mã công ty không hợp lệ | "Mã công ty phải lớn hơn 0" (câu kỹ thuật) | "Không thể ghép kho do **hết phiên đăng nhập**. Vui lòng **đăng nhập lại**." |
| 2 | Thiếu mã công ty | "Thiếu mã công ty" | Dùng chung câu với STT 1. |
| 3 | Không có kho EasyBooks nào đang hoạt động | "Không có kho EasyBooks nào đang hoạt động" | "**EasyBooks chưa có kho đang hoạt động**. Vui lòng **tạo kho trên EasyBooks**." |
| 4 | Kho EasyBooks không có khoá liên kết | "Kho EasyBooks không có khoá liên kết" | "**Kho EasyBooks chưa được kết nối với EasyPOS**. Vui lòng **liên hệ tổng đài**." |
| 5 | Kho EasyBooks không có mã kho | "Kho EasyBooks không có mã kho" | "**Kho EasyBooks chưa có mã kho**. Vui lòng **thêm mã kho trên EasyBooks**." |
| 6 | Danh sách ghép kho không hợp lệ | "Danh sách ghép kho không hợp lệ {0}" | "**Có cặp kho ghép không hợp lệ**: {0}. Vui lòng **chọn lại kho để ghép**." |
| 7 | Không tìm thấy kho EB theo mã | "Không tìm thấy kho EasyBooks có mã {0}" | "**Kho EasyBooks {0} không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 8 | Có kho EB chưa được ghép | "Chưa ghép các kho EasyBooks {0}" | "**Còn kho EasyBooks {0} chưa được ghép**. Vui lòng **ghép đủ các kho**." |
| 9 | Không sinh được mã kho mới | "Không sinh được mã kho không trùng" | "Ghép kho không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." |
| 10 | Lấy danh sách ghép kho | "Lấy danh sách ghép kho thành công" | **Đề xuất BỎ toast** — đây chỉ là thao tác tải dữ liệu khi mở màn, hiện toast thành công gây nhiễu. |
| 11 | Ghép kho thành công | "Ghép kho thành công" | "**Ghép kho thành công**." |

FR-13 — Quản lý Serial/IMEI trong kho
-------------------------------------

*(Thống nhất câu với trang Sản phẩm FR-09.)*

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- |
| 1 | Serial/IMEI không hợp lệ (ký tự đặc biệt) | "Serial/IMEI {0} không hợp lệ" | "**IMEI/Serial {0} chứa ký tự không hợp lệ** (@, #, %)." |
| 2 | Serial/IMEI trùng trong cùng request | "Serial/IMEI {0} bị trùng lặp trong yêu cầu" | "**IMEI/Serial {0} bị nhập trùng**. Vui lòng **xoá số bị trùng**." |
| 3 | Serial/IMEI đã tồn tại trong hệ thống | "Đã tồn tại Serial/IMEI" | "**IMEI/Serial đã tồn tại trên hệ thống**. Vui lòng **kiểm tra số vừa nhập**." |
| 4 | Số lượng serial vượt quá số lượng nhập được | "Số lượng Serial/IMEI của sản phẩm {0} vượt quá số lượng có thể nhập" | "Sản phẩm **{0} có số IMEI/Serial vượt quá số lượng**. Vui lòng **xoá bớt IMEI/Serial**." |
| 5 | Phải chọn kho khi nhập serial | "Phải chọn kho khi nhập IMEI/Serial" | "Vui lòng **chọn kho** trước khi nhập IMEI/Serial." |
| 6 | Số lượng ≤ 0 khi nhập serial | "Số lượng phải lớn hơn 0 khi nhập IMEI/Serial" | "**Số lượng phải lớn hơn 0** khi nhập IMEI/Serial." (giữ nguyên câu, chỉ thêm in đậm) |
| 7 | Serial vượt quá tồn kho | "Số IMEI/Serial vượt quá số lượng tồn của kho" | "**Số IMEI/Serial vượt quá số lượng tồn kho**. Vui lòng **xoá bớt IMEI/Serial**." |
| 8 | Serial trùng trong cùng kho | "IMEI/Serial bị trùng trong cùng kho" | "**IMEI/Serial đã tồn tại trong kho**. Vui lòng **kiểm tra số vừa nhập**." |
| 9 | Serial trùng giữa các kho | "IMEI/Serial bị trùng giữa các kho" | "**IMEI/Serial đang thuộc kho khác**. Vui lòng **kiểm tra số vừa nhập**." (dùng chung câu với trang Sản phẩm FR-09 STT 11) |
| 10 | Serial đã tồn tại trong hệ thống | "IMEI/Serial đã tồn tại trong hệ thống" | Dùng chung câu với STT 3 (đề nghị Dev hợp nhất 2 mã). |
| 11 | Serial đã bán — không bán lại | "Mã serial/imei {0} đã bán không thể bán lại" | "**IMEI/Serial {0} đã được bán**. Vui lòng **chọn IMEI/Serial khác**." |
| 12 | Số lượng IMEI phải đúng bằng tồn kho | "Số lượng IMEI nhập vào phải đúng bằng số lượng tồn kho" | "**Số IMEI/Serial phải bằng số lượng tồn kho**." |
| 13 | Serial không tồn tại trong hệ thống | "IMEI/Serial {0} không tồn tại trong hệ thống" | "**IMEI/Serial {0} không tồn tại trên hệ thống**. Vui lòng **kiểm tra số vừa nhập**." |
| 14 | Serial đã bán — không xoá | "Mã serial/imei {0} đã bán không thể xóa" | "Không thể xoá IMEI/Serial {0} do **đã được bán**." |
| 15 | Có sản phẩm thiếu serial/IMEI | "Có sản phẩm thiếu Serial/IMEI" | "**Có sản phẩm chưa nhập đủ IMEI/Serial**. Vui lòng **bổ sung IMEI/Serial**." **[nên trả thêm tên sản phẩm thiếu]** |

FR-14 — Đổi ngày khởi tạo kho
-----------------------------

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
| --- | --- | --- | --- |
| 1 | Sản phẩm đã có phiếu nhập/xuất kho sau ngày khởi tạo mới | "Sản phẩm {0} có phiếu nhập/xuất kho ({1}) lớn hơn ngày khởi tạo. Vui lòng chọn ngày khởi tạo nhỏ hơn" | "**{0} đã có phiếu ngày {1}**. Vui lòng **chọn ngày khởi tạo trước {1}**." |
| 2 | Sản phẩm không tìm thấy | "Không tìm thấy thông tin sản phẩm" | "**Sản phẩm không tồn tại hoặc đã bị xoá**. Vui lòng **tải lại trang**." |
| 3 | Sản phẩm đã phát sinh phiếu khác phiếu khởi tạo (Thông báo) | "Sản phẩm đã phát sinh phiếu nhập/xuất kho khác phiếu khởi tạo" | "**Sản phẩm đã có phiếu nhập/xuất khác**. Ngày khởi tạo **phải trước các phiếu đó**." |
| 4 | Sản phẩm chưa phát sinh phiếu khác (Thông báo) | "Sản phẩm chưa phát sinh phiếu nhập/xuất kho khác phiếu khởi tạo" | **Đề xuất BỎ toast** — đây là trạng thái bình thường (cho phép đổi ngày), chỉ cần mở ô chọn ngày, không cần báo. |

---

Kết quả rà soát
---------------

* **Số dòng bảng:** 284 (khớp SRS). Câu toast (không tính lỗi dòng import): toàn bộ câu (kể cả lỗi dòng import) **trung bình 10,2 chữ, dài nhất 15 chữ**, dài nhất 15 chữ.
* **Toast thành công:** 17 câu, dài nhất 7 chữ.
* **Đã kiểm tra tự động:** không còn mẫu "Chưa … được", "Hãy", "bạn", dấu chấm than, khẩu ngữ ("rồi", "chưa xong", "không còn", "bị sai"…) hay thuật ngữ kỹ thuật (id, định dạng, đồng bộ, CSDL) trong cột đề xuất và nội dung popup; in đậm tối đa 2 cụm/câu; lỗi dòng import không in đậm, không "Vui lòng"; nội dung popup ≤25 chữ, nhãn nút ≤5 chữ.

**Từ/cụm đã thay chính:**

| Từ/cụm cũ | Thay bằng |
| --- | --- |
| "Chưa lưu/xoá/tạo… được" | "Không thể lưu/xoá/tạo [đối tượng]" hoặc "[Việc] không thành công" |
| "Chưa nhập/chọn [trường]" (thiếu dữ liệu bắt buộc) | "Vui lòng nhập/chọn [trường]"; lỗi dòng import: "[Trường] là bắt buộc" |
| "Id công ty không được bỏ trống" | "Không thể lưu [đối tượng] do hết phiên đăng nhập. Vui lòng đăng nhập lại." |
| "Id … không được để trống" (khi sửa) | "Không thể lưu [đối tượng]. Vui lòng tải lại trang và mở lại [đối tượng]." |
| "còn đơn hàng đang xử lý" | "Không thể [việc] [đối tượng] do còn đơn hàng chưa hoàn thành." |
| "Không tìm thấy … / … không tồn tại" | "[Đối tượng] không tồn tại hoặc đã bị xoá. Vui lòng tải lại trang." |
| "… đã tồn tại" | "… đã tồn tại trên hệ thống" |
| "tối đa N ký tự", "vượt quá độ dài cho phép" | "không được vượt quá N ký tự" |
| "định dạng", "sai định dạng", "dd/MM/yyyy" | "đúng mẫu", "theo dạng ngày/tháng/năm (vd 05/12/2026)", "chỉ được nhập số" |
| "đã đồng bộ lên CSDL Dược Quốc gia" | "đã gửi lên hệ thống Dược Quốc gia" |
| "lớn hơn / nhỏ hơn ngày …" | "sau / trước ngày …" |
| "báo kỹ thuật", "liên hệ CSKH", "Lỗi hệ thống" | "Hệ thống đang gặp sự cố. Vui lòng thử lại hoặc liên hệ tổng đài." |
| "Tạo mới thành công!", "Cập nhật thành công!" | "[Việc] [đối tượng] thành công." (không dấu chấm than) |
| "tham chiếu ngoài", "maxlength", "[1,3]" | mô tả theo thao tác người dùng thấy (popup hướng dẫn "Chỉ giá trị", "15 chữ số trước dấu phẩy", "Ngày, Tháng hoặc Năm") |
| "bổ sung lô hàng", "mã hàng", "kho luân chuyển" | "chọn lô hàng", "mã sản phẩm", "kho nhận" |
