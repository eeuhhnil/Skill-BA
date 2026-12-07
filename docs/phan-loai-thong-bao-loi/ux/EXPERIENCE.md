---
status: draft
updated: 2026-12-03
source: "docs/phan-loai-thong-bao-loi/srs/srs.md (FR-01 đến FR-05, BR-001 đến BR-018); imports/chatbot-widget-posbot.html (component thật)"
---

# EXPERIENCE.md — Phân loại và hiển thị thông báo hệ thống (Lỗi / Cảnh báo / Thông báo)

## Foundation

Web desktop 1920×1080, khung "Trang quản lý" của EasyPOS (top bar + rail trái + page header). Áp dụng xuyên suốt 3 phân hệ TMĐT, Sản phẩm, Kho — mọi màn hình trong 3 phân hệ này đều có thể phát sinh 1 trong 3 Loại thông báo. DESIGN.md liền kề là tham chiếu thị giác (kế thừa toàn bộ system hiện có; Lỗi/Cảnh báo dùng đúng component thật "Thẻ thông báo góc màn hình" từ widget chatbot PosBot).

## Information Architecture

Đây không phải một màn hình riêng mà là một **lớp hành vi phủ lên mọi màn hình** của 3 phân hệ. Không có mục rail riêng. 3 "bề mặt" hiển thị:

1. **Thẻ thông báo Lỗi** — góc trên-phải màn hình, không chặn thao tác.
2. **Thẻ thông báo / Inline Cảnh báo** — cùng khung thẻ góc màn hình (3 nhóm) hoặc inline tại trường (nhóm nhập liệu).
3. **Toast Thông báo** — giữa-đáy màn hình, không chặn, tự tắt.

## Voice and Tone

- Message hiển thị luôn trả lời được: chuyện gì vừa xảy ra, và (nếu có) giờ phải làm gì — không dừng ở 1 câu mơ hồ kiểu "Có lỗi xảy ra".
- Không hiển thị nguyên văn tên trường/mã kỹ thuật tiếng Anh cho người dùng cuối (BR-phan-loai-thong-bao-loi-006) — kể cả khi tiêu đề ngắn, vẫn phải là câu tiếng Việt có nghĩa.
- Nút hành động đặt tên theo đúng việc sẽ xảy ra khi bấm ("Liên kết lại", không dùng "OK"/"Xác nhận" chung chung).
- "Hỏi trợ lý AI" luôn là nhãn cố định, không đổi theo ngữ cảnh — người dùng cần nhận ra ngay đây là lối thoát quen thuộc dù đang ở phân hệ nào.

## Component Patterns

### Thẻ thông báo Lỗi (FR-02)
Component thật `.pos-toast` trong widget PosBot — card góc trên-phải màn hình, nền trắng, viền trái 4px `error/500`, `radius-lg`, `shadow-lg`. Icon `alert-circle` màu đỏ (không bọc khung tròn) đặt đầu dòng tiêu đề. Tiêu đề = tên lỗi ngắn gọn bằng ngôn ngữ người dùng (không phải mã lỗi); mô tả tuỳ chọn. Đường kẻ đứt phân cách, rồi tới CTA "Hỏi trợ lý AI" (nền `blue/500`, icon `sparkles`, luôn hiển thị — BR-phan-loai-thong-bao-loi-007). Nút đóng (X) nhỏ góc trên-phải thẻ, đóng được bất cứ lúc nào (BR-phan-loai-thong-bao-loi-008) — **không có overlay/scrim**, người dùng vẫn thao tác được phần còn lại của màn hình.

### Thẻ thông báo Cảnh báo (FR-03, 3 nhóm không-inline)
Cùng khung `.pos-toast`, đổi viền trái + icon sang `warning/500` (màu vàng — suy ra, chưa có ví dụ thật, xem DESIGN.md ghi chú 1). Phần CTA đổi theo Nhóm xử lý:
- **Bị chặn do nghiệp vụ**: CTA "Hỏi trợ lý AI" giống hệt Thẻ Lỗi.
- **Cần hành động**: CTA đổi nhãn thành tên hành động cụ thể (vd "Liên kết lại", "Đăng nhập lại", "Đi tới cấu hình"), không có Hỏi AI.
- **Không có quyền / dữ liệu không còn / cần xác nhận / đã lưu có lưu ý**: CTA "Hỏi trợ lý AI" nếu mã được đánh dấu ở cột "Cần xử lý" (tab TMĐT gốc — PO xác nhận đây là căn cứ chính thức); không đánh dấu thì không có hàng CTA — chỉ icon + tiêu đề + mô tả + nút X.

### Cảnh báo inline (FR-03, nhóm Lỗi nhập liệu)
Input `{components.input}` state Error — viền `error/500`, icon `AlertCircle` cuối ô, dòng lỗi `Body/sm` `error/700` ngay dưới ô, cách 4px. Không dùng khung thẻ góc màn hình — tự biến mất khi người dùng sửa lại giá trị hợp lệ.

### Toast Thông báo (FR-04)
Toast `{components.toast}` tone Thành công (nền `success/500`, icon `CircleCheckBig` trắng), đặt giữa-đáy màn hình — khác vị trí và hình dạng với Thẻ thông báo Lỗi/Cảnh báo (không có viền trái, không có tiêu đề/mô tả tách riêng, không CTA). Tự tắt, không nút nào.

## State Patterns

| Bề mặt | Trạng thái |
|---|---|
| Thẻ thông báo Lỗi | Vừa xuất hiện (trượt vào + nhấp nháy nhẹ) · Đang hiển thị (không chặn) · Đang mở widget PosBot · Đóng (X) |
| Thẻ thông báo Cảnh báo — Bị chặn nghiệp vụ | Vừa xuất hiện · Đang hiển thị · Đang mở widget PosBot · Đóng (X) |
| Thẻ thông báo Cảnh báo — Cần hành động | Vừa xuất hiện · Đang hiển thị · Đã bấm hành động (điều hướng màn khác) · Đóng (X) mà không hành động |
| Thẻ thông báo Cảnh báo — nhóm còn lại | Vừa xuất hiện · Đang hiển thị · Đóng (X) |
| Cảnh báo inline | Ẩn (mặc định) · Hiện (trường đang sai) · Vừa sửa đúng (ẩn lại) |
| Toast Thông báo | Hiện (vừa xuất hiện) · Đang xếp chồng (2-3 toast) · Tự tắt |

## Interaction Primitives

- Thẻ thông báo Lỗi/Cảnh báo không chặn thao tác — người dùng có thể tiếp tục làm việc khác trong khi thẻ vẫn hiển thị ở góc màn hình; không có overlay (BR-phan-loai-thong-bao-loi-008).
- Nếu phát sinh nhiều thẻ Lỗi/Cảnh báo cùng lúc, xếp chồng tối đa 3 ở cùng góc trên-phải, cũ nhất tự ẩn khi vượt (BR-phan-loai-thong-bao-loi-015).
- Toast Thông báo xếp chồng tối đa 3 riêng ở giữa-đáy, mới nhất ở trên, cũ nhất tự ẩn khi vượt (BR-phan-loai-thong-bao-loi-016) — xếp chồng độc lập với nhóm thẻ góc trên-phải vì khác vị trí.
- Bấm "Hỏi trợ lý AI" không đóng thẻ gốc ngay — mở widget chatbot PosBot kèm ngữ cảnh; người dùng tự đóng thẻ gốc (nếu muốn) sau khi xong.
- Cảnh báo inline không chặn submit tại chỗ gõ — chỉ chặn khi người dùng thật sự bấm hành động cần dữ liệu đó (lưu/submit).

## Accessibility Floor

- Mọi thẻ thông báo luôn có tiêu đề dạng chữ — không dựa màu viền để phân biệt Lỗi/Cảnh báo (tránh phụ thuộc hoàn toàn vào màu cho người khó phân biệt màu đỏ/vàng).
- Nút "Hỏi trợ lý AI" và nút hành động luôn có nhãn chữ, không chỉ icon.
- Thẻ thông báo không chặn focus của trang nền — không được bẫy bàn phím (focus trap) vào thẻ vì đây là thành phần không-chặn, khác với modal.
- Cảnh báo inline: dòng lỗi dưới ô phải được đọc liền với ô input (không tách rời về mặt ngữ nghĩa cho screen reader).
- Toast tự tắt nhưng nội dung đủ để hiểu khi đọc lại sau (không chỉ "Thành công" trống nghĩa).

## Key Flows

**Lỗi — chị Hương, nhân viên vận hành TMĐT, đồng bộ đơn hàng từ Shopee cuối ngày.** Chị bấm "Đồng bộ đơn hàng" trên màn Sàn TMĐT. Hệ thống gọi API Shopee thất bại do lỗi hệ thống bên sàn. Một thẻ thông báo viền đỏ hiện ở góc trên-phải màn hình: "Không thể đồng bộ đơn hàng — Có lỗi hệ thống khi kết nối Shopee, vui lòng thử lại sau." Chị vẫn tiếp tục xử lý đơn khác trong lúc thẻ còn hiển thị, rồi bấm "Hỏi trợ lý AI" để hỏi xem có phải do mạng cửa hàng không — PosBot trả lời đây là lỗi tạm thời từ sàn, chị đóng thẻ, thử lại sau 10 phút. Khác với trước đây, chị không bị chặn màn hình chờ xử lý xong mới làm được việc khác, và cũng không phải gọi hỏi tổng đài vì không biết lỗi do mình hay do sàn.

**Cảnh báo (cần hành động) — chị Hà, nhân viên kho, xoá nhầm một sản phẩm đã ngừng bán.** Chị bấm "Xoá" trên màn Sản phẩm. Một thẻ thông báo viền vàng hiện ở góc màn hình: "Không thể xoá sản phẩm này — Sản phẩm đã phát sinh chứng từ nhập/xuất kho nên không thể xoá", kèm nút "Ẩn sản phẩm" thay vì nút "Hỏi trợ lý AI" — vì đã có sẵn một hướng xử lý cụ thể (BR-phan-loai-thong-bao-loi-011), không cần hỏi AI mới biết phải làm gì. Chị bấm thẳng vào đó, sản phẩm được ẩn khỏi danh sách bán mà không mất dữ liệu chứng từ cũ.

**Cảnh báo (bị chặn nghiệp vụ, cần Hỏi AI) — anh Tùng, chủ shop, phát hiện một đơn không huỷ được.** Anh bấm "Huỷ đơn" trên màn Đơn hàng. Một thẻ thông báo viền vàng hiện: "Không thể huỷ đơn hàng này — Đơn hàng đã được đơn vị vận chuyển xác nhận lấy hàng nên không thể huỷ trực tiếp trên hệ thống", kèm nút "Hỏi trợ lý AI" — vì cách xử lý trường hợp này cần nhiều bước/phức tạp hơn một thao tác đơn giản (có thể cần liên hệ đơn vị vận chuyển, kiểm tra trạng thái, hoặc chờ tuỳ tình huống), không gói gọn được thành một nút bấm-là-xong, nên cần PosBot giải thích thêm trước khi anh quyết định làm gì tiếp.

**Cảnh báo (nhập liệu) — bạn Mai, thu ngân, lập phiếu xuất kho.** Mai gõ số lượng xuất 150 cho một mặt hàng chỉ còn tồn 120. Ngay dưới ô Số lượng hiện dòng đỏ nhỏ: "Số lượng vượt quá tồn kho khả dụng (120)" — không có popup làm gián đoạn, Mai sửa lại thành 120, dòng cảnh báo biến mất ngay, không cần bấm gì thêm.

**Thông báo — bạn Phúc, nhân viên kho, đồng bộ tồn kho sản phẩm mới thêm.** Phúc bấm "Đồng bộ sản phẩm" trên Lazada. Một Toast xanh lá nhỏ hiện ở đáy màn hình "Đang đồng bộ sản phẩm, vui lòng thử lại sau nếu chưa thấy cập nhật" rồi tự biến mất sau vài giây — Phúc tiếp tục làm việc khác ngay, không bị chặn lại chờ xác nhận như trước (lúc trước thông báo này cũng có nút "Hỏi AI" dù chẳng có gì cần hỏi).

## Ghi chú phạm vi

Áp dụng cho 451 mã thông báo đã phân loại ở 3 tab TMĐT/Sản phẩm/Kho (xem SRS). Chưa phủ: màn hình quản trị cấu hình Loại/Nhóm xử lý (FR-01 — SRS đánh dấu chưa có yêu cầu UI, xem open-questions.md #5); cấu trúc response kỹ thuật giữa các domain (FR-05 — không có bề mặt UI).
