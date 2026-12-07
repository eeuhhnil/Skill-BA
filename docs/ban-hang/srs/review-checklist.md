# Review Checklist — SRS Nghiệp vụ Bán hàng

**Tài liệu được rà soát:** `docs/ban-hang/srs/srs.md` (1270 dòng, status: draft, 8 FR)
**Checklist áp dụng:** `.claude/skills/srs/assets/srs-checklist.md` + 4 yêu cầu bổ sung từ PO (không nhãn FE:/BE:, toast giữ nguyên văn, không đoạn lặp, format bảng).
**Ghi chú phạm vi:** Tài liệu được tổng hợp từ 6 tài liệu nghiệp vụ/kỹ thuật nội bộ (rà code), không phải brief/wireframe/Figma gốc. Theo yêu cầu, mục 4.x.1 (bảng UI, nhiều chỗ chỉ là khung `[ASSUMPTION]`) và mục 5 (Luồng ảnh hưởng, chỉ là quan sát sơ bộ) là **giới hạn đã biết và được chấp nhận** — các mục này được chấm "Đạt (có điều kiện)" miễn là được flag đúng, không bị trừ điểm nặng.

**Kết luận chung: CẦN SỬA trước khi chuyển Dev — không phải vì nội dung nghiệp vụ sai, mà vì một lỗi tham chiếu hệ thống (đánh số Open Questions sai gần như 100%) và một khoảng trống truy vết (BR không được tham chiếu bằng mã từ luồng) lặp lại xuyên suốt cả 8 FR.**

---

## A. Cấu trúc

1. Đủ mục: Lịch sử thay đổi · Tài liệu liên quan · 1. Tổng quan (1.1–1.4) · 2. Yêu cầu người dùng · 3. Danh sách chức năng · 4. Chi tiết chức năng (4.1–4.8) · 5. Luồng ảnh hưởng — **Đạt**. Ngoài ra mỗi FR có thêm mục 4.x.4 "Danh mục đầy đủ Toast/Popup" (biến thể có chủ đích, nêu rõ trong Lịch sử thay đổi — "trọng tâm là liệt kê đầy đủ toast"). Đây là bổ sung hợp lý, không phải lỗi cấu trúc, áp dụng nhất quán cho cả 8 FR.
2. Lịch sử thay đổi có dòng cho lần sửa hiện tại (ngày, vị trí "Toàn bộ", người viết "BA", mô tả) — **Đạt**.
3. Tài liệu liên quan dẫn tới 6 file `docs/ban-hang/*.html` — đã xác minh cả 6 file đều tồn tại trong repo và mở được — **Đạt (có điều kiện)**: đây không phải brief/wireframe/Figma gốc, điều này đã được nêu rõ ngay dưới bảng ("Lưu ý về nguồn đầu vào"), đúng theo giới hạn đã biết.

## B. Tổng quan

4. 1.1 nêu mục đích (chuẩn hoá tài liệu, liệt kê đầy đủ toast) và kết quả mong muốn (phục vụ kiểm thử/đối chiếu khiếu nại) rõ ràng; đối tượng chỉ được nhắc lướt ("cho Dev/QA") thay vì nêu đầy đủ như mục 1.2 — **Đạt (nhẹ)**, không cần sửa vì 1.2 đã bổ sung đầy đủ đối tượng ngay sau đó.
5. 1.3 nêu đủ 8 loại hình kinh doanh (dẫn chi tiết sang FR-02) và nền tảng (Web, có gắn `[ASSUMPTION]` vì nguồn chưa xác nhận khác biệt Mobile) — **Đạt**.
6. 1.4 là flowchart mermaid chỉ có tên FR và nhánh rẽ, không chứa field/button — **Đạt**.

## C. Truy vết

7. Mục 2: mỗi US-01..07 đọc được thành "Là [Vai trò], tôi muốn [Mong muốn] để [Mục đích]" — **Đạt**.
8. Mỗi US được ít nhất 1 FR phục vụ (US-01/02→FR-01,02; US-03→FR-05,06; US-04→FR-07; US-05→FR-03,04; US-06→FR-08; US-07→toàn bộ mục 4.x.4); không có FR mồ côi — **Đạt**.
9. Mỗi FR ở mục 3 có đúng 1 mục 4.x cùng mã/tên (FR-01→4.1 … FR-08→4.8), không thiếu không thừa — **Đạt**.
10. Mã ổn định, không trùng, không nhảy số — đã kiểm tra toàn bộ 203 mã BR bằng script, tất cả liên tục đúng dải đã công bố: 01-001..050 (50), 02-001..053 (53), 03-001..009 (9), 04-001..016 (16), 05-001..021 (21), 06-001..013 (13), 07-001..026 (26), 08-001..015 (15) — **Đạt**, không trùng, không nhảy số.
11. Độ ưu tiên mục 3 chỉ dùng P1/P2/P3 — **Đạt**.

   **12 (bổ sung ngoài checklist gốc, do PO yêu cầu đặc biệt chú ý — truy vết BR):** Dùng script đếm số lần xuất hiện của từng mã BR trong toàn văn bản. Kết quả: **184/188 mã BR (~98%) chỉ xuất hiện đúng 1 lần — tức là chỉ được định nghĩa trong bảng BR, không hề được một luồng xử lý hay bảng UI nào trích dẫn lại bằng mã** (ví dụ "(BR-ban-hang-0x-xxx)"). Chỉ có 4 mã được tham chiếu chéo đúng cách: BR-06-001 (dòng 918), BR-06-009 (dòng 946), BR-06-010 và BR-06-011 (dòng 909) — toàn bộ nằm trong FR-06; 7 FR còn lại (01,02,03,04,05,07,08) **không có bất kỳ BR nào được luồng trích dẫn lại bằng mã**. Về bản chất nội dung nghiệp vụ của BR vẫn có mặt trong luồng (ở dạng diễn giải lại bằng lời), nhưng đây chính là điều mục D.18/E.19 của checklist cấm ("không lặp lại nội dung, chỉ tham chiếu bằng mã") và là hình thức "BR mồ côi" theo nghĩa truy vết kỹ thuật (câu hỏi gốc của PO). **→ Chưa đạt, mức độ: lặp lại toàn bộ 7/8 FR, nhưng không che giấu thông tin** (nội dung BR vẫn tìm thấy được qua mô tả văn xuôi trong luồng, chỉ thiếu liên kết mã số hai chiều).

## D. Mô tả màn hình (4.x.1)

12. Trường nhập liệu nêu max length/format/kiểu dữ liệu: chỉ đầy đủ ở "Phụ lục — Ràng buộc trường" của FR-01 (4.1.2); các FR khác không có bảng ràng buộc trường vì không có Figma — đã gắn `[ASSUMPTION]` rõ ràng ở đầu mỗi mục — **Đạt (có điều kiện, theo giới hạn đã biết)**.
13. Dropdown/combobox: hầu hết không nêu được nguồn dữ liệu/giá trị mặc định cụ thể (vd "Phương thức hoàn tiền / nguồn tiền hoàn" ở FR-05 STT5) — cùng lý do thiếu Figma, đã gắn `[ASSUMPTION]` — **Đạt (có điều kiện)**.
14. Trường bắt buộc/không bắt buộc: có đánh dấu rải rác qua ghi chú văn xuôi (không có cột riêng "Bắt buộc") — **Đạt (có điều kiện)**, chấp nhận do giới hạn nguồn.
15. Link Figma/ảnh màn hình: **không có** ở toàn bộ 8 FR — đã được khai báo tường minh ngay đầu mỗi mục 4.x.1 và trong "Lưu ý về nguồn đầu vào" ở đầu tài liệu — **Đạt (có điều kiện, theo giới hạn đã biết)**, không cần sửa.

   **Nhận xét phụ (không phải lỗi, chỉ là quan sát nhất quán):** Định dạng mục 4.x.1 không đồng nhất giữa các FR — FR-01/04/05/06/07/08 dùng bảng STT/Thành phần/Tên trường-nút/Ghi chú; FR-02 dùng danh sách gạch đầu dòng theo loại hình; FR-03 chỉ có 2 câu văn xuôi, không có bảng/danh sách nào. Vì tất cả đều đã gắn `[ASSUMPTION]` nên không vi phạm nội dung, nhưng nếu có thể nên thống nhất một kiểu trình bày (khuyến nghị, không bắt buộc sửa).

## E. Luồng xử lý (4.x.2)

16. Mục đích UC + Điều kiện kích hoạt có đủ ở cả 8 FR — **Đạt**.
17. Main flow là happy case, bước đánh số liên tục (1,2,3…) — **Đạt** (FR-04, FR-08 dùng "Chặng 1/2/3" lồng trong bước đánh số, vẫn rõ ràng).
18. Main flow không liệt kê lại các trường UI đã có trong bảng UI — **Đạt** phần lớn; tuy nhiên Main flow mô tả rất chi tiết nội dung nghiệp vụ mà lẽ ra nên để ở mục BR rồi trích dẫn mã lại (xem mục C.12 ở trên) — đây là cùng một vấn đề, lặp lại ở góc độ luồng thay vì góc độ UI.
19. **BR chỉ được tham chiếu bằng mã trong luồng, không chép lại nội dung — Chưa đạt, lặp lại ở 7/8 FR.** Xem chi tiết mục C.12. Ví dụ cụ thể: Main flow FR-01 bước 6 mô tả lại gần như nguyên văn nội dung của BR-ban-hang-01-007 (chạy tuần tự, dừng ở kiểm tra đầu tiên thất bại) nhưng không có ngoặc "(BR-ban-hang-01-007)" đi kèm.
20. Alternative flow đánh số theo bước gốc (A1, A2… hoặc 1a,2a theo loại hình ở FR-02) và đều là trường hợp hợp lệ, không lẫn lỗi — **Đạt**.
21. Exception flow có thông báo hiển thị nguyên văn (trong ngoặc kép) hoặc ghi rõ "(nguồn không nêu câu toast cụ thể — mã lỗi XXX)" khi không có — **Đạt**, cách xử lý minh bạch, không giả định bừa nội dung toast.
22. Phân biệt FE/BE khi phản hồi liên quan tới kiểm tra quyền/dữ liệu: tài liệu không tách nhãn FE:/BE: ở bất kỳ đâu (xem mục riêng bên dưới theo yêu cầu PO) — **Không áp dụng theo yêu cầu PO** (PO yêu cầu ngược lại: cấm nhãn FE:/BE:, xem phần "Yêu cầu đặc biệt của PO").

   **23 (bổ sung — lỗi phát hiện độc lập, không nằm trong checklist gốc nhưng ảnh hưởng truy vết luồng):** Toàn bộ các câu "(xem Open questions #NN)" trong luồng xử lý **đánh số sai** so với file thực tế `docs/ban-hang/srs/open-questions.md`. Tài liệu `srs.md` đánh số cục bộ theo thứ tự trong từng mục FR của `open-questions.md`, nhưng ghi như thể đó là số thứ tự toàn cục (1–68) của file. Đã đối chiếu từng trường hợp:
   | Trích dẫn trong srs.md | Dòng | Số đúng trong open-questions.md | Nội dung khớp |
   | :---- | :---- | :---- | :---- |
   | "Open questions #02" | 683, 744 | **#14** | "Chặng 1 báo thành công nhưng Chặng 2 lỗi, quy trình kẹt vĩnh viễn" |
   | "Open questions #11" | 688 | **#23** | "Đơn cũ bị huỷ trong khoảng chờ… đơn mới trỏ tới đơn đã huỷ" |
   | "Open questions #09" | 694 | **#21** | "IMEI: Chặng 1 không kiểm tra IMEI…; Thay thế về 0 không xoá IMEI/lô/liệu trình" |
   | "Open questions #05" | 707 | **#17** | "Liệu trình/vận đơn GoShip bị đổi ngoài transaction chính" |
   | "Open questions số 4, 5" | 909 | **#40, #41** | Bộ lọc Khu vực / Nhóm hàng lỗi kỹ thuật |
   | "Open questions số 3" | 942, 959 | **#39** | "Hoá đơn nháp bị xoá nhưng đơn không xoá, phải bấm Xoá lần hai" |

   Đây là lỗi 100% số lần xuất hiện (7/7 trích dẫn số cụ thể đều sai số toàn cục) — nếu không sửa, người đọc (Dev/QA/PO) bấm tìm "Open questions #02" trong file thật sẽ lạc sang câu hỏi hoàn toàn khác (ví dụ #2 thật là về máy tính tiền CQT ở FR-01, không liên quan gì Chặng 2 của FR-04). **Cần sửa: đổi toàn bộ các số cục bộ thành số toàn cục đúng của open-questions.md, hoặc đổi cách trích dẫn open-questions.md sang đánh số lại theo từng mục FR (ví dụ "FR-04 #2") để khớp cách trích dẫn hiện tại trong srs.md.**

## F. Quy tắc nghiệp vụ (4.x.3)

24. Mỗi BR được tham chiếu ít nhất 1 lần trong luồng hoặc UI — **Chưa đạt** (trùng với mục C.12/E.19 — chỉ 4/188 BR có tham chiếu chéo bằng mã); không phát hiện mã BR được tham chiếu mà không định nghĩa (không có BR "ảo").
25. BR viết thành quy tắc kiểm chứng được (có điều kiện + kết quả), không mơ hồ — **Đạt**, hầu hết BR viết rõ ràng, nhiều BR còn tự gắn `[ASSUMPTION]` khi nguồn không chắc chắn (ví dụ BR-ban-hang-01-038, 02-008) — cách làm tốt, minh bạch độ tin cậy.

## G. Luồng ảnh hưởng (5)

26. Mục 5 chỉ là quan sát sơ bộ (liệt kê 6 phân hệ: Kho, Công nợ/thẻ/điểm, HĐĐT, Bếp, Vận đơn, Báo cáo), có khuyến nghị chạy `impact-analysis` riêng — đúng như giới hạn đã biết và được chấp nhận — **Đạt (có điều kiện)**, không cần chấm điểm trừ.

## H. Nhất quán

27. Tên trạng thái đơn (Chưa hoàn thành (0), Đã hoàn thành (1), Đã huỷ (2), Bị trả (3), Trả hàng (4), Bị thay thế (5), Thay thế (6), Đã gộp (7), Đã tách (8)) — đã kiểm bằng script, dùng nhất quán đúng tên + đúng số thứ tự xuyên suốt FR-03/04/05/07/08 — **Đạt**.
28. Tên nút/màn hình: phần lớn nhất quán ("Thanh toán", "Lưu đơn", "Huỷ đơn", "Gộp đơn", "Tách đơn", "Huỷ gộp", "Huỷ tách", "Ghép phòng", "Trả hàng", "Huỷ phiếu trả", "Đổi hàng"). Phát hiện 1 khác biệt nhỏ: tên màn hình viết hoa không nhất quán — "Màn Bán hàng" (viết hoa, dùng ở mục 3 và tiêu đề FR) so với "màn bán hàng" / "màn thanh toán" (viết thường, dùng trong 4.1.1 dòng 1) — khác biệt về case, không gây hiểu nhầm nhưng nên thống nhất — **Đạt (nhẹ, khuyến nghị sửa chính tả hoa/thường)**.
29. Không mâu thuẫn với SRS cũ đã chốt — đây là SRS mới hoàn toàn cho nghiệp vụ Bán hàng, không có bản chốt trước đó để đối chiếu — **Không áp dụng**.
30. `[ASSUMPTION]`/câu hỏi mở chưa có người chịu trách nhiệm: tài liệu đang ở `status: draft` (không phải `final`) nên theo đúng checklist mục này **không áp dụng** ở giai đoạn này; ghi nhận thêm là mọi câu hỏi mở trong `open-questions.md` đều đã gán "Người trả lời" cụ thể (PO/Dev/QA/UX…), cho thấy đã có chủ đích theo dõi trách nhiệm — tốt, chuẩn bị sẵn cho khi chuyển `final`.

---

## Yêu cầu đặc biệt của PO (ngoài checklist gốc công ty)

### 1. Không nhãn "FE:"/"BE:" ở cột Phản hồi hệ thống
Đã rà toàn bộ các bảng Luồng xử lý (regex `FE:|BE:` và `\bFE\b|\bBE\b`) trong tất cả 8 FR. **Không phát hiện vi phạm.** Vài chỗ có nhắc tới chữ "FE"/"backend" trong lời văn (ví dụ dòng 1007, 1018, 1080, 1089 ở FR-07 — "FE tự dựng đơn mới...", "xác nhận nằm hoàn toàn ở FE") nhưng đây là mô tả kiến trúc/ai làm gì (frontend tự dựng request vs backend chỉ đổi trạng thái), **không phải** nhãn gắn trước nội dung phản hồi hệ thống theo kiểu "FE: ... / BE: ...". Toàn bộ các ô "Phản hồi hệ thống" đều viết thành hành động thuần tuý. **Đạt.**

### 2. Toast/thông báo giữ nguyên văn trong ngoặc kép
Đối chiếu nội dung quote giữa bảng Exception flow (4.x.2) và bảng Danh mục Toast/Popup (4.x.4) của từng FR — mẫu kiểm FR-01 (73 dòng khớp), FR-02, FR-03 khớp 100% từng ký tự kể cả các lỗi chính tả cố ý giữ nguyên ("Mã cơ quan **thế** không tồn tại", thiếu `{0}` ở "Sản phẩm  bắt buộc phải bán cùng..."). Khi không có nguyên văn, tài liệu luôn ghi minh bạch "(nguồn không nêu câu toast cụ thể — mã lỗi XXX)" thay vì tự diễn giải — đúng tinh thần "giữ nguyên văn, không bịa". **Đạt.**

### 3. Không có đoạn lặp/trùng do lỗi ráp file
Đã kiểm tra toàn bộ danh sách heading (`grep '^#'`) — số thứ tự 4.1→4.8, mỗi FR có đúng 4 sub-mục .1–.4 liên tục, không có heading trùng số, không phát hiện đoạn văn bản lặp lại liền kề. **Đạt.**

### 4. Format bảng markdown
Đã chạy kiểm tra tự động: (a) so sánh số cột (`|` count) giữa các dòng liên tiếp trong mọi bảng — không phát hiện dòng lệch cột; (b) kiểm tra mọi dòng tiêu đề bảng đều có dòng phân cách `| :---- |` theo sau — không phát hiện thiếu. **Đạt.**

---

## Tổng hợp lỗi cần sửa (ưu tiên theo mức độ ảnh hưởng)

1. **[Nghiêm trọng nhất — sai số liên kết]** 7/7 trích dẫn "(xem Open questions #NN)" trong srs.md dùng số cục bộ theo từng FR thay vì số toàn cục thật của `open-questions.md`, khiến mọi liên kết trỏ sai câu hỏi. Cần sửa lại toàn bộ số hoặc đổi quy ước trích dẫn (mục E.23).
2. **[Hệ thống, lặp toàn tài liệu]** 184/188 mã BR (98%) không được bất kỳ bảng Luồng xử lý hay bảng UI nào trích dẫn lại bằng mã — nội dung BR bị diễn giải trùng lặp bằng lời trong Main/Alternative/Exception flow thay vì chỉ dẫn chiếu "(BR-xxx)". Vi phạm trực tiếp mục D.18 (checklist gốc, "không lặp lại nội dung") và F.23/24. Ảnh hưởng toàn bộ 7/8 FR (trừ FR-06 có 4 lần trích dẫn đúng cách) (mục C.12, F.24).
3. **[Nhỏ, không chặn]** Thiếu nhất quán định dạng mục "Màn hình chức năng" (4.x.1) giữa các FR: FR-01/04-08 dùng bảng STT, FR-02 dùng gạch đầu dòng, FR-03 chỉ có văn xuôi — nên thống nhất một kiểu trình bày khi có Figma thật (mục D.15 phụ).
4. **[Nhỏ, chính tả]** Tên màn hình "Màn Bán hàng" viết hoa không nhất quán với "màn bán hàng"/"màn thanh toán" viết thường ở 4.1.1 (mục H.28).

Các mục còn lại của checklist (cấu trúc, tổng quan, truy vết FR/US, mã BR không trùng/không nhảy số, trạng thái đơn nhất quán, toast nguyên văn, không nhãn FE:/BE:, không đoạn lặp, format bảng) đều **Đạt** hoặc **Đạt có điều kiện theo giới hạn đã biết** (thiếu Figma/impact-analysis — đã được tài liệu tự flag đúng, không cần sửa thêm).
