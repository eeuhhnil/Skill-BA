---
status: draft
updated: 2026-12-02
source: "docs/phan-loai-thong-bao-loi/srs/srs.md (FR-01 đến FR-05, BR-001 đến BR-018)"
---

# EXPERIENCE.md — Phân loại và hiển thị thông báo hệ thống (Lỗi / Cảnh báo / Thông báo)

## Foundation

Web desktop 1920×1080, khung "Trang quản lý" của EasyPOS (top bar + rail trái + page header). Áp dụng xuyên suốt 3 phân hệ TMĐT, Sản phẩm, Kho — mọi màn hình trong 3 phân hệ này đều có thể phát sinh 1 trong 3 Loại thông báo. DESIGN.md liền kề là tham chiếu thị giác (kế thừa toàn bộ system hiện có, chỉ mở rộng Confirm dialog thêm biến thể "Hỏi AI").

## Information Architecture

Đây không phải một màn hình riêng mà là một **lớp hành vi phủ lên mọi màn hình** của 3 phân hệ. Không có mục rail riêng. 3 "bề mặt" hiển thị:

1. **Popup Lỗi** — Confirm dialog, chặn giữa màn hình.
2. **Popup/Inline Cảnh báo** — Confirm dialog (3 nhóm) hoặc inline tại trường (nhóm nhập liệu).
3. **Toast Thông báo** — góc/đáy màn hình, không chặn.

## Voice and Tone

- Message hiển thị luôn trả lời được: chuyện gì vừa xảy ra, và (nếu có) giờ phải làm gì — không dừng ở 1 câu mơ hồ kiểu "Có lỗi xảy ra".
- Không hiển thị nguyên văn tên trường/mã kỹ thuật tiếng Anh cho người dùng cuối (BR-phan-loai-thong-bao-loi-006) — kể cả khi tiêu đề ngắn, vẫn phải là câu tiếng Việt có nghĩa.
- Nút hành động đặt tên theo đúng việc sẽ xảy ra khi bấm ("Liên kết lại", không dùng "OK"/"Xác nhận" chung chung).
- "Hỏi AI" luôn là nhãn cố định, không đổi theo ngữ cảnh — người dùng cần nhận ra ngay đây là lối thoát quen thuộc dù đang ở phân hệ nào.

## Component Patterns

### Popup Lỗi (FR-02)
Confirm dialog `{components.modal}` 480, icon tròn 48 nền `error/50` + `AlertCircle` `error/500`. Tiêu đề = tên lỗi ngắn gọn bằng ngôn ngữ người dùng (không phải mã lỗi). Mô tả = nguyên nhân/hướng dẫn nếu có. Footer 2 nút: Secondary "Đóng" + Primary "Hỏi AI" (luôn cả 2, không có biến thể 1 nút — BR-phan-loai-thong-bao-loi-007).

### Popup Cảnh báo (FR-03, 3 nhóm không-inline)
Cùng khung Confirm dialog, icon tròn nền `warning/50` + `TriangleAlert` `warning/500`. Footer đổi theo Nhóm xử lý:
- **Bị chặn do nghiệp vụ**: Secondary "Đóng" + Primary "Hỏi AI".
- **Cần hành động**: Secondary "Để sau" + Primary = tên hành động cụ thể (vd "Liên kết lại", "Đăng nhập lại", "Đi tới cấu hình").
- **Không có quyền / dữ liệu không còn / cần xác nhận / đã lưu có lưu ý**: 1 nút full-width "Đã hiểu" (mẫu modal 1 nút sẵn có), không có Hỏi AI.

### Cảnh báo inline (FR-03, nhóm Lỗi nhập liệu)
Input `{components.input}` state Error — viền `error/500`, icon `AlertCircle` cuối ô, dòng lỗi `Body/sm` `error/700` ngay dưới ô, cách 4px. Không có icon tròn, không có nút — tự biến mất khi người dùng sửa lại giá trị hợp lệ.

### Toast Thông báo (FR-04)
Toast `{components.toast}` tone Thành công (nền `success/500`, icon `CircleCheckBig` trắng), đặt giữa-đáy màn hình. Không có nút nào (không Hỏi AI, không Đóng) — tự tắt.

## State Patterns

| Bề mặt | Trạng thái |
|---|---|
| Popup Lỗi | Hiện (chặn) · Đang mở khung Hỏi AI · Đóng |
| Popup Cảnh báo — Bị chặn nghiệp vụ | Hiện · Đang mở khung Hỏi AI · Đóng |
| Popup Cảnh báo — Cần hành động | Hiện · Đã bấm hành động (điều hướng màn khác) · Đóng (Để sau) |
| Popup Cảnh báo — nhóm còn lại | Hiện · Đã hiểu (đóng) |
| Cảnh báo inline | Ẩn (mặc định) · Hiện (trường đang sai) · Vừa sửa đúng (ẩn lại) |
| Toast Thông báo | Hiện (vừa xuất hiện) · Đang xếp chồng (2-3 toast) · Tự tắt |

## Interaction Primitives

- Tại 1 thời điểm chỉ 1 popup (Lỗi hoặc Cảnh báo) hiển thị; phát sinh thêm trong lúc đang có popup → xếp hàng, hiện ngay sau khi đóng popup hiện tại (BR-phan-loai-thong-bao-loi-015).
- Toast xếp chồng tối đa 3, mới nhất ở trên, cũ nhất tự ẩn khi vượt (BR-phan-loai-thong-bao-loi-016).
- Bấm "Hỏi AI" không đóng popup gốc ngay — mở khung hỏi AI (bên trong hoặc cạnh popup); người dùng đóng popup gốc sau khi xong.
- Cảnh báo inline không chặn submit tại chỗ gõ — chỉ chặn khi người dùng thật sự bấm hành động cần dữ liệu đó (lưu/submit).

## Accessibility Floor

- Mọi popup có icon tròn đi kèm luôn có tiêu đề dạng chữ — không dựa icon màu để phân biệt Lỗi/Cảnh báo (tránh phụ thuộc hoàn toàn vào màu cho người khó phân biệt màu đỏ/vàng).
- Nút "Hỏi AI" và nút hành động luôn có nhãn chữ, không chỉ icon.
- Cảnh báo inline: dòng lỗi dưới ô phải được đọc liền với ô input (không tách rời về mặt ngữ nghĩa cho screen reader).
- Toast tự tắt nhưng nội dung đủ để hiểu khi đọc lại sau (không chỉ "Thành công" trống nghĩa).

## Key Flows

**Lỗi — chị Hương, nhân viên vận hành TMĐT, đồng bộ đơn hàng từ Shopee cuối ngày.** Chị bấm "Đồng bộ đơn hàng" trên màn Sàn TMĐT. Hệ thống gọi API Shopee thất bại do lỗi hệ thống bên sàn. Một Popup đỏ hiện giữa màn hình: "Không thể đồng bộ đơn hàng — Có lỗi hệ thống khi kết nối Shopee, vui lòng thử lại sau." Chị bấm "Hỏi AI" để hỏi xem có phải do mạng cửa hàng không, AI trả lời đây là lỗi tạm thời từ sàn, chị đóng popup, thử lại sau 10 phút — khác với trước đây chị không biết lỗi này có phải do mình hay không, phải gọi hỏi tổng đài.

**Cảnh báo (cần hành động) — anh Tùng, chủ shop, phát hiện đơn Lazada ngừng đổ về.** Anh vào màn Sàn TMĐT, một Popup vàng đã chờ sẵn: "Liên kết với Lazada đã hết hạn — Vui lòng liên kết lại để tiếp tục đồng bộ đơn hàng và sản phẩm", kèm nút "Liên kết lại" nổi bật. Anh bấm thẳng vào đó, được đưa tới đúng màn cấu hình liên kết thay vì phải tự nhớ đường vào Cài đặt > Sàn TMĐT > Lazada như trước.

**Cảnh báo (nhập liệu) — bạn Mai, thu ngân, lập phiếu xuất kho.** Mai gõ số lượng xuất 150 cho một mặt hàng chỉ còn tồn 120. Ngay dưới ô Số lượng hiện dòng đỏ nhỏ: "Số lượng vượt quá tồn kho khả dụng (120)" — không có popup làm gián đoạn, Mai sửa lại thành 120, dòng cảnh báo biến mất ngay, không cần bấm gì thêm.

**Thông báo — bạn Phúc, nhân viên kho, đồng bộ tồn kho sản phẩm mới thêm.** Phúc bấm "Đồng bộ sản phẩm" trên Lazada. Một Toast xanh lá nhỏ hiện ở đáy màn hình "Đang đồng bộ sản phẩm, vui lòng thử lại sau nếu chưa thấy cập nhật" rồi tự biến mất sau vài giây — Phúc tiếp tục làm việc khác ngay, không bị chặn lại chờ xác nhận như trước (lúc trước thông báo này cũng có nút "Hỏi AI" dù chẳng có gì cần hỏi).

## Ghi chú phạm vi

Áp dụng cho 451 mã thông báo đã phân loại ở 3 tab TMĐT/Sản phẩm/Kho (xem SRS). Chưa phủ: màn hình quản trị cấu hình Loại/Nhóm xử lý (FR-01 — SRS đánh dấu chưa có yêu cầu UI, xem open-questions.md #5); cấu trúc response kỹ thuật giữa các domain (FR-05 — không có bề mặt UI).
