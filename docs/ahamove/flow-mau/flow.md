# Luồng giải pháp nghiệp vụ — Tích hợp Ahamove

> Viết dựa trên **Ahamove API Reference v3.0.0** (https://developers.ahamove.com/docs/api-reference/ — các trang con: Account APIs, Master Data, Order APIs, Order Status Flow, Payment Flow, Webhook — đã fetch và đối chiếu lại 2 lượt để xác nhận field/trạng thái chính xác, ngày 2026-10-23), dùng khung cấu trúc tương tự tài liệu tích hợp mẫu [[docs/ghn-express/flow-mau/flow.md|GHN]]. Confluence nội bộ chưa có trang riêng cho Ahamove tại thời điểm viết — tài liệu này là bản nháp đầu tiên, chưa qua review BA/CSKH phụ trách Ahamove.
>
> Khác với GHN, Ahamove là dịch vụ **giao hàng tức thời/same-day** (tài xế xe máy/ô tô tải nhận và giao trực tiếp, không qua kho phân loại trung chuyển) — nhiều khái niệm của GHN (nhãn vận đơn, bưu cục, hoàn hàng nhiều giai đoạn) không tồn tại hoặc không áp dụng tương tự. Những chỗ khác biệt được ghi rõ, không suy diễn theo khuôn GHN.

## 1. Mục tiêu

Cho phép chủ shop kết nối tài khoản Ahamove (đã có sẵn trên app Ahamove) ngay trong EasyPOS, và cho phép nhân viên bán hàng tạo đơn giao hàng Ahamove ngay tại màn Bán hàng — so sánh phí với Goship/SPX/GHN đang có, theo dõi hành trình/trạng thái tập trung trong EasyPOS thay vì tra cứu chéo trên app Ahamove.

**Quyết định (v1):** coi như chưa có khách hàng EasyPOS nào dùng Ahamove trước đó — không có số liệu đo lường được về mức độ tốn thời gian/sai lệch dữ liệu để trích dẫn, nên tài liệu này **không nêu "khó khăn hiện tại" dưới dạng số liệu**. Lý do làm feature đơn giản là mở rộng danh mục đơn vị vận chuyển tích hợp sẵn trong EasyPOS (đã có Goship/SPX/GHN, nay thêm Ahamove) để đáp ứng nhu cầu shop muốn dùng Ahamove mà không phải thao tác tay trên 2 hệ thống — không cần chờ số liệu định lượng mới triển khai.

Cơ chế xác thực/liên kết Ahamove khác cả SPX lẫn GHN: Ahamove không dùng User ID/Secret Key nhập tay (như SPX), cũng không dùng OTP xác thực tức thời kèm "mã shop" (như GHN). Ahamove dùng mô hình **tài khoản cha/con**: EasyPOS giữ **1 tài khoản Ahamove cha duy nhất dùng chung cho toàn hệ thống** (đã gắn `partner`, do đội kỹ thuật EasyPOS quản lý — quyết định v1: dùng chung 1 cha, không tạo riêng theo từng shop/tenant để đơn giản hóa vận hành và cấp quyền), mỗi shop EasyPOS muốn dùng Ahamove sẽ được thêm làm **tài khoản con** bằng số điện thoại, xác thực qua mã kích hoạt Ahamove gửi SMS tới chính số điện thoại đó.

---

## 2. Luồng nghiệp vụ chính

Figma: chưa có — chưa thấy link thiết kế nào được cung cấp cho feature Ahamove (khác GHN đã có Figma kèm theo nguồn).

### FR-01 — Kết nối tài khoản Ahamove

**Nguồn:** `POST /v3/accounts/childs` (Thêm tài khoản con), `POST /v3/accounts/childs/<child_id>/activate` (Kích hoạt tài khoản con).

0. Thẻ "Ahamove" tại màn Cấu hình vận chuyển (Cài đặt) hiện khối giới thiệu đơn giản, không kèm link đăng ký/hướng dẫn nào. **Quyết định (đã chốt):** EasyPOS chỉ hỗ trợ liên kết shop **đã có sẵn** tài khoản Ahamove — không dùng API `POST /v3/accounts` (Register Account) để tự tạo tài khoản mới hộ shop, và cũng không dẫn link ra ngoài để tự đăng ký (giữ màn đơn giản, không thêm nhánh xử lý).
1. Bấm "Kết nối" ở thẻ Ahamove → mở modal "Kết nối tài khoản Ahamove", hiện ô nhập **Số điện thoại chủ shop**. Không có ô "Mã shop" (Ahamove không có khái niệm shop code như GHN — chỉ định danh bằng số điện thoại).
2. Nhập số điện thoại, bấm "Gửi mã xác thực".
   - Trống → "Vui lòng nhập số điện thoại.", khóa nút. Sai định dạng → "Vui lòng nhập đúng số điện thoại.", khóa nút (khớp lỗi API `INVALID_PHONE_NUMBER`).
   - Hợp lệ → EasyPOS gọi `POST /v3/accounts/childs` (`child_id` = số điện thoại, token của tài khoản cha) → Ahamove tự gửi SMS chứa **mã kích hoạt** (`activation_code`) tới số vừa nhập, chuyển sang màn nhập mã.
3. Màn nhập mã tự hiện: ô **Mã xác thực** (label kèm số điện thoại đã che 2 đầu) kèm đồng hồ đếm ngược **10 phút** (TTL `activation_code` đã xác nhận với Ahamove) + link "Gửi lại mã" — hết hạn thì bấm gửi lại để nhận mã mới. Ahamove **chưa giới hạn số lần gửi lại** (đã xác nhận), nên không cần cơ chế khóa/đếm số lần, nhưng vẫn nên có cooldown ngắn giữa 2 lần bấm liên tiếp để tránh spam (chưa có số cụ thể từ Ahamove — UX mặc định, không phải ràng buộc nghiệp vụ bắt buộc).
4. Nhập mã, bấm "Kết nối" → gọi `POST /v3/accounts/childs/<child_id>/activate` (`child_id`, `activation_code`).
   - Thiếu mã → báo lỗi tại trường, khóa nút.
5. Kết quả (đối chiếu đúng mã lỗi Ahamove trả về):
   - Số điện thoại không hợp lệ (`INVALID_PHONE_NUMBER`, lúc gọi Thêm tài khoản con) → "Số điện thoại không hợp lệ.", dừng ở bước nhập số điện thoại, không gửi SMS.
   - Tài khoản (số điện thoại) không tồn tại trên Ahamove (`NOT_FOUND`) → "Số điện thoại này chưa có tài khoản Ahamove.", dừng ở bước nhập số điện thoại (giả định cách diễn đạt tương tự GHN cho mã lỗi `NOT_FOUND` ở bước Thêm tài khoản con — đủ an toàn để triển khai v1, chỉnh lại sau nếu thực tế khác).
   - Số điện thoại đã thuộc một tài khoản cha khác (`PARENT_ACCOUNT_EXISTED`, ở cả bước Thêm lẫn bước Kích hoạt) → "Số điện thoại này đã được kết nối với một tài khoản khác.", hiển thị trạng thái tương ứng, không tạo liên kết trùng.
   - Tài khoản con và tài khoản cha không cùng partner (`ACCOUNT_NOT_SAME_PARTNER`) → "Không thể liên kết tài khoản này.", ghi log kèm mã lỗi.
   - Mã kích hoạt sai hoặc hết hạn sau 10 phút (`INVALID_ACTIVATION_CODE`) → "Mã xác thực không đúng hoặc đã hết hạn. Vui lòng kiểm tra lại hoặc gửi lại mã mới.", giữ màn và dữ liệu đã nhập, cho bấm "Gửi lại mã" ngay (không giới hạn số lần).
   - Tài khoản cha chưa gắn partner / chính nó là tài khoản con (`NOT_AUTHORIZED`) → lỗi cấu hình hệ thống, không phải lỗi người dùng — cần đội kỹ thuật EasyPOS xử lý tài khoản cha trước.
   - Ahamove xác nhận thành công (trả về `_id`, `name`, `partner`, `parent_id`) → "Kết nối Ahamove thành công!"; lưu số điện thoại (`child_id`) + `parent_id`, thẻ Ahamove chuyển sang "Đã kết nối", đóng modal.
   - Lỗi hệ thống 500/503 → "Không thể kết nối lúc này. Vui lòng thử lại sau.", giữ modal và dữ liệu đã nhập.
6. Bấm ✕/"Hủy" trước khi xác nhận thành công → đóng modal, không lưu kết nối. Không có API hủy/thu hồi `activation_code` — mã vẫn còn hiệu lực tới khi hết hạn tự nhiên (10 phút kể từ lúc gửi).
7. Kết nối thành công tự động kéo theo: thiết lập địa chỉ lấy hàng và cấu hình vận chuyển mặc định đang dùng chung cho Goship/SPX/GHN cũng áp dụng cho Ahamove — **quyết định: giữ đúng pattern 3 đối tác hiện có**, không làm màn thiết lập riêng cho Ahamove.
8. **Ngắt kết nối** (đã chốt — do cơ chế cha/con của Ahamove bắt buộc phải có): bấm "Ngắt kết nối" ở thẻ Ahamove (đang "Đã kết nối").
   - **Nguồn:** `DELETE /v3/accounts/childs/<child_id>` (Xóa tài khoản con) — Ahamove công bố rõ 2 điều kiện bắt buộc: "tài khoản con không có đơn hàng nào đang được thực hiện" và "đã thanh toán xong công nợ", gộp chung **1 mã lỗi duy nhất `402 NOT_ALLOWED`** cho cả 2 trường hợp (Ahamove không phân biệt được qua mã lỗi là do đơn hay do nợ).
   - Còn đơn Ahamove đang ở nhóm "Giao đi" (chưa `COMPLETED`/`CANCELLED`) → EasyPOS **tự kiểm tra trước bằng dữ liệu đơn hàng đã có**, hiện ngay **popup báo lỗi** "Còn đơn đang giao bằng Ahamove, vui lòng xử lý xong rồi mới ngắt kết nối." thay vì popup xác nhận, không gọi Ahamove (phản hồi nhanh hơn, không cần chờ API) — nút "Ngắt kết nối" vẫn luôn bấm được bình thường, không ẩn/khóa trước.
   - Không còn đơn đang giao → mở **popup xác nhận** ngắt kết nối. Bấm "Xác nhận" → gọi `DELETE /v3/accounts/childs/<child_id>`. Ahamove trả `402 NOT_ALLOWED` (còn đơn đang thực hiện HOẶC còn công nợ — không phân biệt được) → giữ popup, báo lỗi ngay trong popup đó: "Không thể ngắt kết nối: tài khoản còn đơn hàng đang thực hiện hoặc còn công nợ chưa thanh toán với Ahamove. Vui lòng kiểm tra lại.", giữ nguyên kết nối, không xóa dữ liệu. Ahamove trả `200 OK` → đóng popup, toast "Đã ngắt kết nối Ahamove.", xóa dữ liệu kết nối đã lưu, thẻ Ahamove chuyển lại "Chưa kết nối".
   - Muốn dùng lại Ahamove sau khi ngắt → phải chạy lại từ đầu luồng Kết nối (bước 1), luôn cần mã kích hoạt mới — mỗi lần gọi "Thêm tài khoản con" đều tự gửi SMS mới, không có cách tái dùng mã cũ (BR-ahamove-001).
   - **Trường hợp shop vừa còn đơn đang giao vừa còn công nợ (không phải thiếu sót, là hệ quả tất yếu của cách chia 2 bước trên):** lần bấm đầu tiên chỉ thấy lỗi "Còn đơn đang giao..." vì EasyPOS chặn ngay ở bước kiểm tra nội bộ, **chưa từng gọi tới Ahamove** nên chưa biết có còn nợ hay không. Sau khi xử lý xong đơn, bấm "Ngắt kết nối" lần nữa mới qua được bước kiểm tra nội bộ, gọi API thật và gặp tiếp lỗi `402 NOT_ALLOWED` do còn nợ. Tức là phải xử lý xong đơn trước thì mới biết tiếp có nợ hay không — không gộp báo được cả 2 lỗi trong cùng 1 lần bấm.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-ahamove-001 | Mã kích hoạt (`activation_code`) gửi qua SMS tới số điện thoại chủ shop khi gọi API Thêm tài khoản con; **hiệu lực 10 phút kể từ lúc gửi** (đã xác nhận với Ahamove), hết hạn thì bấm "Gửi lại mã" để nhận mã mới. **Không giới hạn số lần gửi lại** (đã xác nhận với Ahamove). Mỗi lần gọi API này (kể cả khi kết nối lại sau khi đã ngắt) đều gửi SMS mới — không có cách bỏ qua bước xác thực. |
| BR-ahamove-002 | Một số điện thoại (tài khoản con) chỉ thuộc đúng 1 tài khoản cha tại một thời điểm — Ahamove từ chối (`PARENT_ACCOUNT_EXISTED`) nếu số đã có cha. Muốn liên kết lại số đã có cha (kể cả cha là chính EasyPOS) thì bắt buộc phải ngắt kết nối (xóa khỏi cha) trước. |
| BR-ahamove-015 | **Điều kiện cho phép ngắt kết nối** (Ahamove công bố rõ, API Xóa tài khoản con): không còn đơn hàng nào đang được thực hiện **và** đã thanh toán xong công nợ — 2 điều kiện này dùng chung **1 mã lỗi `402 NOT_ALLOWED`**, Ahamove không phân biệt được qua mã lỗi. EasyPOS tự kiểm tra trước điều kiện "còn đơn" bằng dữ liệu nội bộ (phản hồi nhanh, không cần gọi Ahamove); điều kiện "còn công nợ" chỉ phát hiện được qua kết quả gọi API thật (EasyPOS không có cách tự xác nhận trước). Ngắt kết nối thành công thì xóa toàn bộ dữ liệu liên kết đã lưu. |

---

### FR-02 — Tạo đơn vận chuyển Ahamove từ đơn bán hàng

**Nguồn:** `POST /v3/orders/estimates` (Ước tính phí), `POST /v3/orders` (Tạo đơn), `GET /v3/services` (Danh sách dịch vụ theo khu vực).

**Màn hình:** Tại màn **Bán hàng**, tab "Chi tiết đơn hàng" + tab "ĐVVC" — bổ sung Ahamove vào danh sách đơn vị hiện có (Goship/SPX/GHN), không phải màn/popup riêng.

1. Nhân viên bán hàng chọn vận chuyển cho đơn đang tạo. Đơn đã hủy hoặc đã có vận đơn Ahamove → không cho tạo vận đơn mới. **Quyết định (đã chốt): v1 mỗi đơn luôn đúng 2 điểm** (`path[0]` = nơi gửi, `path[1]` = nơi nhận) — không hỗ trợ tạo đơn nhiều điểm giao (multi-point) từ màn Bán hàng, nên không phát sinh khái niệm "giao một phần" ở FR-04/FR-06.
2. Nhập địa chỉ người nhận + kiện hàng (`package_detail`: `weight`, `length`, `width`, `height`). **Đã xác nhận với Ahamove — có hạn mức rõ ràng theo từng loại dịch vụ, nhưng Ahamove không chặn bằng lỗi API khi vượt (khác GHN chặn ngay lúc tạo đơn ở 50kg/200cm):**
   - **Xe máy tiêu chuẩn/siêu tốc (không khai cồng kềnh):** tối đa **30kg**, kích thước tối đa **50×40×50cm**.
   - **Xe máy — hàng cồng kềnh (khai mức `BULKY` tương ứng):**

     | Mức | Kích thước tối đa (D×R×C) | Khối lượng tối đa |
     |---|---|---|
     | Mức 0 | 50×40×50cm | 30kg |
     | Mức 1 | 60×50×60cm | 40kg |
     | Mức 2 | 70×60×70cm | 60kg |
     | Mức 3 | 90×70×90cm | 80kg |

     Không khai đúng mức vẫn tạo đơn được (Ahamove không có lỗi API chặn), nhưng **tài xế có quyền từ chối đơn sau khi đã nhận** nếu hàng thực tế vượt mức đã khai — rủi ro nghiệp vụ thật, không phải lỗi hệ thống.
   - **Xe tải/van:** tải trọng theo loại xe, từ **500kg đến 5 tấn**; giới hạn kích thước tùy loại phương tiện cụ thể được chọn (không có 1 con số chung) — không có phụ phí cồng kềnh, Ahamove không kiểm tra kích thước giúp qua API, trách nhiệm đảm bảo hàng đúng kích thước xe thuộc về shop.
3. EasyPOS gọi `POST /v3/orders/estimates` với `path` (≥2 điểm), `services` (danh sách `service_id` khả dụng tại khu vực, lấy từ `GET /v3/services` theo `city_id`/tọa độ), `payment_method`, `package_detail`.
   - Ahamove phục vụ địa chỉ → trả mảng ước tính phí theo từng `service_id` (`distance_fee`, `request_fee`, `stop_fee`, `vat_fee`, `discount`, `total_fee`, `total_price`) → hiện để so sánh.
   - Không phục vụ hoặc lỗi dịch vụ (`SERVICE_NOT_VALID_AT_PICKUP`, `INVALID_PICKUP_AREA`, `INVALID_DELIVERY_AREA`, `INVALID_MAX_DISTANCE`, `SERVICE_NOT_FOUND`) → "Không khả dụng" kèm lý do.
   - Chưa nhận được kết quả → báo chưa tính được phí, cho thử lại.
4. **Quyết định (đã chốt, v1 đơn giản hóa — đã đối chiếu khớp Figma node 11030:110344 "Ahamove/Tạo đơn/Desktop"):** EasyPOS dùng `group_service_id` để Ahamove tự chọn service cụ thể trong nhóm — hiển thị **một dòng "Ahamove"** duy nhất trong tab ĐVVC, giống cách GHN đang làm, không cho nhân viên bán hàng tự chọn từng `service_id`/loại xe cụ thể. Hệ thống tự xác định nhóm theo cân nặng/kích thước đã khai ở bước 2 (giống cơ chế GHN dùng ngưỡng 20kg):
   - Vừa trong hạn mức xe máy (≤80kg và ≤90×70×90cm, tức còn nằm trong mức `BULKY` cao nhất) → `group_service_id = BIKE`.
   - Vượt hạn mức trên → `group_service_id` nhóm xe tải (vd `TRUCK-500`).
5. Chọn "Ahamove" → hiện khối field riêng:
   - **Loại xe / dịch vụ (bắt buộc, chỉ đọc):** **1 field duy nhất**, gộp chung cả loại xe lẫn mức cồng kềnh vào 1 giá trị hiển thị, ví dụ: "Xe máy - Mức 1 (40kg)", kèm hint "Ahamove tự chọn" — hệ thống tự tính và điền sẵn theo cân nặng/kích thước đã khai ở bước 2 (BR-ahamove-006 cho loại xe, BR-ahamove-005 cho mức cồng kềnh), nhân viên bán hàng **không sửa được**, không phải 2 field tách rời như bản nháp trước. Không khai đúng mức cồng kềnh vẫn tạo đơn được, nhưng **tài xế có quyền từ chối đơn sau khi đã nhận** nếu hàng thực tế vượt mức hiển thị — rủi ro nghiệp vụ thật, không phải lỗi hệ thống. Dịch vụ xe tải thì field chỉ hiện tên loại xe, không có mức cồng kềnh (Ahamove không có phụ phí cồng kềnh cho xe tải) — EasyPOS vẫn giữ ghi chú nhắc shop tự đảm bảo hàng đúng kích thước xe.
   - **Thu hộ (COD):** radio "Thu hộ (COD)" / "Không COD" (mặc định "Không COD"); chọn COD thì nhập số tiền → map vào `path[i].cod` của điểm giao, **tối đa 10.000.000đ/đơn** (đã xác nhận với Ahamove — áp dụng cho dịch vụ ứng COD dành cho **khách hàng doanh nghiệp**). **Lưu ý thiết kế:** Figma hiện placeholder ô này ghi "tối đa 50.000.000đ" — đây là copy nhầm từ màn GHN, chưa sửa theo đúng hạn mức Ahamove; tài liệu này giữ đúng số thật 10.000.000đ, cần báo lại bên design sửa placeholder. **Quyết định (đã chốt):** không thiết kế kiểm tra điều kiện "khách hàng doanh nghiệp" riêng trên EasyPOS — cứ cho nhập COD như bình thường; nếu Ahamove từ chối do shop chưa đủ điều kiện thì xử lý bằng đúng cơ chế lỗi dữ liệu chung đã có ở bước 7 ("Thông tin chưa hợp lệ, vui lòng kiểm tra lại {tên trường}."), không làm nhánh riêng.
   - **Bảo hiểm hàng hóa:** dùng special request `INSURANCE` (theo Master Data) — nếu đơn có COD>0 thì Ahamove tính bảo hiểm theo giá trị COD, nếu không có COD thì bắt buộc nhập `item_value` (giá trị khai báo riêng). Chi phí và mức bồi thường **không phải 1 con số cố định** — phụ thuộc giá trị hàng khai báo, loại dịch vụ và điều kiện áp dụng, theo đúng chính sách bồi thường công bố tại https://ahamove.com/policy/compensation-policy (BA/dev cần đọc kỹ trang này trước khi thiết kế công thức hiển thị phí bảo hiểm dự kiến, không tự đặt công thức).
   - **Hình thức kiểm hàng** (cho xem/thử hàng như GHN): **không có khái niệm tương đương** trong danh sách special request của Ahamove đã kiểm tra (`BULKY`, `D2D`, `FRAGILE`, `SMS`, `BAGA`, `CHUYENNHA`, `ELECTRONIC_DOCUMENT`, `RETURNDOC`, `HELPER`, `TIP`, `PHICHO`, `INSURANCE`, `ROUND-TRIP`, `LOADING-OPTIONS`) — field này **bỏ khỏi form Ahamove**, không giả lập theo GHN.
   - **Phương thức gửi hàng** (GHN: tại shop/bưu cục): **không áp dụng** — Ahamove luôn là tài xế đến lấy tận nơi (same-day, không có bưu cục).
   - **Người trả cước:** `payment_method` — radio "Shop trả" (`CASH`) / "Khách trả" (`CASH_BY_RECIPIENT`). Nguồn (trang Payment Flow): *"Phương thức này chỉ áp dụng đối với đơn hàng có một điểm giao"* — điều kiện này luôn tự động thỏa mãn ở v1 vì mọi đơn đã luôn đúng 2 điểm/1 điểm giao (BR-ahamove-008), không phát sinh ràng buộc thực tế nào thêm; giữ lại ghi chú để phòng trường hợp sau này EasyPOS mở rộng hỗ trợ nhiều điểm giao. **Quyết định (đã chốt): v1 không hỗ trợ `BALANCE`** (trừ tài khoản Ahamove) — field này không hiện trên UI, tránh phát sinh nghiệp vụ nạp tiền/công nợ ngoài phạm vi EasyPOS.
   - **Mã giảm giá** (`promo_code`) — không bắt buộc. **Không có "Ghi chú cho tài xế"** — đã đối chiếu Figma, màn thật không có field này; bỏ khỏi form (dù API Ahamove có hỗ trợ `remarks`, v1 không expose field này cho nhân viên bán hàng).
6. Mỗi khi thay đổi COD/bảo hiểm → gọi lại `POST /v3/orders/estimates`, cập nhật phí dự kiến; phí không tính được → khóa thao tác tiếp tục.
7. Kiểm tra lại thông tin, bấm "Thanh toán" → gọi `POST /v3/orders` cùng lúc hoàn tất thanh toán, `order_time = 0` (giao ngay):

| Nhóm | Trường API Ahamove | Nguồn/ghi chú |
|---|---|---|
| Người gửi | `path[0].name`, `path[0].mobile`, `path[0].address` (+ `lat`/`lng`) | Theo địa chỉ lấy hàng mặc định dùng chung (FR-01 bước 7) |
| Người nhận | `path[1].name`, `path[1].mobile`, `path[1].address` (+ `lat`/`lng`) | Đã nhập ở bước 2 |
| Kiện hàng | `package_detail.weight/length/width/height`, `items[]` | Đã nhập ở bước 2 |
| Dịch vụ | `service_id` hoặc `group_service_id` | Theo lựa chọn/ước tính ở bước 3-4 |
| Thanh toán | `payment_method`, `path[1].cod`, `requests[]` (gồm `INSURANCE` nếu có), `promo_code` | Theo lựa chọn ở bước 5 |
| Đối chiếu | `path[1].tracking_number` | Mã đơn nội bộ, chống tạo đơn trùng — Ahamove trả `409 DUPLICATE_TRACKING_NUMBER` nếu trùng, tương đương cơ chế BR-ghn-express-003 |

   - Ahamove trả `200` (`order_id`, `status: ASSIGNING`, `shared_link`) → "Tạo đơn Ahamove thành công. Mã đơn: {order_id}."; đơn EasyPOS chuyển sang "Chờ lấy hàng".
   - Lỗi dữ liệu (`400 BAD_REQUEST`/`MISSING_REQUIRED_INFO`/`MISSING_PATH_INFO`, `406 INVALID_MAX_DISTANCE`/`INVALID_MAX_COD`/`INVALID_MAX_STOP_POINT`/`INVALID_MIN_STOP_POINT`/`SERVICE_NOT_VALID_AT_PICKUP`/`INVALID_PICKUP_AREA`/`INVALID_DELIVERY_AREA`/`INVALID_SERVICE_HOUR`/`INVALID_FUTURE_ORDER_TIME`) → "Thông tin chưa hợp lệ, vui lòng kiểm tra lại {tên trường}.", giữ dữ liệu trên form.
   - `406 NOT_ENOUGH_CREDIT` (tài khoản Ahamove không đủ số dư, áp dụng khi `payment_method = BALANCE`) → "Tài khoản Ahamove không đủ số dư. Vui lòng liên hệ Ahamove hoặc chọn phương thức khác."
   - `401 NOT_AUTHORIZED` (token tài khoản cha hết hạn) → gọi ngầm `POST /v3/accounts/token` lấy token mới rồi thử lại 1 lần; vẫn lỗi → "Kết nối Ahamove đã hết hiệu lực. Vui lòng kết nối lại." (quyết định: luôn tự refresh ngầm 1 lần trước khi báo lỗi, không hỏi người dùng).
   - `409 DUPLICATE_TRACKING_NUMBER` hoặc timeout/mất kết nối → đối chiếu lại bằng `tracking_number` (qua Get Order List by Tracking Number) trước khi cho thử lại, tránh tạo đơn trùng — giữ đơn ở "Đang xác minh".

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-ahamove-003 | **Thu hộ (COD) tối đa 10.000.000đ/đơn** cho dịch vụ ứng COD dành cho khách hàng doanh nghiệp (đã xác nhận với Ahamove). **Bảo hiểm hàng hóa** không có 1 mức trần cố định — chi phí/mức bồi thường theo chính sách công bố tại ahamove.com/policy/compensation-policy, phụ thuộc giá trị khai báo + loại dịch vụ + điều kiện áp dụng. |
| BR-ahamove-004 | Mỗi đơn vận chuyển Ahamove dùng 1 mã đơn nội bộ (`tracking_number`) riêng để đối chiếu khi cần thử lại sau lỗi/timeout, tránh tạo đơn trùng (Ahamove tự chặn qua `DUPLICATE_TRACKING_NUMBER`). |
| BR-ahamove-005 | **Hạn mức khối lượng/kích thước theo dịch vụ** (đã xác nhận với Ahamove): xe máy tiêu chuẩn/siêu tốc tối đa 30kg/50×40×50cm; xe máy hàng cồng kềnh theo 4 mức `BULKY` (Mức 0→3, xem bảng FR-02 bước 2); xe tải/van 500kg–5 tấn tùy loại xe, kích thước tùy phương tiện. Ahamove **không chặn bằng lỗi API** khi vượt hạn mức — tài xế có quyền từ chối đơn sau khi đã nhận nếu hàng thực tế không đúng khai báo (rủi ro vận hành, không phải lỗi hệ thống). |
| BR-ahamove-006 | **(Quyết định v1)** EasyPOS luôn dùng `group_service_id` (không cho chọn từng `service_id` cụ thể): cân nặng/kích thước ≤ mức `BULKY` cao nhất (80kg/90×70×90cm) → nhóm xe máy (`BIKE`); vượt mức đó → nhóm xe tải (`TRUCK-500`). Hiển thị 1 dòng "Ahamove" duy nhất trong tab ĐVVC. |
| BR-ahamove-007 | **(Quyết định v1)** Không hỗ trợ `payment_method = BALANCE` — chỉ `CASH` (Shop trả) và `CASH_BY_RECIPIENT` (Khách trả). |
| BR-ahamove-008 | **(Quyết định v1)** Mỗi đơn vận chuyển Ahamove tạo từ màn Bán hàng luôn đúng 2 điểm (`path[0]` gửi, `path[1]` nhận) — không hỗ trợ tạo đơn nhiều điểm giao (multi-point). |

---

### FR-03 — Theo dõi hành trình vận đơn (thay cho "In vận đơn")

**Khác biệt quan trọng so với GHN:** rà soát đủ 11 API Order của Ahamove (Data Model, Estimate, Tạo đơn, Hủy đơn, Lấy chi tiết đơn, Lấy chi tiết nhiều đơn, Lấy danh sách theo mã nội bộ, Lấy link hành trình, Lấy nhật ký callback, Thay đổi thông tin đơn, Đánh giá tài xế) — **không có bất kỳ API in nhãn/label/waybill nào**. Vì Ahamove là giao hàng tức thời (tài xế cầm hàng trực tiếp, không qua kho phân loại), nghiệp vụ "in vận đơn dán lên kiện hàng" của GHN **không áp dụng** cho Ahamove.

Thay thế bằng "Xem hành trình":

> **Phân biệt với tab "Lịch sử giao hàng" ở FR-04 (không trùng nhau):** tab "Lịch sử giao hàng" chỉ hiện các **mốc trạng thái tĩnh** EasyPOS tự lưu từ webhook (vd "Chờ lấy hàng — 10:02"). Nút "Xem hành trình" mở một **trang bản đồ sống của Ahamove**, cho thấy vị trí GPS tài xế **ngay lúc đang xem** — dữ liệu này EasyPOS không có qua API nào khác, chỉ lấy được qua `shared_link`. Hai cái phục vụ 2 câu hỏi khác nhau: "đơn đã qua bước nào" (lịch sử) vs "tài xế đang ở đâu bây giờ" (hành trình).

1. Tại 3 điểm vào tương tự GHN (icon ở Quản lý vận đơn, popup Chi tiết vận đơn, popup Chi tiết hóa đơn) — đổi nhãn thành "Xem hành trình", hiện khi vận đơn đang ở nhóm "Giao đi" (`ASSIGNING`/`ACCEPTED`/`IN_PROCESS`).
2. Bấm "Xem hành trình" → gọi `GET /v3/orders/<order_id>/shared-link`, nhận `shared_link` → mở tab mới tới link bản đồ theo dõi tài xế thời gian thực trên nền Ahamove (vd `https://expressstg.ahamove.com/s/...`).
3. Lỗi: đơn không tồn tại/không có quyền (`ORDER_NOT_FOUND`, `NOT_AUTHORIZED`) → "Không lấy được link theo dõi hành trình."; lỗi hệ thống → "Vui lòng thử lại."

**Đã xác nhận với Ahamove:** `shared_link` có hiệu lực **3 tháng** kể từ lúc tạo, không phụ thuộc đơn đã `COMPLETED`/`CANCELLED` hay chưa — vì vậy nút "Xem hành trình" **giữ hiển thị trong vòng 3 tháng kể từ ngày tạo đơn** kể cả khi đơn đã kết thúc (phục vụ tra cứu lại), khác GHN ẩn "In vận đơn" ngay khi đơn rời khỏi C01. Sau 3 tháng, bấm vào sẽ nhận lỗi từ Ahamove (link hết hạn) — ẩn thao tác này khi đơn đã quá 3 tháng kể từ ngày tạo.

---

### FR-04 — Xem chi tiết vận đơn

**Màn hình:** Popup "Chi tiết vận đơn", 2 tab "Thông tin vận đơn" và "Lịch sử giao hàng" — tái sử dụng khung màn hình chung với Goship/SPX/GHN.

**Tab "Thông tin vận đơn":** mã đơn (`_id`), đơn vị vận chuyển (cố định "Ahamove"), dịch vụ (`service_id`), trạng thái hiện tại (`status`/`sub_status`, gom theo 4 nhóm — xem bảng dưới), các mốc thời gian (`order_time`, `accept_time`, `board_time`, `pickup_time`, `complete_time`, `cancel_time`), thông tin người gửi/nhận (`path[]`), tài xế (`supplier_name`), chi phí (`distance_fee`, `request_fee`, `stop_fee`, `discount`, `total_fee`, `total_price`, `total_pay`) và người trả cước (`payment_method`), kiện hàng (`package_detail`), COD (`path[i].cod`).

> Gọi lại `GET /v3/orders/<order_id>` khi mở popup để làm mới dữ liệu, không chỉ dựa vào dữ liệu đã lưu lúc tạo đơn (giống GHN).

**Tab "Lịch sử giao hàng":** dựng từ chuỗi webhook đã nhận (mỗi lần `status`/`sub_status` thay đổi, Ahamove gọi callback tới URL EasyPOS đã đăng ký khi tích hợp — không có API tự đăng ký động, đăng ký 1 lần qua liên hệ Ahamove). Có thể đối chiếu bổ sung qua `GET /v3/orders/callback-logs?tracking_number=` (API chẩn đoán/audit log callback, không phải nguồn hiển thị chính cho người dùng).

**Xử lý cập nhật webhook (đối chiếu logic GHN UC-02, bổ sung đủ các trường hợp — trước đây chỉ có 2 dòng, thiếu các dòng dưới):**

| Tình huống | Hành động hệ thống |
|---|---|
| Cập nhật khớp đúng mã đơn, mới hơn trạng thái hiện tại | Cập nhật trạng thái hiện tại, thêm 1 dòng vào lịch sử |
| Cập nhật trùng lặp (Ahamove gửi lại do retry) | Không tạo thêm dòng lịch sử trùng |
| Cập nhật không khớp đơn nào hoặc không hợp lệ | Không cập nhật nhầm đơn khác; ghi nhận riêng để kiểm tra |
| **Cập nhật đến sai thứ tự hoặc cũ hơn trạng thái hiện tại đã lưu** (rủi ro thật với Ahamove — retry tới 5 lần/20 phút = tới 100 phút, webhook cũ có thể đến sau webhook mới) | **Không làm lùi trạng thái đang hiển thị**; vẫn lưu vào lịch sử theo đúng thời điểm callback đến |
| Webhook không đến hoặc đến trễ (kể cả sau khi Ahamove đã retry hết 5 lần) | Giữ trạng thái gần nhất đã có, hiển thị thời điểm cập nhật cuối cùng; **không tự suy đoán trạng thái mới**; lần mở popup tiếp theo tự đồng bộ qua `GET /v3/orders/<order_id>` |
| `status`/`sub_status` chưa có trong bảng ánh xạ nhóm | Hiển thị đúng trạng thái Ahamove trả về; không tự xếp nhầm nhóm |

**Xác thực webhook:** Ahamove hỗ trợ 3 kiểu (API-KEY header, Bearer token, Basic Auth) — chọn 1 kiểu lúc đăng ký URL với Ahamove. **Cơ chế retry khi callback lỗi (đã xác nhận với Ahamove, 2026-10-23): gửi lại tối đa 5 lần, mỗi lần cách nhau 20 phút.** Nếu cả 5 lần đều lỗi (callback URL EasyPOS down/timeout kéo dài >100 phút), "Lịch sử giao hàng" sẽ thiếu dòng tương ứng — khi đó popup tự làm mới qua `GET /v3/orders/<order_id>` lúc mở lại sẽ đồng bộ trạng thái hiện tại (dù không khôi phục được dòng lịch sử đã mất).

**Bảng trạng thái hợp nhất (dùng chung Goship/SPX/GHN):**

> ⚠️ **Đã xác nhận với Ahamove (đọc lại kỹ trang Dòng trạng thái đơn hàng, 2026-10-28):** `IN_RETURN` và `RETURNED` **không phải là `status` riêng** — đây là 2 giá trị của `sub_status` **khi `status` đã = `COMPLETED`**. Nghĩa là Ahamove dùng chung đúng 1 `status = COMPLETED` cho cả 2 trường hợp hoàn toàn khác nhau về nghiệp vụ: (1) giao hàng thành công bình thường, và (2) giao thất bại rồi tài xế mang hàng hoàn về. **Phải đọc `sub_status` TRƯỚC khi kết luận nhóm, không được map thẳng `status=COMPLETED` → "Giao thành công"** — nếu không sẽ tính nhầm đơn hoàn hàng thành đơn giao thành công (ảnh hưởng cả FR-04 hiển thị lẫn FR-07 đối soát COD, xem BR-ahamove-009 bên dưới).

| Unified (EasyPOS) | Nhóm | Ahamove status/sub_status |
|---|---|---|
| Chờ lấy hàng | Giao đi | `IDLE` · `ASSIGNING` · `ACCEPTED` (gồm sub `BOARDED`, `ARRIVED`) |
| Đang giao | Giao đi | `IN_PROCESS` (sub `COMPLETING`) |
| **Đang hoàn** | Hoàn trả | `status = COMPLETED` **và** `sub_status = IN_RETURN` — **kiểm tra điều kiện này TRƯỚC** |
| **Đã hoàn** | Hoàn trả | `status = COMPLETED` **và** `sub_status = RETURNED` — **kiểm tra điều kiện này TRƯỚC** |
| Giao thành công | Kết thúc | `status = COMPLETED` **và** `sub_status` rỗng/`COMPLETING` (tức không rơi vào 2 dòng Hoàn trả ở trên) |
| Gặp sự cố | Ngoại lệ | `path[i].status = FAILED` (chưa kết thúc, tài xế có thể đang xử lý tiếp — thường là bước ngay trước khi chuyển sang `IN_RETURN`) |
| Đã hủy | Hủy | `CANCELLED` |
| Lỗi đơn | Ngoại lệ | code ≠ 200 khi gọi API tạo đơn |
| `CONFIRMING` / `PAYING` (nếu gặp) | Hiển thị nguyên trạng | Áp dụng đúng quy tắc "status chưa có trong bảng ánh xạ" bên dưới |

**Quyết định (đã chốt) cho `CONFIRMING`/`PAYING`:** không rõ ý nghĩa thật của 2 trạng thái này (không có trong tài liệu "Dòng trạng thái đơn hàng", chỉ xuất hiện ở tài liệu Hủy đơn), nhưng để không chặn tiến độ, EasyPOS xử lý an toàn bằng đúng quy tắc đã có sẵn cho "status chưa có trong bảng ánh xạ nhóm": **hiển thị nguyên văn status Ahamove trả về**, không tự xếp nhóm, không chặn hiển thị. Riêng thao tác Hủy vẫn cho phép ở 2 trạng thái này theo đúng tài liệu Cancel Order (FR-05).

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-ahamove-009 | Trạng thái vận đơn Ahamove gom vào 4 nhóm dùng chung các ĐVVC khác: **Giao đi** (`IDLE`/`ASSIGNING`/`ACCEPTED`/`IN_PROCESS`), **Hoàn trả** (`status=COMPLETED` **và** `sub_status` ∈ {`IN_RETURN`, `RETURNED`} — **phải kiểm tra `sub_status` trước**), **Kết thúc** (`status=COMPLETED` và `sub_status` không thuộc nhóm Hoàn trả ở trên), **Ngoại lệ** (`path[i].status=FAILED`, lỗi tạo đơn), **Hủy** (`CANCELLED`). `CONFIRMING`/`PAYING` không có trong bảng ánh xạ — hiển thị nguyên văn, không tự xếp nhóm, vẫn cho Hủy theo tài liệu Ahamove. |

Vì v1 mỗi đơn luôn đúng 2 điểm (`path[0]`/`path[1]`, xem BR-ahamove-008), khái niệm "giao một phần" (C12 của GHN) **không phát sinh** — mỗi đơn chỉ có đúng 1 kết quả giao (`COMPLETED` hoặc `FAILED`), không cần xử lý trường hợp nhiều điểm giao với kết quả khác nhau.

---

### FR-05 — Hủy đơn hàng có vận đơn Ahamove

**Nguồn:** `DELETE /v3/orders/<order_id>` (Hủy đơn hàng).

> ⚠️ **Đã xác nhận với Ahamove (đọc lại kỹ, 2026-10-28):** `comment` **không phải free text do nhân viên tự gõ** — tài liệu ghi rõ "`comment` đã được Ahamove chuẩn hóa tại [danh sách lý do hủy đơn]... đối tác chỉ cần sử dụng các lý do dành cho User". Nghĩa là `comment` phải là 1 giá trị lấy từ danh sách lý do đã chuẩn hóa của Ahamove (file chia sẻ riêng, không có trong tài liệu API public), giống hệt cách GHN bắt buộc `reason_code` phải lấy từ danh sách mã cố định. **Quyết định v1 (giống GHN dùng cố định `GHN-CANCEL-OTHER`):** EasyPOS không hỏi nhân viên bán hàng lý do hủy (bỏ hẳn ô nhập lý do khỏi UI), mà gửi cố định đúng **1 giá trị chuẩn hóa mặc định** cho mọi trường hợp — giá trị cụ thể là gì thì chưa có vì chưa có danh sách lý do thật của Ahamove, xem Open Questions.

1. Chọn "Hủy" trên đơn có vận đơn Ahamove — chỉ hiện khi trạng thái đã lưu ∈ `{IDLE, ASSIGNING, ACCEPTED, CONFIRMING, PAYING}` (theo đúng tài liệu Cancel Order — **lưu ý:** `CONFIRMING` và `PAYING` không xuất hiện trong tài liệu "Dòng trạng thái đơn hàng" của Ahamove, xem FR-04 cho cách xử lý hiển thị) → popup xác nhận, **không có ô nhập lý do hủy** (khác thiết kế trước đây).
2. Bấm "Xác nhận hủy" → **khóa nút ngay lập tức, chỉ mở lại khi có phản hồi từ hệ thống** (chống bấm đúp — 1 phiên xác nhận chỉ gửi đúng 1 yêu cầu hủy, giống nguyên tắc BR-ghn-express-013 của GHN, áp dụng y hệt cho Ahamove vì đây là logic phía EasyPOS, không phụ thuộc API).
3. Gọi `DELETE /v3/orders/<order_id>` kèm `comment` = **1 giá trị chuẩn hóa cố định** (không đổi theo tình huống, chưa có giá trị cụ thể — xem Open Questions).
4. Ahamove trả `200 OK` → chuyển cả đơn hàng và vận đơn sang "Đã hủy"; "Hủy đơn hàng thành công." Mã đơn (`order_id`) vẫn giữ nguyên để tra cứu sau này (giống GHN giữ `order_code` sau hủy). Nút "Xem hành trình" (FR-03) tự động ẩn vì đơn rời khỏi nhóm "Giao đi" sang nhóm "Hủy" — không cần xử lý thêm, đã có sẵn ở điều kiện hiển thị của FR-03.
5. Đóng popup trước khi xác nhận → giữ nguyên, không gọi Ahamove.

**Lỗi/ngoại lệ** (dùng chung một thông báo "Huỷ đơn hàng thất bại." giống pattern GHN):

| Tình huống | Hệ thống |
|---|---|
| `406 INVALID_ORDER_STATUS` (vận đơn vừa chuyển sang `IN_PROCESS` — tài xế đã lấy hàng — hoặc trạng thái khác không cho hủy) | Không hủy; làm mới trạng thái đơn |
| `401 NOT_AUTHORIZED` (kết nối Ahamove không còn hiệu lực) | Không hủy; cần kết nối lại (FR-01) |
| `404 ORDER_NOT_FOUND` hoặc lỗi hệ thống | Không hủy; cho thử lại |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-ahamove-010 | Điều kiện cho phép hủy: trạng thái đã lưu ∈ `{IDLE, ASSIGNING, ACCEPTED, CONFIRMING, PAYING}`. Khác GHN, Ahamove **không cho hủy khi đã `IN_PROCESS`** (tài xế đã lấy hàng) — chặt hơn GHN (GHN còn cho hủy ở "Đang lấy hàng"). |
| BR-ahamove-011 | `comment` (lý do hủy gửi Ahamove) **không phải free text** — phải là giá trị lấy từ danh sách lý do đã chuẩn hóa của Ahamove (dành cho vai trò "User"), không có trong tài liệu API public. **Quyết định v1:** EasyPOS không hỏi nhân viên bán hàng, gửi cố định 1 giá trị chuẩn hóa mặc định cho mọi lần hủy (giống GHN dùng cố định `GHN-CANCEL-OTHER`) — giá trị cụ thể chưa có, xem Open Questions. |
| BR-ahamove-012 | Hủy đơn hàng và vận đơn Ahamove là một thao tác duy nhất, không thể tách — giống nguyên tắc BR-ghn-express-006/009 của GHN. |
| BR-ahamove-016 | Nút "Xác nhận hủy" disable ngay khi bấm, chỉ mở lại khi có phản hồi hệ thống (debounce phía FE); một phiên xác nhận chỉ gửi đúng 1 yêu cầu hủy — giống nguyên tắc BR-ghn-express-013 của GHN, áp dụng y hệt vì là logic phía EasyPOS không phụ thuộc API đối tác. |

---

### FR-06 — Giao thất bại và hoàn hàng (rút gọn so với GHN)

**Khác biệt quan trọng:** Ahamove **không có API/luồng "hoàn trả" riêng** — không có mã vận đơn hoàn, không có khái niệm tương đương `PartialReturnCode` của GHN. Toàn bộ nằm trên **cùng một đơn Ahamove gốc**, chỉ thay đổi qua `sub_status` (lưu ý: `status` tổng của đơn vẫn là `COMPLETED` xuyên suốt cả quá trình hoàn, không đổi sang `status` khác — xem BR-ahamove-009):

| sub_status | Ý nghĩa |
|---|---|
| (path[1].status = `FAILED`) | Giao không thành công — lý do tự do trong `fail_comment` (Ahamove **không có bảng mã lý do chuẩn hóa** như `GHN-DFC*` của GHN) |
| `IN_RETURN` | Tài xế đang mang hàng quay lại điểm gửi |
| `RETURNED` | Hàng đã về tới điểm gửi |

**Nguyên tắc:** tái sử dụng toàn bộ giao diện và logic hoàn trả của SPX (mục 3.12, như GHN đã làm) ở mức khung màn hình "Đơn hoàn vận chuyển" — chỉ nêu điểm khác của Ahamove:

1. `path[1].status = FAILED` → banner "{n} đơn hàng giao không thành công" tại Quản lý vận đơn, hiện lý do thô từ `fail_comment`.
2. Không có thao tác "Yêu cầu hoàn" gửi sang Ahamove như GHN (`switch-status` sang `return`) — việc tài xế quay về là hành vi tự động của Ahamove, EasyPOS chỉ nhận được `sub_status = IN_RETURN` rồi `RETURNED` qua webhook, không chủ động kích hoạt được.
3. `sub_status = RETURNED` → hiện nút "Xác nhận hàng hoàn" tại "Đơn hoàn vận chuyển" **chỉ khi hồ sơ chưa được xác nhận trước đó và hóa đơn hợp lệ** (giống điều kiện BR-ghn-express-022 của GHN) → luồng kiểm hàng, nhập kho, hóa đơn điều chỉnh giữ nguyên như SPX mục 3.12. Webhook `RETURNED` gửi lặp (do Ahamove retry) → không tạo thêm hồ sơ hay đơn Trả hàng/chứng từ kho/hóa đơn trùng (giống BR-ghn-express-028 của GHN) — hồ sơ đã "Đã xử lý" thì bỏ qua webhook lặp, chỉ ghi nhận vào lịch sử.
4. Không có "Hoàn một phần" theo `PartialReturnCode` — và vì v1 mỗi đơn luôn đúng 2 điểm (BR-ahamove-008), mỗi đơn chỉ hoàn toàn bộ hoặc không, không có trường hợp hoàn một phần.
5. Không có badge "Đã thanh toán phí hoàn" — Order Data Model của Ahamove không thấy field phí hoàn tách riêng tương đương `return`/`r2s` của GHN, nên quyết định bỏ hẳn badge này cho Ahamove thay vì cố hiển thị thiếu dữ liệu.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-ahamove-013 | FR-06 áp dụng toàn bộ giao diện, logic kho và logic hóa đơn của SPX mục 3.12; chỉ khác các điểm nêu ở trên. |
| BR-ahamove-014 | Đơn Trả hàng, tồn kho, phiếu kho, hóa đơn điều chỉnh chỉ phát sinh sau khi nhân viên xác nhận nhận hàng thực tế khi `sub_status = RETURNED` — trạng thái webhook một mình không tự phát sinh các thứ này (giống BR-ghn-express-025). |
| BR-ahamove-017 | Nút "Xác nhận hàng hoàn" chỉ hiện khi `sub_status` hiện tại = `RETURNED`, hồ sơ chưa được xác nhận trước đó, và điều kiện hóa đơn cho phép (giống BR-ghn-express-022 của GHN). Webhook `RETURNED` gửi lặp không được tạo trùng đơn Trả hàng/chứng từ kho/hóa đơn (giống BR-ghn-express-028 của GHN). |

---

### FR-07 — Đối soát COD

**Khác biệt quan trọng — lỗ hổng dữ liệu đáng kể:** GHN có sẵn field tường minh để đối soát (`is_cod_collected`, `is_cod_transferred`, `cod_transfer_date`...), và **VNPost (đơn vị khác đang làm song song) cũng có** — field `paymentStatus` (0=chưa thu, 1=đã thu chưa chuyển, 2=đã chuyển cho shop), dùng chung xuyên suốt `CreateOrder`/`getOrder`/Webhook, đủ để tự động tính Khớp/Lệch như GHN, không cần đối soát thủ công (xem `docs/vnpost/flow-mau/flow.md` FR-07). Ahamove thì **đã kiểm tra 4 lần** bằng nhiều cách khác nhau — tìm theo từ khóa (cod, collect, transfer, settle, paid, statement, wallet, balance, received, payment_status, cod_status, is_paid), và **dump nguyên văn toàn bộ JSON mẫu** của cả trang Order Data Model lẫn trang Webhook (sample callback đầy đủ field) — xác nhận **không có field trạng thái thanh toán/COD nào tương đương `paymentStatus` của VNPost hay `is_cod_transferred` của GHN**. Trang Phương thức thanh toán chỉ mô tả nghiệp vụ ở mức khái niệm: tài xế **ứng tiền COD** cho người bán ngay lúc lấy hàng, HOẶC tài xế **thu hộ COD** từ người nhận rồi Ahamove **đối soát và chuyển khoản lại** cho người bán qua chuyển khoản ngân hàng — không nêu mốc thời gian cụ thể cho COD (khác `Postpaid`/công nợ phí vận chuyển có nêu rõ "đối soát trong 7 ngày đầu tháng kế tiếp", không áp dụng v1 vì không dùng `BALANCE`).

> Vì VNPost (đơn vị cùng đợt tích hợp, mô hình tương tự) có field này, nhiều khả năng đây là lỗ hổng tài liệu public hơn là Ahamove thực sự không có — càng có lý do để hỏi thẳng đội kỹ thuật/BD Ahamove thay vì chốt cứng "không có" (xem Open Questions, FR-07 ưu tiên cao).

**Quyết định (v1, an toàn — không tự kết luận khi thiếu dữ liệu nguồn):** vẫn tái sử dụng khung màn hình Danh sách phiếu đối soát + modal 2 bước như SPX/GHN, nhưng **không tự động tính "Khớp"/"Lệch" cho vận đơn Ahamove** như GHN đang làm — vì thiếu field xác nhận "đã thực thu/đã chuyển COD", việc tự kết luận có thể sai. Thay vào đó:

- **Dữ liệu đầu** (lúc tạo đơn): COD HT = `path[1].cod`; Người trả phí = `payment_method`; Phí HT = `total_fee`/`total_price` từ response Tạo đơn.
- **Vận đơn được đối soát:** chỉ liệt kê đơn `status = COMPLETED` **và** `sub_status` KHÔNG thuộc {`IN_RETURN`, `RETURNED`} (tức giao thành công thật, không phải đơn hoàn hàng — xem lưu ý quan trọng ở BR-ahamove-009, FR-04) và có COD > 0. Đơn `status=COMPLETED` nhưng `sub_status=RETURNED` (giao thất bại, đã hoàn về) **không đưa vào đối soát COD** — đơn này không thu được tiền từ người nhận, xử lý ở FR-06 (hoàn hàng) chứ không phải FR-07.
- **Dữ liệu cuối:** lấy nguyên trạng từ `GET /v3/orders/<order_id>` (các field phí/COD hiện có), hiển thị để nhân viên tự xem, **không chạy công thức Lệch COD/Lệch phí tự động** — kết quả mỗi dòng cố định là **"Cần đối chiếu thủ công"** thay vì "Khớp"/"Lệch", nhân viên tự xác nhận khớp hay không dựa trên sao kê/thông báo thực tế từ Ahamove rồi mới đánh dấu đã đối soát.
- Nếu sau này có field/API đáng tin cậy từ Ahamove cho "đã thu COD"/"đã chuyển khoản", nâng cấp lại thành tự động tính Khớp/Lệch như GHN — không phải việc của bản v1 này.

---

## 3. Open Questions / Ghi chú nguồn

- [ ] 🔶 **[Hỏi Ahamove — FR-05] Danh sách lý do hủy đơn đã chuẩn hóa dành cho vai trò "User" (file Ahamove nhắc tới nhưng không public) gồm những giá trị cụ thể nào?** Cần xin file này để chọn đúng 1 giá trị `comment` cố định gửi cho mọi lần hủy đơn (tương tự GHN dùng cố định `GHN-CANCEL-OTHER` từ danh sách `reason_code` của họ) — hiện chưa có giá trị cụ thể để điền vào `DELETE /v3/orders/<order_id>`.
- [ ] 🔶 **[Hỏi Ahamove — FR-06, phát sinh từ đối chiếu logic GHN] Ahamove có trạng thái/sub_status nào tương đương "hoàn thất bại" (`return_fail` của GHN) không — tức trường hợp tài xế mang hàng quay về nhưng không giao lại được cho người gửi (shop đóng cửa, không ai nhận...)?** Qua nghiên cứu, tài liệu Ahamove chỉ thấy đúng 2 sub_status liên quan hoàn: `IN_RETURN` (đang mang về) và `RETURNED` (đã về) — không thấy trạng thái trung gian kiểu "hoàn thất bại rồi thử lại". Nếu Ahamove thực sự không có khái niệm này thì đơn giản hơn GHN (không cần xử lý nhánh lỗi), nhưng cần hỏi thẳng để xác nhận thay vì mặc định suy diễn, tránh trường hợp hàng bị kẹt ở `IN_RETURN` vô thời hạn mà EasyPOS không có cách nào biết/xử lý.
- [ ] 🔶 **[Hỏi Ahamove — ƯU TIÊN CAO, FR-07] API `GET /v3/orders/<order_id>` (API chi tiết đơn Ahamove đã có sẵn, đang dùng cho FR-04) có thể bổ sung thêm field dạng `is_cod_collected`/`is_cod_transferred` (đã thu COD? đã chuyển khoản cho shop?) không — kể cả chưa có sẵn, hỏi khả năng bổ sung?** Đã rà 4 lần toàn bộ tài liệu API public bằng nhiều cách (từ khóa + dump nguyên văn JSON mẫu), xác nhận field này **chưa có** trong response hiện tại. Lưu ý quan trọng khi hỏi: đây **không phải xin Ahamove xây cả hệ thống đối soát mới** — đối chiếu bản Confluence GHN (version 114, xác nhận trực tiếp) thì `is_cod_collected`/`is_cod_transferred`/`cod_transfer_date` của GHN cũng chỉ là field có sẵn ngay trong **API chi tiết đơn thông thường** (không phải API riêng), và VNPost cũng làm y hệt vậy với field `paymentStatus`. Nên đây là 1 yêu cầu bổ sung field nhỏ, hợp lý, không phải đòi hỏi lớn — nên hỏi đúng tầm "đơn giản" này, đừng hỏi chung chung dễ bị trả lời "không có" cho xong.
- [ ] 🔶 **[Hỏi Ahamove — phát sinh từ rà ảnh hưởng luồng Ngắt kết nối] Sau khi tài khoản con bị xóa khỏi tài khoản cha (ngắt kết nối), các đơn hàng cũ đã tạo trước đó (lúc còn kết nối) có còn tra cứu được qua API bằng token tài khoản cha không?** Ảnh hưởng trực tiếp tới FR-03 (lấy `shared_link` để xem hành trình), FR-04 (gọi lại `GET /v3/orders/<order_id>` để làm mới dữ liệu khi mở popup Chi tiết vận đơn), và FR-07 (lấy "dữ liệu cuối" để đối soát COD) — nếu Ahamove từ chối truy vấn đơn của tài khoản con đã bị xóa, 3 FR này sẽ không làm mới được dữ liệu cho đơn cũ sau khi ngắt kết nối (EasyPOS vẫn giữ được dữ liệu đã lưu lúc tạo đơn, chỉ không "làm mới" được nữa). Chưa có nguồn xác nhận, không tự suy đoán.

Các mục khác đã có nguồn chính thức từ tài liệu API Ahamove (`DELETE /v3/accounts/childs/<child_id>`, xem FR-01 bước 8 và BR-ahamove-015): mã lỗi `402 NOT_ALLOWED` dùng chung cho cả 2 điều kiện "còn đơn đang thực hiện" và "còn công nợ" — không có cách phân biệt qua mã lỗi, và cũng không có API riêng để kiểm tra công nợ trước.

