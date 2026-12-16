# Đối chiếu mô tả giao diện với Figma

Mục tiêu: phát hiện chỗ bảng UI (mục 4.x.1) và các thông báo trong SRS **viết lệch so với màn đã thiết kế trên Figma**. Đây là bước bắt buộc với mọi FR có bảng UI, không phải bước tuỳ chọn.

Bước này chỉ so **nội dung đặc tả** (trường, nhãn, control, nút, cột, trạng thái, thông báo). Không review màu, font, khoảng cách, căn lề — đó là việc của UX/UI.

## 1. Xác định màn chuẩn để so

Tìm link/node Figma theo thứ tự:
1. Link Figma BA đưa trong yêu cầu review.
2. Link/node ghi trong SRS (đầu mục 4.x.1, khung "Luồng màn hình", mục Tài liệu liên quan).
3. `docs/{feature}/ux/figma/figma-log.md` nếu có.

Quy tắc:
- Chỉ đối chiếu **bản Web**. Không so bản Mobile/Tablet trừ khi BA yêu cầu.
- Màn chuẩn là node được BA/SRS chỉ định. Ảnh chụp màn cũ, màn hiện hành dán trong SRS chỉ là minh hoạ, không dùng làm chuẩn so.
- Một FR có nhiều màn/trạng thái (danh sách, thêm mới, chi tiết, popup, màn rỗng) → so từng màn.
- Không tìm được link/node → hỏi BA một lần. Vẫn không có → ghi FR đó vào mục "Phần chưa thể đánh giá", **không** kết luận bảng UI đúng hay sai.

## 2. Đọc Figma

Dùng plugin **Reqwise Figma MCP** (`figma_status`, `figma_read`):
1. `figma_status` một lần mỗi phiên. `pluginConnected: false` → dừng phần đối chiếu, hướng dẫn BA mở file trên Figma Desktop → Plugins → Development → Reqwise Figma MCP rồi chạy lại. `null` → thử `figma_read` op `get_document_info`; chạy được là đã kết nối.
2. Link có `node-id=7814-182539` → nodeId `7814:182539`.
3. Lấy cấu trúc màn: `figma_read` op `get_design_context` (hoặc `get_node`) với nodeId của màn.
4. Lấy toàn bộ chữ trên màn: op `scan_text_nodes` với nodeId của màn — nhãn, placeholder, nút, tiêu đề cột, thông báo.
5. Cần nhìn loại control, dấu `*`, trạng thái disable → op `screenshot` của màn (scale nhỏ) để xác nhận bằng mắt.
6. Chưa biết node của màn → op `search_nodes` theo mã màn/tên màn, giới hạn trong node BA đưa.

Nhiều màn, nhiều FR → giao subagent đọc Figma và trả về danh sách trích (màn → trường → nhãn/control/bắt buộc/placeholder/giá trị), không đưa toàn bộ dữ liệu node về luồng chính.

## 3. Tiêu chí so khớp

So **hai chiều**: từ SRS sang Figma và từ Figma sang SRS.

| # | Tiêu chí | Cách so |
|---|---|---|
| 1 | Danh sách trường | Trường có trên Figma nhưng thiếu trong SRS; trường có trong SRS nhưng không có trên Figma |
| 2 | Tên nhãn | Đúng nguyên văn Figma: chính tả, dấu, viết hoa, từ ngữ |
| 3 | Thứ tự và nhóm | Thứ tự trường, nhóm/section, tab giống Figma |
| 4 | Loại control | Ô nhập, ô số, dropdown, ô tìm kiếm, checkbox, radio, toggle, chọn ngày, upload, Text chỉ đọc |
| 5 | Bắt buộc | Trường có dấu `*` trên Figma ↔ SRS ghi Bắt buộc |
| 6 | Placeholder, giá trị mặc định, đơn vị | Placeholder, giá trị điền sẵn, hậu tố (đ, %, cái) |
| 7 | Giá trị lựa chọn | Giá trị trong dropdown/radio/tab nếu Figma thể hiện |
| 8 | Nút và hành động | Tên nút, nút có/không có, trạng thái disable nếu Figma thể hiện |
| 9 | Bảng danh sách | Cột, thứ tự cột, hành động trên dòng, tổng/phân trang |
| 10 | Định dạng hiển thị | Ngày giờ, tiền, số lượng theo mẫu trên Figma |
| 11 | Trạng thái màn | Màn rỗng, lỗi validate, popup xác nhận, toast có trên Figma ↔ SRS có mô tả |
| 12 | Câu chữ thông báo | Thông báo/popup/toast trong SRS ↔ nguyên văn trên Figma |

**Figma không thể hiện được:** max length, ký tự cho phép, nguồn dữ liệu dropdown, quy tắc validate. Những thông tin này không so được → ghi `Figma không thể hiện`, **không** tính là lệch.

## 4. Quy ước SRS dự án — không báo nhầm

- Bảng UI **không có cột "Thành phần"** — không báo thiếu cột này.
- Trường chỉ đọc ghi loại là **"Text"** — khớp với nhãn/giá trị hiển thị tĩnh trên Figma.
- Cột dữ liệu ghi dạng `bảng.trường` — không phải lỗi, không so với Figma.
- Bảng UI chỉ mô tả **bản Web** — không báo thiếu mô tả App/Mobile.
- SRS **làm lại/cải tiến chỉ mô tả phần thay đổi** — trường giữ nguyên trên Figma mà SRS không nhắc **không** phải "Thiếu trong SRS". Chỉ báo khi trường đó mới/đổi trên Figma (so với màn hiện hành) hoặc liên quan tới hành vi FR đang mô tả. Không chắc → `Cần xác nhận`.
- Figma còn chữ mẫu ("Label", "Placeholder", lorem ipsum) hoặc màn chưa hoàn thiện → ghi `Figma chưa hoàn thiện`, không quy lỗi cho SRS.

## 5. Kết luận từng điểm

Mỗi dòng đối chiếu chọn một trạng thái:
- `Khớp`
- `Lệch` — cả hai có nhưng khác nhau.
- `Thiếu trong SRS` — Figma có, SRS không có.
- `Thừa so với Figma` — SRS có, Figma không có.
- `Figma không thể hiện` — không so được.
- `Cần xác nhận` — chưa đủ căn cứ (vd SRS cải tiến, không rõ trường có thuộc phạm vi thay đổi không).

Ai đúng:
- **Nhãn, tên trường, tên nút, tên cột:** theo quy ước skill `srs`, tên lấy đúng như Figma → lệch là **lỗi SRS**, hướng xử lý là sửa SRS theo Figma.
- **Hành vi/nghiệp vụ** (có/không có trường, bắt buộc hay không, loại control, giá trị lựa chọn, có nút hay không, câu thông báo): **không tự chọn bên đúng**. Ghi rõ "SRS ghi … / Figma thể hiện …", đưa vào câu hỏi xác nhận với UX/PO, sau khi chốt thì sửa bên còn lại.

Chỉ ghi vào báo cáo các dòng **không** `Khớp`. Cuối bảng ghi một dòng tổng: số màn đã so, số điểm khớp, số điểm lệch.

## 6. Gợi ý mức độ

Áp `severity.md`, đánh giá theo khả năng gây làm sai × hậu quả. Mức tham khảo:
- **P1:** thiếu/thừa trường nhập dữ liệu; lệch bắt buộc; lệch loại control làm đổi cách nhập (vd ô nhập ↔ dropdown); thiếu/thừa nút làm thay đổi hành động nghiệp vụ; thiếu cột chứa dữ liệu nghiệp vụ.
- **P2:** lệch nhãn làm đổi nghĩa; lệch thứ tự/nhóm; lệch placeholder, giá trị mặc định, định dạng hiển thị; lệch câu thông báo; thiếu mô tả trạng thái màn (rỗng, popup).
- **P3:** lệch chính tả, viết hoa, dấu câu không đổi nghĩa.

Lệch cùng một kiểu lặp ở nhiều trường (vd mọi nhãn đều viết hoa khác Figma) → gộp thành một finding, liệt kê các trường.
