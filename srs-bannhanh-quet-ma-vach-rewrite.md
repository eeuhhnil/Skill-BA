# SRS — Bán hàng nhanh: Quét hàng loạt mã vạch và thêm vào giỏ hàng

> Phạm vi tài liệu này: **FR-01 (đầy đủ)** — theo trang Confluence gốc (pageId 60568906, space EP, bản v8). Đã xác nhận trực tiếp với PO (Trung, BA EP) ngày 2026-11-09: mỗi mã quét được thêm ngay vào giỏ hàng tại bước quét (không đợi đến khi bấm thẻ); bấm vào Thẻ vừa quét chỉ **điều hướng** sang màn Tạo đơn hàng để xem lại giỏ hàng, không phải thao tác thêm vào giỏ; thoát màn quét bất kỳ lúc nào cũng không cần xác nhận vì hàng đã nằm trong giỏ.

## Lịch sử thay đổi tài liệu

| Ngày thay đổi | Vị trí thay đổi | Người viết | Mô tả thay đổi |
| :---- | :---- | :---- | :---- |
| 06/11/2026 | Toàn bộ | trungnt | Tạo mới |
| 09/11/2026 | Mục 3.C.1 (Công tắc Quét liên tục, Bộ đếm, Thẻ vừa quét) | BA Lead | Viết lại theo khung SRS chuẩn (tham khảo `docs/ahamove/srs/spec.md`), chỉ mô tả 3 khối mới bổ sung, không mô tả lại phần màn quét đã có sẵn. Xác nhận với PO: mỗi mã quét được thêm ngay vào giỏ hàng (bước 3), bấm Thẻ vừa quét chỉ điều hướng sang Tạo đơn hàng (không phải thao tác thêm giỏ), thoát màn quét không cần xác nhận. Bộ đếm chỉ hiện khi bật Công tắc Quét liên tục; Thẻ vừa quét ẩn khi chưa quét mã nào. |

## 1. Mục đích

Chức năng Quét mã vạch liên tục và thêm vào giỏ hàng trong Bán nhanh được xây dựng nhằm cho phép quét liên tiếp nhiều mã vạch bằng camera điện thoại, tự nhận sản phẩm trong cửa hàng, mỗi mã quét được thêm ngay vào giỏ hàng, rồi xem lại giỏ hàng tại màn Tạo đơn hàng. Chức năng giúp thu ngân và nhân viên bán hàng lên giỏ nhanh khi khách đông, không cần máy quét và không phải mở lại camera cho từng mã.

## 2. Câu chuyện nghiệp vụ

*(Bỏ qua Mục 2.1 "Đặc điểm khách hàng" — đây là cải tiến UX chung cho thao tác bán hàng, không xuất phát từ yêu cầu của 1 khách hàng cụ thể theo tài liệu gốc.)*

### 2.2 Bối cảnh — khách hàng đang làm gì, vướng ở đâu

Tại màn Bán hàng (Bán nhanh) trên Mobile, thu ngân/nhân viên bán hàng hiện tra sản phẩm bằng ô "Tìm kiếm sản phẩm" hoặc quét từng mã vạch một — mỗi lần quét xong một mã phải mở lại camera cho mã kế tiếp (suy ra từ chính câu mục đích nêu trong tài liệu gốc: "...không phải mở lại camera cho từng mã"). Khi khách đông, thao tác lặp đi lặp lại này làm chậm việc lên giỏ hàng.

### 2.3 Phần mềm đã/chưa đáp ứng

- **Đã đáp ứng:** tìm sản phẩm thủ công bằng ô "Tìm kiếm sản phẩm"; quét từng mã vạch một (phải mở lại camera sau mỗi mã).
- **Chưa đáp ứng:** quét liên tục nhiều mã vạch trong một lần mở camera, mỗi mã quét được tự thêm ngay vào giỏ hàng.
- **Cấu trúc nghiệp vụ liên quan:** đối chiếu `base-knowledge.md` Mục 2.1 "Bán hàng" — toàn bộ mục này hiện đang gắn cờ ⚠️ suy luận, không có trang nghiệp vụ nào mô tả tính năng quét hàng loạt tương tự, nên chưa có cơ sở khẳng định tài liệu này đụng tới tài liệu nghiệp vụ Confluence nào khác ngoài trang đang review.

### 2.4 Khó khăn đang gặp phải

Tài liệu gốc không có số liệu định lượng (thời gian tốn thêm, tần suất...) — chỉ nêu định tính "khi khách đông". Không có thông tin xác nhận đây là yêu cầu từ 1 khách hàng cụ thể hay cải tiến chủ động của product team — cần hỏi lại BA Trung nếu cần trích dẫn cụ thể hơn.

### 2.5 Mong muốn

- Thu ngân/nhân viên bán hàng muốn quét liên tục nhiều mã vạch bằng camera điện thoại, không cần mở lại camera cho từng mã, để lên giỏ nhanh khi khách đông.
- Chủ cửa hàng muốn tự quét mã vạch bằng điện thoại để bán hàng tại quầy mà không cần đầu tư máy quét rời.

*(Mục 3.A User Story — bỏ qua: mong muốn từng actor đã rõ ở Mục 2.5, luồng ở Mục 3 đã ghi rõ tác nhân từng bước.)*

*(Mục 3.B Giải pháp sơ bộ:)* Thêm nút quét mã vạch ngay tại màn Bán hàng, mở màn quét liên tục bằng camera cho phép quét nhiều mã liên tiếp; mỗi mã quét được thêm ngay vào giỏ hàng; khi xong, bấm vào Thẻ vừa quét để điều hướng sang màn Tạo đơn hàng xem lại giỏ hàng trước khi thanh toán.

## 3. Giải pháp & ảnh hưởng

> Phạm vi áp dụng: tất cả loại hình kinh doanh. Nền tảng: App (Mobile).

Hình: "Quét mã – bổ sung 3 khối@1x.png" (đính kèm trực tiếp trên trang Confluence gốc — chưa có link Figma riêng, xem Ghi chú cuối Mục 3.C.1).

### 3.C.1 — FR-01: Quét mã vạch liên tục và thêm vào giỏ hàng

**Màn hình:**

Màn Bán hàng (Bán nhanh) — bổ sung:

| # | Tên trường | Loại control | Mô tả | Rule | Xử lý |
|---|---|---|---|---|---|
| 1 | Nút quét mã vạch | Icon Button | Nằm cạnh ô "Tìm kiếm sản phẩm" | | Bấm thì mở màn Quét liên tục bằng camera |

Màn Quét liên tục bằng camera — **màn này đã có sẵn** (khung xem camera, nút quay lại, nút zoom, nút đèn flash, khung quét...); dưới đây chỉ mô tả **3 khối mới bổ sung** theo hình "Quét mã – bổ sung 3 khối@1x.png":

| # | Tên trường | Loại control | Mô tả | Rule | Xử lý |
|---|---|---|---|---|---|
| 1 | Công tắc Quét liên tục | Toggle, nhãn "Quét liên tục" | Chọn quét liên tục hay từng mã | Mặc định bật mỗi lần mở màn (BR-bannhanh-008) | Bật/tắt đều hiện toast thông tin; đang tạm dừng mà bật lại thì tiếp tục nhận mã |
| 2 | Bộ đếm | Label, chỉ hiển thị | "Mặt hàng: N \| Số lượng: M" | Chỉ hiển thị khi Công tắc Quét liên tục đang bật — tắt công tắc thì ẩn Bộ đếm. Mặc định "Mặt hàng: 0 \| Số lượng: 0" | Cập nhật ngay mỗi lần tính 1 mã |
| 3 | Thẻ vừa quét | Card, chỉ hiển thị, 3 lớp thẻ mờ xếp chồng phía dưới (trang trí) | Sản phẩm quét gần nhất | Chưa quét mã nào thì không hiển thị khối này | Quét lại SP cũ → thẻ chuyển sang SP đó. Click vào thẻ → điều hướng sang màn Tạo đơn hàng để xem giỏ hàng (BR-bannhanh-010) |
| 3.1 | ↳ Ảnh | Thumbnail | Ảnh sản phẩm | Không có ảnh → icon mã vạch mặc định | |
| 3.2 | ↳ Dòng chính | Text 1 dòng | Tên sản phẩm | Dài hơn khung → cắt bằng "…", không xuống dòng | |
| 3.3 | ↳ Dòng phụ | Text | Mã vạch | Luôn hiển thị | |
| 3.4 | ↳ Nhãn số lượng | Badge | "+N" — N là số lượng đã quét của SP này | N ≥ 1 | Tăng mỗi lần quét lại sản phẩm đó |

Toast:

| # | Tên trường | Loại | Mô tả | Xử lý |
|---|---|---|---|---|
| 1 | Toast thành công | Toast | "Thêm vào giỏ hàng thành công" | Hiển thị ở màn quét ngay sau mỗi mã quét được thêm vào giỏ hàng thành công (bước 3) |
| 2 | Toast lỗi | Toast (đỏ) | Theo đúng bộ thông báo lỗi thêm giỏ hàng đang dùng cho quét lẻ hiện có (xem Lỗi/ngoại lệ) | Hiển thị ở màn quét ngay khi 1 mã quét được nhưng thêm vào giỏ hàng thất bại (bước 3) |

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Quét liên tục nhiều mã vạch bằng camera, nhận diện sản phẩm trong cửa hàng, mỗi mã quét được thêm ngay vào giỏ hàng; quét xong thì xem lại giỏ hàng tại màn Tạo đơn hàng |
| Tác nhân | Thu ngân, Nhân viên bán hàng, Chủ cửa hàng |
| Điều kiện tiên quyết | Đang ở màn Bán hàng trên Mobile |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Vào màn Bán hàng | Hiển thị màn Bán hàng |
| 2 | Đang ở màn Bán hàng | Bấm Nút quét mã vạch | Kiểm tra quyền camera. Đã cấp → mở màn Quét liên tục bằng camera, bật camera sau, công tắc Quét liên tục bật, Bộ đếm "Mặt hàng: 0 \| Số lượng: 0" |
| 2a | Chưa từng được hỏi quyền camera | (như bước 2) | Hiện hộp thoại xin quyền của hệ điều hành. Cho phép → mở màn quét như bước 2 |
| 3 | Màn quét đang mở | Đưa mã vạch vào khung quét | Camera tự nhận mã, tra cứu sản phẩm theo mã vạch (BR-bannhanh-006). Tìm thấy → thêm ngay vào giỏ hàng (BR-bannhanh-010), cộng 1 vào số lượng hiển thị trên màn quét (sản phẩm mới thì thành mặt hàng mới, số lượng 1), toast "Thêm vào giỏ hàng thành công". Không tìm thấy → báo lỗi trực tiếp theo message BE. Mã được tính → bíp ngắn, rung nhẹ, khung quét nháy xanh (BR-bannhanh-007); cập nhật Bộ đếm và Thẻ vừa quét |
| 3a | Đã tắt Công tắc Quét liên tục | Quét tiếp | Dừng nhận mã tiếp theo sau khi tính xong mã hiện tại |
| 3b | Quét lại một sản phẩm đã quét, sau khoảng chống lặp (BR-bannhanh-005) | Quét | Cộng 1 vào số lượng sản phẩm đó, Nhãn số lượng tăng, sản phẩm đó thành Thẻ vừa quét |
| 4 | Còn mã cần quét | Tiếp tục quét, hoặc quét lại sản phẩm đã quét | Camera không dừng, lặp lại bước 3 |
| 4a | Bất kỳ lúc nào, không cần xác nhận | Bấm Nút quay lại | Thoát ngay về Bán hàng (hoặc màn chọn sản phẩm của Bán hàng nếu đã quét ≥1 mặt hàng) — giỏ hàng giữ nguyên các sản phẩm đã quét, vì đã thêm vào giỏ ngay từ bước 3, không có gì bị mất |
| 5 | Đã quét xong (các sản phẩm đã quét đều đã có sẵn trong giỏ hàng từ bước 3) | Bấm vào Thẻ vừa quét | Đóng màn quét, điều hướng sang màn Tạo đơn hàng để xem giỏ hàng hiện có (BR-bannhanh-010) |

**Lỗi/ngoại lệ:**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| Người dùng từ chối hoặc đã tắt quyền camera | — | Hiện nút "Mở Cài đặt", không mở màn quét; người dùng vẫn dùng được ô Tìm kiếm sản phẩm |
| Mã sai chữ số kiểm (BR-bannhanh-005) | "Mã không hợp lệ" | FE: không tính mã, không đổi Bộ đếm, viền khung quét đỏ, bíp lỗi và rung; camera tiếp tục nhận mã |
| Một mã quét được nhưng thêm vào giỏ hàng thất bại | Theo đúng bộ thông báo lỗi thêm giỏ hàng đang dùng cho quét lẻ (từng mã một) hiện có — không phải 1 thông báo chung chung duy nhất. *(Chưa liệt kê được đầy đủ ở đây — cần BA đối chiếu lại đúng danh sách lỗi của quét lẻ trước khi bàn giao Dev.)* | BE: không thêm sản phẩm đó vào giỏ. FE: không cộng vào Bộ đếm/Thẻ vừa quét cho mã này; camera tiếp tục nhận mã khác |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-bannhanh-006 | Mã hợp lệ được tra cứu trong danh sách sản phẩm của cửa hàng theo mã vạch. Trả lỗi theo BE trả ra. |
| BR-bannhanh-007 | Phản hồi mỗi lần nhận mã: mã được tính → bíp ngắn, rung nhẹ, khung quét nháy xanh; mã bị từ chối (lỗi) → toast đỏ. |
| BR-bannhanh-008 | Công tắc Quét liên tục luôn bật mỗi lần mở màn quét. Bật: camera tiếp tục nhận mã sau mỗi lần tính. Tắt: sau khi tính 1 mã, camera tạm dừng nhận mã cho đến khi chạm "Chạm để quét tiếp" hoặc bật lại công tắc. Mã bị từ chối (lỗi, mã lặp) không làm camera tạm dừng. |
| BR-bannhanh-010 | Mỗi khi quét được 1 mã hợp lệ (bước 3), sản phẩm đó được thêm ngay vào giỏ hàng với số lượng tương ứng — sản phẩm đã có sẵn trong giỏ (kể cả thêm thủ công từ trước) thì cộng dồn số lượng, không tạo dòng mới. Bấm vào Thẻ vừa quét **không phải** thao tác thêm vào giỏ (hàng đã vào giỏ từ lúc quét) — chỉ điều hướng sang màn Tạo đơn hàng để xem lại giỏ hàng hiện có, không tự chuyển sang thanh toán. *(Xác nhận với PO Trung, 2026-11-09.)* |
| BR-bannhanh-012 | Thoát màn quét (Nút quay lại) bất kỳ lúc nào không cần hỏi xác nhận — sản phẩm đã quét đã nằm trong giỏ hàng ngay từ bước 3 (BR-bannhanh-010), không có gì bị mất khi thoát. |
| BR-bannhanh-005 | Validate mã vừa nhận trước khi tra cứu: mã có chữ số kiểm (check digit) không đúng chuẩn (EAN-13/UPC-A...) bị từ chối ngay tại FE. Chống đếm trùng: sau khi một mã được tính, bỏ qua các lần nhận trùng đúng mã đó trong vòng **1 giây** kể từ lúc tính xong (tránh 1 lần đưa mã vào khung bị camera đọc và tính nhiều lần liên tiếp) — hết khoảng này, quét lại đúng mã đó được tính là một lượt quét hợp lệ mới, cộng dồn số lượng (bước 3b). |

**Ghi chú (không phải BR, không chặn triển khai):** tài liệu gốc chỉ đính kèm ảnh "Quét mã – bổ sung 3 khối@1x.png" trên Confluence, chưa có link Figma riêng — bổ sung thêm nếu có để Dev đối chiếu design thật.
