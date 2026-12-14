---
title: FR-04 — In vận đơn hàng loạt (luồng mới)
status: final
updated: 2026-12-14
sources:
  - docs/cai-tien-giao-dien-van-chuyen/srs/srs.md (mục 4.4)
  - docs/cai-tien-giao-dien-van-chuyen/ux/wireframes/flow-in-van-don-hang-loat.excalidraw
---

## Foundation

- **Form-factor**: Web — màn "Quản lý vận đơn" (menu Vận chuyển > Vận đơn) trong EasyPOS.
- **UI system**: Hệ thống thiết kế EasyPOS hiện có (xem `DESIGN.md` — không có delta thị giác mới, chỉ bố trí lại component có sẵn).

## Information Architecture

- Không thêm route/màn hình mới. Luồng nằm trọn trong màn Quản lý vận đơn đã có:
  - Danh sách vận đơn (đã có) → thêm rule disable checkbox theo hãng.
  - Thanh bulk action (đã có) → thêm 1 action "In vận đơn hàng loạt".
  - Popup "In vận đơn hàng loạt" (modal route mới, thay thế popup cũ) → mở từ action trên, không có URL riêng.
- Bỏ hẳn: nút "In vận đơn hàng loạt" đứng riêng cạnh bộ lọc (bản gốc Confluence), và 2 dropdown lọc trong popup cũ.

## Voice and Tone

- Câu giải thích trong popup giữ giọng trung tính, giải thích lý do thay vì xin lỗi: **"Mỗi hãng vận chuyển có cách in vận đơn hàng loạt khác nhau nên hệ thống xử lý riêng theo từng hãng."** [ASSUMPTION — câu nháp, chưa qua PO/content duyệt từ ngữ cuối]
- Thông báo chặn chọn quá giới hạn: **"Chỉ được chọn tối đa 100 vận đơn mỗi lần in"** (nguyên văn theo SRS).

## Component Patterns

- **Checkbox dòng vận đơn**: 3 state — chọn được (tick/không tick) · disabled-muted (hãng không hỗ trợ in hoặc vận đơn không ở trạng thái cho in, kèm tooltip lý do khi hover) · đã tick nhưng vừa chạm giới hạn 100 (các checkbox chưa tick còn lại tạm disable cho tới khi bỏ bớt lựa chọn).
- **Thanh bulk action**: ẩn khi 0 vận đơn được chọn; hiện kèm đếm số lượng + nút "In vận đơn hàng loạt" khi có ≥1 vận đơn hợp lệ được chọn; nút này không tự bật nếu tất cả dòng đang chọn đều không đủ điều kiện in (trường hợp lý thuyết — thực tế không xảy ra vì checkbox đã chặn từ đầu).
- **Popup tổng kết theo hãng**: mỗi dòng độc lập — có nút "In" riêng, không có nút "In tất cả" gộp (quyết định rõ của PO: mỗi hãng xử lý độc lập, không tự động hoá gộp để giữ đơn giản và tránh quá tải hệ thống).

## State Patterns

Theo từng dòng hãng trong popup:
1. **Chưa in** — nút "In" sáng, bấm được.
2. **Đang xử lý** — nút "In" chuyển loading, disable tạm trong lúc gọi hãng.
3. **Đã in** — nút đổi thành "In lại" hoặc thêm dấu hoàn tất; vận đơn của hãng đó cập nhật "Đã in" ở màn danh sách nền.
4. **Lỗi** — dòng hiện thông báo lỗi ngắn ngay cạnh, nút quay về "In" để bấm lại; không khoá các dòng hãng khác.

Đóng popup ở bất kỳ state nào: giữ nguyên state của từng dòng (không reset), giữ nguyên tick chọn trên danh sách nền.

## Interaction Primitives

- Tick checkbox → cập nhật đếm ngay (không cần submit).
- Bấm "In vận đơn hàng loạt" trên thanh bulk action → mở popup, không điều hướng rời màn.
- Bấm "In" một dòng hãng → xử lý in **chỉ dòng đó**, các dòng khác trong popup không bị khoá, người dùng có thể bấm In dòng khác ngay cả khi dòng trước còn đang xử lý.
- Hãng trả PDF → mở hộp thoại in của trình duyệt/app ngay trong phần mềm (không rời tab).
- Hãng trả link → mở tab trình duyệt mới, giữ nguyên popup ở tab gốc.

## Accessibility Floor

- Checkbox disabled-muted phải có `aria-disabled` + tooltip/label đọc được bằng screen reader (không chỉ dựa vào màu mờ).
- State "Lỗi" của một dòng hãng không chỉ báo bằng màu đỏ — kèm icon + text lỗi.
- Nút "In" theo dòng đủ vùng bấm chuẩn (không thu nhỏ quá mức vì nằm trong bảng dày dòng).

## Wireframe

`wireframes/flow-in-van-don-hang-loat.excalidraw` — 4 khung screen-by-screen (Quản lý vận đơn ban đầu → sau khi tick chọn → popup tổng kết theo hãng → kết quả 2 nhánh PDF/link), nối bằng mũi tên có nhãn hành động. Mở bằng Excalidraw desktop hoặc excalidraw.com.

## Mock luồng (HTML)

`mockups/flow-in-van-don-hang-loat.html` — một file duy nhất, bấm thử được trọn luồng 5 bước (chọn vận đơn → thanh bulk action → popup theo hãng → in từng hãng → đóng và in tiếp), dùng token màu/chữ thật của EasyPOS (`easypos-design/references/tokens.md`). Có nút "Chạy tự động", thanh bước để nhảy tới từng bước, và ghi chú BR tương ứng bên phải. Minh hoạ đủ: checkbox khoá kèm tooltip (BR-004), chặn vận đơn thứ 101 (BR-006), 4 trạng thái của dòng hãng (Chưa in / Đang in / Đã in / Lỗi — J&T được dựng sẵn lỗi lần đầu), nhánh PDF mở hộp thoại in và nhánh link mở tab mới (BR-008), cột "Trạng thái in" trên danh sách cập nhật sau khi in (BR-005). Mở bằng trình duyệt; font tải từ Google Fonts, không có mạng thì dùng font hệ thống.

## Key Flows

**Lan đóng gói cuối ca** — Lan là nhân viên bán hàng, cuối ca có 12 đơn cần in vận đơn: 7 đơn Giao Hàng Nhanh, 4 đơn Viettel Post, 1 đơn Ahamove (xe máy nội thành, không hỗ trợ in hàng loạt). Lan mở màn Quản lý vận đơn, tick chọn — ngay khi rê tới dòng Ahamove, checkbox mờ đi kèm tooltip nên Lan hiểu luôn không chọn được, bỏ qua không mất công tick nhầm. Lan tick đủ 11 đơn còn lại, thanh bulk action hiện "Đã chọn 11 vận đơn". Lan bấm "In vận đơn hàng loạt" — popup hiện ra 2 dòng: Giao Hàng Nhanh (7) và Viettel Post (4), kèm câu giải thích vì sao tách riêng. **Climax**: thay vì đứng chờ một vòng quay loading chung cho cả 11 đơn, Lan bấm "In" ở dòng Giao Hàng Nhanh trước — hộp in hiện ra ngay trong phần mềm, Lan in luôn trong lúc dòng Viettel Post vẫn đang chờ cô bấm tiếp; bấm "In" dòng Viettel Post, hãng này chỉ trả link nên mở tab mới, Lan chuyển qua tab đó tải file rồi quay lại đóng popup. Toàn bộ không phải chờ một khối xử lý chung, không lo chọn nhầm hãng không in được.
