# SRS — Tích hợp Ahamove: Kết nối tài khoản, Tạo đơn vận chuyển, Theo dõi hành trình, Xem chi tiết vận đơn, Hủy đơn, Hoàn hàng, Đối soát COD

> Phạm vi tài liệu này: **FR-01 → FR-07 (đầy đủ)** — theo đánh số tại `docs/ahamove/flow-mau/flow.md` (viết dựa trên Ahamove API Reference v3.0.0, fetch 2026-10-23, đã xác nhận bổ sung trực tiếp với Ahamove ngày 23/10, đối chiếu lại kỹ thêm lần nữa ngày 2026-10-28 cho FR-05→07).

## 1. Mục đích

Cho phép chủ shop kết nối trực tiếp tài khoản Ahamove ngay trong EasyPOS (không cần thao tác ngoài hệ thống), và cho phép nhân viên bán hàng tạo đơn giao hàng qua Ahamove ngay tại màn Bán hàng — so sánh phí với Goship/SPX/GHN đang có, theo dõi trạng thái vận chuyển tập trung trong EasyPOS thay vì phải tra cứu chéo trên app Ahamove.

## 2. Câu chuyện nghiệp vụ

*(Bỏ qua Mục 2.1 "Đặc điểm khách hàng" — đây là cải tiến chung cho mọi khách hàng dùng EasyPOS, không xuất phát từ yêu cầu của 1 khách hàng cụ thể.)*

### 2.2 Bối cảnh — khách hàng đang làm gì, vướng ở đâu

EasyPOS hiện đã tích hợp trực tiếp 3 đơn vị vận chuyển tại màn Bán hàng/Đơn hàng: **Goship** (đa hãng), **SPX Express** và **GHN** — seller chọn đơn vị, hệ thống so sánh phí, tạo vận đơn, theo dõi trạng thái ngay trong EasyPOS (nguồn: `docs/_shared/easypos-base-knowledge.md` Mục 2.15/2.17; GHN tại `docs/ghn-express/srs/spec.md`).

Với **Ahamove**, EasyPOS hiện **chưa có kênh tích hợp trực tiếp** nào. Seller muốn gửi hàng qua Ahamove phải thao tác hoàn toàn bên ngoài EasyPOS: tự tạo đơn trên app Ahamove, tự nhập lại địa chỉ/kiện hàng đã có sẵn trong đơn bán, và không có cách nào theo dõi trạng thái giao hàng Ahamove ngay trong EasyPOS.

### 2.3 Phần mềm đã/chưa đáp ứng

- **Đã đáp ứng:** Tạo đơn, so sánh phí, theo dõi trạng thái cho Goship, SPX Express và GHN ngay trong màn Bán hàng/Đơn hàng.
- **Chưa đáp ứng:** Không có cách kết nối tài khoản Ahamove, tạo đơn Ahamove, hay xem trạng thái vận chuyển Ahamove trong EasyPOS.
- **Cấu trúc nghiệp vụ liên quan:** Cơ chế xác thực của Ahamove khác cả SPX (User ID/Secret Key nhập tay) lẫn GHN (OTP + Mã shop) — Ahamove dùng mô hình **tài khoản cha/con**: EasyPOS giữ 1 tài khoản Ahamove cha duy nhất dùng chung toàn hệ thống (đã gắn `partner`), mỗi shop được thêm làm tài khoản con bằng số điện thoại, xác thực qua mã kích hoạt gửi SMS. Chỉ hỗ trợ liên kết shop **đã có sẵn** tài khoản Ahamove — không hỗ trợ tạo tài khoản Ahamove mới qua luồng này (quyết định v1, giữ đơn giản).

### 2.4 Khó khăn đang gặp phải

Coi như chưa có khách hàng EasyPOS nào dùng Ahamove trước đó — không có số liệu đo lường được (thời gian tốn thêm mỗi đơn, tần suất sai lệch dữ liệu) để trích dẫn. Lý do triển khai là **mở rộng danh mục đơn vị vận chuyển tích hợp sẵn** (đã có Goship/SPX/GHN, nay thêm Ahamove) để đáp ứng nhu cầu shop muốn dùng Ahamove mà không phải thao tác tay trên 2 hệ thống, không cần chờ số liệu định lượng mới triển khai.

### 2.5 Mong muốn

- Chủ shop muốn kết nối trực tiếp tài khoản Ahamove ngay trong EasyPOS để không phải thao tác thủ công bên ngoài.
- Nhân viên bán hàng muốn tạo đơn giao Ahamove ngay tại màn bán hàng, so sánh phí với Goship/SPX/GHN, để chọn phương án tối ưu cho khách.
- Nhân viên bán hàng và chủ shop muốn theo dõi trạng thái vận chuyển Ahamove tập trung trong EasyPOS, không phải tra cứu chéo trên app Ahamove.

*(Mục 3.A User Story — bỏ qua: mong muốn từng actor đã rõ ở Mục 2.5, luồng ở Mục 3 đã ghi rõ tác nhân từng bước.)*

*(Mục 3.B Giải pháp sơ bộ:)* Giải pháp gồm 2 phần liên kết theo trình tự sử dụng: (1) chủ shop kết nối tài khoản Ahamove một lần (tài khoản cha/con qua SMS); (2) nhân viên bán hàng dùng kết nối đó để tạo đơn vận chuyển Ahamove ngay trong luồng bán hàng, có so sánh phí với Goship/SPX/GHN.

## 3. Giải pháp & ảnh hưởng

> **Phạm vi áp dụng:** Áp dụng mọi loại hình kinh doanh, trừ **Xăng dầu** và **Taxi** — giống quy tắc đang áp dụng cho SPX Express/GHN.

Figma: https://www.figma.com/design/7yOQ1RJx3slIOkZeT2j7sY/EasyPos---KhanhBui---Design?node-id=11030-110344 (node "Ahamove/Tạo đơn/Desktop" — đã đối chiếu và xác nhận khớp ở FR-02. Node `10862-1224` trong link gốc được cung cấp trả về rỗng khi fetch, không dùng được.)

### 3.C.1 — FR-01: Kết nối tài khoản Ahamove

**Màn hình:** Thẻ "Ahamove" tại màn Cấu hình vận chuyển (Cài đặt) hiện khối giới thiệu đơn giản (không kèm link đăng ký/hướng dẫn định danh — quyết định v1), nút "Kết nối" mở modal "Kết nối tài khoản Ahamove".

| # | Tên trường | Định dạng | Bắt buộc? | Validate | Ghi chú |
|---|---|---|---|---|---|
| 1 | Số điện thoại chủ shop | Freetext (số) | Có | Trống → "Vui lòng nhập số điện thoại.", khóa nút. Sai định dạng → "Vui lòng nhập đúng số điện thoại.", khóa nút (khớp lỗi API `INVALID_PHONE_NUMBER`) | SĐT phải là tài khoản Ahamove đã có sẵn; không có mục nhập "mã shop" — Ahamove định danh bằng số điện thoại |
| 2 | Mã xác thực | Freetext (số) | Có | Thiếu → báo lỗi tại trường, khóa nút. Sai/hết hạn → xem bảng Lỗi/ngoại lệ | Hiện sau khi bấm "Gửi mã xác thực"; label kèm số điện thoại đã che 2 đầu (vd "Mã xác thực (đã gửi tới 09xx\*\*\*789)"); kèm đồng hồ đếm ngược **10 phút** (BR-ahamove-001) và link "Gửi lại mã" (không giới hạn số lần) |

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép chủ shop tự kết nối tài khoản Ahamove ngay trong EasyPOS, không cần thao tác ngoài hệ thống (giải quyết khó khăn ở Mục 2.4) |
| Tác nhân | Người có quyền cấu hình vận chuyển (thường là chủ shop) |
| Điều kiện tiên quyết | Đã đăng nhập; có quyền cấu hình vận chuyển; Ahamove đang ở trạng thái "Chưa kết nối"; shop đã có sẵn tài khoản Ahamove |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Vào Cấu hình vận chuyển, bấm "Kết nối" ở thẻ Ahamove | Mở modal "Kết nối tài khoản Ahamove", hiện ô nhập Số điện thoại chủ shop |
| 2 | Modal đang mở | Nhập số điện thoại, bấm "Gửi mã xác thực" | Trống/sai định dạng → khóa nút, báo lỗi tại trường. Hợp lệ → gọi `POST /v3/accounts/childs` (`child_id` = số điện thoại, token tài khoản cha) → Ahamove gửi SMS mã kích hoạt tới số đã nhập, chuyển sang màn nhập mã |
| 3 | Đã gửi mã thành công | (Hệ thống tự động) | Hiện ô nhập Mã xác thực (label kèm số đã che) + đồng hồ đếm ngược 10 phút + link "Gửi lại mã" |
| 4 | Màn nhập mã đang hiện | Nhập mã, bấm "Kết nối" | Thiếu mã → khóa nút, báo lỗi tại trường. Đủ dữ liệu → gọi `POST /v3/accounts/childs/<child_id>/activate`. Kết quả cụ thể xem bảng Lỗi/ngoại lệ bên dưới |
| 4b | Màn nhập mã đang hiện | Bấm "Gửi lại mã" | Không giới hạn số lần (BR-ahamove-001) — gọi lại `POST /v3/accounts/childs`, Ahamove gửi mã mới, khởi động lại đồng hồ đếm ngược 10 phút |
| 5 | Trước khi kết nối thành công | Bấm ✕/"Hủy" | Đóng modal, không lưu kết nối; mã kích hoạt đã cấp vẫn còn hiệu lực tới khi hết hạn tự nhiên (10 phút kể từ lúc gửi) |
| 6 (tự động) | Kết nối thành công | (Hệ thống tự động) | **Toast** "Kết nối Ahamove thành công!" (không phải popup kết quả riêng), modal tự đóng ngay; thẻ Ahamove chuyển sang "Đã kết nối"; toàn bộ thiết lập địa chỉ lấy hàng và cấu hình vận chuyển mặc định đang dùng chung cho Goship/SPX/GHN cũng tự động áp dụng cho Ahamove — không cần cấu hình lại riêng |
| 7 | Thẻ Ahamove đang "Đã kết nối" | Bấm "Ngắt kết nối" (luôn bấm được, không ẩn/khóa trước) | Còn đơn Ahamove ở nhóm "Giao đi" (chưa `COMPLETED`/`CANCELLED`) → EasyPOS tự kiểm tra bằng dữ liệu đơn hàng đã có (BR-ahamove-015), hiện **popup báo lỗi** "Còn đơn đang giao bằng Ahamove, vui lòng xử lý xong rồi mới ngắt kết nối.", không gọi Ahamove, không mở popup xác nhận. Không còn đơn đang giao → mở popup xác nhận ngắt kết nối |
| 7b | Popup xác nhận đang mở | Bấm "Xác nhận ngắt kết nối" | Gọi `DELETE /v3/accounts/childs/<child_id>` (Xóa tài khoản con). Kết quả xem bảng Lỗi/ngoại lệ bên dưới |

> **Trường hợp shop vừa còn đơn đang giao vừa còn công nợ:** không gộp báo được cả 2 lỗi trong 1 lần bấm, vì EasyPOS chỉ kiểm tra được "còn đơn" ở bước 7 (chặn ngay, chưa gọi Ahamove nên chưa biết có nợ hay không). Lần bấm đầu chỉ thấy lỗi đơn; sau khi xử lý xong đơn, bấm lại mới qua được bước 7, gọi API thật ở bước 7b và gặp tiếp lỗi `402 NOT_ALLOWED` do còn nợ (nếu có). Đây là hệ quả tất yếu của cách chia 2 bước kiểm tra, không phải thiếu sót.

**Lỗi/ngoại lệ (kết quả bước 2 & 4):**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| Số điện thoại sai định dạng | "Vui lòng nhập đúng số điện thoại." | Giữ nguyên modal, khóa nút "Gửi mã xác thực" |
| Số điện thoại chưa có tài khoản Ahamove (`NOT_FOUND`) | "Số điện thoại này chưa có tài khoản Ahamove." | Giữ màn nhập số điện thoại, không gửi SMS |
| Số điện thoại đã thuộc một tài khoản cha khác (`PARENT_ACCOUNT_EXISTED`, ở cả bước Thêm lẫn bước Kích hoạt) | "Số điện thoại này đã được kết nối với một tài khoản khác." | Hiển thị trạng thái tương ứng, không tạo liên kết trùng |
| Tài khoản con và tài khoản cha không cùng partner (`ACCOUNT_NOT_SAME_PARTNER`) | "Không thể liên kết tài khoản này." | Ghi log kèm mã lỗi |
| Mã xác thực sai hoặc hết hạn (`INVALID_ACTIVATION_CODE`) | "Mã xác thực không đúng hoặc đã hết hạn. Vui lòng kiểm tra lại hoặc gửi lại mã mới." | Hiện lỗi ngay tại trường trong cùng modal đang mở (viền đỏ + dòng lỗi), giữ nguyên dữ liệu đã nhập; cho bấm "Gửi lại mã" ngay |
| Tài khoản cha chưa gắn partner / chính nó là tài khoản con (`NOT_AUTHORIZED`) | (lỗi cấu hình hệ thống — không hiển thị message kỹ thuật cho người dùng cuối) | Ghi log; cần đội kỹ thuật EasyPOS xử lý tài khoản cha trước |
| Ahamove xác nhận thành công | "Kết nối Ahamove thành công!" (toast) | Lưu số điện thoại (`child_id`) + `parent_id` và trạng thái kết nối, đóng modal |
| Lỗi hệ thống 500/503 | "Không thể kết nối lúc này. Vui lòng thử lại sau." | Giữ modal và dữ liệu đã nhập, cho thử lại |
| Ahamove từ chối do còn đơn đang thực hiện **hoặc** còn công nợ chưa thanh toán (`402 NOT_ALLOWED` — Ahamove dùng chung 1 mã cho cả 2 trường hợp, không phân biệt được) | "Không thể ngắt kết nối: tài khoản còn đơn hàng đang thực hiện hoặc còn công nợ chưa thanh toán với Ahamove. Vui lòng kiểm tra lại." | Giữ nguyên kết nối, không xóa dữ liệu |
| Ahamove xác nhận xóa tài khoản con thành công | "Đã ngắt kết nối Ahamove." (toast) | Xóa toàn bộ dữ liệu kết nối đã lưu; thẻ Ahamove chuyển lại "Chưa kết nối" |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-ahamove-001 | Mã kích hoạt (`activation_code`) gửi qua SMS tới số điện thoại chủ shop khi gọi API Thêm tài khoản con; hiệu lực **10 phút** kể từ lúc gửi (đã xác nhận với Ahamove), hết hạn thì bấm "Gửi lại mã" để nhận mã mới. **Không giới hạn** số lần gửi lại (đã xác nhận với Ahamove). Mỗi lần gọi API này (kể cả khi kết nối lại sau khi đã ngắt) đều gửi SMS mới — không có cách bỏ qua bước xác thực. |
| BR-ahamove-002 | Một số điện thoại (tài khoản con) chỉ thuộc đúng 1 tài khoản cha tại một thời điểm — Ahamove từ chối (`PARENT_ACCOUNT_EXISTED`) nếu số đã có cha. Muốn liên kết lại số đã có cha (kể cả cha là chính EasyPOS) thì bắt buộc phải ngắt kết nối (xóa khỏi cha) trước. |
| BR-ahamove-015 | **Điều kiện cho phép ngắt kết nối** (Ahamove công bố rõ, API Xóa tài khoản con): không còn đơn hàng nào đang được thực hiện **và** đã thanh toán xong công nợ — 2 điều kiện này dùng chung **1 mã lỗi `402 NOT_ALLOWED`**, Ahamove không phân biệt được qua mã lỗi. EasyPOS tự kiểm tra trước điều kiện "còn đơn" bằng dữ liệu nội bộ (phản hồi nhanh, không cần gọi Ahamove); điều kiện "còn công nợ" chỉ phát hiện được qua kết quả gọi API thật. Ngắt kết nối thành công thì xóa toàn bộ dữ liệu liên kết đã lưu; kết nối lại sau đó phải chạy lại từ đầu, luôn cần mã kích hoạt mới. |

### 3.C.2 — FR-02: Tạo đơn vận chuyển Ahamove từ đơn bán hàng

**Màn hình:** Tại màn **Bán hàng**, tab "Chi tiết đơn hàng" + tab "ĐVVC" (màn hiện có cho Goship/SPX/GHN, bổ sung Ahamove vào danh sách đơn vị) — không phải màn/popup riêng.

> **Đã đối chiếu Figma** (node 11030:110344, "Ahamove/Tạo đơn/Desktop") — cập nhật bảng field dưới đây khớp đúng màn thật: gộp "Loại xe" và "Mức cồng kềnh" thành 1 field duy nhất (trường 3), bỏ field "Ghi chú cho tài xế" (không có trong design dù API Ahamove hỗ trợ `remarks`).

| # | Tên trường | Định dạng | Bắt buộc? | Validate | Ghi chú |
|---|---|---|---|---|---|
| 1 | Địa chỉ người nhận (tên, SĐT, địa chỉ) | Theo quy tắc chung màn Chi tiết đơn hàng đã có | Có | Giống quy tắc chung đang áp dụng cho Goship/SPX/GHN | Mỗi đơn luôn đúng 2 điểm (gửi + nhận) — không hỗ trợ nhiều điểm giao (BR-ahamove-008) |
| 2 | Thông tin kiện hàng (cân nặng, kích thước) | Số | Có | Ahamove **không chặn bằng lỗi API** khi vượt hạn mức (khác GHN chặn ngay ở 50kg/200cm) — xem hạn mức theo dịch vụ tại BR-ahamove-005 | Xe máy tiêu chuẩn tối đa 30kg/50×40×50cm; xe máy cồng kềnh theo 4 mức (bảng dưới); xe tải 500kg–5 tấn tùy loại xe |
| 3 | Loại xe / dịch vụ | Ô hiển thị, chỉ đọc (không phải control cho chọn) | Có | Hệ thống tự tính, không validate nhập liệu | **1 field duy nhất**, gộp chung loại xe + mức cồng kềnh (nếu xe máy) thành 1 giá trị, vd "Xe máy - Mức 1 (40kg)", kèm hint "Ahamove tự chọn". Tự xác định theo cân nặng/kích thước ở trường 2 (BR-ahamove-006 loại xe, BR-ahamove-005 mức cồng kềnh). Không khai đúng mức cồng kềnh vẫn tạo đơn được, nhưng tài xế có quyền từ chối đơn sau khi nhận. Dịch vụ xe tải thì chỉ hiện tên loại xe, không có phần mức cồng kềnh |
| 4 | Thu hộ (COD) | Radio "Thu hộ (COD)" / "Không COD" + số tiền | Không (mặc định "Không COD") | Tối đa theo BR-ahamove-003 | Chỉ hiện ô nhập số tiền khi chọn "Thu hộ (COD)". **Lưu ý:** Figma đang ghi placeholder "tối đa 50.000.000đ" (copy nhầm từ GHN) — số đúng là 10.000.000đ, cần báo design sửa |
| 5 | Bảo hiểm hàng hóa | Radio "Mua bảo hiểm hàng hóa" / "Không mua" + giá trị khai báo | Không (mặc định "Không mua") | Không có mức trần cố định — theo BR-ahamove-003 | Dùng giá trị COD làm cơ sở tính bảo hiểm nếu COD > 0; ngược lại bắt buộc nhập giá trị khai báo riêng |
| 6 | Người trả cước | Radio "Shop trả" / "Khách trả" | Có | "Khách trả" chỉ áp dụng đơn 1 điểm giao | v1 không hỗ trợ `BALANCE` — chỉ 2 lựa chọn trên (BR-ahamove-007) |
| 7 | Mã giảm giá | Freetext | Không | | |

**Bảng mức cồng kềnh (trường 3 khi dịch vụ là xe máy — special request `BULKY`, đã xác nhận với Ahamove):**

| Mức | Kích thước tối đa (D×R×C) | Khối lượng tối đa |
|---|---|---|
| Mức 0 | 50×40×50cm | 30kg |
| Mức 1 | 60×50×60cm | 40kg |
| Mức 2 | 70×60×70cm | 60kg |
| Mức 3 | 90×70×90cm | 80kg |

Ghi chú: loại xe/dịch vụ (`group_service_id`) do hệ thống **tự xác định** từ cân nặng/kích thước đã khai ở trường 2, không phải lựa chọn của nhân viên bán hàng (BR-ahamove-006) — khác GHN dùng ngưỡng 20kg, Ahamove dùng ngưỡng 80kg/90×70×90cm để phân giữa nhóm xe máy và nhóm xe tải. Tab "ĐVVC" vẫn chỉ hiện **1 dòng "Ahamove"** duy nhất để so sánh phí, giống GHN.

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép nhân viên bán hàng tạo đơn Ahamove ngay trong luồng bán hàng, so sánh phí với Goship/SPX/GHN trước khi chọn (giải quyết khó khăn ở Mục 2.4) |
| Tác nhân | Nhân viên bán hàng |
| Điều kiện tiên quyết | Ahamove đã kết nối (FR-01); đơn hàng chưa hủy và chưa có vận đơn Ahamove |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Tại màn Bán hàng, nhân viên bán hàng chọn vận chuyển cho đơn đang tạo | Đơn đã hủy hoặc đã có vận đơn Ahamove → không cho tạo vận đơn mới |
| 2 | Đơn đủ điều kiện | Nhập địa chỉ người nhận + thông tin kiện hàng tại "Chi tiết đơn hàng", mở tab "ĐVVC" | Giữ nguyên thao tác so sánh phí đang có cho Goship/SPX/GHN; bổ sung Ahamove vào danh sách đơn vị |
| 3 | Đã đủ địa chỉ + kiện hàng | (Hệ thống tự động) | Gọi `POST /v3/orders/estimates` với `group_service_id` tự xác định theo cân nặng/kích thước (BR-ahamove-006). Ahamove phục vụ địa chỉ và trả phí → hiện số phí để so sánh (1 dòng "Ahamove"). Không phục vụ địa chỉ hoặc dịch vụ lỗi → hiện "Không khả dụng" kèm lý do. Chưa nhận được kết quả tính phí → báo chưa tính được phí, cho thử lại, chưa cho chọn Ahamove |
| 4 | Phí Ahamove đã hiển thị hợp lệ | Chọn "Ahamove" trong danh sách | Hiện khối field riêng của Ahamove (bảng field ở trên) — field "Loại xe / dịch vụ" tự điền sẵn, không cần thao tác. Số điện thoại/địa chỉ người nhận sai định dạng → "Vui lòng nhập đúng số điện thoại người nhận."; vượt COD → "Số tiền thu hộ tối đa 10.000.000đ."; không nhập giá trị bảo hiểm khi không có COD mà đã chọn mua bảo hiểm → báo lỗi tại trường — giữ dữ liệu, chưa cho tạo vận đơn |
| 5 | Đang ở khối field riêng Ahamove | Thay đổi COD hoặc bật/tắt/sửa giá trị bảo hiểm | Gọi lại `POST /v3/orders/estimates`, cập nhật phí dự kiến (có thể kéo theo đổi lại "Loại xe / dịch vụ" tự điền nếu thay đổi khiến cân nặng/kích thước vượt ngưỡng). Phí không tính được hoặc địa chỉ/dịch vụ không khả dụng → báo lỗi tại phần phí, khóa thao tác tiếp tục tới khi có phí hợp lệ |
| 6 | Phí Ahamove hợp lệ | Kiểm tra lại thông tin người gửi/nhận, kiện hàng, loại xe/dịch vụ, COD, bảo hiểm, người trả phí, bấm "Thanh toán" | Chuẩn bị gửi yêu cầu tạo đơn Ahamove cùng lúc hoàn tất thanh toán đơn bán |
| 7 | Đã bấm "Thanh toán" | (Hệ thống tự động) | Gửi yêu cầu tạo đơn tới Ahamove — nội dung gửi đi xem bảng dưới đây; kết quả xem bảng Lỗi/ngoại lệ bên dưới |

**Nội dung gửi sang Ahamove khi tạo đơn (bước 7):**

| Nhóm | Thông tin gửi đi | Trường trong API Ahamove | Nguồn/ghi chú |
|---|---|---|---|
| Người gửi | Tên, số điện thoại, địa chỉ | `path[0].name`, `path[0].mobile`, `path[0].address` (+ `lat`/`lng`) | Theo địa chỉ lấy hàng mặc định dùng chung (FR-01 bước 6), không phải nhập lại |
| Người nhận | Tên, số điện thoại, địa chỉ | `path[1].name`, `path[1].mobile`, `path[1].address` (+ `lat`/`lng`) | Đã nhập ở bước 2 |
| Kiện hàng | Cân nặng, kích thước | `package_detail.weight`, `.length`, `.width`, `.height` | Đã nhập ở bước 2 |
| Dịch vụ | Nhóm dịch vụ theo cân nặng/kích thước | `group_service_id` | Hệ thống tự xác định (BR-ahamove-006), không phải lựa chọn của nhân viên bán hàng |
| Dịch vụ | Mức cồng kềnh (nếu dịch vụ xe máy) | `requests[]` (`BULKY`, kèm `tier_code`) | Theo lựa chọn/đề xuất ở bước 4 |
| Thanh toán | Người trả cước | `payment_method` (`CASH` / `CASH_BY_RECIPIENT`) | Theo lựa chọn ở bước 4; không gửi `BALANCE` (BR-ahamove-007) |
| Thanh toán | Thu hộ (COD) và số tiền | `path[1].cod` | Theo lựa chọn ở bước 4, nếu có |
| Thanh toán | Bảo hiểm hàng hóa | `requests[]` (`INSURANCE`); `path[1].item_value` nếu không có COD | Theo lựa chọn ở bước 4, nếu có |
| Thanh toán | Mã giảm giá | `promo_code` | Theo lựa chọn ở bước 4, nếu có |
| Đối chiếu | Mã đơn nội bộ | `path[1].tracking_number` | Hệ thống tự sinh theo BR-ahamove-004, dùng để chống tạo đơn trùng khi phải gọi lại |

**Lỗi/ngoại lệ (bước 4 và kết quả bước 7):**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| Ahamove trả lỗi kiểm tra dữ liệu (`BAD_REQUEST`, `MISSING_REQUIRED_INFO`, `MISSING_PATH_INFO`, `INVALID_MAX_DISTANCE`, `INVALID_MAX_COD`, `SERVICE_NOT_VALID_AT_PICKUP`, `INVALID_PICKUP_AREA`, `INVALID_DELIVERY_AREA`, `INVALID_SERVICE_HOUR`) | "Thông tin chưa hợp lệ, vui lòng kiểm tra lại {tên trường}." — chỉ rõ đúng trường cần sửa | Giữ nguyên dữ liệu trên form để sửa |
| Token tài khoản cha hết hạn (`NOT_AUTHORIZED`) | (không hiển thị lỗi kỹ thuật) | Tự gọi ngầm `POST /v3/accounts/token` làm mới token, thử lại 1 lần; vẫn lỗi → "Kết nối Ahamove đã hết hiệu lực. Vui lòng kết nối lại." |
| Mã đơn nội bộ trùng (`DUPLICATE_TRACKING_NUMBER`), hoặc mất kết nối/timeout | "Đang xác minh kết quả với Ahamove, vui lòng đợi trong giây lát." | Giữ đơn ở trạng thái "Đang xác minh", KHÔNG gọi tạo đơn lần nữa; đối chiếu bằng mã đơn nội bộ (BR-ahamove-004) trước khi cho thử lại, tránh tạo đơn trùng |
| Ahamove xác nhận tạo thành công | "Tạo đơn Ahamove thành công. Mã đơn: {order_id}." (toast — không phải popup kết quả) | Lưu mã đơn và phí Ahamove trả về; đơn chuyển trạng thái "Chờ lấy hàng"; màn Bán hàng đóng đơn, quay lại như bình thường |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-ahamove-003 | **Thu hộ (COD) tối đa 10.000.000đ/đơn** cho dịch vụ ứng COD dành cho khách hàng doanh nghiệp (đã xác nhận với Ahamove). **Bảo hiểm hàng hóa** không có 1 mức trần cố định — chi phí/mức bồi thường theo chính sách công bố tại ahamove.com/policy/compensation-policy, phụ thuộc giá trị khai báo + loại dịch vụ + điều kiện áp dụng. |
| BR-ahamove-004 | Mỗi đơn vận chuyển Ahamove dùng 1 mã đơn nội bộ (`tracking_number`) riêng để đối chiếu khi cần thử lại sau lỗi/timeout, tránh tạo đơn trùng (Ahamove tự chặn qua `DUPLICATE_TRACKING_NUMBER`). |
| BR-ahamove-005 | Hạn mức khối lượng/kích thước theo dịch vụ (đã xác nhận với Ahamove): xe máy tiêu chuẩn/siêu tốc tối đa 30kg/50×40×50cm; xe máy hàng cồng kềnh theo 4 mức `BULKY` (Mức 0→3, xem bảng FR-02 trường 3); xe tải/van 500kg–5 tấn tùy loại xe, kích thước tùy phương tiện. Ahamove **không chặn bằng lỗi API** khi vượt hạn mức — tài xế có quyền từ chối đơn sau khi đã nhận nếu hàng thực tế không đúng khai báo (rủi ro vận hành, không phải lỗi hệ thống). |
| BR-ahamove-006 | **(Quyết định v1)** EasyPOS luôn dùng `group_service_id` (không cho chọn từng `service_id` cụ thể): cân nặng/kích thước ≤ mức `BULKY` cao nhất (80kg/90×70×90cm) → nhóm xe máy (`BIKE`); vượt mức đó → nhóm xe tải (`TRUCK-500`). Hiển thị 1 dòng "Ahamove" duy nhất trong tab ĐVVC. |
| BR-ahamove-007 | **(Quyết định v1)** Không hỗ trợ `payment_method = BALANCE` — chỉ `CASH` (Shop trả) và `CASH_BY_RECIPIENT` (Khách trả). |
| BR-ahamove-008 | **(Quyết định v1)** Mỗi đơn vận chuyển Ahamove tạo từ màn Bán hàng luôn đúng 2 điểm (`path[0]` gửi, `path[1]` nhận) — không hỗ trợ tạo đơn nhiều điểm giao (multi-point). |

### 3.C.3 — FR-03: Theo dõi hành trình vận đơn (thay cho "In vận đơn")

**Nguồn:** `GET /v3/orders/<order_id>/shared-link` (Lấy link theo dõi hành trình).

> **Khác biệt quan trọng so với GHN:** rà soát đủ 11 API Order của Ahamove (Data Model, Ước tính phí, Tạo đơn, Hủy đơn, Lấy chi tiết đơn, Lấy chi tiết nhiều đơn, Lấy danh sách theo mã nội bộ, Lấy link hành trình, Lấy nhật ký callback, Thay đổi thông tin đơn, Đánh giá tài xế) — **không có bất kỳ API in nhãn/label/waybill nào**. Vì Ahamove là giao hàng tức thời (tài xế cầm hàng trực tiếp, không qua kho phân loại), nghiệp vụ "in vận đơn dán lên kiện hàng" của GHN **không áp dụng** cho Ahamove — thay bằng nút "Xem hành trình".
>
> **Phân biệt với tab "Lịch sử giao hàng" (FR-04, ngoài phạm vi tài liệu này) — không trùng nhau:** tab "Lịch sử giao hàng" chỉ hiện các **mốc trạng thái tĩnh** EasyPOS tự lưu từ webhook (vd "Chờ lấy hàng — 10:02"). Nút "Xem hành trình" ở đây mở một **trang bản đồ sống của Ahamove**, cho thấy vị trí GPS tài xế **ngay lúc đang xem** — dữ liệu này EasyPOS không có qua API nào khác, chỉ lấy được qua `shared_link`. Hai cái phục vụ 2 câu hỏi khác nhau: "đơn đã qua bước nào" (lịch sử) vs "tài xế đang ở đâu bây giờ" (hành trình).

**Màn hình:** Nút "Xem hành trình" xuất hiện ở **3 điểm vào** (không có bảng field nhập liệu — đây là thao tác 1 chạm, xem Luồng xử lý):

| # | Điểm vào | Điều kiện hiện |
|---|---|---|
| 1 | Icon ở cột Thao tác, màn Quản lý vận đơn (tab Ahamove) | Vận đơn đang ở nhóm "Giao đi" (`ASSIGNING`/`ACCEPTED`/`IN_PROCESS`) và chưa quá 3 tháng kể từ ngày tạo đơn |
| 2 | Nút ở footer popup Chi tiết vận đơn | Như trên |
| 3 | Nút ở footer popup Chi tiết hóa đơn | Như trên, và chỉ hiện khi chính lần Thanh toán đó vừa tạo đơn Ahamove thành công |

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép xem vị trí tài xế Ahamove đang giao hàng theo thời gian thực ngay trong EasyPOS, không cần tự tra cứu trên app Ahamove |
| Tác nhân | Nhân viên bán hàng, thu ngân, chủ shop |
| Điều kiện tiên quyết | Vận đơn Ahamove đã tạo thành công (FR-02); vận đơn đang ở nhóm "Giao đi"; chưa quá 3 tháng kể từ ngày tạo đơn |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Bấm "Xem hành trình" tại 1 trong 3 điểm vào | Mở ngay 1 tab trống (trong cùng thao tác bấm, tránh bị trình duyệt chặn cửa sổ mới) — chưa gọi Ahamove |
| 2 | Tab trống đã mở | (Hệ thống tự động) | Gọi `GET /v3/orders/<order_id>/shared-link`, nhận `shared_link` |
| 3 | Đã nhận `shared_link` | (Hệ thống tự động) | Chuyển tab trống sang `shared_link` (trang bản đồ theo dõi tài xế thời gian thực của Ahamove); nếu mở từ popup Chi tiết vận đơn/Chi tiết hóa đơn thì đóng popup đó, giữ nguyên màn nguồn |

**Lỗi/ngoại lệ:**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| Vận đơn không tồn tại hoặc không có quyền xem (`ORDER_NOT_FOUND`, `NOT_AUTHORIZED`) | "Không lấy được link theo dõi hành trình." | Đóng tab trống đã mở ở bước 1, không mở link |
| Lỗi hệ thống hoặc timeout | "Vui lòng thử lại." | Đóng tab trống, cho thử lại |
| Trình duyệt vẫn chặn tab mới | "Trình duyệt đã chặn cửa sổ xem hành trình. Vui lòng cho phép mở cửa sổ mới rồi thử lại." | Bỏ `shared_link` vừa nhận; lần bấm sau lấy lại link mới (cùng cơ chế mở-tab-trống-trước như "In vận đơn" GHN) |

**Quy tắc nghiệp vụ:** `shared_link` có hiệu lực **3 tháng** kể từ lúc tạo đơn, không phụ thuộc đơn đã `COMPLETED`/`CANCELLED` hay chưa (đã xác nhận với Ahamove, 2026-10-23) — vì vậy nút "Xem hành trình" **giữ hiển thị trong vòng 3 tháng kể từ ngày tạo đơn** kể cả khi đơn đã kết thúc (phục vụ tra cứu lại), khác GHN ẩn "In vận đơn" ngay khi đơn rời khỏi C01. Sau 3 tháng, ẩn thao tác này ở cả 3 điểm vào. *(Không tách thành bảng BR riêng — quy tắc này chỉ áp dụng đúng 1 điều kiện hiển thị, đã nêu đủ ở bảng Màn hình và Điều kiện tiên quyết.)*

### 3.C.4 — FR-04: Xem chi tiết vận đơn

**Nguồn:** `GET /v3/orders/<order_id>` (Lấy chi tiết đơn hàng), `GET /v3/orders/callback-logs` (Lấy nhật ký callback — chỉ dùng chẩn đoán, không phải nguồn hiển thị chính).

**Màn hình:** Popup "Chi tiết vận đơn", gồm 2 tab: "Thông tin vận đơn" và "Lịch sử giao hàng" — tái sử dụng khung màn hình chung đang dùng cho Goship/SPX/GHN. Mở từ màn Danh sách đơn hàng/Chi tiết đơn hàng.

**Nội dung hiển thị — tab "Thông tin vận đơn":**

| Nhóm | Thông tin hiển thị | Trường API | Nguồn/ghi chú |
|---|---|---|---|
| Chung | Mã đơn | `_id` | Ahamove cấp khi tạo đơn thành công (FR-02) |
| Chung | Đơn vị vận chuyển | — | Cố định "Ahamove" |
| Chung | Dịch vụ | `service_id` | Ahamove xác định cụ thể trong nhóm đã gửi (`group_service_id`, FR-02 BR-ahamove-006) |
| Chung | Trạng thái hiện tại | `status`/`sub_status` | Gom theo bảng ánh xạ 4 nhóm (xem BR-ahamove-009) |
| Chung | Các mốc thời gian | `order_time`, `accept_time`, `board_time`, `pickup_time`, `complete_time`, `cancel_time` | Ahamove trả về theo tiến trình đơn |
| Người gửi/nhận | Tên, số điện thoại, địa chỉ | `path[0]`/`path[1]` (`name`, `mobile`, `address`) | Người gửi theo địa chỉ lấy hàng mặc định; người nhận theo thông tin đã nhập ở FR-02 |
| Tài xế | Tên tài xế | `supplier_name` | Ahamove trả về sau khi có tài xế nhận đơn |
| Chi phí | Tổng phí, phí quãng đường, phí dịch vụ cộng thêm | `total_fee`/`total_price`, `distance_fee`, `request_fee`, `stop_fee`, `discount`, `total_pay` | Ahamove trả về khi ước tính/tạo đơn (FR-02) |
| Chi phí | Người trả cước | `payment_method` | Theo lựa chọn ở FR-02 |
| Kiện hàng | Cân nặng, kích thước | `package_detail` | Theo thông tin đã nhập ở FR-02 |
| Thanh toán | Thu hộ (COD) | `path[1].cod` | Theo lựa chọn ở FR-02 |

> Gọi lại `GET /v3/orders/<order_id>` khi mở popup để làm mới dữ liệu, không chỉ dựa vào dữ liệu đã lưu lúc tạo đơn (giống GHN).

**Nội dung hiển thị — tab "Lịch sử giao hàng":**

Hiển thị timeline các lần Ahamove cập nhật `status`/`sub_status`, kèm thời điểm tương ứng. Timeline dựng từ chuỗi webhook đã nhận (Ahamove gọi callback tới URL EasyPOS đã đăng ký khi tích hợp — không có API tự đăng ký động, đăng ký 1 lần qua liên hệ Ahamove), không phải 1 trường trạng thái tĩnh. Có thể đối chiếu bổ sung qua API Lấy nhật ký callback khi cần chẩn đoán sự cố, không dùng để hiển thị trực tiếp cho người dùng.

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép nhân viên bán hàng/chủ shop theo dõi trạng thái vận chuyển Ahamove tập trung trong EasyPOS (giải quyết khó khăn ở Mục 2.4) |
| Tác nhân | Hệ thống (nhận cập nhật từ Ahamove, chạy ngầm); Nhân viên bán hàng/chủ shop (xem) |
| Điều kiện tiên quyết | Đơn đã có vận đơn Ahamove (FR-02) |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Mở "Chi tiết vận đơn" từ danh sách/chi tiết đơn hàng | Hiện popup, mặc định ở tab "Thông tin vận đơn"; gọi lại `GET /v3/orders/<order_id>` để làm mới dữ liệu |
| 2 | Popup đang mở | Chuyển sang tab "Lịch sử giao hàng" | Hiện timeline các lần cập nhật trạng thái đã nhận, kèm thời điểm |
| 3 (ngầm) | Không có | (Không cần người dùng mở popup) | Ahamove gửi webhook mỗi khi `status`/`sub_status` thay đổi; hệ thống tự cập nhật — xem bảng Lỗi/ngoại lệ bên dưới |

**Lỗi/ngoại lệ (xử lý cập nhật trạng thái từ Ahamove):**

| Tình huống | Hành động hệ thống |
|---|---|
| Cập nhật khớp đúng mã đơn | Cập nhật trạng thái hiện tại và thêm vào lịch sử |
| Cập nhật trùng lặp (Ahamove gửi lại) | Không tạo thêm dòng lịch sử trùng |
| Cập nhật không khớp đơn nào hoặc không hợp lệ | Không cập nhật nhầm đơn khác; ghi nhận riêng để kiểm tra |
| **Cập nhật đến sai thứ tự hoặc cũ hơn trạng thái hiện tại đã lưu** (rủi ro thật với Ahamove do retry tới 100 phút) | **Không làm lùi trạng thái đang hiển thị**; vẫn lưu vào lịch sử theo đúng thời điểm callback đến |
| Webhook không đến hoặc đến trễ (kể cả sau khi Ahamove retry hết 5 lần) | Giữ trạng thái gần nhất đã có, hiển thị thời điểm cập nhật cuối cùng; **không tự suy đoán trạng thái mới**; lần mở popup kế tiếp tự đồng bộ lại qua bước 1 (không khôi phục được dòng lịch sử đã mất) |
| `status`/`sub_status` trả về chưa có trong bảng ánh xạ nhóm (gồm `CONFIRMING`, `PAYING`) | Hiển thị đúng trạng thái Ahamove trả về; không tự xếp nhầm vào nhóm Ngoại lệ, Hoàn trả hoặc Hủy (BR-ahamove-009) |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-ahamove-009 | Trạng thái vận đơn Ahamove được gom vào 4 nhóm hiển thị dùng chung với các đơn vị vận chuyển khác: **Giao đi** (`IDLE`/`ASSIGNING`/`ACCEPTED`/`IN_PROCESS`), **Hoàn trả** (`status = COMPLETED` **và** `sub_status` ∈ {`IN_RETURN`, `RETURNED`} — **phải kiểm tra `sub_status` TRƯỚC**, xem FR-06), **Kết thúc** (`status = COMPLETED` và `sub_status` KHÔNG thuộc nhóm Hoàn trả ở trên), **Ngoại lệ** (`path[i].status = FAILED`, hoặc lỗi lúc tạo đơn), **Hủy** (`CANCELLED`). Riêng `CONFIRMING`/`PAYING` (xuất hiện trong tài liệu Hủy đơn của Ahamove nhưng không có trong tài liệu "Dòng trạng thái đơn hàng") — chưa rõ ý nghĩa thật, xử lý theo đúng quy tắc "trạng thái chưa có trong bảng ánh xạ": hiển thị nguyên văn, không tự xếp nhóm; vẫn cho phép Hủy ở 2 trạng thái này theo đúng tài liệu Ahamove (FR-05). Vì mỗi đơn luôn đúng 2 điểm (BR-ahamove-008), không phát sinh "giao một phần" như GHN. |

> ⚠️ **Lưu ý quan trọng (đã xác nhận với Ahamove, đọc lại kỹ trang Dòng trạng thái đơn hàng, 2026-10-28):** `IN_RETURN`/`RETURNED` **không phải `status` độc lập** — là 2 giá trị `sub_status` khi `status` đã **= `COMPLETED`**. Ahamove dùng chung đúng 1 `status = COMPLETED` cho cả "giao thành công" lẫn "giao thất bại, đã hoàn về" — mọi điều kiện lọc theo `status = COMPLETED` (FR-04 hiển thị, FR-07 đối soát COD) **bắt buộc phải kiểm tra `sub_status` trước**, nếu không sẽ tính nhầm đơn hoàn hàng thành đơn giao thành công.

---

### 3.C.5 — FR-05: Hủy đơn hàng có vận đơn Ahamove

**Nguồn:** `DELETE /v3/orders/<order_id>` (Hủy đơn hàng).

> ⚠️ **Đã xác nhận với Ahamove (đọc lại kỹ, 2026-10-28):** `comment` **không phải free text do nhân viên tự gõ** — tài liệu Ahamove ghi rõ "`comment` đã được Ahamove chuẩn hóa tại [danh sách lý do hủy đơn]... đối tác chỉ cần sử dụng các lý do dành cho User". Tức `comment` phải lấy từ 1 danh sách lý do đã chuẩn hóa của Ahamove (file chia sẻ riêng, không có trong tài liệu API public) — giống hệt cách GHN bắt buộc `reason_code` lấy từ danh sách mã cố định. **Quyết định v1 (giống GHN dùng cố định `GHN-CANCEL-OTHER`):** bỏ hẳn ô nhập lý do khỏi UI, gửi cố định đúng 1 giá trị chuẩn hóa mặc định cho mọi lần hủy — giá trị cụ thể chưa có (xem Open Questions).

**Màn hình:** Popup xác nhận hủy, mở từ nút "Hủy" trên đơn có vận đơn Ahamove tại màn Danh sách đơn hàng/Chi tiết đơn hàng — **không có ô nhập lý do hủy** (khác bản nháp trước, đã sửa theo xác nhận API thật ở trên).

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép hủy đơn hàng đã tạo vận đơn Ahamove ngay trong EasyPOS khi cần (đổi ý, nhập sai, khách hủy...) |
| Tác nhân | Nhân viên bán hàng, thu ngân, chủ shop |
| Điều kiện tiên quyết | Đơn đã có vận đơn Ahamove (FR-02); trạng thái vận đơn đã lưu ∈ `{IDLE, ASSIGNING, ACCEPTED, CONFIRMING, PAYING}` (BR-ahamove-010) |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Trạng thái vận đơn ∈ tập cho phép hủy (BR-ahamove-010) | Bấm "Hủy" trên đơn có vận đơn Ahamove | Mở popup xác nhận hủy — không có ô nhập lý do (BR-ahamove-011) |
| 2 | Popup đang mở | Bấm ✕/đóng popup trước khi xác nhận | Đóng popup, giữ nguyên, không gọi Ahamove |
| 3 | Popup đang mở | Bấm "Xác nhận hủy" | Khóa nút ngay lập tức, chỉ mở lại khi có phản hồi hệ thống (BR-ahamove-016); gọi `DELETE /v3/orders/<order_id>` kèm `comment` = 1 giá trị chuẩn hóa cố định (BR-ahamove-011). Kết quả xem bảng Lỗi/ngoại lệ bên dưới |
| 4 (tự động) | Ahamove xác nhận hủy thành công | (Hệ thống tự động) | Toast "Hủy đơn hàng thành công."; chuyển cả đơn hàng và vận đơn sang "Đã hủy"; mã đơn (`order_id`) vẫn giữ nguyên để tra cứu sau (giống GHN giữ `order_code` sau hủy); nút "Xem hành trình" (FR-03) tự ẩn vì đơn rời khỏi nhóm "Giao đi" |

**Lỗi/ngoại lệ:**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| `406 INVALID_ORDER_STATUS` (vận đơn vừa chuyển `IN_PROCESS` — tài xế đã lấy hàng — hoặc trạng thái khác không cho hủy) | "Huỷ đơn hàng thất bại." | Không hủy; làm mới trạng thái đơn, mở lại nút "Xác nhận hủy" |
| `401 NOT_AUTHORIZED` (kết nối Ahamove không còn hiệu lực) | "Huỷ đơn hàng thất bại." | Không hủy; cần kết nối lại (FR-01) |
| `404 ORDER_NOT_FOUND` hoặc lỗi hệ thống/timeout | "Huỷ đơn hàng thất bại." | Không hủy; cho thử lại, mở lại nút |
| Ahamove xác nhận hủy thành công (`200 OK`) | "Hủy đơn hàng thành công." (toast) | Chuyển đơn hàng + vận đơn sang "Đã hủy" |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-ahamove-010 | Điều kiện cho phép hủy: trạng thái đã lưu ∈ `{IDLE, ASSIGNING, ACCEPTED, CONFIRMING, PAYING}`. Khác GHN, Ahamove **không cho hủy khi đã `IN_PROCESS`** (tài xế đã lấy hàng) — chặt hơn GHN (GHN còn cho hủy ở "Đang lấy hàng"). |
| BR-ahamove-011 | `comment` (lý do hủy gửi Ahamove) **không phải free text** — phải là giá trị lấy từ danh sách lý do đã chuẩn hóa của Ahamove (dành cho vai trò "User"), không có trong tài liệu API public. **Quyết định v1:** EasyPOS không hỏi nhân viên bán hàng, gửi cố định 1 giá trị chuẩn hóa mặc định cho mọi lần hủy (giống GHN dùng cố định `GHN-CANCEL-OTHER`) — giá trị cụ thể chưa có, xem Open Questions. |
| BR-ahamove-012 | Hủy đơn hàng và vận đơn Ahamove là một thao tác duy nhất, không thể tách — giống nguyên tắc BR-ghn-express-006/009 của GHN. |
| BR-ahamove-016 | Nút "Xác nhận hủy" disable ngay khi bấm, chỉ mở lại khi có phản hồi hệ thống (debounce phía FE); một phiên xác nhận chỉ gửi đúng 1 yêu cầu hủy — giống nguyên tắc BR-ghn-express-013 của GHN, áp dụng y hệt vì là logic phía EasyPOS không phụ thuộc API đối tác. |

---

### 3.C.6 — FR-06: Giao thất bại và hoàn hàng

**Nguồn:** Webhook cập nhật `sub_status` (`FAILED` qua `path[1].status`, `IN_RETURN`, `RETURNED`) trên **cùng 1 đơn Ahamove gốc** — Ahamove không có API/luồng "hoàn trả" riêng, không có mã vận đơn hoàn hay khái niệm tương đương `PartialReturnCode` của GHN.

> ⚠️ `status` tổng của đơn vẫn là `COMPLETED` **xuyên suốt** cả quá trình hoàn (không đổi sang `status` khác) — chỉ `sub_status` thay đổi, xem BR-ahamove-009. Vì v1 mỗi đơn luôn đúng 2 điểm (BR-ahamove-008), không có trường hợp "hoàn một phần".

| sub_status | Ý nghĩa |
|---|---|
| (`path[1].status = FAILED`) | Giao không thành công — lý do tự do trong `fail_comment` (Ahamove **không có bảng mã lý do chuẩn hóa** như `GHN-DFC*` của GHN) |
| `IN_RETURN` | Tài xế đang mang hàng quay lại điểm gửi |
| `RETURNED` | Hàng đã về tới điểm gửi |

**Màn hình:** Tái sử dụng toàn bộ khung màn hình "Đơn hoàn vận chuyển" và logic kho/hóa đơn của SPX mục 3.12 (BR-ahamove-013) — chỉ nêu điểm khác Ahamove. Banner "{n} đơn hàng giao không thành công" tại Quản lý vận đơn khi có đơn `path[1].status = FAILED`.

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Ghi nhận giao thất bại và xử lý hàng hoàn về từ Ahamove tập trung trong EasyPOS, tái dùng luồng kho/hóa đơn đã có của SPX |
| Tác nhân | Hệ thống (nhận webhook, chạy ngầm); Nhân viên kho/bán hàng (xác nhận nhận hàng hoàn) |
| Điều kiện tiên quyết | Đơn đã có vận đơn Ahamove (FR-02) và đang gặp sự cố giao hàng |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 (ngầm) | `path[1].status` chuyển `FAILED` (qua webhook) | (Hệ thống tự động) | Hiện banner "{n} đơn hàng giao không thành công" tại Quản lý vận đơn, hiện lý do thô từ `fail_comment` |
| 2 | Đơn đang `FAILED` | Không có thao tác "Yêu cầu hoàn" như GHN (`switch-status` sang `return`) | Việc tài xế quay về là hành vi tự động của Ahamove — EasyPOS chỉ nhận được `sub_status` qua webhook, không chủ động kích hoạt được |
| 3 (ngầm) | `sub_status` chuyển `IN_RETURN` (qua webhook) | (Hệ thống tự động) | Cập nhật trạng thái hiển thị "Đang hoàn" (nhóm Hoàn trả, BR-ahamove-009) |
| 4 (ngầm) | `sub_status` chuyển `RETURNED` (qua webhook), hồ sơ chưa được xác nhận trước đó, hóa đơn hợp lệ | (Hệ thống tự động) | Hiện nút "Xác nhận hàng hoàn" tại "Đơn hoàn vận chuyển" (BR-ahamove-017) |
| 5 | Nút "Xác nhận hàng hoàn" đang hiện | Bấm "Xác nhận hàng hoàn" | Chạy luồng kiểm hàng, nhập kho, hóa đơn điều chỉnh giữ nguyên như SPX mục 3.12; đánh dấu hồ sơ "Đã xử lý" |

**Lỗi/ngoại lệ (xử lý webhook lặp/điều kiện hiển thị):**

| Tình huống | Hành động hệ thống |
|---|---|
| Webhook `RETURNED` gửi lặp (Ahamove retry) nhưng hồ sơ đã "Đã xử lý" | Bỏ qua, không tạo thêm đơn Trả hàng/chứng từ kho/hóa đơn trùng; chỉ ghi nhận vào lịch sử (BR-ahamove-017) |
| Webhook `RETURNED` gửi lặp, hồ sơ chưa được xác nhận | Giữ nguyên nút "Xác nhận hàng hoàn" đang hiện, không tạo thêm bản ghi trùng |
| `sub_status = RETURNED` nhưng điều kiện hóa đơn chưa thỏa | Chưa hiện nút "Xác nhận hàng hoàn" cho tới khi điều kiện hóa đơn cho phép (giống BR-ghn-express-022 của GHN) |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-ahamove-013 | FR-06 áp dụng toàn bộ giao diện, logic kho và logic hóa đơn của SPX mục 3.12; chỉ khác các điểm nêu ở trên (không có "Yêu cầu hoàn" chủ động, không có bảng mã lý do giao thất bại chuẩn hóa, không có badge "Đã thanh toán phí hoàn" do Ahamove không trả field phí hoàn tách riêng). |
| BR-ahamove-014 | Đơn Trả hàng, tồn kho, phiếu kho, hóa đơn điều chỉnh chỉ phát sinh **sau khi nhân viên xác nhận nhận hàng thực tế** khi `sub_status = RETURNED` — trạng thái webhook một mình không tự phát sinh các thứ này (giống BR-ghn-express-025 của GHN). |
| BR-ahamove-017 | Nút "Xác nhận hàng hoàn" chỉ hiện khi `sub_status` hiện tại = `RETURNED`, hồ sơ chưa được xác nhận trước đó, và điều kiện hóa đơn cho phép (giống BR-ghn-express-022 của GHN). Webhook `RETURNED` gửi lặp không được tạo trùng đơn Trả hàng/chứng từ kho/hóa đơn (giống BR-ghn-express-028 của GHN). |

---

### 3.C.7 — FR-07: Đối soát COD

**Nguồn:** `GET /v3/orders/<order_id>` (dữ liệu cuối); dữ liệu đầu lấy từ response `POST /v3/orders` lúc tạo đơn (FR-02).

> ⚠️ **Lỗ hổng dữ liệu đáng kể (đã rà soát 4 lần — từ khóa + dump nguyên văn JSON mẫu của Order Data Model lẫn Webhook):** Ahamove **không có field trạng thái thanh toán/COD nào tương đương** `is_cod_collected`/`is_cod_transferred`/`cod_transfer_date` của GHN hay `paymentStatus` của VNPost (đơn vị tích hợp song song, cũng có field này — xem `docs/vnpost/flow-mau/flow.md` FR-07). Vì GHN và VNPost đều có field này sẵn ngay trong API chi tiết đơn thông thường (không phải API riêng), nhiều khả năng đây là lỗ hổng tài liệu public hơn là Ahamove thực sự không hỗ trợ — xem Open Questions (FR-07, ưu tiên cao) để xin bổ sung field, không tự kết luận "không có" khi thiếu dữ liệu nguồn.

**Màn hình:** Tái sử dụng khung Danh sách phiếu đối soát + modal 2 bước dùng chung SPX/GHN — khác biệt: **không tự động tính "Khớp"/"Lệch"** cho vận đơn Ahamove như GHN đang làm; kết quả mỗi dòng cố định là **"Cần đối chiếu thủ công"**.

| Nhóm | Thông tin hiển thị | Trường API | Nguồn/ghi chú |
|---|---|---|---|
| Dữ liệu đầu | COD HT | `path[1].cod` | Response `POST /v3/orders` lúc tạo đơn (FR-02) |
| Dữ liệu đầu | Người trả phí | `payment_method` | Theo lựa chọn ở FR-02 |
| Dữ liệu đầu | Phí HT | `total_fee`/`total_price` | Response Tạo đơn (FR-02) |
| Dữ liệu cuối | COD/phí hiện tại theo dữ liệu Ahamove đang lưu | (các field tương ứng) | `GET /v3/orders/<order_id>`, lấy nguyên trạng, không chạy qua công thức tính Lệch |
| Kết quả đối soát | Cố định **"Cần đối chiếu thủ công"** | — | Không tự tính Khớp/Lệch do thiếu field xác nhận đã thu/đã chuyển COD (xem Open Questions) |

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép kế toán/chủ shop đối soát COD các vận đơn Ahamove đã giao thành công, tập trung trong EasyPOS |
| Tác nhân | Kế toán/thu ngân/chủ shop |
| Điều kiện tiên quyết | Vận đơn Ahamove ở `status = COMPLETED` **và** `sub_status` KHÔNG thuộc `{IN_RETURN, RETURNED}` (BR-ahamove-009), có COD > 0 |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Mở màn Danh sách phiếu đối soát, lọc Ahamove | Liệt kê các vận đơn đủ điều kiện (xem Điều kiện tiên quyết); **loại trừ** đơn `status = COMPLETED` nhưng `sub_status = RETURNED` (đơn hoàn hàng, xử lý ở FR-06 — không thu được tiền từ người nhận nên không đưa vào đối soát COD) |
| 2 | Danh sách đã hiện | Mở 1 dòng để xem chi tiết | Gọi lại `GET /v3/orders/<order_id>` làm mới dữ liệu, hiển thị dữ liệu đầu/cuối theo bảng field ở trên, kết quả cố định "Cần đối chiếu thủ công" |
| 3 | Đã đối chiếu xong với sao kê/thông báo thực tế từ Ahamove (ngoài EasyPOS) | Tự đánh dấu "Đã đối soát" | Lưu trạng thái đã đối soát cho dòng đó — hệ thống không tự kiểm tra đúng/sai, không chặn thao tác này |

**Lỗi/ngoại lệ:**

| Tình huống | Hành động hệ thống |
|---|---|
| Gọi `GET /v3/orders/<order_id>` lỗi hệ thống/timeout lúc mở chi tiết | Hiện dữ liệu đã lưu lần gần nhất kèm cảnh báo "Chưa lấy được dữ liệu mới nhất.", cho thử lại |

**Quy tắc nghiệp vụ:** Điều kiện "vận đơn được đối soát" dùng lại đúng quy tắc phân nhóm trạng thái đã có ở BR-ahamove-009 (`status = COMPLETED` và `sub_status` không thuộc nhóm Hoàn trả) — không tách thành bảng BR riêng vì chỉ áp dụng lại 1 điều kiện đã định nghĩa sẵn. Nếu sau này Ahamove bổ sung field "đã thu COD"/"đã chuyển khoản" đáng tin cậy (xem Open Questions), nâng cấp lại thành tự động tính Khớp/Lệch như GHN — không thuộc phạm vi v1 này.

---

## 4. Open Questions

Không có câu hỏi nào còn **chặn** việc triển khai v1 — toàn bộ đã có quyết định an toàn (xem các mục "Quyết định v1" rải trong từng FR ở trên). 4 câu hỏi dưới đây **cần hỏi Ahamove** để hoàn thiện/tối ưu ở bản sau, không chặn release v1:

- [ ] 🔶 **[FR-05] Danh sách lý do hủy đơn đã chuẩn hóa dành cho vai trò "User"** (file Ahamove nhắc tới nhưng không public) gồm những giá trị cụ thể nào? Cần để chọn đúng 1 giá trị `comment` cố định gửi cho mọi lần hủy đơn (tương tự GHN dùng cố định `GHN-CANCEL-OTHER`). V1 tạm gửi 1 giá trị placeholder, cần Ahamove xác nhận giá trị đúng trước khi lên production.
- [ ] 🔶 **[FR-06] Ahamove có sub_status nào tương đương "hoàn thất bại" không** (trường hợp tài xế mang hàng quay về nhưng không giao lại được cho người gửi)? Tài liệu hiện chỉ thấy `IN_RETURN`/`RETURNED`, không thấy trạng thái trung gian — cần xác nhận để tránh trường hợp hàng kẹt ở `IN_RETURN` vô thời hạn mà EasyPOS không biết/xử lý được.
- [ ] 🔶 **[FR-07 — ưu tiên cao] `GET /v3/orders/<order_id>` có thể bổ sung field dạng `is_cod_collected`/`is_cod_transferred` không?** Đã xác nhận field này chưa có trong response hiện tại (rà 4 lần, kể cả dump JSON mẫu). GHN và VNPost đều có field tương đương ngay trong API chi tiết đơn thông thường — đây là 1 yêu cầu bổ sung field nhỏ, không phải đòi hỏi hệ thống đối soát mới. Thiếu field này thì FR-07 chỉ dừng ở mức hiển thị dữ liệu + đối chiếu thủ công, không tự tính được Khớp/Lệch như GHN.
- [ ] 🔶 **[Ảnh hưởng FR-03/04/07] Sau khi ngắt kết nối (FR-01), các đơn cũ đã tạo trước đó còn tra cứu được qua API bằng token tài khoản cha không?** Nếu Ahamove từ chối truy vấn đơn của tài khoản con đã xóa, 3 FR này sẽ không làm mới được dữ liệu cho đơn cũ sau khi ngắt kết nối (dữ liệu đã lưu lúc tạo đơn vẫn còn, chỉ không "làm mới" được nữa) — chưa có nguồn xác nhận.

Chi tiết nguồn/phân tích đầy đủ cho từng câu hỏi: xem `docs/ahamove/flow-mau/flow.md` Mục 3.
