# Luồng giải pháp nghiệp vụ — Tích hợp J&T Express

> Viết dựa trên nội dung do anh Thu Hồng copy trực tiếp từ các trang Feishu nội bộ J&T (**OPEN API — Hướng dẫn Xác thực**, **Check phí – Tạo đơn**, **Dịch vụ Đơn nhiều kiện**, **Hành trình đơn**, **Hủy đơn**, **In đơn hàng loạt/đơn lẻ**, **Webhook** — dán vào `docs/jt-express/_raw/api.md`; bổ sung bản tài liệu tham số đầy đủ hơn + **danh mục mã lỗi chính thức** dán vào `docs/jt-express/api-khac.md` — ngày 2026-10-27, vì các link Feishu gốc và portal `open.jtexpress.vn` đều yêu cầu đăng nhập, không fetch tự động được), dùng khung cấu trúc tương tự tài liệu tích hợp mẫu [[docs/ghn-express/flow-mau/flow.md|GHN]], [[docs/ahamove/flow-mau/flow.md|Ahamove]], [[docs/vnpost/flow-mau/flow.md|VNPost]]. Confluence nội bộ chưa có trang riêng cho J&T — tài liệu này là bản nháp đầu tiên, chưa qua review BA/CSKH phụ trách J&T.
>
> **Chưa đọc được:** nội dung sheet Feishu "địa chỉ 2 cấp/3 cấp song song" (`jtexpress.sg.feishu.cn/sheets/YphosmeJZhQHvut5HWnlw7lOg4d`, yêu cầu đăng nhập) và tài liệu đầy đủ của API cập nhật/sửa đơn hàng (`ylstandard.jtexpress.vn/jts-vnm-service-order/order/updateOrder`, mới chỉ biết URL). Phần địa chỉ 2 cấp/3 cấp ở Mục FR-02 dưới đây được suy ra từ field `selfAddress` xuất hiện trong các trang tài liệu API đã đọc (Check phí + Tạo đơn, cả 2 nguồn) — **chưa đối chiếu được với sheet gốc**, xem Open Questions cuối tài liệu.

## 1. Mục tiêu

Giống Ahamove/VNPost: coi như chưa có khách hàng EasyPOS nào dùng J&T trước đó — không có số liệu đo lường được về mức tốn thời gian/sai lệch dữ liệu để trích dẫn. Lý do làm feature là mở rộng danh mục đơn vị vận chuyển tích hợp sẵn (đã có Goship/SPX/GHN/Ahamove/VNPost, nay thêm J&T Express) — cho phép chủ shop kết nối tài khoản J&T ngay trong EasyPOS, nhân viên bán hàng tạo đơn J&T ngay tại màn Bán hàng, so sánh phí với các đơn vị đang có, theo dõi trạng thái tập trung thay vì tra cứu chéo trên hệ thống J&T.

**Cơ chế xác thực — 2 LỚP tách biệt, KHÔNG trộn vào 1 form nhập của shop (đã sửa lại sau khi đối chiếu đúng bối cảnh anh Thu Hồng cung cấp + tham khảo MISA eShop):**

- **Lớp 1 — `apiAccount` + `privateKey` (cấp ỨNG DỤNG, 1 lần cho toàn hệ thống EasyPOS):** đây là thông tin của "ứng dụng" EasyPOS đăng ký trên `open.jtexpress.vn` (menu **Quản lý ứng dụng**) — do đội kỹ thuật/vận hành SoftDreams tự đăng ký và cấu hình **một lần duy nhất**, dùng chung cho **mọi shop** đang dùng EasyPOS, y hệt cách Ahamove dùng "tài khoản cha" chung cho toàn hệ thống ([[docs/ahamove/flow-mau/flow.md|xem Ahamove FR-01]]). **Không hiện ra cho shop nhập** — nằm trong cấu hình hệ thống (backend/admin), không phải màn "Kết nối" của shop.
- **Lớp 2 — `customerCode` + `password` (cấp SHOP, mỗi shop một bộ riêng):** do J&T Sales cấp cho từng shop khi ký hợp đồng riêng với J&T — đây mới là 2 trường shop phải tự nhập ở màn "Kết nối" trong EasyPOS.

Mỗi request gọi J&T đều dùng kết hợp cả 2 lớp: header ký bằng `apiAccount`/`privateKey` (lớp 1, hệ thống), còn `customerCode`/`password` nằm trong `bizContent` (lớp 2, theo shop). Không có bước lấy token riêng (khác VNPost gọi `GetAccessToken` 1 lần/7 ngày) — mỗi request tự ký `digest` trực tiếp, không có khái niệm hết hạn theo thời gian.

**Đối chiếu MISA eShop (đối thủ, 2026-10-27):** luồng kết nối J&T của MISA eShop **chỉ có đúng 1 trường "Mã khách hàng"** — khớp với đúng suy luận ở trên (MISA đã đăng ký app 1 lần, shop chỉ cần đưa CustomerCode). Khác biệt duy nhất còn chưa chắc: MISA không hiện cả ô "Mật khẩu" — có thể do tài liệu MISA lược bớt, hoặc J&T có cách xác thực không cần password khi gọi qua app đã đăng ký (mô hình Đối tác thật sự, xem Open Questions). EasyPOS v1 **vẫn giữ 2 trường CustomerCode + Mật khẩu** cho shop (vì tài liệu API J&T đã đọc luôn bắt buộc cặp `customerCode`+`password` trong mọi request `bizContent`, không thấy cách nào bỏ qua `password`) — an toàn hơn, ít nhất khớp đúng dữ liệu đã có nguồn xác nhận.

**Thông tin tài khoản DEMO (sandbox UAT, dùng để dựng/test luồng — KHÔNG đưa vào tài liệu public-facing cho khách hàng):**

**Lớp 1 — cấu hình hệ thống (SoftDreams đăng ký 1 lần, dùng chung mọi shop):**

| Trường | Giá trị |
|---|---|
| apiAccount (Header) | `669375073659916329` |
| privateKey (ký Header `digest`) | `6e93e0d4344e47f0a4af7e4e75af955e` |
| URL UAT | `https://demoopenapi.jtexpress.vn/webopenplatformapi/api/...` |
| URL Production | `https://ylopenapi.jtexpress.vn/webopenplatformapi/api/...` |

**Lớp 2 — tài khoản shop demo (mỗi shop thật sẽ có bộ riêng, đây chỉ là bộ demo dùng chung để test):**

| Trường | Giá trị |
|---|---|
| CustomerCode | `084LC02435` (anh Thu Hồng cung cấp trực tiếp — ưu tiên dùng giá trị này; trang "Hướng dẫn xác thực" tự ghi `084LC02438` trong ví dụ minh họa riêng của nó, lệch 1 ký tự, chỉ là ví dụ không liên quan tới tài khoản demo thật — xem ghi chú bên dưới) |
| Mật khẩu đã mã hóa (điền thẳng vào `bizContent.password`, KHÔNG cần tự mã hóa lại) | `5BD33CC1C840969CD7760DE7339F5A78` |

> **Đã tự kiểm chứng bằng cách tính tay (không phải suy đoán):** trang nguồn còn đưa ví dụ minh họa công thức mã hóa riêng với mật khẩu gốc (plain) `KGC6jju1` → tự tính `MD5("KGC6jju1" + "jadada369t3")` ra đúng `4AE2DBF6527EA7C49C59EFF24F6FEA71` như nguồn ghi (khớp 100%, công thức đúng) — **nhưng đây KHÔNG phải là mật khẩu gốc của tài khoản demo** (`5BD33CC1C840969CD7760DE7339F5A78` ở trên), 2 giá trị này không khớp nhau qua cùng công thức. Tài liệu nguồn ghép nhầm 2 ví dụ độc lập (1 ví dụ công thức tổng quát + 1 bộ thông tin demo thật) lại với nhau. **Kết luận dùng được ngay:** với tài khoản DEMO, dùng thẳng chuỗi `5BD33CC1C840969CD7760DE7339F5A78` làm `password`, không cần tính lại; công thức `MD5(password_gốc + "jadada369t3")` → HOA chỉ cần áp dụng khi khách hàng thật nhập mật khẩu gốc của chính họ lúc "Kết nối" ở FR-01.

---

## 2. Luồng nghiệp vụ chính

Figma: https://www.figma.com/design/7yOQ1RJx3slIOkZeT2j7sY/EasyPos---KhanhBui---Design?node-id=11137-159877&p=f&t=HOp0kSc2dYhJbjNL-0 (thiết kế cho FR-06 — Hoàn trả hàng; các FR khác chưa có link thiết kế riêng).

### FR-01 — Kết nối tài khoản J&T

**Nguồn:** trang "OPEN API — Hướng dẫn Xác thực".

**Cơ chế mã hóa (áp dụng cho MỌI API, không riêng lúc kết nối):**
- **`password`** (nằm trong body `bizContent`, mã hóa **một lần duy nhất** lúc nhập, dùng mãi về sau): `MD5(mật khẩu gốc + "jadada369t3")`, kết quả 32 ký tự viết **HOA**.
- **`digest`** (header, ký **từng request** — không phải ký 1 lần rồi tái sử dụng): `Base64(MD5_binary(chuỗi JSON bizContent + privateKey))`. **Lưu ý nguồn nhấn mạnh là lỗi phổ biến nhất:** bước MD5 phải trả về mảng byte thô (raw binary), không phải chuỗi hex, rồi mới Base64 mảng byte đó.
- Header bắt buộc mỗi request: `apiAccount`, `digest`, `timestamp` (ms, giờ UTC+7).

0. **Cấu hình hệ thống (1 lần, không phải việc của shop):** đội kỹ thuật SoftDreams đăng ký "ứng dụng" trên `open.jtexpress.vn` (menu Quản lý ứng dụng), lấy `apiAccount` + `privateKey`, khai báo vào cấu hình backend EasyPOS — dùng chung cho mọi shop, mọi request.
1. Thẻ "J&T Express" tại màn Cấu hình vận chuyển (Cài đặt) hiện khối giới thiệu kèm dòng "Cần có tài khoản J&T do Sale cung cấp (Mã khách hàng + Mật khẩu) khi ký hợp đồng với J&T" — **quyết định (đã chốt, giống GHN/VNPost):** EasyPOS không tự đăng ký tài khoản hộ shop, không dẫn link đăng ký (vì J&T cấp tài khoản qua Sale/hợp đồng, không có cổng tự đăng ký công khai như VNPost).
2. Bấm "Kết nối" → mở modal "Kết nối tài khoản J&T Express", hiện **đúng 2 ô nhập**: **Mã khách hàng** (`customerCode`), **Mật khẩu** (plain-text do Sale cấp) — khớp đúng UX của MISA eShop, không bắt shop tự đào `apiAccount`/`privateKey` (2 trường đó đã cấu hình sẵn ở bước 0).
3. Nhập đủ 2 trường, bấm "Kết nối":
   - Trống 1 trong 2 trường → báo lỗi tại trường tương ứng, khóa nút.
   - Đủ dữ liệu → EasyPOS tự mã hóa mật khẩu (`MD5(password + "jadada369t3")` → HOA), **lưu lại bản đã mã hóa** (không cần giữ mật khẩu gốc sau bước này).
4. **Xác nhận kết nối (quyết định v1, đã chốt — vì tài liệu không có API "kiểm tra tài khoản"/"lấy token" riêng để test ngay):** EasyPOS gọi thử API Check phí (`getComCost`, ký bằng `apiAccount`/`privateKey` hệ thống + `customerCode`/`password` vừa nhập) để xác nhận bộ thông tin vừa nhập có hợp lệ hay không — vì đây là API ít tác dụng phụ nhất (không tạo đơn thật). `getComCost` bắt buộc đủ `weight`, `goodsType`, `productType`, `isInsured`, `goodsValue`, `sender`/`receiver` (có `prov`/`area`) — EasyPOS tự điền bộ dữ liệu mẫu tối thiểu: dùng **chính địa chỉ lấy hàng của shop làm cả sender và receiver** (chưa có địa chỉ nhận thật ở bước này), cân nặng mẫu 0.5kg, `isInsured=0` kèm `goodsValue` mẫu nhỏ — chỉ quan tâm `code` trả về, không quan tâm số phí.
   - J&T trả `code = "1"` → "Kết nối J&T Express thành công!"; lưu kết nối theo shop (`customerCode`, `password` đã mã hóa), thẻ J&T chuyển "Đã kết nối", đóng modal.
   - `code = 999001030` (Customer code hoặc Password không chính xác) → "Mã khách hàng hoặc mật khẩu không đúng. Vui lòng kiểm tra lại." — lỗi của shop, sửa ngay trên form được.
   - `code = 999011010`/`999011020`/`999011030` (khách hàng không tồn tại / đã bị vô hiệu hóa / bị khóa) → hiển thị đúng ý nghĩa mã đó, vd "Tài khoản khách hàng đã bị khóa phía J&T. Vui lòng liên hệ J&T." — lỗi của shop (tài khoản J&T của chính họ), không phải lỗi EasyPOS.
   - `code = 145003010`/`145003012`/`145003030`/`145003051`/`145003052`/`145003053` (apiAccount không tồn tại / không có quyền truy cập / chữ ký `digest` sai / header rỗng) → **đây là lỗi cấu hình hệ thống (lớp 1), KHÔNG phải lỗi của shop** — shop không có cách tự sửa bằng việc nhập lại customerCode/password. Hiển thị chung "Không thể kết nối lúc này. Vui lòng thử lại sau." cho shop, đồng thời ghi log/cảnh báo riêng cho đội kỹ thuật SoftDreams kiểm tra lại `apiAccount`/`privateKey` hệ thống.
   - Mã lỗi khác chưa map được thông báo riêng → hiển thị nguyên văn `msg` J&T trả về kèm tiền tố "Kết nối thất bại: {msg}".
   - Lỗi hệ thống/timeout → "Không thể kết nối lúc này. Vui lòng thử lại sau.", giữ modal và dữ liệu đã nhập.
5. Bấm ✕/"Hủy" trước khi xác nhận → đóng modal, không lưu kết nối.
6. Kết nối thành công tự động kéo theo: thiết lập địa chỉ lấy hàng và cấu hình vận chuyển mặc định đang dùng chung cho Goship/SPX/GHN/Ahamove/VNPost cũng áp dụng cho J&T — giữ đúng pattern 5 đối tác hiện có, không làm màn thiết lập riêng.
7. **Không có khái niệm "hết hạn kết nối" theo thời gian** (khác GHN OTP 10 phút, Ahamove mã kích hoạt 10 phút, VNPost token 7 ngày) — vì mỗi request tự ký lại từ `apiAccount`/`privateKey` hệ thống hiện có, không qua bước lấy token trung gian. Kết nối của 1 shop chỉ mất hiệu lực nếu J&T thu hồi/khóa tài khoản shop đó (mã `999011020`/`999011030`); còn nếu lớp 1 (apiAccount/privateKey hệ thống) gặp sự cố thì ảnh hưởng ĐỒNG LOẠT mọi shop đang dùng J&T, không phải vấn đề riêng 1 shop — EasyPOS báo "Kết nối J&T Express đã hết hiệu lực. Vui lòng kết nối lại." cho đúng trường hợp lớp 2 (shop).

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-jtexpress-001 | `password` chỉ mã hóa 1 lần lúc nhập (`MD5(password + "jadada369t3")` → HOA), lưu bản mã hóa dùng cho mọi request về sau — không mã hóa lại mỗi lần gọi API. |
| BR-jtexpress-002 | `digest` phải ký lại cho **từng request** (không tái sử dụng), từ đúng chuỗi JSON `bizContent` của chính request đó + `privateKey` **hệ thống** (lớp 1), qua `Base64(MD5_binary(...))` — sai bước lấy raw binary (dùng hex thay vì binary) là lỗi phổ biến nhất theo nguồn. |
| BR-jtexpress-003 | Không có cơ chế token/hết hạn theo thời gian — khác hẳn 3 đối tác đã tích hợp trước. Lỗi xác thực chỉ phát hiện được khi gọi API nghiệp vụ thật, không có API kiểm tra riêng. |
| BR-jtexpress-016 | **2 lớp xác thực tách biệt:** `apiAccount`/`privateKey` (lớp 1) cấu hình 1 lần ở hệ thống, dùng chung mọi shop, không hiện trên UI shop. `customerCode`/`password` (lớp 2) mỗi shop tự nhập riêng ở màn "Kết nối". Lỗi lớp 1 (mã `145003010/012/030/051/052/053`) là sự cố hệ thống ảnh hưởng toàn bộ shop, không phải lỗi dữ liệu của 1 shop — không yêu cầu shop "kiểm tra lại thông tin". |

---

### FR-02 — Tạo đơn vận chuyển J&T từ đơn bán hàng

**Nguồn:** `POST /spmComCost/getComCost` (tính phí), `POST /order/addOrder` (tạo đơn).

**Màn hình:** Tại màn **Bán hàng**, tab "Chi tiết đơn hàng" + tab "ĐVVC" — bổ sung J&T vào danh sách đơn vị hiện có (Goship/SPX/GHN/Ahamove/VNPost), không phải màn/popup riêng.

**Địa chỉ — điểm khác biệt J&T yêu cầu làm rõ nhất trong tài liệu này (theo đúng yêu cầu gốc của anh Thu Hồng về "2 cấp và 3 cấp song song"):**

Khác VNPost (phải **chọn chết 1 mô hình cho toàn hệ thống** — EasyPOS chỉ dùng TH1 2 cấp, chặn hẳn TH2), J&T cho field `selfAddress` (int, không bắt buộc) ngay trên **từng đơn hàng**:

| `selfAddress` | Ý nghĩa (nguyên văn tài liệu J&T) | Cấp hành chính cần nhập |
|---|---|---|
| `0` | "Sử dụng địa chỉ của J&T" | **3 cấp** — `prov` (Tỉnh, bắt buộc) + `city` (Quận/Huyện) + `area` (Phường/Xã, bắt buộc) |
| `1` | "Sử dụng địa chỉ hành chính quốc gia" | **2 cấp** — `prov` (Tỉnh/Thành, bắt buộc) + `area` (Phường/Xã, bắt buộc); `city` **không cần điền** (nguyên văn: "Địa chỉ mới không cần điền") |

Tức là về bản chất J&T **không bắt EasyPOS cam kết chết 1 kiểu** như VNPost — field này nằm ở **cấp đơn hàng** (1 giá trị `selfAddress` dùng chung cho cả `sender` và `receiver` của đơn đó, theo đúng các ví dụ request đã đọc), nên "song song" ở đây hiểu là: **các đơn khác nhau có thể dùng 2 cấp hoặc 3 cấp khác nhau tùy đơn**, không phải trộn 2 cấp/3 cấp trong cùng 1 đơn (sender 1 kiểu, receiver 1 kiểu khác).

**Xác nhận quan trọng (anh Thu Hồng, 2026-10-27):** UI/dữ liệu địa chỉ của EasyPOS **chắc chắn luôn thu thập và lưu ở cấp 3** (Tỉnh/Huyện/Xã) làm nguồn dữ liệu gốc — 2 cấp **không phải một bộ dữ liệu tách biệt cần nhập/lưu thêm**, mà chỉ là **tự convert** từ dữ liệu 3 cấp sẵn có (bỏ bớt trường Huyện) khi cần gửi `selfAddress=1`. Vì vậy câu hỏi "`selfAddress` có tách riêng được cho `sender`/`receiver` trong cùng 1 đơn hay không" **không còn cần hỏi J&T** — EasyPOS không phụ thuộc câu trả lời đó để có đủ dữ liệu, vì đằng nào cũng luôn sẵn cả 2 dạng cho mọi địa chỉ, dù J&T xử lý theo cách nào.

Nguồn bổ sung (`docs/jt-express/api-khac.md`) xác nhận thêm: `selfAddress = 1` tham chiếu trực tiếp danh mục hành chính chính thức của Nhà nước — **https://danhmuchanhchinh.gso.gov.vn/** (Tổng cục Thống kê, GSO) — đúng là bộ dữ liệu 2 cấp sau sáp nhập mà EasyPOS đang dùng; field này được gọi đúng tên "**Phương thức đẩy địa chỉ**".

Một điểm quan trọng khác: `prov`/`city`/`area` trong tài liệu J&T đều là **String tự do** (vd `"Thành phố Hồ Chí Minh"`, `"Phường Đa Kao"`), **không phải mã code** như GHN (`district_id` số) hay VNPost (mã tỉnh/phường riêng của VNPost) — J&T so khớp theo **tên**, không theo ID. Tài liệu đã đọc **không có API danh mục tỉnh/huyện/xã** để EasyPOS tra cứu/validate trước khi gửi (khác GHN có `master-data`, VNPost có `getNewProvinceAll`/`getNewCommuneAll`) — nghĩa là EasyPOS **không tự chặn trước** được địa chỉ sai tên như cách VNPost làm (BR-vnpost-004). Bù lại, J&T có sẵn 3 mã lỗi chính thức riêng cho đúng tình huống này: `999009010` Không tìm thấy thông tin nguồn gửi tương ứng, `999009020` Không tìm thấy thông tin điểm đến tương ứng, và `1450033315` "Vui lòng điền chính xác Quận/Huyện người gửi/người nhận" (rơi đúng vào trường hợp `selfAddress=0` mà `city` nhập sai/thiếu).

**Quyết định (v1, đã chốt):**
- Mặc định gửi `selfAddress = 0` (3 cấp — đúng với dữ liệu gốc EasyPOS đang có sẵn, gửi nguyên `prov`+`city`+`area`, không cần convert gì).
- Nếu J&T từ chối với 1 trong 3 mã lỗi địa chỉ ở trên (`999009010`/`999009020`/`1450033315` — thường do tên Huyện cũ không còn khớp danh mục J&T sau sáp nhập) → EasyPOS **tự động convert sang `selfAddress = 1`** (bỏ `city`, chỉ gửi `prov`+`area`) và thử tạo đơn lại **ngầm, không cần nhân viên bán hàng thao tác gì thêm** — vì 2 cấp chỉ là lược bớt từ đúng dữ liệu 3 cấp đã có, không phải nhập liệu mới.
- Vì không có API validate tên trước, **không làm bước chặn trước khi gửi** (khác VNPost) — để lỗi tên địa chỉ phát sinh tự nhiên ở bước gọi `getComCost`/`addOrder`, xử lý bằng đúng 3 mã lỗi địa chỉ ở trên (thay vì thông báo lỗi chung), kèm tự động retry 1 lần ở cấp còn lại trước khi báo lỗi cho người dùng.

1. Nhân viên bán hàng chọn vận chuyển cho đơn đang tạo. Đơn đã hủy hoặc đã có vận đơn J&T → không cho tạo vận đơn mới.
2. Nhập địa chỉ người nhận (tên, SĐT, địa chỉ chi tiết 4-250 ký tự, Tỉnh/TP, **Quận/Huyện**, Phường/Xã — **luôn đủ 3 cấp như bình thường**, không có lựa chọn/toggle "2 cấp hay 3 cấp" nào hiển thị cho nhân viên bán hàng; việc convert sang 2 cấp khi cần là xử lý ngầm phía hệ thống, xem bên dưới) + kiện hàng: cân nặng (`weight`, kg, bắt buộc, **0.01–999kg**), dài/rộng/cao (`length`/`width`/`height`, cm, không bắt buộc — **dài ≤320cm / rộng ≤100cm / cao ≤180cm**, xác nhận áp dụng cho cả `packageInfo` của đơn thường lẫn `childOrders`, không chỉ riêng đơn nhiều kiện).
3. EasyPOS gọi `POST /spmComCost/getComCost` kèm `weight`, `productType`, `goodsType`, `selfAddress=0` (gửi đủ 3 cấp, đúng dữ liệu gốc), `isInsured` (luôn gửi 0/1 — bắt buộc), `goodsValue` (chỉ gửi khi `isInsured=1`, bỏ hẳn field nếu không khai giá — xem BR-jtexpress-006), `sender`/`receiver` để hiện phí so sánh ở tab ĐVVC.
   - J&T trả `code = "1"` → hiện `price` (cước sau chiết khấu trước VAT), `codfee`, `insurancefee` để so sánh.
   - `code != "1"` thuộc 1 trong 3 mã lỗi địa chỉ (`999009010`/`999009020`/`1450033315`) → EasyPOS **tự động gọi lại ngầm 1 lần** với `selfAddress=1` (bỏ `city`, convert sang 2 cấp) — vẫn lỗi địa chỉ thì mới hiện "Không khả dụng" cho người dùng; mã lỗi khác (không liên quan địa chỉ) → "Không khả dụng" chung, không retry.
   - Chưa nhận được kết quả → báo chưa tính được phí, cho thử lại.
4. Chọn "J&T Express" trong danh sách → hiện khối field riêng:
   - **Loại dịch vụ (`productType`):** **Xác nhận trực tiếp từ J&T (2026-10-27): "Bên mình hiện tại chỉ áp dụng dịch vụ EXPRESS, mình không cần quan tâm đến Super nha"** — tức toàn bộ `FAST`/`SUPER` **ngoài phạm vi v1** (tài khoản J&T của EasyPOS/shop chỉ dùng tier `EXPRESS` = "Chuyển phát tiêu chuẩn", tên xác nhận qua trang chính thức jtexpress.vn). **Quyết định (v1, đã chốt):** cố định gửi `productType = "EXPRESS"` cho mọi đơn, **không hiện dropdown chọn loại dịch vụ** trên form (không có gì để chọn khi chỉ có đúng 1 lựa chọn) — khác với giả định ban đầu là cho nhân viên bán hàng tự chọn giữa 3 gói.
   - **Loại hàng hóa (`goodsType`):** Tài liệu (`bm000001`) / Hàng hóa (`bm000010`) / Đồ tươi sống (`bm000011`) — mặc định "Hàng hóa" cho shop bán lẻ qua EasyPOS.
   - **Hình thức gửi (`serviceType`):** "J&T đến lấy hàng" (mặc định, `1`) / "Mang ra bưu cục" (`6`) — EasyPOS chưa có danh mục bưu cục J&T để chọn cụ thể (khác GHN có chọn bưu cục theo quận/huyện) — chọn "Mang ra bưu cục" chỉ đổi `serviceType`, không chọn địa điểm cụ thể (Open Questions nếu cần).
   - **Hình thức phát (`deliveryType`):** "Phát bình thường" (mặc định, `1`) / "Khách tự đến bưu cục lấy" (`2`).
   - **Người trả cước (`payType`):** **Quyết định (v1, đã chốt):** chỉ hiện "Người gửi thanh toán" (`PP_CASH`, mặc định) / "Người nhận thanh toán" (`CC_CASH`) — **ẩn `PP_PM` (thanh toán cuối tháng)** vì đây là hình thức công nợ theo hợp đồng riêng với J&T, ngoài phạm vi 1 đơn bán lẻ qua EasyPOS, giống cách Ahamove v1 từng ẩn `BALANCE`.
   - **Thu hộ (COD):** radio "Thu hộ (COD)" / "Không COD" (mặc định "Không COD"); chọn COD thì nhập số tiền → `codMoney`, **tối đa 30.000.000đ/đơn** (thấp hơn GHN 50tr và VNPost 50tr, cao hơn Ahamove 10tr) — **quyết định kỹ thuật quan trọng:** nếu không có COD thì **không truyền field `codMoney`** (không truyền giá trị 0), theo đúng lưu ý của nguồn.
   - **Bảo hiểm hàng hóa (`isInsured`):** radio "Có khai giá" (`1`) / "Không khai giá" (`0`, mặc định); chọn khai giá thì nhập `goodsValue` — **tối đa 30.000.000đ/đơn**, phí khai giá phát sinh thêm **thường khoảng 1% giá trị khai báo theo hợp đồng** (nguồn ghi "thông thường", không phải số cố định — EasyPOS không tự tính trước, để J&T trả phí thật qua `getComCost`/`addOrder`), cùng nguyên tắc không truyền field nếu = 0.
   - **Gọi báo trước khi hoàn (`isCallBeforeReturn`):** switch, mặc định tắt — field riêng của J&T, GHN/Ahamove/VNPost không có tương đương: bật thì J&T gọi 1 lần cho người gửi trước khi chuyển hoàn (không liên lạc được thì gửi SMS).
   - **Số ngày lưu kho thêm trước khi chuyển hoàn (`stayWarehouseDays`):** field số, mặc định 0 — field riêng của J&T. Nguyên văn nguồn: "Sau 3 lần (ngày) giao hàng thất bại... sẽ tiến hành chuyển hoàn" — **bản thân câu nguồn mập mờ giữa "3 LẦN" (số lần thử) và "3 NGÀY"** (xem Open Questions); field này cho phép kéo dài thời gian lưu kho trước khi hoàn, phí lưu kho 2.000đ/ngày thực tế.
   - **Ghi chú đơn hàng (`remark`)** — không bắt buộc.
5. Mỗi khi thay đổi COD/khai giá/loại dịch vụ → gọi lại `POST /spmComCost/getComCost`, cập nhật phí dự kiến; phí không tính được → khóa thao tác tiếp tục.
6. Kiểm tra lại thông tin, bấm "Thanh toán" → gọi `POST /order/addOrder` cùng lúc hoàn tất thanh toán:

| Nhóm | Trường API J&T | Nguồn/ghi chú |
|---|---|---|
| Chung | `customerCode`, `password` | Theo tài khoản đã kết nối (FR-01) |
| Loại đơn | `orderType = 1` (cố định) | "Đơn bình thường" — `orderType = 2` ("Đơn chuyển hoàn") là loại đơn tạo trực tiếp cho nghiệp vụ chuyển hoàn riêng, ngoài phạm vi v1 (không phải kết quả tự động của FR-06) |
| Người gửi | `sender.name/mobile/prov/city/area/address` | Mặc định theo địa chỉ lấy hàng dùng chung (FR-01 bước 6); `city` bỏ trống nếu `selfAddress=1` |
| Người nhận | `receiver.name/mobile/prov/city/area/address` | Đã nhập ở bước 2 |
| Địa chỉ | `selfAddress` | 0 (3 cấp) hoặc 1 (2 cấp) — xem phần địa chỉ ở trên |
| Kiện hàng | `packageInfo.weight/length/width/height`, `items[]` (itemName, englishName, number, itemValue, weight) | Đã nhập ở bước 2; `items[]` lấy từ sản phẩm trong đơn bán gốc, cần bổ sung tên tiếng Anh (`englishName`) — **chưa rõ nguồn dữ liệu tên tiếng Anh sản phẩm trong EasyPOS, Open Questions** |
| Dịch vụ | `productType`, `goodsType`, `serviceType`, `deliveryType` | Theo lựa chọn ở bước 4 |
| Thanh toán | `payType`, `codMoney`, `goodsValue`, `isInsured` | Theo lựa chọn ở bước 4 |
| Tùy chọn hoàn | `isCallBeforeReturn`, `stayWarehouseDays` | Theo lựa chọn ở bước 4 |
| Đối chiếu | `txlogisticId` | Mã đơn nội bộ EasyPOS tự sinh, duy nhất — chống tạo đơn trùng khi retry, tương đương `client_order_code`/`saleOrderCode` của GHN/VNPost |

   - J&T trả `code = "1"` → "Tạo vận đơn J&T thành công. Mã vận đơn: {billCode}."; lưu `billCode`, `sortLine`, `inquiryFee` (phí thực tế J&T trả, đã gồm bảo hiểm), `codFee`, `insuranceFee`, đơn chuyển "Chờ lấy hàng".
   - `code = 999009010`/`999009020`/`1450033315` (địa chỉ không khớp danh mục J&T ở `selfAddress` đang dùng) → EasyPOS **tự động gọi lại ngầm 1 lần** với `selfAddress` còn lại (0↔1) trước khi báo lỗi — cả 2 cấp đều lỗi mới hiện "Không tìm thấy địa chỉ {người gửi/người nhận} trong danh mục J&T. Vui lòng kiểm tra lại tên Tỉnh/Huyện/Xã.", giữ dữ liệu trên form.
   - `code = 145003204` (đơn trùng, `txlogisticId` không duy nhất) → tự sinh lại `txlogisticId` mới và thử lại 1 lần trước khi báo lỗi cho người dùng (lỗi hệ thống, không phải lỗi dữ liệu người dùng nhập).
   - `code = 145003050`/`999001010` (tham số không hợp lệ/lỗi đầu vào) → "Thông tin chưa hợp lệ, vui lòng kiểm tra lại thông tin đơn hàng.", giữ dữ liệu trên form.
   - `code = 145005004` (địa chỉ giao hàng tạm ngưng) → "J&T tạm ngưng phục vụ khu vực này. Vui lòng chọn đơn vị vận chuyển khác."
   - `code = 145005005` (lấy mã vận đơn thất bại — lỗi hệ thống J&T) → "Không tạo được vận đơn lúc này. Vui lòng thử lại.", cho thử lại.
   - Mã lỗi khác chưa map → hiển thị nguyên văn `msg`.
   - Timeout/mất kết nối → "Đang xác minh kết quả với J&T, vui lòng đợi trong giây lát.", giữ đơn ở "Đang xác minh", KHÔNG gọi tạo đơn lần nữa; đối chiếu lại bằng `txlogisticId` (qua API Hành trình — FR-04) trước khi cho thử lại, tránh tạo vận đơn trùng.

**Ngoài phạm vi v1:**
- Dịch vụ `FAST`/`SUPER` ("Chuyển phát Nhanh"/"Chuyển phát Siêu tốc") — **J&T xác nhận trực tiếp tài khoản EasyPOS/shop chỉ áp dụng `EXPRESS`**, không cần quan tâm `SUPER` (2026-10-27). Chỉ dùng `productType = "EXPRESS"` cố định.
- Tính năng "Đơn nhiều kiện" (`childOrders`, đơn Mẹ/Con gộp COD và đối soát) — J&T có tài liệu riêng cho tính năng này nhưng EasyPOS hiện chưa có nhu cầu gửi nhiều kiện tách rời tới cùng 1 người nhận trong 1 lần bán hàng.
- `isExchange` (đơn đổi trả hàng — giao thành công và thu về hàng đổi trả cùng lúc) — tính năng riêng cho dịch vụ đổi trả, chưa có nhu cầu tương ứng trong luồng bán hàng EasyPOS hiện tại.
- `courierReceipt` (thông tin người nhận phiếu ký nhận khi chuyển hoàn thành công) — field tùy chọn (N) cho nghiệp vụ xác nhận hoàn bằng giấy tại 1 địa chỉ riêng biệt với người gửi; EasyPOS v1 không có nhu cầu này, không truyền field.
- `partSign` (ký nhận một phần — người nhận chỉ nhận 1 phần đơn hàng, phần còn lại hoàn về dạng mã `{billCode}-001`) — liên quan tới "giao một phần" kiểu GHN (`PartialReturnCode`); EasyPOS v1 không hỗ trợ giao một phần (giữ nguyên tắc 1 đơn = 1 kết quả giao trọn vẹn hoặc hoàn toàn bộ, không có fractional).

Không đưa các mục trên vào v1, giống cách VNPost/Ahamove cũng không mở hết mọi tính năng nâng cao ở vòng đầu.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-jtexpress-004 | Field `selfAddress` (0 = 3 cấp "địa chỉ của J&T" cần đủ `prov`+`city`+`area`; 1 = 2 cấp "địa chỉ hành chính quốc gia" chỉ cần `prov`+`area`) đặt ở cấp đơn hàng, áp dụng chung cho cả người gửi và người nhận của đơn đó. EasyPOS mặc định dùng `selfAddress=0` (đúng dữ liệu gốc 3 cấp đang lưu), tự động convert sang `1` (bỏ `city`) và gọi lại ngầm khi bị từ chối do địa chỉ — không cần nhân viên bán hàng thao tác hay nhập lại gì, vì 2 cấp chỉ là lược bớt từ dữ liệu 3 cấp đã có sẵn. Khác VNPost phải chọn chết 1 mô hình cho toàn hệ thống và chặn hẳn khi không khớp. |
| BR-jtexpress-005 | `prov`/`city`/`area` là chuỗi tự do (so khớp theo tên, không theo mã) — EasyPOS không có API danh mục để validate trước; lỗi tên không khớp chỉ phát hiện qua `code != "1"` lúc gọi API thật, không chặn trước được như VNPost. |
| BR-jtexpress-006 | Thu hộ (COD) tối đa 30.000.000đ/đơn; Khai giá (bảo hiểm) tối đa 30.000.000đ/đơn. `isInsured` (0/1) **luôn bắt buộc gửi** cho mọi đơn — cả `_raw/api.md` lẫn `api-khac.md` đều đánh dấu Y, không mâu thuẫn (đọc lại kỹ, không cần hỏi J&T). `goodsValue`/`codMoney` chỉ gửi khi có giá trị thật (`isInsured=1`/có COD) — muốn thể hiện "không có" thì **bỏ hẳn field** khỏi request, không gửi số 0 (nguyên văn `_raw/api.md`: "Nếu muốn truyền codMoney hoặc goodsValue = 0 thì không truyền 2 giá trị này vào request"); bảng `api-khac.md` tuy đánh dấu `goodsValue` là Y nhưng mô tả "0 VND ≤ goodsValue" và "chỉ có giá trị bồi thường khi isInsured:1" không hề mâu thuẫn với quy tắc này, chỉ là ghi cờ Y/N không khớp chuẩn — áp dụng đúng theo lưu ý tường thuật. |
| BR-jtexpress-007 | v1 chỉ hỗ trợ `payType` = `PP_CASH` (người gửi trả)/`CC_CASH` (người nhận trả); ẩn `PP_PM` (thanh toán cuối tháng, thuộc phạm vi hợp đồng công nợ riêng với J&T, ngoài phạm vi 1 đơn bán lẻ). |
| BR-jtexpress-008 | Mỗi đơn J&T dùng `txlogisticId` riêng (duy nhất) để đối chiếu khi cần thử lại sau lỗi/timeout, tránh tạo vận đơn trùng. |
| BR-jtexpress-009 | Kiện hàng: cân nặng 0.01–999kg; kích thước dài ≤320cm/rộng ≤100cm/cao ≤180cm — áp dụng chung cho `packageInfo` của đơn thường và `childOrders` của đơn nhiều kiện. |
| BR-jtexpress-021 | `productType` cố định `EXPRESS` cho mọi đơn — tài khoản J&T của EasyPOS/shop không áp dụng `FAST`/`SUPER` (xác nhận trực tiếp J&T, 2026-10-27). Không hiện lựa chọn loại dịch vụ trên form tạo đơn. |

---

### FR-03 — In vận đơn J&T

**Nguồn:** `POST /order/printOrder` (in đơn lẻ), `POST /print/printOrders` (in hàng loạt).

**Khác biệt so với GHN:** giống VNPost hơn — J&T trả PDF trực tiếp, không điều hướng sang domain đối tác. In đơn lẻ trả **`base64EncodeContent`** (PDF mã hóa Base64, tài liệu ghi "vĩnh viễn" — không có tham số hết hạn); in hàng loạt trả 1 **URL PDF có hạn** (tham số `Expires`, tối đa 200 đơn/lần).

**v1 chỉ dùng API in đơn lẻ** (giống pattern GHN/VNPost — in từng vận đơn một từ các điểm vào có sẵn), **không đưa tính năng in hàng loạt vào v1** (ngoài phạm vi, tương tự VNPost giới hạn `exportListReport` chỉ 1 mã/lần dù API hỗ trợ 100).

1. 3 điểm vào tương tự GHN/VNPost (icon ở Quản lý vận đơn, popup Chi tiết vận đơn, popup Chi tiết hóa đơn). **Tài liệu đã đọc không nêu rõ giới hạn trạng thái nào mới cho phép in** (khác GHN giới hạn chỉ C01) — áp dụng tạm nguyên tắc an toàn như VNPost: cho in khi vận đơn chưa ở nhóm "Kết thúc"/"Hủy" (Open Questions nếu cần siết lại).
2. Bấm "In vận đơn" → gọi `POST /order/printOrder` (`customerCode`, `password`, `txlogisticId`, `templateSize` theo khổ in đã lưu lần trước).
   - **Khổ in (`templateSize`):** A7 (75×100mm) / A6 (100×150mm) / A5 (148×210mm) / A4 (210×297mm) / **K80 (74×80mm, mặc định)** — v1 giữ nguyên danh sách này, không cần riêng biến thể "M" (dành cho đơn nhiều kiện, ngoài phạm vi v1).
3. J&T trả `code = "1"` → nhận `base64EncodeContent`, decode thành PDF, mở tab mới hiển thị/in trực tiếp trong EasyPOS; lưu khổ in vừa dùng làm mặc định lần sau (giống GHN).
4. `code = 145003100` (mã vận đơn không hợp lệ) hoặc `code = 999002000` (không tìm thấy dữ liệu — vận đơn không tồn tại/không thuộc tài khoản) → "Vận đơn không tồn tại hoặc không hợp lệ.", không tạo link.
5. Lỗi hệ thống khác/timeout → "Không tạo được lệnh in. Vui lòng thử lại."; không tự động gọi lại.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-jtexpress-010 | v1 chỉ dùng API in đơn lẻ (`order/printOrder`), không dùng API in hàng loạt (`print/printOrders`, tối đa 200 đơn/lần, trả URL có hạn) — ngoài phạm vi v1. |
| BR-jtexpress-015 | Khổ in (`templateSize`): A7/A6/A5/A4/K80 (K80 là mặc định hệ thống J&T). Lần đầu dùng mặc định K80, từ lần 2 mặc định khổ đã dùng gần nhất — giống nguyên tắc GHN (BR-03 của GHN). |

---

### FR-04 — Xem chi tiết & hành trình vận đơn

**Nguồn:** `POST /logistics/trace` (tra hành trình), Webhook (đẩy chủ động).

**Màn hình:** Popup "Chi tiết vận đơn", 2 tab "Thông tin vận đơn" và "Lịch sử giao hàng" — giữ đúng khung màn hình dùng chung với GHN/Ahamove/VNPost.

**Tab "Thông tin vận đơn":** mã vận đơn (`billCode`), đơn vị vận chuyển (cố định "J&T Express"), dịch vụ (`productType`), trạng thái hiện tại (gom theo 4 nhóm — xem bảng dưới), mã đơn nội bộ (`txlogisticId`), thông tin người gửi/nhận, chi phí (`inquiryFee` lúc tạo đơn), kiện hàng.

**Tab "Lịch sử giao hàng":** gọi `POST /logistics/trace` với **cả `billCodes` VÀ `txlogisticId` cùng lúc** — **lưu ý quan trọng từ nguồn:** 2 tham số này phải khớp và cùng thuộc 1 đơn hàng, truyền sai 1 trong 2 (không khớp) thì J&T trả về **hành trình rỗng** (không báo lỗi riêng) — EasyPOS phải luôn gửi đúng cặp đã lưu lúc tạo đơn, không được chỉ dùng 1 trong 2. Hành trình chỉ bắt đầu ghi nhận từ lúc J&T lấy hàng thành công (`scanTypeCode 106`) — gọi trước đó sẽ luôn nhận hành trình rỗng (không phải lỗi). Mỗi lần gọi chỉ tra 1 vận đơn của popup đang mở (`billCodes` hỗ trợ tối đa 30 mã cách nhau bởi dấu phẩy nếu sau này mở rộng tra hàng loạt — vượt quá 30 thì J&T trả `code = 145003502`, chưa phát sinh ở v1 vì chỉ tra từng đơn một). `code = 999002000` (không tìm thấy dữ liệu) → "Không lấy được hành trình vận đơn.", cho thử lại.

**Webhook — đồng bộ trạng thái chủ động:** J&T gửi `POST` tới endpoint EasyPOS đăng ký, body dạng `bizContent` đã **URL-encode** — **bắt buộc decode URL rồi mới parse JSON** (nguồn nhấn mạnh "lỗi phổ biến"). Xác thực bằng header `digest` (cùng công thức `apiAccount`/`privateKey` ở FR-01). EasyPOS phải trả đúng `{code, msg, data}` JSON, nếu không J&T hiểu là thất bại. **Tài liệu đã đọc không có thông tin về cơ chế retry khi webhook lỗi/timeout** (khác Ahamove công bố rõ retry 5 lần/20 phút, VNPost xác nhận rõ KHÔNG retry).

**Quyết định (v1, đã chốt — không cần hỏi J&T trước khi triển khai):** không coi webhook là nguồn duy nhất, bất kể J&T có retry hay không — thiết kế giống nhau trong cả 2 trường hợp nên không phụ thuộc câu trả lời: tab "Lịch sử giao hàng" luôn gọi lại `logistics/trace` khi mở popup, cộng thêm tác vụ đồng bộ định kỳ cho vận đơn chưa kết thúc. Có thể hỏi J&T sau để biết thêm thông tin (không gấp), nhưng không chặn thiết kế hay triển khai.

**Xử lý thứ tự cập nhật (đối chiếu logic chung đã áp dụng cho GHN, không phụ thuộc đặc thù GHN — J&T cũng cần y hệt vì có cả webhook lẫn đồng bộ định kỳ cùng lúc, dễ phát sinh lệch thứ tự):**
- **Đã xác nhận có cơ sở dữ liệu thật để làm được việc này:** mỗi dòng trong `details[]` (cả ở response tra hành trình lẫn payload webhook) đều có field **`scanTime`** (thời điểm thao tác) — EasyPOS dùng field này để so sánh, không phải suy đoán.
- Cập nhật đến **sai thứ tự hoặc có `scanTime` cũ hơn trạng thái hiện tại đang hiển thị** (vd đồng bộ định kỳ trả về dữ liệu cũ hơn 1 webhook mới đã nhận trước đó) → **không làm lùi trạng thái đang hiển thị**; vẫn ghi nhận vào lịch sử để không mất dữ liệu.
- Cập nhật **không đến hoặc đến trễ** (webhook rớt, chưa tới lượt đồng bộ định kỳ) → giữ nguyên trạng thái gần nhất đã biết (theo `scanTime` lớn nhất đã nhận), hiển thị đúng thời điểm cập nhật cuối cùng; **không tự suy đoán** trạng thái mới.

**Bảng ánh xạ trạng thái (`scanTypeCode`, dùng chung 4 nhóm với các ĐVVC khác):**

| scanTypeCode | Tên (nguồn) | Nhóm hiển thị EasyPOS |
|---|---|---|
| 103 | Order Placed (Đặt hàng) | Giao đi |
| 106 | Picked Up (Nhận hàng) | Giao đi |
| 109 | Departure (Quét mã gửi hàng) | Giao đi |
| 110 | Arrival (Quét hàng đến) | Giao đi |
| 112 | On Delivery (Quét phát hàng) | Giao đi |
| 113 | Delivered (Giao thành công / Ký nhận CPN) | Kết thúc |
| 104 | Pickup Failure (Lấy hàng thất bại) | Ngoại lệ |
| 118 | Delivery Problem (Kiện vấn đề phát hàng) | Ngoại lệ |
| 120 | Return Problem (Kiện vấn đề chuyển hoàn) | Ngoại lệ |
| 116 | Returning (Đang chuyển hoàn) | Hoàn trả |
| 117 | Returned Sign (Đã ký nhận hoàn trả) | Hoàn trả |
| 105 | Cancel Order (Hủy đơn) | Hủy |
| 121 | FINISH | **Hiển thị nguyên văn, không tự xếp nhóm** — chính nguồn J&T cũng ghi chú code này "hổng biết cái đơn đó đi đâu — chỉ do CS xử lý", không tự suy diễn ý nghĩa |

`scanTypeCode` nhận được mà không có trong bảng trên → hiển thị nguyên văn `scanTypeName` J&T trả về, không tự xếp nhóm — áp dụng đúng nguyên tắc đã dùng xuyên suốt GHN/Ahamove/VNPost. **Đây không chỉ là phòng ngừa lý thuyết:** chính ví dụ response thật trong tài liệu `api-khac.md` có `scanTypeCode = 100` ("Ký nhận") và `scanTypeCode = 94` — cả hai đều **không nằm trong bất kỳ bảng liệt kê chính thức nào** (103–121) — xác nhận mã lạ chắc chắn phát sinh trong thực tế, không phải giả định.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-jtexpress-011 | API Hành trình bắt buộc truyền đúng cặp `billCodes` + `txlogisticId` khớp nhau của cùng 1 đơn (xác nhận trực tiếp J&T, 2026-10-27) — lệch 1 trong 2 thì nhận hành trình rỗng (không phải lỗi, không được hiểu nhầm là "chưa có hành trình"). |
| BR-jtexpress-012 | Trạng thái vận đơn J&T (`scanTypeCode`) gom theo bảng ánh xạ ở trên; mã lạ hoặc `121 FINISH` → hiển thị nguyên văn, không tự xếp nhóm, không tự suy diễn ý nghĩa ngoài những gì nguồn đã nói rõ. |
| BR-jtexpress-013 | Webhook: bắt buộc decode URL-encode trước khi parse JSON `bizContent`; EasyPOS phải phản hồi đúng `{code,msg,data}` JSON nếu không J&T coi là thất bại. Chưa xác nhận cơ chế retry — không coi webhook là nguồn duy nhất cập nhật trạng thái (đồng bộ thêm qua gọi lại `logistics/trace`). |
| BR-jtexpress-022 | So sánh theo field `scanTime` (có thật trong cả response tra hành trình lẫn webhook) để phát hiện cập nhật sai thứ tự/cũ hơn trạng thái hiện tại → không làm lùi trạng thái đang hiển thị, vẫn lưu vào lịch sử. Cập nhật không đến/đến trễ → giữ nguyên trạng thái gần nhất theo `scanTime` lớn nhất đã nhận, không tự suy đoán trạng thái mới. |

---

### FR-05 — Hủy đơn hàng có vận đơn J&T

**Nguồn:** `POST /order/cancelOrder`.

1. Chọn "Hủy" trên đơn có vận đơn J&T — chỉ hiện khi vận đơn **chưa được J&T lấy hàng** (nguyên văn nguồn: "Chỉ có thể hủy những đơn hàng chưa được pickup", tức trước `scanTypeCode 106`) → popup xác nhận, bắt buộc nhập lý do hủy (`reason`).
2. Bấm "Xác nhận hủy" → khóa nút, gọi `POST /order/cancelOrder` (`customerCode`, `password`, `txlogisticId`, `billCode`, `reason`).
3. J&T trả `code = "1"` → chuyển cả đơn hàng và vận đơn sang "Đã hủy", ghi lịch sử, "Hủy đơn hàng thành công."
4. `code = 999010010` ("Trạng thái đơn hàng không thể hủy" — vận đơn đã được lấy hàng hoặc đã ở trạng thái khác không cho hủy) → giữ nguyên đơn hàng và vận đơn, báo "Huỷ đơn hàng thất bại: vận đơn đã được lấy hàng hoặc không còn ở trạng thái cho phép hủy."
5. `code = 999002000` (không tìm thấy đơn) hoặc mã lỗi khác/timeout → "Huỷ đơn hàng thất bại.", cho thử lại.
6. Đóng popup trước khi xác nhận → giữ nguyên, không gọi J&T.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-jtexpress-014 | Điều kiện cho phép hủy: vận đơn chưa được J&T lấy hàng (trước `scanTypeCode 106 Picked Up`), khớp đúng mã lỗi chính thức `999010010` khi vi phạm. Lý do hủy (`reason`) luôn bắt buộc (khác GHN/Ahamove/VNPost chỉ bắt buộc ở một số trạng thái). |

---

### FR-06 — Hoàn trả hàng

**Đã xác nhận trực tiếp với J&T (2026-10-27)** — giải quyết toàn bộ phần mập mờ trước đó về "3 lần (ngày)":

1. **"Lần" và "ngày" là một** — nguyên văn J&T trả lời: "Chuyển hoàn 1 lần tương ứng với 1 ngày." Tức câu nguồn "Sau 3 lần (ngày) giao hàng thất bại..." không phải 2 cách đếm khác nhau — ngưỡng tự động chuyển hoàn là **3 ngày có giao thất bại**, mỗi ngày tính 1 đơn vị.
2. **Mã trạng thái tính vào ngưỡng:** `scanTypeCode 118` (Delivery Problem) là mã xác nhận "giao hàng thất bại" được tính — thường đi kèm thao tác quét phát hàng `112` (On Delivery) ngay trước đó. Tại thời điểm này **chưa** có `116` (Returning).
3. **Mốc bắt đầu đếm:** tính theo ngày, bắt đầu từ ngày quét phát hàng (`112`) dẫn tới giao thất bại lần đầu (`118`). **`104` (Lấy hàng thất bại) KHÔNG tính vào ngưỡng này** (đây là lấy hàng thất bại, không phải giao hàng thất bại — đúng như nghi vấn ban đầu).
4. **Hoàn toàn tự động phía J&T** sau 3 ngày giao thất bại — EasyPOS không cần gọi API nào để chủ động yêu cầu hoàn. 2 ngoại lệ:
   - **Hoàn ngay lập tức** nếu lý do ghi nhận trong 1 sự kiện `118` là "Người gửi yêu cầu chuyển hoàn" — đây là do J&T/shipper ghi nhận khi liên hệ thực tế (ngoài EasyPOS), không phải API EasyPOS chủ động gọi. Khớp đúng với ví dụ response thật đã đọc được ở FR-04 (desc kèm "Nguyên nhân:【Người gửi yêu cầu chuyển hoàn】" trên 1 sự kiện `118`).
   - **Lưu kho lâu hơn 3 ngày** nếu shop đã khai `stayWarehouseDays` (tối đa 7 ngày, xem FR-02) — kéo dài mốc mặc định trước khi J&T tự động chuyển hoàn.

> **Khác biệt quan trọng so với GHN:** GHN bắt buộc shop **chủ động xác nhận** khi đơn vào trạng thái chờ hoàn (`waiting_to_return`) — banner "{n} đơn hàng giao không thành công" → popup Chi tiết vận đơn → shop chọn **"Giao lại" hoặc "Chuyển hoàn"** → chỉ khi bấm "Chuyển hoàn" thì EasyPOS mới gọi API yêu cầu hoàn sang GHN (xem `docs/ghn-express/flow-mau/flow.md` FR-06 bước 1). **J&T KHÔNG có bước xác nhận/lựa chọn này** — không có banner, không có nút "Giao lại"/"Chuyển hoàn" nào cho shop bấm. Chuyển sang hoàn là quyết định một chiều của J&T (theo ngưỡng 3 ngày hoặc lý do ghi nhận), EasyPOS chỉ quan sát thụ động qua webhook — không có cách nào để shop "xin giao lại thêm" hay can thiệp tại đúng thời điểm giao thất bại (chỉ có thể kéo dài mốc từ trước bằng `stayWarehouseDays` khai lúc tạo đơn, không phải phản ứng tại chỗ).
5. **Xác nhận đã nhận lại hàng hoàn:** đăng ký webhook (đã có sẵn cơ chế ở FR-04) — khi nhận `scanTypeCode 117` (Returned Sign/"Đã ký nhận hoàn trả") nghĩa là lô hàng hoàn **đã giao thành công về lại người gửi và được ký nhận**. Đây chính là tín hiệu xác nhận đã nhận lại hàng — **không cần gọi thêm API riêng nào để "xác nhận"**, tái sử dụng đúng cơ chế webhook/đồng bộ đã thiết kế ở FR-04 (BR-jtexpress-013).

> ⚠️ Lưu ý nhỏ về độ chính xác bản ghi: câu trả lời gốc viết mã "114" ở gạch đầu dòng về lấy hàng thất bại — tài liệu API đã đọc không có mã `114` nào, chỉ có `104 Pickup Failure` mang đúng ý nghĩa "lấy hàng thất bại". Khả năng cao đây là lỗi gõ `114`→`104` khi trả lời nhanh qua chat, không tự sửa mà không nói rõ — đã diễn giải theo `104` ở trên, nên xác nhận lại 1 lần nữa nếu cần chắc chắn 100% trước khi code.

**Quyết định (v1, đã chốt):** tái sử dụng khung màn hình "Đơn hoàn vận chuyển" dùng chung với GHN/Ahamove/VNPost — hiển thị đơn khi nhận `scanTypeCode 116` (Returning, J&T đã bắt đầu chuyển hoàn) qua webhook/đồng bộ; hiện nút "Xác nhận hàng hoàn" khi nhận `scanTypeCode 117` (đã ký nhận); luồng kiểm hàng/nhập kho/hóa đơn điều chỉnh sau khi bấm "Xác nhận hàng hoàn" tái sử dụng toàn bộ logic SPX mục 3.12 (giống cách GHN/Ahamove/VNPost đã làm), không có điểm khác biệt nào cần xử lý riêng ngoài 2 field `courierReceipt`/`partSign` đã nêu (ngoài phạm vi v1, xem FR-02).

**Field bổ sung từ `api-khac.md`** (chỉ nhận biết, không xử lý UI riêng ở v1 — xem "Ngoài phạm vi v1" ở FR-02):
- `courierReceipt` (Object, N): thông tin người nhận phiếu ký nhận giấy khi chuyển hoàn thành công (có thể khác địa chỉ người gửi gốc).
- `partSign` (String(1), N): `1` = ký nhận một phần, phần còn lại hoàn về mã `{billCode}-001`; `0` = ký nhận toàn bộ (mặc định) — J&T có cơ chế "giao một phần", EasyPOS v1 không hỗ trợ.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-jtexpress-019 | Ngưỡng tự động chuyển hoàn: 3 ngày có giao thất bại (`scanTypeCode 118`) liên tiếp kể từ ngày giao thất bại đầu tiên — `104` (lấy hàng thất bại) không tính vào. Hoàn toàn tự động phía J&T, EasyPOS không chủ động gọi API yêu cầu hoàn. Ngoại lệ: hoàn ngay nếu lý do ghi nhận là "Người gửi yêu cầu chuyển hoàn"; kéo dài mốc 3 ngày nếu đã khai `stayWarehouseDays` (FR-02). |
| BR-jtexpress-020 | Xác nhận đã nhận lại hàng hoàn dựa vào `scanTypeCode 117` (Returned Sign) nhận qua webhook — không có API "xác nhận nhận hàng hoàn" riêng; tái sử dụng cơ chế webhook/đồng bộ đã có ở FR-04. |

---

### FR-07 — Đối soát COD

**Khác biệt quan trọng — giống tình trạng Ahamove/VNPost:** tài liệu đã đọc **không có field/API riêng nào cho đối soát COD** (không thấy tương đương `is_cod_collected`/`cod_transfer_date` của GHN).

**Quyết định (v1, giống Ahamove/VNPost — an toàn, không tự kết luận khi thiếu dữ liệu nguồn):** tái sử dụng khung màn hình Danh sách phiếu đối soát + modal 2 bước, nhưng **không tự động tính "Khớp"/"Lệch"** cho vận đơn J&T — mỗi dòng cố định kết quả **"Cần đối chiếu thủ công"**, nhân viên tự xác nhận dựa trên sao kê/thông báo thực tế từ J&T. Dữ liệu đầu lấy từ `inquiryFee` + `codMoney` lúc tạo đơn; dữ liệu cuối lấy qua `logistics/trace` (không có field COD riêng trong response hành trình đã đọc — chỉ có thông tin scan, không có số tiền — Open Questions nếu cần đối soát chính xác hơn).

---

## 3. Open Questions / Ghi chú nguồn

Các điểm sau chưa đủ dữ liệu từ nội dung đã đọc (`_raw/api.md` + `api-khac.md` do anh paste), cần xác nhận thêm trước khi lên SRS chính thức — giữ nguyên theo đúng nguồn, không tự suy diễn. Mã lỗi cụ thể cho từng tình huống đã map thẳng vào đúng bước xử lý ở Mục 2 (FR-01/02/03/04/05), không còn là Open Question.

- [ ] **[Dev tự kiểm tra khi tích hợp, không phải câu hỏi nghiệp vụ]** `selfAddress` có set độc lập được cho `sender` và `receiver` trong CÙNG 1 request hay bắt buộc cả hai dùng chung 1 giá trị — không ảnh hưởng thiết kế nghiệp vụ (EasyPOS đã có đủ dữ liệu cả 2 cấp để gửi theo bất kỳ cách nào), Dev tự thử trên UAT khi code, không cần BA hỏi J&T.
- [ ] **[Dev tự kiểm tra khi tích hợp, không phải câu hỏi nghiệp vụ]** MISA eShop chỉ hiện đúng 1 trường "Mã khách hàng" khi kết nối J&T (không có ô Mật khẩu) — khả năng do `password` không thực sự bắt buộc trong mọi trường hợp, hoặc MISA chỉ ẩn bớt trên UI. Không đổi thiết kế v1 (vẫn giữ 2 trường, an toàn và đúng tài liệu đã đọc) — đây là chi tiết triển khai, Dev xác nhận lúc code nếu tò mò, không cần gửi câu hỏi riêng cho J&T.
- [ ] **[Hỏi nội bộ EasyPOS, không phải hỏi J&T] Nguồn dữ liệu `englishName`** (tên tiếng Anh sản phẩm, `api-khac.md` đánh dấu Y — bắt buộc rõ ràng, không mâu thuẫn, không cần hỏi J&T) — cần hỏi đội sản phẩm EasyPOS: hệ thống có lưu sẵn tên tiếng Anh cho sản phẩm hay cần nhập bổ sung riêng cho đơn J&T.
- [ ] **Field COD trong response Hành trình (`logistics/trace`)** — không thấy, ảnh hưởng tới độ chính xác của FR-07 Đối soát COD (hiện đang phải "Cần đối chiếu thủ công" hoàn toàn). Đã hỏi J&T (2026-10-27), câu này do anh Trung bên J&T phản hồi riêng — đang chờ.
