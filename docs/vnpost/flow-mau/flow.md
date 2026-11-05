# Luồng giải pháp nghiệp vụ — Tích hợp VNPost (Bưu điện Việt Nam / hệ thống MyVNPost)

> Viết dựa trên **"VNPost API Documentation"** tại cổng UAT https://my-uat.vnpost.vn/static/ (hệ thống MyVNPost — SPA, toàn bộ nội dung từng trang API được trích xuất trực tiếp từ mã nguồn các trang: Giới thiệu, Môi trường, Xác thực token, Tạo/Tạo nháp/Hiệu chỉnh/Hủy đơn trong nước, Tính cước phí, Chi tiết/Danh sách/Hành trình đơn hàng, In vận đơn, Lấy ảnh thu gom/phát, Lấy kết quả phê duyệt hiệu chỉnh/hủy, Webhook, Danh mục GTGT/thuộc tính GTGT/trạng thái đơn hàng/khác — truy cập và trích xuất ngày 2026-10-23), dùng khung cấu trúc tương tự tài liệu tích hợp mẫu [[docs/ghn-express/flow-mau/flow.md|GHN]] và [[docs/ahamove/flow-mau/flow.md|Ahamove]]. Confluence nội bộ chưa có trang riêng cho VNPost tại thời điểm viết — tài liệu này là bản nháp đầu tiên, chưa qua review BA/CSKH phụ trách VNPost.
>
> **Phạm vi:** chỉ nghiệp vụ gửi hàng **trong nước** (domestic). Đơn hàng quốc tế (`CreateInternationalOrder`/`orderCorrectionIntl`) và tính năng Khiếu nại (`createTicket`/`searchTicket`) nằm ngoài phạm vi tài liệu này — VNPost có 2 tính năng này nhưng GHN/Ahamove không có tính năng tương đương trong phạm vi đã làm, nên giữ scope đồng nhất giữa 3 đối tác.

## 1. Mục tiêu

Cho phép chủ shop kết nối tài khoản VNPost (MyVNPost) đã có sẵn ngay trong EasyPOS, và cho phép nhân viên bán hàng tạo đơn giao hàng VNPost ngay tại màn Bán hàng — so sánh phí với Goship/SPX/GHN/Ahamove đang có, theo dõi trạng thái tập trung trong EasyPOS thay vì tra cứu chéo trên web MyVNPost.

**Quyết định (v1):** giống Ahamove, coi như chưa có khách hàng EasyPOS nào dùng VNPost trước đó — không có số liệu đo lường được về mức độ tốn thời gian/sai lệch dữ liệu để trích dẫn. Lý do làm feature là mở rộng danh mục đơn vị vận chuyển tích hợp sẵn (đã có Goship/SPX/GHN/Ahamove, nay thêm VNPost) — không cần chờ số liệu định lượng mới triển khai.

**Cơ chế xác thực — khác cả 3 đối tác đã có:** VNPost **không dùng OTP** (như GHN) và **không dùng mã kích hoạt gửi SMS** (như Ahamove). Hệ thống MyVNPost cấp cho mỗi khách hàng một bộ **Username + Password + Mã khách hàng CMS (customerCode)** cố định — EasyPOS chỉ cần gọi API `GetAccessToken` với 3 thông tin này để lấy token, không có bước xác thực tức thời (OTP/SMS) nào ở giữa. Về bản chất, cơ chế này **giống mô hình User ID/Secret Key nhập tay của SPX** hơn là giống GHN/Ahamove.

**Mâu thuẫn trong chính tài liệu VNPost về điều kiện cấp Username/Password/Mã KH CMS (chưa tự kết luận, xem Open Questions):** trang "Xác thực token" mô tả field `customerCode`: *"Mã KH CMS do VNPost cấp cho chủ shop **khi shop ký hợp đồng** với VNPost"* — ngụ ý bắt buộc có hợp đồng. Nhưng điều kiện ràng buộc của chính API `CreateOrder` (áp dụng cho cả đơn trong nước lẫn quốc tế) lại ghi: *"Khách hàng: Có tài khoản còn hiệu lực trên MyVNPost, **không bắt buộc phải ký hợp đồng** với VNPost."* Hai mô tả này tự mâu thuẫn nhau trong cùng bộ tài liệu VNPost — chưa rõ bên nào đúng, cần hỏi lại VNPost trực tiếp trước khi khẳng định luồng "Đăng ký tại đây" (tự đăng ký, không hợp đồng) có thực sự đủ để dùng được API hay không.

VNPost cung cấp **2 mô hình tích hợp** (nguyên văn từ tài liệu):
- **Khách hàng (Customer):** mỗi shop có 1 `customerCode` riêng, định danh trực tiếp qua token lấy từ `GetAccessToken` bằng chính Username/Password/customerCode của shop đó.
- **Đối tác (Partner):** EasyPOS dùng 1 token do VNPost cấp riêng cho EasyPOS, gọi API cho nhiều `customerCode` khác nhau — nhưng mỗi khách hàng phải tự cấu hình ủy quyền cho phép "đối tác" (EasyPOS) tạo đơn trên MyVNPost trước.

**Quyết định (v1, đã chốt):** dùng mô hình **Khách hàng (Customer)** — mỗi shop tự nhập Username/Password/Mã KH CMS VNPost đã cấp sẵn (có thể qua hợp đồng hoặc qua tự đăng ký — xem mâu thuẫn tài liệu ở trên), giống hệt cách SPX đang làm (nhập User ID/Secret Key sẵn có), không cần EasyPOS ký thỏa thuận đối tác riêng với VNPost. Mô hình Đối tác phức tạp hơn (cần EasyPOS tự ký thỏa thuận đối tác với VNPost + từng shop tự ủy quyền) — để ngỏ nâng cấp sau, không phải việc của v1 này.

**Tham khảo đối thủ (MISA eShop, trang hướng dẫn `helpeshop.misa.vn`, 2026-10-27):** MISA eShop dùng đúng **mô hình Đối tác** — xác nhận mô hình này có thật và đang được dùng trong thực tế: shop phải tự vào tài khoản VNPost (`my.vnpost.vn`), vào "Cài đặt tài khoản \ Cấu hình đối tác" và **chọn "MISA eShop"** để ủy quyền trước, sau đó mới nhập Mã khách hàng + Mã hợp đồng trên MISA eShop để kết nối (không thấy MISA yêu cầu nhập Username/Password — hợp lý vì đã xác thực qua bước ủy quyền đối tác). Đây là bằng chứng thực tế củng cố quyết định giữ mô hình Khách hàng đơn giản hơn cho v1 (không cần EasyPOS phải được VNPost công nhận là đối tác chính thức như MISA), nhưng cũng là hướng nâng cấp rõ ràng cho tương lai nếu EasyPOS muốn làm mượt trải nghiệm kết nối hơn (bớt phải nhập Username/Password tay).

---

## 2. Luồng nghiệp vụ chính

Figma: chưa có — chưa thấy link thiết kế nào được cung cấp cho feature VNPost (giống tình trạng của Ahamove).

### FR-01 — Kết nối tài khoản VNPost

**Nguồn:** `POST /GetAccessToken`.

0. Thẻ "VNPost" tại màn Cấu hình vận chuyển (Cài đặt) hiện khối giới thiệu kèm dòng "Chưa có tài khoản VNPost?" + link **"Đăng ký tại đây"** trỏ tới `https://my.vnpost.vn/auth/register/` (trang đăng ký chính thức của VNPost, mở tab mới). **Quyết định (đã chốt):** EasyPOS không tự tạo tài khoản hộ shop (không gọi API nào để đăng ký) — chỉ dẫn link ra trang đăng ký của VNPost, giống cách GHN dẫn 2 link hướng dẫn định danh tài khoản. Sau khi có Username/Password/Mã KH CMS, shop quay lại EasyPOS bấm "Kết nối" như bình thường. **Chưa chắc chắn** liệu tự đăng ký qua link này là đủ, hay bắt buộc phải qua quy trình ký hợp đồng riêng với VNPost mới thật sự dùng được API (xem mâu thuẫn tài liệu ở Mục 1, cần hỏi lại VNPost) — nếu bắt buộc hợp đồng, luồng "Đăng ký tại đây" tự thân không đủ để shop lấy được bộ thông tin dùng được ngay, cần bổ sung hướng dẫn liên hệ VNPost ký hợp đồng.
1. Bấm "Kết nối" ở thẻ VNPost → mở modal "Kết nối tài khoản VNPost", hiện 3 ô nhập: **Tên đăng nhập** (`username`), **Mật khẩu** (`password`), **Mã khách hàng CMS** (`customerCode`). Không có OTP, không có bước xác thực qua SMS.
2. Nhập đủ 3 trường, bấm "Kết nối":
   - Trống 1 trong 3 trường → báo lỗi tại trường tương ứng ("Vui lòng nhập Tên đăng nhập." / "Vui lòng nhập Mật khẩu." / "Vui lòng nhập Mã khách hàng CMS."), khóa nút.
   - Đủ dữ liệu → gọi `POST /GetAccessToken` (`username`, `password`, `customerCode`).
3. Kết quả:
   - `200`, `success: true` → lưu token + username/password/customerCode (để tự làm mới token theo lịch 7 ngày — BR-vnpost-002), thẻ VNPost chuyển "Đã kết nối", đóng modal, báo "Kết nối VNPost thành công!".
   - `200`, `success: false` → `errorMessage` do VNPost trả, hiển thị nguyên văn kèm tiền tố "Kết nối thất bại: {errorMessage}" (VNPost không công bố danh mục `errorMessage` cố định cho API này — hiển thị nguyên văn là đủ an toàn, không cần chặn thêm), giữ modal và dữ liệu đã nhập.
   - `403` "Lỗi xác thực API Key" → "Không thể kết nối lúc này. Vui lòng thử lại sau." (đây là lỗi tầng hạ tầng/API Key của EasyPOS với VNPost, không phải lỗi của shop).
   - `400`/`500` → "Không thể kết nối lúc này. Vui lòng thử lại sau.", giữ modal và dữ liệu đã nhập.
4. Bấm ✕/"Hủy" trước khi xác nhận thành công → đóng modal, không lưu kết nối.
5. Kết nối thành công tự động kéo theo: thiết lập địa chỉ lấy hàng và cấu hình vận chuyển mặc định đang dùng chung cho Goship/SPX/GHN/Ahamove cũng áp dụng cho VNPost — giữ đúng pattern 4 đối tác hiện có, không làm màn thiết lập riêng.
6. **Mã hợp đồng (`contractCode`):** là trường tùy chọn dùng để xác định đúng bảng cước đã thỏa thuận riêng (nếu có) — EasyPOS hỏi thêm 1 ô "Mã hợp đồng (nếu có)" ngay tại modal kết nối (không bắt buộc), lưu lại cùng kết nối và tự động gắn vào mọi đơn tạo sau này (giống cách địa chỉ lấy hàng được dùng chung).
7. **Hướng dẫn bật Webhook (phát hiện quan trọng — sửa lại hiểu lầm trước đó):** tài liệu VNPost ghi rõ việc khai báo URL nhận Webhook **khác nhau theo mô hình tích hợp**: mô hình **Đối tác** thì khai báo 1 lần khi khởi tạo thông tin đối tác (giống cách Ahamove làm — EasyPOS đăng ký 1 lần ở tài khoản cha, áp dụng cho mọi shop con); nhưng mô hình **Khách hàng** (mô hình EasyPOS đang dùng cho VNPost) thì **mỗi tài khoản khách hàng phải tự khai báo Webhook URL riêng** tại chức năng "Cấu hình Webhook" trên chính website MyVNP của shop đó — **không có API nào để EasyPOS tự động cấu hình hộ**, và EasyPOS cũng không thể đăng ký 1 lần dùng chung cho mọi shop như vẫn tưởng trước đó. **Quyết định (v1, đã chốt):** ngay sau khi kết nối thành công (bước 3), hiện thêm 1 bước hướng dẫn: hiện sẵn URL Webhook của EasyPOS kèm nút "Sao chép", kèm hướng dẫn ngắn "Để nhận cập nhật trạng thái đơn hàng tức thời, vào tài khoản VNPost của bạn (my.vnpost.vn) → Cấu hình Webhook → dán URL này." Không bắt buộc phải làm ngay mới hoàn tất kết nối (không chặn), vì hệ thống đã có tác vụ đồng bộ định kỳ dự phòng (BR-vnpost-013) — nhưng nếu shop bỏ qua bước này thì sẽ không có cập nhật tức thời, chỉ cập nhật theo chu kỳ đồng bộ (chậm hơn đáng kể), nên cần hiển thị rõ ràng, dễ thấy, không giấu trong màn cấu hình nâng cao.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-vnpost-001 | Kết nối VNPost dùng mô hình Khách hàng (Customer): Username + Password + Mã KH CMS VNPost cấp sẵn (điều kiện có cần ký hợp đồng hay không đang mâu thuẫn giữa 2 trang tài liệu VNPost — xem Open Questions), xác thực qua `GetAccessToken`. Không có OTP/SMS. |
| BR-vnpost-016 | Do dùng mô hình Khách hàng (không phải Đối tác), **mỗi shop phải tự khai báo Webhook URL riêng** tại "Cấu hình Webhook" trên tài khoản VNPost của chính shop đó — EasyPOS không đăng ký được 1 lần dùng chung cho mọi shop (khác Ahamove), cũng không có API tự động cấu hình hộ. EasyPOS hiển thị URL Webhook + hướng dẫn ngay sau khi kết nối thành công, không chặn tiến độ nếu shop chưa làm ngay. **Đây là giải pháp tạm cho v1** — VNPost đã xác nhận (2026-10-28) khi EasyPOS ký hợp đồng Đối tác và hoàn tất tích hợp, shop sẽ chọn thẳng "EasyPOS" trong "Cấu hình đối tác" thay vì phải tự dán URL, xem Open Questions. |
| BR-vnpost-002 | Token từ `GetAccessToken` có hiệu lực **7 ngày** (xác nhận trực tiếp từ VNPost, anh Đức Nam, 2026-10-26); hết hạn phải gọi lại `GetAccessToken` lấy token mới trước khi gọi tiếp các API nghiệp vụ. EasyPOS chủ động làm mới token trước khi hết hạn (vd: làm mới sau mỗi 6 ngày kể từ lần lấy gần nhất), đồng thời vẫn giữ cơ chế dự phòng: nếu một API nghiệp vụ (tạo đơn/tính phí/...) bị từ chối do token hết hiệu lực thì tự động gọi lại `GetAccessToken` rồi thử lại 1 lần; vẫn lỗi thì báo "Kết nối VNPost đã hết hiệu lực. Vui lòng kết nối lại." |

---

### FR-02 — Tạo đơn vận chuyển VNPost từ đơn bán hàng

**Nguồn:** `POST /CreateOrder`, `POST /ServicesCharge` (tính cước).

**Màn hình:** Tại màn **Bán hàng**, tab "Chi tiết đơn hàng" + tab "ĐVVC" — bổ sung VNPost vào danh sách đơn vị hiện có (Goship/SPX/GHN/Ahamove), không phải màn/popup riêng.

**Địa chỉ — điểm khác biệt riêng của VNPost (quan trọng):** tài liệu VNPost mô tả **2 cách khai báo địa chỉ song song**, phản ánh việc Việt Nam đang chuyển từ hành chính 3 cấp (Tỉnh/Quận-Huyện/Phường-Xã, dữ liệu cũ) sang 2 cấp (Tỉnh/Phường-Xã, sau sáp nhập):
- **TH1 (2 cấp, mới):** chỉ cần mã Tỉnh/TP + mã Phường/Xã theo danh mục mới của VNPost (`getNewProvinceAll`, `getNewCommuneAll`); mã Quận/Huyện cố định truyền chuỗi `"VNPOST"`.
- **TH2 (3 cấp, cũ):** cần đủ Tỉnh/Quận-Huyện/Phường-Xã theo danh mục cũ (`GetAllProvinces`/`GetAllDistrict`/`GetAllCommune`), có thể truyền mã hoặc tên (ưu tiên tên nếu truyền cả 2).

**Quyết định (v1, đã chốt):** EasyPOS chỉ dùng **TH1 (2 cấp, mới)** — khớp với cách EasyPOS đang lưu địa chỉ hành chính hiện tại (đã theo đơn vị hành chính mới sau sáp nhập), không hỗ trợ nhập theo kiểu 3 cấp cũ.

**Xử lý ánh xạ danh mục hành chính (nội bộ, đã chốt hướng xử lý — nguyên tắc: đáp ứng đủ cho trường hợp bình thường, chỗ nào rủi ro sai/lỗi thì chặn thay vì đoán):** Tỉnh/TP và Phường/Xã theo chuẩn VNPost (`getNewProvinceAll`/`getNewCommuneAll`) cần 1 bảng ánh xạ nội bộ sang mã hành chính EasyPOS đang dùng (dev đối chiếu 1 lần khi triển khai, không phải quyết định nghiệp vụ cần hỏi VNPost). Khi tạo đơn:
- Tỉnh/Phường của địa chỉ gửi/nhận tra được mã VNPost tương ứng → dùng bình thường (đáp ứng đủ — đại đa số địa chỉ sẽ rơi vào trường hợp này vì cả 2 bên đều theo đơn vị hành chính mới).
- Tỉnh/Phường **không tra được mã VNPost tương ứng** (dữ liệu lệch/thiếu ánh xạ) → **chặn**, không tự đoán/gửi mã gần đúng: ẩn hoặc khóa lựa chọn "VNPost" tại tab ĐVVC cho đơn có địa chỉ đó, báo "VNPost chưa hỗ trợ khu vực này" — tránh để lọt 1 mã sai xuống `CreateOrder` rồi mới nhận lỗi từ VNPost giữa luồng thanh toán.

1. Nhân viên bán hàng chọn vận chuyển cho đơn đang tạo. Đơn đã hủy/đóng hoặc đã có vận đơn VNPost → không cho tạo vận đơn mới.
2. Nhập địa chỉ người nhận (tên, SĐT, địa chỉ chi tiết + Tỉnh/TP + Phường/Xã theo TH1) + thông tin kiện hàng: cân nặng (`weight`, gram, bắt buộc, **tối đa 100kg/bưu gửi đối với bưu gửi nguyên khối** — xác nhận trực tiếp từ VNPost, anh Đức Nam, 2026-10-26), dài/rộng/cao (`length`/`width`/`height`, cm, không bắt buộc). **Xác nhận từ VNPost:** tài liệu gốc ghi "tối đa 100m" là do lỗi hiển thị trong lúc VNPost đang nâng cấp hệ thống tài liệu — **tối đa thực tế là 2m (200cm) cho cả dài/rộng/cao** (đã hỏi lại và xác nhận đủ cả 3 chiều, không chỉ riêng chiều dài, 2026-10-26). Vượt 100kg hoặc vượt 200cm bất kỳ chiều nào → báo lỗi tại trường tương ứng ngay trên form, chặn hẳn việc gửi `CreateOrder`.
3. **Quyết định (v1, đã chốt — tránh rủi ro hành vi API không rõ ràng):** tài liệu VNPost cho phép bỏ trống `serviceCode` khi gọi `POST /ServicesCharge`, nhưng không nêu rõ khi đó VNPost trả cước cho 1 dịch vụ mặc định hay trả mảng nhiều dịch vụ — EasyPOS **không dựa vào hành vi bỏ trống chưa rõ này**, mà luôn gọi `ServicesCharge` kèm 1 `serviceCode` mặc định hợp lý theo cân nặng (vd CTN009 "Tiêu chuẩn" cho đơn dưới 30kg) để hiện phí ở bảng so sánh ĐVVC ban đầu; khi người dùng chọn VNPost và đổi sang dịch vụ khác ở bước 4, gọi lại đúng `serviceCode` đã chọn.
   - VNPost phục vụ địa chỉ và trả cước → hiện số phí để so sánh.
   - Không phục vụ hoặc lỗi dịch vụ → hiện "Không khả dụng" kèm lý do theo cơ chế tab ĐVVC hiện có.
   - Chưa nhận được kết quả → báo chưa tính được phí, cho thử lại.
4. Chọn "VNPost" trong danh sách → hiện khối field riêng của VNPost:
   - **Dịch vụ VNPost (`serviceCode`):** lấy đúng theo trang "Danh mục sản phẩm dịch vụ" (`/appendix/products`) của VNPost — danh mục đầy đủ phạm vi **Trong nước**, kèm cột hỗ trợ COD/Khai giá đối chiếu từ trang "Danh mục dịch vụ GTGT" (`/appendix/vat`):

     | Mã SPDV | Tên SPDV | Nhóm SPDV | Hỗ trợ COD (`GTG021`) | Hỗ trợ Khai giá (`GTG008`) |
     |---|---|---|---|---|
     | CTN001 | Tiết kiệm | Thương mại điện tử | Có | Có |
     | CTN007 | Tiết kiệm | Thương mại điện tử | Có | Có |
     | CTN009 | Tiêu chuẩn | Thương mại điện tử | **Không** | **Không** |
     | ETN011 | Nhanh | Tài liệu hàng hóa | Có | Có |
     | ETN013 | Hỏa tốc | Hỏa tốc | Có | Có |
     | ETN031 | Nhanh | Tài liệu hàng hóa | Có | **Không** |
     | ETN037 | Nhanh | Thương mại điện tử | Có | Có |
     | PTN001 | Logistic (trên 30kg) | Hàng khối lượng lớn | Không có dữ liệu trong danh mục GTGT đã đọc | Không có dữ liệu trong danh mục GTGT đã đọc |

     **Đối chiếu với đối thủ (MISA eShop, 2026-10-27):** trang hướng dẫn MISA eShop liệt kê 7 dịch vụ VNPost cho phép chọn mặc định: `CTN001, CTN007, CTN009, CTN028, ETN011, ETN031, ETN037` — có mã **`CTN028`** mà danh mục trích từ trang UAT (`/appendix/products`) không có, đồng thời **không thấy `ETN013` và `PTN001`** trong danh sách MISA hiển thị. Không khẳng định bên nào đúng/sai — có thể do UAT và production lệch dữ liệu, hoặc MISA chỉ chọn hiển thị tập con dịch vụ phù hợp nhu cầu bán lẻ (bỏ bớt Hỏa tốc/Logistic nặng). V1 vẫn giữ nguyên danh mục 8 dịch vụ đã trích từ UAT vì đó là nguồn chính thức duy nhất đọc được; khi lên production nên đối chiếu lại danh mục thật một lần nữa.

     **Phát hiện quan trọng khi rà soát lại (không phải giả định):** theo đúng trang "Danh mục dịch vụ GTGT" của VNPost, **không phải mọi dịch vụ đều hỗ trợ COD và Khai giá** — vd `CTN009` ("Tiêu chuẩn") không hỗ trợ cả hai, `ETN031` chỉ hỗ trợ COD không hỗ trợ Khai giá. Gửi `addonService` không đúng danh mục cho phép của `serviceCode` nhiều khả năng bị VNPost từ chối ở bước tạo đơn (lỗi `400`). **Quyết định (v1, đã chốt — nguyên tắc chặn lỗi theo dữ liệu chuẩn):** EasyPOS chỉ hiện ô "Thu hộ (COD)" và/hoặc "Mua bảo hiểm hàng hóa" tương ứng đúng cột "Có" của dịch vụ đang chọn trong bảng trên; dịch vụ nào cột đó là "Không" thì **ẩn hẳn field tương ứng**, không cho nhập. Riêng `PTN001` chưa có dữ liệu xác nhận trong danh mục GTGT đã đọc — v1 **ẩn cả COD và Khai giá** khi chọn `PTN001` (an toàn, tránh gửi addon không được hỗ trợ) cho tới khi xác nhận lại với VNPost.
     >
     > Tên "PTN001 — Logistic (trên 30kg)" gợi ý VNPost có phân nhóm sản phẩm theo ngưỡng cân nặng 30kg, nhưng **đã xác nhận trực tiếp với VNPost (anh Đức Nam, 2026-10-26): ngưỡng 30kg KHÔNG bắt buộc** — nhân viên bán hàng có thể chọn bất kỳ mã dịch vụ nào trong danh mục trên bất kể cân nặng đơn. **Quyết định (v1, đã chốt, nay đã có xác nhận chính thức):** cho nhân viên bán hàng tự chọn `serviceCode` tự do từ danh mục trên — khác GHN (tự động chuyển `service_type_id` theo ngưỡng 20kg), VNPost không có quy tắc bắt buộc tương tự.
   - **Thu hộ (COD):** chỉ hiện khi dịch vụ đã chọn hỗ trợ (bảng trên) — radio "Thu hộ (COD)" / "Không COD" (mặc định "Không COD"); chọn COD thì nhập số tiền, **tối đa 50.000.000đ/đơn/lô bưu gửi** (xác nhận trực tiếp từ VNPost, anh Đức Nam, 2026-10-26 — không cố định theo vùng/dịch vụ, áp dụng chung). Về mặt kỹ thuật, VNPost **không có field COD phẳng** như GHN/Ahamove (`cod_amount`) — COD được khai báo qua cơ chế "dịch vụ cộng thêm" (`addonService`) với mã `GTG021` ("Phát hàng thu tiền COD") kèm `propValue` chứa thuộc tính `PROP0018` (số tiền COD). Vượt 50.000.000đ → báo lỗi tại trường, chưa cho tạo vận đơn.
     >
     > **Trả lời câu hỏi "VNPost thu phí COD của từng loại dịch vụ như thế nào" (2026-10-28):** chọn "Thu hộ (COD)" **có phát sinh phí riêng** (không phải chỉ đơn thuần chuyển hộ tiền miễn phí) — response mẫu của `POST /ServicesCharge` cho thấy rõ: với COD 200.000đ, phí COD (`GTG021`) trả về là 13.000đ, tách riêng với phí chính (`mainFee`) và phí bảo hiểm (`GTG008`). **Không có công thức/bảng tỷ lệ phí COD nào được VNPost công bố** trong toàn bộ tài liệu đã đọc (đã rà soát kỹ, không chỉ riêng COD mà cả bảo hiểm cũng vậy) — không rõ phí này tính theo % số tiền COD hay theo bậc thang, và có khác nhau giữa các `serviceCode` hay không. **Quyết định (giống cách xử lý phí bảo hiểm):** EasyPOS không cần biết trước công thức — gọi `POST /ServicesCharge` kèm `GTG021`, VNPost tự tính và trả phí COD trong `addonService[].fee`, EasyPOS chỉ hiển thị lại trong phí dự kiến tổng (đã cộng sẵn vào `totalFee`). Nếu cần biết chính xác công thức/tỷ lệ cho mục đích báo giá trước cho khách, cần hỏi lại VNPost trực tiếp.
   - **Bảo hiểm hàng hóa (khai giá):** chỉ hiện khi dịch vụ đã chọn hỗ trợ (bảng trên) — radio "Mua bảo hiểm hàng hóa" / "Không mua"; chọn mua thì nhập giá trị khai báo — map vào `addonService` mã `GTG008` ("Khai giá") kèm `propValue` chứa `PROP0026` (giá trị khai giá), **tối đa 100.000.000đ/đơn/lô bưu gửi** (xác nhận trực tiếp từ VNPost, anh Đức Nam, 2026-10-26). **Đính chính (rà soát lại 2026-10-29 — bản trước ghi sai):** không có bất kỳ tài liệu/API nào của VNPost nói "khai giá bắt buộc có hóa đơn" — đã soát lại toàn bộ nguồn trích xuất, không thấy câu này ở đâu cả. Thực tế: `GTG008` ("Khai giá") và `GTG015` ("Hóa đơn" — có 2 thuộc tính riêng `PROP0023N` Ngày hóa đơn/`PROP0023S` Số hóa đơn) là **2 mã dịch vụ cộng thêm hoàn toàn độc lập** trong danh mục GTGT của VNPost, không có ràng buộc nào giữa 2 mã. **Quyết định (v1, giữ nguyên hành vi nhưng đổi lý do — xem BR-vnpost-014):** EasyPOS vẫn chủ động yêu cầu liên kết hóa đơn điện tử hợp lệ của đơn bán trước khi cho nhập giá trị khai giá, nhưng đây là **biện pháp phòng ngừa riêng của EasyPOS** (tránh khai giá trị không có căn cứ chứng từ, dễ rủi ro khi phát sinh khiếu nại/bồi thường), **không phải điều kiện VNPost bắt buộc** — cần hỏi lại VNPost xác nhận chính thức trước golive (xem Open Questions). Vượt 100.000.000đ → báo lỗi tại trường, chưa cho tạo vận đơn. **Không cần biết trước công thức tính phí bảo hiểm** (giống GHN/Ahamove cũng không công bố công thức) — EasyPOS gọi `POST /ServicesCharge` kèm `GTG008`, VNPost tự tính và trả phí trong `addonService[].fee`, EasyPOS chỉ hiển thị lại.
   - **Hình thức gửi hàng (`sendType`):** "VNPost đến lấy tại shop" (mặc định, `sendType=1` — thu gom tận nơi) / "Gửi tại bưu cục VNPost" (`sendType=2`) — cùng khái niệm với GHN/Ahamove, khác là VNPost không yêu cầu chọn thêm mã bưu cục cụ thể ở bước tạo đơn (chỉ có field `orgCodeAccept`/`orgCodeCollect` tùy chọn, không bắt buộc).
   - **Thời gian phát mong muốn (`deliveryTime`):** "Sáng (8h-12h)" / "Chiều (13h-17h)" / "Cả ngày" (mặc định) — **field riêng của VNPost, GHN/Ahamove không có khái niệm tương đương**.
   - **Hình thức kiểm hàng (`deliveryRequire`):** "Không cho xem hàng" (mặc định) / "Cho xem hàng" — chỉ 2 lựa chọn (đơn giản hơn 3 lựa chọn của GHN).
   - **Hàng dễ vỡ (`isBroken`):** switch bật/tắt, mặc định tắt — **field riêng của VNPost**, GHN/Ahamove không có.
   - **Ghi chú chỉ dẫn phát (`deliveryInstruction`)** và **Nội dung hàng hóa (`contentNote`, bắt buộc)** — tương tự "ghi chú cho tài xế"/"mô tả hàng hóa" của GHN/Ahamove.
   - **Không có ô "Mã giảm giá"** — khác GHN (có field `coupon` nhận input thật). VNPost có field `voucher`/`voacher` ("Mã khuyến mãi") nhưng field này **chỉ xuất hiện ở response của `CreateOrder`** (luôn trả `null` trong mẫu), không có trong request. **Đã xác nhận trực tiếp với VNPost (2026-10-27): không có cách áp mã giảm giá/khuyến mãi cho đơn** — không qua API theo từng đơn, cũng không tự động theo hợp đồng. Đây là giới hạn thật của VNPost, không phải thiếu sót khi viết tài liệu.
   - **Không có ô "Người trả cước"** — khác GHN (`payment_type_id`: 1 = Shop trả, 2 = Khách trả). Đã rà soát lại **toàn bộ** field trong request lẫn response của `CreateOrder` (không chỉ phần đã trích trước đây) — xác nhận chắc chắn VNPost không có field tương đương nào thể hiện ai trả cước. **Chưa xác nhận với VNPost:** nhiều khả năng VNPost luôn tính cước vào tài khoản/hợp đồng của khách hàng (shop) đứng tên tạo đơn, không có lựa chọn để cước trừ vào tiền COD thu hộ từ người nhận như GHN — nhưng đây là suy luận, chưa có xác nhận chính thức (xem Open Questions).
   - **Phương tiện vận chuyển (`vehicle`):** radio "Đường bộ" (mặc định, `BO`) / "Đường hàng không" (`BAY`). **Lý do giữ làm field chọn được (không hardcode):** `vehicle` là field có thật và **bắt buộc** khi gọi tính phí (`ServicesCharge`), không bị giới hạn trong tài liệu API — khác GHN/Ahamove vốn không có khái niệm đường bộ/đường hàng không nên không so sánh được (lý do ban đầu "giữ đơn giản giống GHN/Ahamove" là sai, vì họ không có field này để mà mở hay không mở).
     >
     > **Tín hiệu trái chiều, chưa kết luận được (xem Open Questions):** kiểm tra công cụ "Ước tính cước phí" công khai của chính VNPost dành cho khách lẻ (`vietnampost.vn`) thì **không thấy** mục chọn phương tiện vận chuyển nào cả — chỉ có loại hàng, địa chỉ gửi/nhận, khối lượng, không có Đường bộ/Đường hàng không. Có thể VNPost tự động xác định phương tiện theo tuyến/khoảng cách cho khách lẻ, chỉ cho phép chọn thủ công với tài khoản đã ký hợp đồng (doanh nghiệp) — trong khi mô hình Khách hàng tự đăng ký mà EasyPOS đang dùng (v1) có thể rơi vào nhóm không được chọn. **Quyết định (v1, đã chốt):** vẫn giữ field chọn được trong UI (vì tài liệu API không ghi điều kiện hạn chế nào), nhưng cần VNPost xác nhận field này có thực sự áp dụng được cho tài khoản Khách hàng tự đăng ký (không hợp đồng) hay không trước khi golive — nếu VNPost xác nhận không áp dụng được, quay lại hardcode "BO".
   - **Quyết định (v1, đã chốt) — các dịch vụ cộng thêm khác ngoài COD/Bảo hiểm:** VNPost còn có các dịch vụ cộng thêm khác trong danh mục GTGT (Bảo phát `GTG001`, PPK số lượng `GTG005`, Lưu kho `GTG016`, Thay đổi tên/địa chỉ người nhận `GTG047`, Phát một phần `GTG067`/`GTG068`, và `GTG015` — **đã xác nhận với VNPost (2026-10-26): dịch vụ này dành cho các đơn vị gửi tài liệu, hóa đơn** — tên "Hỏa tốc" xuất hiện ở một vài SPDV trong tài liệu VNPost là lỗi đặt tên của chính VNPost, bản chất đúng là dịch vụ khai báo hóa đơn/tài liệu đi kèm, khớp với 2 thuộc tính "Ngày hóa đơn"/"Số hóa đơn" đi cùng) — **không đưa vào UI v1** vì shop bán lẻ qua EasyPOS chủ yếu gửi hàng hóa, không phải tài liệu/hóa đơn; chỉ COD và Bảo hiểm là đủ dùng cho nhu cầu cơ bản, giống cách GHN/Ahamove cũng không mở hết mọi add-on ở vòng đầu.
5. Mỗi khi thay đổi COD/bảo hiểm → gọi lại `POST /ServicesCharge`, cập nhật phí dự kiến; phí không tính được → khóa thao tác tiếp tục.
6. Kiểm tra lại thông tin, bấm "Thanh toán" → gọi `POST /CreateOrder` cùng lúc hoàn tất thanh toán, luôn truyền `orderCreationStatus = 1` (tạo đơn thật, không tạo nháp — xem ghi chú dưới về luồng nháp):

| Nhóm | Trường API VNPost | Nguồn/ghi chú |
|---|---|---|
| Chung | `type` | Cố định `"GUI"` (shop luôn ở vai trò người gửi khi bán hàng qua EasyPOS) |
| Chung | `customerCode`, `contractCode` | Theo tài khoản VNPost đã kết nối (FR-01) |
| Người gửi | `senderName`, `senderPhone`, `senderAddress`, `senderProvinceCode`, `senderCommuneCode` (+ `senderDistrictCode = "VNPOST"`, theo TH1) | Mặc định theo địa chỉ lấy hàng đang dùng chung (FR-01 bước 5) |
| Người nhận | `receiverName`, `receiverPhone`, `receiverAddress`, `receiverProvinceCode`, `receiverCommuneCode` (+ `receiverDistrictCode = "VNPOST"`) | Đã nhập ở bước 2 |
| Kiện hàng | `weight`, `length`, `width`, `height`, `contentNote` | Đã nhập ở bước 2 |
| Dịch vụ | `serviceCode` | Theo lựa chọn ở bước 4 |
| Thanh toán/VAS | `addonService[]` (gồm `GTG021` nếu có COD, `GTG008` nếu có bảo hiểm) | Theo lựa chọn ở bước 4, mã hóa theo quy tắc `propValue` (xem BR-vnpost-003) |
| Giao nhận | `sendType`, `deliveryTime`, `deliveryRequire`, `isBroken`, `deliveryInstruction`, `vehicle` | Theo lựa chọn ở bước 4 |
| Đối chiếu | `saleOrderCode` | Mã đơn nội bộ EasyPOS tự sinh — tài liệu VNPost xác nhận cặp `(customerCode, saleOrderCode)` là duy nhất trong hệ thống, dùng chống tạo đơn trùng khi retry, tương đương `client_order_code` của GHN |

   - VNPost xác nhận tạo thành công (`200`, trả `orderHdrID`/`itemCode`/`status`) → "Tạo vận đơn VNPost thành công. Mã vận đơn: {itemCode}."; lưu `orderHdrID` + `originalID` + `itemCode` + phí trả về, đơn chuyển trạng thái "Chờ lấy hàng".
   - `403` "Lỗi xác thực API Key" / token hết hiệu lực → tự làm mới token theo BR-vnpost-002 rồi thử lại 1 lần; vẫn lỗi → "Kết nối VNPost đã hết hiệu lực. Vui lòng kết nối lại."
   - `400` "Invalid parameters request" → "Thông tin chưa hợp lệ, vui lòng kiểm tra lại thông tin đơn hàng." **Xác nhận từ VNPost:** hiện tại VNPost chưa trả tên trường cụ thể bị lỗi — chỉ một số tình huống nhất định (địa chỉ không hợp lệ, lỗi tính cước...) có thông báo riêng theo đúng message đó, còn lại dùng chung thông báo trên (khác GHN chỉ rõ đúng trường trong mọi trường hợp).
   - `500`/timeout/mất kết nối → "Đang xác minh kết quả với VNPost, vui lòng đợi trong giây lát.", giữ đơn ở "Đang xác minh", KHÔNG gọi tạo đơn lần nữa; đối chiếu lại bằng `saleOrderCode` (qua API Chi tiết đơn hàng — FR-04) trước khi cho thử lại, tránh tạo vận đơn trùng.

**Ghi chú — không dùng luồng "tạo nháp" của VNPost ở v1:** VNPost hỗ trợ `orderCreationStatus = 0` (lưu nháp) rồi xác nhận thành đơn thật sau qua API riêng (`createOrderByDraft`), cùng API xóa nháp (`deleteOrderByDraft`). **Quyết định (v1, đã chốt):** EasyPOS luôn tạo đơn thật ngay (`orderCreationStatus = 1`) tại bước "Thanh toán", không dùng cơ chế nháp hai bước của VNPost — khớp với cách EasyPOS đang làm cho Goship/SPX/GHN/Ahamove (tạo vận đơn thật ngay khi thanh toán, không có bước nháp trung gian).

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-vnpost-003 | Dịch vụ cộng thêm (`addonService`) mã hóa theo quy tắc `[Mã thuộc tính]:[Giá trị];[Mã thuộc tính 2]:[Giá trị 2]...`; thuộc tính không có giá trị phải truyền chuỗi `null` (không phải JSON null). COD dùng mã `GTG021` + thuộc tính `PROP0018`; Bảo hiểm/khai giá dùng mã `GTG008` + thuộc tính `PROP0026`. Cả COD và khai giá đều phát sinh phí riêng (trả về trong `addonService[].fee` khi gọi `ServicesCharge`) — không có công thức/tỷ lệ nào được VNPost công bố, EasyPOS không tự tính mà chỉ hiển thị lại phí VNPost trả về. |
| BR-vnpost-004 | EasyPOS chỉ dùng cách khai báo địa chỉ 2 cấp (TH1): Tỉnh/TP + Phường/Xã theo danh mục mới của VNPost, Quận/Huyện luôn truyền cố định `"VNPOST"`. Không hỗ trợ khai báo 3 cấp (cũ). Tỉnh/Phường không tra được mã VNPost tương ứng trong bảng ánh xạ nội bộ → chặn chọn VNPost cho đơn đó, không gửi mã đoán. |
| BR-vnpost-005 | Mỗi đơn VNPost dùng `saleOrderCode` riêng (duy nhất theo `customerCode`) để đối chiếu khi cần thử lại sau lỗi/timeout, tránh tạo vận đơn trùng — tương đương `client_order_code` của GHN. |
| BR-vnpost-006 | Phương tiện vận chuyển (`vehicle`: `BO` đường bộ mặc định / `BAY` đường hàng không) cho nhân viên bán hàng tự chọn, không hardcode. v1 chỉ hỗ trợ 2 dịch vụ cộng thêm COD và Bảo hiểm/khai giá, các dịch vụ GTGT khác (Bảo phát, Lưu kho, Thay đổi tên/địa chỉ người nhận, Phát một phần, PPK số lượng...) ngoài phạm vi v1. |
| BR-vnpost-012 | Giới hạn kiện hàng (xác nhận từ VNPost, 2026-10-26): cân nặng tối đa **100kg/bưu gửi** (đối với bưu gửi nguyên khối); dài/rộng/cao tối đa **200cm mỗi chiều** (xác nhận đầy đủ cả 3 chiều, không chỉ riêng chiều dài). Thu hộ (COD) tối đa **50.000.000đ/đơn/lô bưu gửi**; khai giá/bảo hiểm tối đa **100.000.000đ/đơn/lô bưu gửi** (yêu cầu kèm hóa đơn hàng hóa là quyết định phòng ngừa riêng của EasyPOS, không phải điều kiện VNPost — xem BR-vnpost-014), áp dụng chung không phân biệt vùng/dịch vụ. Vượt bất kỳ ngưỡng nào → báo lỗi tại trường tương ứng, chặn tạo vận đơn. |
| BR-vnpost-014 | **Đính chính 2026-10-29:** không có dữ liệu chuẩn nào xác nhận VNPost bắt buộc hóa đơn khi mua Khai giá — rà soát lại toàn bộ tài liệu/API trích xuất không thấy ràng buộc này ở đâu cả; `GTG008` (Khai giá) và `GTG015` (Hóa đơn, thuộc tính Ngày/Số hóa đơn riêng) là 2 mã dịch vụ cộng thêm độc lập trong danh mục GTGT của VNPost. **Quyết định an toàn v1** (chưa có dữ liệu chuẩn thì tự chặn case rủi ro): EasyPOS vẫn chặn nhập giá trị khai báo nếu đơn bán chưa liên kết hóa đơn điện tử hợp lệ — đây là biện pháp phòng ngừa chủ động của EasyPOS (tránh khai giá trị không có căn cứ chứng từ), **không phải yêu cầu bắt buộc từ VNPost**. Cần hỏi lại VNPost xác nhận chính thức trước golive (xem Open Questions) — nếu VNPost xác nhận không bắt buộc, có thể nới lỏng ở v2. |
| BR-vnpost-015 | Không phải mọi `serviceCode` đều hỗ trợ COD (`GTG021`)/Khai giá (`GTG008`) — theo đúng danh mục dịch vụ GTGT của VNPost (`CTN009` không hỗ trợ cả hai, `ETN031` không hỗ trợ Khai giá, `PTN001` chưa có dữ liệu xác nhận). EasyPOS chỉ hiện field COD/Khai giá tương ứng đúng dịch vụ đã chọn, ẩn field khi dịch vụ không hỗ trợ — tránh gửi `addonService` không hợp lệ gây lỗi tạo đơn. |

---

### FR-03 — In vận đơn VNPost

**Nguồn:** `POST /exportListReport`.

**Khác biệt quan trọng so với GHN:** GHN dùng mô hình "lấy token in rồi mở link trang in" (EasyPOS mở tab trống, điều hướng sang URL do GHN cấp). VNPost dùng mô hình **trả file PDF trực tiếp dạng chuỗi Base64** trong response — EasyPOS phải tự dựng blob PDF từ chuỗi Base64 và mở/in ngay trong trình duyệt, không điều hướng sang domain của VNPost.

1. 3 điểm vào tương tự GHN (icon ở Quản lý vận đơn, popup Chi tiết vận đơn, popup Chi tiết hóa đơn). **Quyết định (v1, đã chốt):** tài liệu VNPost không giới hạn rõ mốc trạng thái nào mới cho phép in lại (khác GHN giới hạn rõ chỉ ở C01) — v1 cho phép in khi vận đơn chưa ở nhóm "Kết thúc"/"Hủy" (an toàn hơn chặn quá sớm, không có rủi ro nghiệp vụ vì in lại nhiều lần không gây hậu quả).
2. Bấm "In vận đơn" → mở popup xác nhận → bấm "In" → **khóa nút "In" ngay lập tức tới khi có kết quả** (chống bấm lặp gọi nhiều lần `exportListReport` cho cùng 1 mã vận đơn) → gọi `POST /exportListReport` với `itemCodes: [{itemCode}]` (chỉ 1 mã vận đơn, dù API hỗ trợ tối đa 100 mã cho in hàng loạt — tính năng in hàng loạt nhiều vận đơn cùng lúc ngoài phạm vi v1).
3. VNPost trả mảng 1 chuỗi Base64 (nội dung PDF) → EasyPOS dựng blob PDF, mở tab mới hiển thị/in trực tiếp.
4. Lỗi (`403`/`400`/`500`) → "Không tạo được lệnh in. Vui lòng thử lại."; không tự động gọi lại.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-vnpost-007 | Mỗi lần "In vận đơn" chỉ gửi đúng 1 mã vận đơn trong `itemCodes`, dù API cho phép tối đa 100 mã — in hàng loạt ngoài phạm vi v1. Từ lúc bấm "In" tới khi có kết quả, nút "In" bị khóa — một lần bấm chỉ tạo đúng 1 lệnh gọi API (giống nguyên tắc chống bấm lặp BR-04 của GHN). |

---

### FR-04 — Xem chi tiết vận đơn

**Nguồn:** `GET /getOrder` (chi tiết), `GET /GetStatusHistoryOrder` (lịch sử trạng thái).

**Màn hình:** Popup "Chi tiết vận đơn", 2 tab "Thông tin vận đơn" và "Lịch sử giao hàng" — giữ đúng khung màn hình dùng chung với GHN/Ahamove. **Quyết định (v1, đã chốt):** VNPost có thêm API "Lấy ảnh thu gom/phát" (`getImageOrderBySoap`), nhưng EasyPOS hiện chưa có nhu cầu/luồng nào xem ảnh thu gom/phát cho bất kỳ đơn vị vận chuyển nào (GHN/Ahamove cũng không có) — không đưa tính năng này vào v1, tránh thêm tính năng ngoài phạm vi chỉ vì API tình cờ có sẵn.

**Tab "Thông tin vận đơn":** mã vận đơn (`itemCode`), đơn vị vận chuyển (cố định "VNPost"), dịch vụ (`serviceCode`), trạng thái hiện tại (`status`, gom theo 4 nhóm — xem BR-vnpost-008), ngày tạo (`createdDate`), mã đơn nội bộ (`saleOrderCode`), thông tin người gửi/nhận, chi phí (`totalFee`, `mainFee`, `vasFee`, `codAmount`), kiện hàng (`weight`/`length`/`width`/`height`), hình thức gửi/kiểm hàng/thời gian phát theo lựa chọn ở FR-02.

> Gọi lại `GET /getOrder` khi mở popup để làm mới dữ liệu, không chỉ dựa vào dữ liệu đã lưu lúc tạo đơn (giống GHN/Ahamove).

**Tab "Lịch sử giao hàng":** gọi `GET /GetStatusHistoryOrder`, hiển thị timeline (`statusHistory[]`: ngày, giờ, tên trạng thái) — đồng thời VNPost có cơ chế **Webhook** chủ động đẩy cập nhật trạng thái tới EasyPOS mỗi khi có thay đổi (xem ghi chú Webhook cuối mục này), nên tab này vừa đồng bộ qua webhook vừa có thể làm mới thủ công qua API khi mở popup.

**Webhook — đồng bộ trạng thái chủ động:** VNPost đẩy webhook tới URL EasyPOS đã đăng ký. **Khác với Ahamove (đăng ký 1 lần ở tài khoản cha, áp dụng chung mọi shop con):** vì EasyPOS dùng mô hình Khách hàng cho VNPost, **mỗi shop phải tự khai báo Webhook URL riêng tại tài khoản VNPost của mình** — xem FR-01 bước 7 và BR-vnpost-016. EasyPOS dùng chung đúng 1 URL webhook cho tất cả shop (không cần URL khác nhau theo từng shop), vì payload webhook đã có `senderCode` để đối chiếu đúng shop/đơn hàng — chỉ có hành động "khai báo URL vào VNPost" là việc mỗi shop phải tự làm, còn giá trị URL thì giống nhau. EasyPOS cần được VNPost add whitelist IP/URL 1 lần ở tầng hạ tầng trước golive (việc này làm 1 lần, không lặp lại theo từng shop) — khác GHN không yêu cầu whitelist. Payload ký bằng **RSA-SHA256** (`signature = RSASHA256("MYVNP" + thời điểm gửi + itemCode + status)`, verify bằng public key VNPost cung cấp) — khác Ahamove hỗ trợ 3 kiểu xác thực (API-KEY/Bearer/Basic) và GHN không ký số.

**Xác nhận quan trọng từ VNPost (anh Đức Nam, 2026-10-26): hiện tại VNPost chưa có cơ chế thử lại (retry) khi gửi webhook bị timeout/lỗi** — nghĩa là nếu endpoint EasyPOS tạm thời down/lỗi đúng lúc VNPost gửi, cập nhật trạng thái đó **mất hẳn, không có lần gửi lại thứ 2**. Khác hẳn Ahamove (retry 5 lần/20 phút) — rủi ro cao hơn nếu EasyPOS chỉ dựa vào webhook.

**Quyết định (v1, đã chốt — nguyên tắc đáp ứng đủ, tránh lỗi):** không coi webhook là nguồn dữ liệu trạng thái duy nhất. Ngoài việc nhận webhook, EasyPOS chạy thêm **tác vụ đồng bộ định kỳ** (vd mỗi 30-60 phút, có thể điều chỉnh) gọi `GET /GetStatusHistoryOrder`/`GET /getOrder` cho các vận đơn VNPost **chưa ở trạng thái kết thúc** (chưa "Giao thành công"/"Đã hủy"/"Hoàn thành công") để bù lại những lần webhook bị rớt mà không có cơ chế gửi lại. Đây là lý do tab "Lịch sử giao hàng" và "Thông tin vận đơn" luôn gọi lại API khi mở popup (đã nêu ở trên) — đảm bảo người dùng luôn thấy đúng trạng thái mới nhất dù webhook có lỡ mất 1 lần.

**Nguyên tắc phòng vệ bổ sung (áp dụng chung cho mọi ĐVVC, không phụ thuộc VNPost xác nhận):** nếu 1 webhook đến sai thứ tự hoặc mang trạng thái cũ hơn trạng thái đang hiển thị (vd do mạng trễ, VNPost gửi lại, hoặc tác vụ đồng bộ định kỳ và webhook đụng nhau) → **không làm lùi trạng thái đơn đang hiển thị**, chỉ thêm vào lịch sử để giữ đầy đủ dấu vết, không ghi đè trạng thái hiện tại bằng dữ liệu cũ hơn.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-vnpost-008 | Trạng thái vận đơn VNPost (mã 0–21, theo trang "Danh mục trạng thái đơn hàng") được gom vào 4 nhóm hiển thị dùng chung với các ĐVVC khác — bảng ánh xạ do EasyPOS tự tổng hợp dựa trên tên trạng thái (bảng chi tiết dưới đây), **bao phủ đủ toàn bộ mã 0–21 đã biết** (đáp ứng đủ cho nghiệp vụ trong nước). Mã trạng thái VNPost trả về mà **không có trong bảng này** (vd mã quốc tế 101+ lọt vào do nhầm lẫn, hoặc mã mới VNPost phát sinh sau này) → hiển thị **nguyên văn trạng thái VNPost trả về**, không tự xếp vào bất kỳ nhóm nào trong 4 nhóm — tránh lỗi hiển thị sai nhóm (vd xếp nhầm vào "Hoàn trả"/"Hủy") còn nguy hiểm hơn là hiển thị thô, giống quy tắc đã áp dụng cho GHN/Ahamove. |
| BR-vnpost-013 | VNPost xác nhận **không có cơ chế retry khi webhook gửi lỗi/timeout** (2026-10-26) — EasyPOS không được coi webhook là nguồn duy nhất cập nhật trạng thái. Chạy thêm tác vụ đồng bộ định kỳ gọi lại API trạng thái cho các vận đơn VNPost chưa kết thúc, bù cho các lần webhook bị rớt mà VNPost không gửi lại. |

**Đính chính quan trọng (2026-11-04):** bảng trước đây do EasyPOS tự suy luận tên trạng thái từ nhiều nguồn rải rác, **chưa từng đọc trang chính thức "Danh mục trạng thái đơn hàng"** (`OrderStatusView` — 1 trong 8 trang tài liệu bị sót hoàn toàn khi lấy dữ liệu gốc 23/10, chỉ phát hiện ra khi crawl lại danh sách chunk đầy đủ của site 04/11). Đối chiếu với trang chính thức này phát hiện **lỗi thật**: mã **10** bị gán nhầm vào nhóm "Hủy" với tên "Hủy giao hàng" — tên đó thực ra là của mã **22** (1 mã khác hẳn); còn mã 10 thật ra nghĩa là **"Đang vận chuyển"** (thuộc nhóm "Giao đi"). Nếu không sửa, 1 đơn đang vận chuyển bình thường có thể bị EasyPOS hiển thị nhầm thành "Đã hủy" — lỗi nghiêm trọng, ảnh hưởng trực tiếp trải nghiệm thật của shop. Đồng thời bảng cũ thiếu hẳn 5 mã có thật: 22, 23, 24, 28, 29. Bảng dưới đây đã sửa lại đúng theo trang chính thức:

| Mã VNPost | Tên trạng thái VNPost (theo đúng trang "Danh mục trạng thái đơn hàng") | Nhóm hiển thị EasyPOS |
|---|---|---|
| 0 | Lưu nháp | — (EasyPOS luôn tạo đơn thật qua `CreateOrder`, không dùng cơ chế đơn nháp/`createOrderByDraft` — mã này không phát sinh cho đơn do EasyPOS tạo) |
| 1–4, 6, 7, 10–13 | Đã tạo / Bưu tá nhận yêu cầu thu gom / Chờ xác nhận / Đang lấy hàng / Đã lấy hàng / Bưu cục đã nhận hàng / **Đang vận chuyển** / Đã đến bưu cục phát / Đang giao hàng / Chuyển tiếp | Giao đi |
| 5, 8, 15 | Lấy hàng không thành công / Lấy hàng thất bại / Giao không thành công | Ngoại lệ |
| 14 | Đã giao hàng | Kết thúc (Giao thành công) |
| **23** (mới bổ sung) | Giao hàng thành công 1 phần | Kết thúc (Giao một phần — tương đương C12 "Giao một phần" của GHN; xem lại Open Question về khoảng trống `PartialReturnCode` ở FR-06, mã này có thể là tín hiệu còn thiếu) |
| 16, 17, 18, **24** (mới bổ sung: Đang chuyển hoàn) | Chờ để chuyển hoàn / Đã duyệt hoàn / Bắt đầu chuyển hoàn / Đang chuyển hoàn | Hoàn trả |
| 19 | Trả hàng thành công | Hoàn trả (đã hoàn xong) |
| 20 | Đã trả hàng 1 phần | Hoàn trả (hoàn một phần) |
| 9, **22** (mới bổ sung) | Hủy thu gom / Huỷ giao hàng | Hủy |
| 21 | Đã trả tiền COD | Kết thúc — tín hiệu dùng cho đối soát COD (FR-08) |
| **28, 29** (mới bổ sung) | Đã trả phí ship / Đã trả phí hủy đơn hàng | Chưa rõ ý nghĩa đầy đủ (flag phụ đi kèm trạng thái khác, hay 1 trạng thái độc lập?) — **chưa ép vào nhóm nào**, áp dụng đúng nguyên tắc "mã lạ → hiển thị nguyên văn, không đoán nhóm"; cần hỏi lại VNPost |

---

### FR-05 — Hủy đơn hàng có vận đơn VNPost

**Nguồn:** `POST /orderCancel`, `GET /orderCorrection/updateCase` (lấy kết quả phê duyệt).

**Khác biệt quan trọng so với GHN/Ahamove:** GHN và Ahamove luôn trả kết quả hủy tức thì (`result=true/false`). VNPost dùng chung 1 mã `Type` cho cả 4 trường hợp: `"00"` Thành công, `"01"` Từ chối, `"02"` Chờ xử lý, `"03"` Lỗi khác — **theo đúng response mẫu trong tài liệu, `orderCancel` có thể trả ngay `Type="00"` (thành công tức thì)**, không phải lúc nào cũng rơi vào "Chờ xử lý". **Quyết định (v1, đã chốt — xử lý đúng theo dữ liệu nguồn, không giả định async toàn bộ):** EasyPOS đọc `Type` trả về ngay sau khi gọi `orderCancel` và xử lý theo đúng giá trị đó; **chỉ khi `Type="02"`** mới cần chuyển sang trạng thái trung gian chờ và gọi lại API lấy kết quả sau (vì đây là trường hợp duy nhất VNPost chưa có kết quả cuối ngay).

1. Chọn "Hủy" trên đơn có vận đơn VNPost — hiện khi trạng thái đã lưu còn thuộc nhóm "Giao đi" và chưa qua "Lấy hàng thành công" (theo đúng danh mục "Trạng thái đơn hàng gắn với yêu cầu hủy/hiệu chỉnh" của VNPost — xem BR-vnpost-010) → popup xác nhận.
2. Bấm "Xác nhận hủy" → khóa nút, gọi `POST /orderCancel` (`OriginalId`).
3. Đọc `Type` trả về ngay:
   - `Type = "00"` → đơn hàng và vận đơn chuyển "Đã hủy" ngay, ghi lịch sử, báo "Hủy đơn hàng thành công."
   - `Type = "01"` (Từ chối) → giữ nguyên đơn hàng và vận đơn, hiển thị lý do (`Note`) nếu có, báo "VNPost từ chối yêu cầu hủy: {Note}."
   - `Type = "02"` (Chờ xử lý) → đơn chuyển trạng thái tạm **"Đang chờ VNPost xác nhận hủy"** (trạng thái trung gian mới, EasyPOS cần thêm vì GHN/Ahamove không có khái niệm này), lưu `CaseId`, đóng popup, báo "Đã gửi yêu cầu hủy, đang chờ VNPost xác nhận."
   - `Type = "03"` (Lỗi khác) → giữ nguyên, báo "Không xác định được kết quả hủy, vui lòng thử lại."
4. (Chỉ áp dụng khi rơi vào `Type="02"` ở bước 3 — ngầm, định kỳ) EasyPOS tự động gọi lại `GET /orderCorrection/updateCase` cho các đơn đang ở trạng thái "Đang chờ VNPost xác nhận hủy" để lấy kết quả cuối — tài liệu không công bố cơ chế đẩy chủ động (webhook) riêng cho kết quả phê duyệt hủy/hiệu chỉnh, chỉ có API để EasyPOS tự gọi lại. **Quyết định (v1, đã chốt — tự xử lý, không phụ thuộc VNPost xác nhận tần suất):** EasyPOS tự đặt tần suất polling **thận trọng** (vd mỗi 5 phút/lần cho mỗi đơn đang chờ) và nếu VNPost trả lỗi giới hạn tần suất (429/rate-limit) thì **tự giãn cách ra xa hơn (backoff)**. Kết quả cuối cùng nhận được từ `updateCase` cũng chỉ còn 3 khả năng `Type="00"/"01"/"03"` (xử lý giống bước 3), xử lý tương tự rồi dừng polling.
5. Bấm "Hủy bỏ"/đóng popup trước khi xác nhận → giữ nguyên đơn hàng và vận đơn, không gọi VNPost.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-vnpost-009 | `orderCancel` trả `Type` ngay trong response — có thể là `"00"`/`"01"`/`"03"` (xử lý ngay, không cần chờ) hoặc `"02"` (Chờ xử lý — đây là trường hợp DUY NHẤT cần chuyển sang trạng thái trung gian "Đang chờ VNPost xác nhận hủy" và polling `orderCorrection/updateCase`). Không giả định mọi lần gọi đều là "Chờ xử lý". |
| BR-vnpost-010 | Điều kiện cho phép hủy dựa theo danh mục "Trạng thái đơn hàng gắn với yêu cầu hủy/hiệu chỉnh" của VNPost (mã sự vụ `9` — Hủy thu gom): chỉ cho phép khi trạng thái đã lưu ∈ {Đã tạo, Chuyển tin cho Bưu tá, Đang xử lý, Đang lấy hàng, Lấy hàng không thành công, Lấy hàng thất bại} (mã 1,2,3,4,5,8). Từ "Lấy hàng thành công" (mã 6) trở đi không còn cho hủy qua sự vụ mã 9. |

---

### FR-06 — Hoàn trả hàng

**Nguồn:** `GET /getOrder`, `GET /GetStatusHistoryOrder` (trạng thái hoàn — mã 16–20). **Không có API/field riêng nào mô tả chi tiết cơ chế hoàn** (khác GHN có `IsPartialReturn`/`PartialReturnCode`) — tài liệu UAT chỉ công bố tên 5 mã trạng thái liên quan tới hoàn, không có thêm dữ liệu nào khác.

**Nguyên tắc:** tái sử dụng toàn bộ giao diện và logic hoàn trả của SPX (mục 3.12, như GHN/Ahamove đã làm) ở khung màn hình "Đơn hoàn vận chuyển" — chỉ nêu điểm khác của VNPost.

**Trạng thái hoàn của VNPost:**

| Mã | Tên trạng thái VNPost | Hiển thị | Cho xác nhận hàng hoàn? |
|---|---|---|---|
| 16 | Chờ để chuyển hoàn | Chờ xử lý | Không |
| 17 | Đã duyệt hoàn | Đang hoàn | Không |
| 18 | Bắt đầu chuyển hoàn | Đang hoàn | Không |
| 19 | Hoàn thành công | Đã hoàn | **Có** (nếu hóa đơn hợp lệ) |
| 20 | Đã trả hàng 1 phần | Hoàn một phần | **Có** (nếu hóa đơn hợp lệ) — xem lưu ý dưới |

**Khác biệt quan trọng — lỗ hổng dữ liệu cho hoàn một phần:** GHN có field `IsPartialReturn`/`PartialReturnCode` xác định chính xác phần nào bị hoàn, gọi API riêng lấy đúng danh sách sản phẩm hoàn. **VNPost không công bố field/API tương đương nào** cho mã 20 "Đã trả hàng 1 phần" trong tài liệu UAT đã đọc — không có cách biết qua dữ liệu API chính xác sản phẩm/số lượng nào đã hoàn. **Quyết định (v1, an toàn):** khi vận đơn vào mã 20, hiện modal "Xác nhận nhận hàng hoàn" với **toàn bộ sản phẩm của đơn gốc** (không lọc trước như GHN), nhân viên tự nhập đúng "SL nhận" theo kiểm đếm thực tế (mặc định 0, tối đa bằng SL đã bán) — vẫn là bước kiểm đếm thủ công bắt buộc giống SPX/GHN, chỉ khác là không có gợi ý trước danh sách sản phẩm cụ thể nào đã hoàn.

**Luồng xử lý** (dùng chung SPX mục 3.12, chỉ nêu bước có khác biệt):

1. Vận đơn vào mã 16 "Chờ để chuyển hoàn" → chưa tạo hồ sơ, chỉ cập nhật trạng thái hiển thị.
2. Vận đơn chuyển mã 17 "Đã duyệt hoàn" → tạo hồ sơ "Đơn hoàn vận chuyển", tiếp tục cập nhật khi chuyển mã 18.
3. Mở màn "Đơn hoàn vận chuyển" → đồng bộ trạng thái hiện tại các đơn chưa xử lý bằng `GET /getOrder`.
4. Vận đơn vào mã 19 "Hoàn thành công" hoặc mã 20 "Đã trả hàng 1 phần" → hiện nút "Xác nhận hàng hoàn" nếu hóa đơn cho phép.
5. Bấm "Xác nhận hàng hoàn" → modal liệt kê **toàn bộ** sản phẩm đơn bán gốc (không lọc trước), nhân viên nhập SL nhận thực tế từng sản phẩm.
6. Kiểm hàng, nhập SL nhập kho, bấm "Xác nhận" → tạo đơn Trả hàng, đơn gốc chuyển "Bị trả hàng"; nhập kho toàn bộ SL nhận, xuất kho phần chênh lệch kèm lý do; sinh hóa đơn điều chỉnh nếu Luồng A; chuyển hồ sơ sang "Đã xử lý".

**Lỗi/ngoại lệ:** Hóa đơn chưa hợp lệ/chưa phát hành/đang kiểm tra → không mở modal, hồ sơ vẫn hiện kèm cảnh báo (giống GHN/SPX). Tạo chứng từ kho thất bại → giữ "Cần xử lý" để thử lại. Chứng từ kho xong nhưng hóa đơn điều chỉnh thất bại → giữ "Chờ xử lý hóa đơn", thử lại chỉ tiếp tục phần hóa đơn.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-vnpost-019 | FR-06 áp dụng toàn bộ giao diện, logic kho và logic hóa đơn của SPX mục 3.12; chỉ khác: tạo hồ sơ "Đơn hoàn vận chuyển" khi vận đơn vào mã 17 "Đã duyệt hoàn"; cho xác nhận hàng hoàn khi vào mã 19 "Hoàn thành công" hoặc mã 20 "Đã trả hàng 1 phần". |
| BR-vnpost-020 | VNPost không công bố field/API xác định chính xác sản phẩm/số lượng hoàn một phần (mã 20) — khác GHN có `PartialReturnCode`. V1 hiển thị toàn bộ sản phẩm đơn gốc trong modal xác nhận, không lọc trước; nhân viên tự xác định đúng SL nhận qua kiểm đếm thực tế. |
| BR-vnpost-021 | Đơn Trả hàng, tồn kho, phiếu kho, hóa đơn điều chỉnh chỉ phát sinh sau khi nhân viên xác nhận nhận hàng thực tế khi vận đơn ở mã 19/20 — trạng thái webhook một mình không tự phát sinh các thứ này (giống BR-ghn-express-025/BR-ahamove-013). |

---

### FR-07 — Hiệu chỉnh đơn hàng (đổi thông tin người nhận/COD) — rút gọn so với GHN/Ahamove

**Nguồn:** `POST /orderCorrection`.

**Khác biệt:** VNPost có cơ chế hiệu chỉnh đơn hàng rất rộng qua 1 API duy nhất, phân biệt bằng `AffairType` (đổi thông tin đơn hàng, đổi thông tin người nhận, đổi số tiền COD, đổi dịch vụ cộng thêm, rút bưu gửi...). **Quyết định (v1, đã chốt):** chỉ hỗ trợ 2 loại sự vụ hay dùng nhất tương ứng nhu cầu thực tế của shop bán lẻ — `AffairType = 4` (đổi thông tin người nhận: tên/SĐT/địa chỉ) và `AffairType = 5` (đổi số tiền COD) — qua thao tác "Sửa thông tin giao hàng" trên đơn đã có vận đơn VNPost; các loại sự vụ khác (đổi dịch vụ cộng thêm, rút bưu gửi...) ngoài phạm vi v1.

1. Chọn "Sửa thông tin giao hàng" trên đơn có vận đơn VNPost → form sửa tên/SĐT/địa chỉ người nhận hoặc số tiền COD. **Điều kiện hiển thị (rà soát lại chính xác theo bảng "Trạng thái đơn hàng gắn với yêu cầu hủy/hiệu chỉnh" của VNPost):** mục "Sửa thông tin người nhận" (tương ứng `AffairType=4`) theo đúng bảng VNPost **chỉ được phép khi trạng thái đã lưu = "Bưu cục đã nhận hàng" (mã 7)** — hẹp hơn nhiều so với điều kiện hủy đơn (BR-vnpost-010), không áp dụng rộng cho mọi trạng thái "Giao đi". Riêng mục "Sửa số tiền COD" (`AffairType=5`) **không xuất hiện trong bảng điều kiện của VNPost** — chưa rõ VNPost cho phép ở trạng thái nào; v1 vẫn hiện tùy chọn này ở các trạng thái "Giao đi" chưa "Lấy hàng thành công" (cùng điều kiện hủy) nhưng để VNPost tự quyết định qua kết quả API thật (`Type="01"` Từ chối nếu không hợp lệ) — không có rủi ro lỗi im lặng vì luồng đã xử lý sẵn trường hợp bị từ chối.
2. Bấm "Lưu" → gọi `POST /orderCorrection` với `AffairType` tương ứng (4 hoặc 5) + dữ liệu mới.
3. Đọc `Type` trả về ngay — giống hệt nguyên tắc ở FR-05 (BR-vnpost-009): `Type="00"` → cập nhật lại thông tin đơn theo đúng giá trị mới ngay, báo "Cập nhật thông tin giao hàng thành công."; `Type="01"`/`"03"` → giữ nguyên thông tin cũ, báo lý do từ chối/lỗi; **chỉ khi `Type="02"`** → đơn chuyển "Đang chờ VNPost xác nhận hiệu chỉnh", polling qua `orderCorrection/updateCase` tới khi có kết quả `"00"/"01"/"03"`.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-vnpost-011 | v1 chỉ hỗ trợ hiệu chỉnh thông tin người nhận (`AffairType=4`) và số tiền COD (`AffairType=5`); dùng chung nguyên tắc đọc `Type` ngay / chỉ polling khi `Type="02"` với FR-05 (BR-vnpost-009). Theo đúng bảng điều kiện của VNPost, `AffairType=4` chỉ cho phép khi trạng thái = "Bưu cục đã nhận hàng" (mã 7); `AffairType=5` không có trong bảng điều kiện — kết quả thật do VNPost quyết định qua `Type` trả về. |

---

### FR-08 — Đối soát COD

**Nguồn:** `GET /getOrder` (dữ liệu cuối), response `CreateOrder` (dữ liệu đầu).

VNPost có field **`paymentStatus`** trong response đơn hàng (dùng chung xuyên suốt `CreateOrder`/`getOrder`/`GetListOrder`/Webhook), với 3 giá trị: `0` = chưa thu tiền, `1` = đã thu nhưng chưa thanh toán (VNPost đã thu hộ nhưng chưa chuyển cho shop), `2` = đã thanh toán (VNPost đã chuyển tiền cho shop) — về bản chất tương đương field `is_cod_transferred` của GHN (`paymentStatus=2` ↔ `is_cod_transferred=true`). Nhờ có field này, VNPost tự động tính được Khớp/Lệch giống GHN, không cần đối soát thủ công như Ahamove.

1. Mở màn Danh sách phiếu đối soát → hiển thị các phiếu trong khoảng ngày mặc định.
2. Bấm "Tạo phiếu đối soát", chọn Đơn vị vận chuyển "VNPost" và khoảng ngày tạo → hiển thị các vận đơn VNPost của cửa hàng, chưa thuộc phiếu đối soát nào, trạng thái thuộc **"Đã giao hàng" (mã 14) hoặc "Hoàn thành công" (mã 19)**, có COD > 0, kèm **dữ liệu đầu** đã lưu lúc tạo vận đơn. (Đối chiếu với GHN: GHN đối soát cả các trạng thái giao thành công, giao một phần, đã hoàn, thất lạc/hư hỏng, hoàn thất bại, sự cố thủ công — không chỉ "giao thành công". VNPost chưa có mã trạng thái tương đương rõ ràng cho "thất lạc/hư hỏng"/"sự cố thủ công" trong danh mục đã đọc, nên v1 chỉ mở rộng thêm "Hoàn thành công" — trạng thái kết thúc rõ ràng nhất ngoài giao thành công; không suy diễn thêm các nhóm còn mơ hồ.)
3. Tick chọn vận đơn, bấm "Tiếp tục" → gọi `GET /getOrder` lấy **dữ liệu cuối** của từng vận đơn đã chọn.
4. Hệ thống tính Lệch COD, Lệch phí, Chênh lệch; xác định kết quả từng dòng; hiển thị bảng so sánh và tổng số liệu.
5. Kiểm tra số liệu, nhập ghi chú (nếu cần), bấm "Tạo phiếu" → lưu phiếu + chi tiết, đánh dấu các vận đơn đó đã đối soát.

**Dữ liệu đầu** (lấy từ response `CreateOrder`, không cập nhật lại sau đó): COD HT = giá trị `PROP0018` đã khai trong `addonService` GTG021 lúc tạo đơn; Phí HT = `totalFee` trả về từ `CreateOrder`.

**Dữ liệu cuối** (lấy tại thời điểm bấm "Tiếp tục"): Trạng thái ← `status`; COD ĐVVC ← `codAmount` nếu `paymentStatus` ∈ {1, 2} (đã thu), ngược lại 0; Đã chuyển COD ← `paymentStatus = 2`; Phí ĐVVC = `totalFee` hiện tại.

**Công thức** (giống GHN): Lệch COD = COD ĐVVC − COD HT; Lệch phí = Phí ĐVVC − Phí HT; Chênh lệch = Lệch COD − Lệch phí. Kết quả từng dòng theo thứ tự ưu tiên: lỗi lấy dữ liệu → "Lỗi lấy dữ liệu"; COD ĐVVC > 0 mà `paymentStatus` ≠ 2 (chưa chuyển cho shop) → "Chưa chuyển COD", không tính vào tổng, vận đơn vẫn chưa đối soát để đối soát lần sau; Chênh lệch = 0 → "Khớp"; còn lại → "Lệch". Chỉ dòng "Khớp"/"Lệch" được tính vào tổng và lưu vào phiếu.

---

### FR-09 — Tạo vận đơn VNPost hàng loạt

**Nguồn:** `POST /CreateOrder` (gọi lặp lại từng đơn — xem xác nhận dưới đây). Tính năng mới của EasyPOS, không phải 1 API riêng của VNPost.

**Xác nhận lại API trước khi thiết kế (04/11/2026):** đã đọc lại toàn bộ danh mục API VNPost — **không có bất kỳ endpoint nào nhận mảng nhiều đơn mới để tạo cùng lúc**. `POST /CreateOrder` chỉ nhận đúng 1 đơn/lần gọi; `GET /createOrderByDraft` (tạo đơn từ đơn nháp) cũng bị khóa cứng ở mức 1 đơn/lần ("chỉ cho phép truyền một số hiệu bưu gửi/mã đơn hàng/ID gốc"). Vì vậy "tạo hàng loạt" ở đây là **EasyPOS tự lặp gọi `CreateOrder` cho từng đơn đã chọn**, không phải 1 API bulk thật của VNPost — khác hẳn API in vận đơn hàng loạt (`exportListReport`, nhận mảng thật `itemCodes[]`).

**Màn hình:** Màn mới "Tạo vận đơn VNPost hàng loạt" — vào từ màn Danh sách đơn hàng (nút "Tạo vận đơn hàng loạt" khi lọc đơn vị vận chuyển = VNPost).

1. Mở màn → hệ thống liệt kê đơn bán hàng thỏa: đã thanh toán hoàn tất, chưa hủy/đóng, **chưa có vận đơn của bất kỳ ĐVVC nào**. Đơn thiếu dữ liệu bắt buộc để tạo vận đơn (địa chỉ không ánh xạ được mã VNPost — BR-vnpost-004, hoặc thiếu cân nặng/kích thước kiện hàng) → hiện kèm nhãn disable + lý do, không cho tick chọn.
2. Tick chọn nhiều đơn hợp lệ (tối đa 50 đơn/lần — BR-vnpost-023).
3. Chọn cấu hình dùng chung cho cả lô: Dịch vụ VNPost (`serviceCode`), Thu hộ (COD) bật/tắt chung, Khai giá bật/tắt chung, Hình thức gửi hàng, Thời gian phát mong muốn, Hình thức kiểm hàng, Hàng dễ vỡ, Phương tiện vận chuyển, Ghi chú chỉ dẫn phát — **áp dụng đồng loạt cho mọi đơn đã chọn**, không tùy chỉnh riêng từng đơn trong màn này (BR-vnpost-024). Muốn tùy chỉnh riêng cho 1 đơn cụ thể thì tạo thủ công qua FR-02.
4. Bấm "Tạo vận đơn hàng loạt" → hệ thống lần lượt gọi `POST /CreateOrder` cho từng đơn đã chọn, mỗi đơn xử lý độc lập (BR-vnpost-025). Khóa nút trong lúc xử lý, hiện tiến trình dạng "Đang tạo {n}/{tổng số}".
5. Hiển thị kết quả theo từng dòng: **Thành công** (mã vận đơn `itemCode`, đơn chuyển "Chờ lấy hàng" giống FR-02) hoặc **Lỗi** (lý do, dùng chung bảng lỗi/ngoại lệ với FR-02). Đơn lỗi vẫn ở trạng thái "chưa có vận đơn" — cho phép tick lại đúng các đơn lỗi để thử lại, không cần chọn lại từ đầu, hoặc chuyển qua tạo thủ công ở FR-02.

**Lỗi/ngoại lệ:**

| Tình huống | Hành động hệ thống |
|---|---|
| Chọn quá 50 đơn | Khóa nút "Tạo vận đơn hàng loạt", báo "Chỉ chọn tối đa 50 đơn/lần, vui lòng bớt số lượng hoặc chia nhiều lần." |
| 1 đơn trong lô gọi `CreateOrder` lỗi (400/403/500/timeout) | Không chặn các đơn còn lại — mỗi đơn xử lý độc lập; dòng đó hiện lý do lỗi tương ứng (dùng chung bảng lỗi FR-02) |
| Bật Khai giá chung cho cả lô nhưng có đơn chưa liên kết hóa đơn điện tử hợp lệ | Đơn đó tự động bị loại khỏi lô ngay từ bước liệt kê (giống lý do thiếu dữ liệu ở bước 1), các đơn khác không bị ảnh hưởng |
| Mất kết nối/timeout giữa chừng khi đang xử lý lô | Giữ nguyên kết quả các đơn đã xử lý xong (thành công/lỗi theo đúng thực tế), các đơn chưa kịp xử lý vẫn ở trạng thái "chưa có vận đơn" — cho phép chọn lại đúng phần chưa xử lý để tiếp tục, không tạo trùng (nhờ `saleOrderCode` riêng — BR-vnpost-005) |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-vnpost-022 | Danh sách đơn cho tạo hàng loạt chỉ gồm đơn bán hàng: đã thanh toán hoàn tất, chưa hủy/đóng, chưa có vận đơn của bất kỳ ĐVVC nào, địa chỉ người nhận ánh xạ được mã VNPost (BR-vnpost-004), đã có đủ cân nặng/kích thước kiện hàng. Đơn không thỏa → hiện disable kèm lý do, không cho chọn. |
| BR-vnpost-023 | Giới hạn tối đa **50 đơn/lần tạo hàng loạt** — an toàn cho việc gọi tuần tự/song song giới hạn nhiều lần `CreateOrder` liên tiếp (VNPost không có API bulk thật, mỗi đơn vẫn là 1 lần gọi riêng), tránh timeout toàn bộ lô. Vượt 50 → chặn, báo lỗi yêu cầu bớt số lượng. |
| BR-vnpost-024 | Cấu hình dịch vụ/COD/khai giá/hình thức gửi/thời gian phát/kiểm hàng/hàng dễ vỡ/phương tiện vận chuyển dùng **chung 1 giá trị cho toàn bộ đơn** trong 1 lần tạo hàng loạt, không tùy chỉnh riêng từng đơn. Bật COD hoặc Khai giá chung cho lô → mỗi đơn tự động lấy đúng **tổng tiền của chính đơn đó** làm số tiền COD/giá trị khai giá (không nhập tay riêng từng đơn trong màn này). |
| BR-vnpost-025 | Mỗi đơn trong lô gọi `POST /CreateOrder` độc lập (VNPost không có API tạo nhiều đơn 1 lần gọi — đã xác nhận qua rà soát toàn bộ danh mục API 04/11/2026). Lỗi 1 đơn không chặn/hủy các đơn còn lại. Dùng `saleOrderCode` riêng theo BR-vnpost-005 để chống tạo trùng nếu người dùng thử lại đúng đơn đã lỡ thành công trước đó. |

---

## Open Questions

**Phát hiện mới quan trọng, nên hỏi trước khi golive (2026-10-28):**

- [ ] **VNPost có API/field nào xác định chính xác sản phẩm/số lượng hoàn khi "Đã trả hàng 1 phần" (mã 20) không?** Tài liệu UAT chỉ có tên trạng thái, không có field tương đương `PartialReturnCode` của GHN. V1 xử lý an toàn (hiện toàn bộ sản phẩm đơn gốc, nhân viên tự kiểm đếm — BR-vnpost-020), nhưng nếu VNPost có API riêng cho việc này thì nên dùng để tự động lọc trước danh sách, giảm sai sót thao tác thủ công.

- [ ] **Công thức/tỷ lệ tính phí thu hộ COD theo từng loại dịch vụ là gì?** Xác nhận chắc chắn có phát sinh phí riêng khi chọn COD (response mẫu `ServicesCharge` cho thấy COD 200.000đ phát sinh phí 13.000đ), nhưng không có công thức/bảng tỷ lệ nào được công bố trong tài liệu — không rõ tính theo % số tiền COD, theo bậc thang, hay khác nhau giữa các dịch vụ (CTN/ETN...). EasyPOS không cần công thức để vận hành (đã có cơ chế gọi API lấy phí thật), nhưng nên biết để có thể tư vấn/báo trước cho shop về chi phí COD ước tính theo từng dịch vụ.

- [ ] **Chọn phương tiện vận chuyển (`vehicle`: Đường bộ/Đường hàng không) có áp dụng được cho tài khoản Khách hàng tự đăng ký (không ký hợp đồng) không?** Tài liệu API liệt kê `vehicle` là field chọn được không giới hạn, nhưng công cụ "Ước tính cước phí" công khai của VNPost dành cho khách lẻ lại không có mục này — nghi ngờ chỉ tài khoản đã ký hợp đồng mới chọn được, còn khách lẻ bị VNPost tự quyết định. Nếu đúng vậy, EasyPOS cần quay lại hardcode "BO" cho mô hình Khách hàng.

- [ ] **Ai trả cước vận chuyển?** VNPost không có field nào tương đương `payment_type_id` của GHN (Shop trả/Khách trả) trong cả request lẫn response của `CreateOrder` (đã rà soát toàn bộ field, không sót). Cần hỏi VNPost: cước vận chuyển có luôn tính vào tài khoản/hợp đồng của khách hàng (shop) tạo đơn, hay có cơ chế nào khác (vd trừ vào COD thu hộ) mà tài liệu API không thể hiện?

- [ ] **Khai giá (`GTG008`) có thực sự bắt buộc đi kèm hóa đơn hàng hóa không, hay đó chỉ là nhầm lẫn nội bộ?** Phát hiện 2026-10-29 (rà soát lại khi bị hỏi nguồn): câu "khai giá có kèm theo hóa đơn" trước đây ghi trong BR-vnpost-014 **không có nguồn** — không tìm thấy ở bất kỳ tài liệu/API VNPost nào đã trích xuất. Thực tế `GTG008` (Khai giá) và `GTG015` (Hóa đơn — attribute Ngày/Số hóa đơn riêng) là 2 mã dịch vụ cộng thêm độc lập, không có ràng buộc văn bản nào. EasyPOS v1 tạm giữ nguyên hành vi chặn (yêu cầu liên kết hóa đơn điện tử khi khai giá) như biện pháp phòng ngừa riêng, nhưng cần hỏi thẳng VNPost (anh Đức Nam) xác nhận: Khai giá có bắt buộc kèm hóa đơn không, hay EasyPOS có thể bỏ ràng buộc này?

- [ ] **Điều kiện cấp Username/Password/Mã KH CMS — có bắt buộc ký hợp đồng không?** Tài liệu VNPost tự mâu thuẫn: field `customerCode` (trang Xác thực token) mô tả "do VNPost cấp khi shop **ký hợp đồng**", nhưng điều kiện ràng buộc của `CreateOrder` lại ghi "Khách hàng: có tài khoản còn hiệu lực trên MyVNPost, **không bắt buộc ký hợp đồng**". Ảnh hưởng trực tiếp tới FR-01: nếu bắt buộc hợp đồng, luồng "Đăng ký tại đây" (tự đăng ký online) không đủ để shop dùng được API ngay, cần bổ sung bước liên hệ/ký hợp đồng với VNPost rõ ràng hơn trong màn kết nối.
- [x] ~~EasyPOS có thể trở thành Đối tác (Partner) chính thức của VNPost không?~~ — **Đã xác nhận với VNPost (2026-10-28, qua Minh Thương): được** — sau khi EasyPOS ký hợp đồng và hoàn tất tích hợp với VNPost, EasyPOS sẽ xuất hiện trong danh sách "Cấu hình đối tác" ngay trên tài khoản VNPost của khách hàng (giống cách MISA eShop đang hiển thị — xem phần tham khảo đối thủ ở FR-01). Khi đó shop chỉ cần chọn "EasyPOS" trong "Cấu hình đối tác" là xong, **không cần tự tay copy/dán URL Webhook** như cách làm thủ công hiện tại của mô hình Khách hàng. **Đây là hướng nâng cấp rõ ràng cho v2** (không phải việc của v1 — cần EasyPOS ký hợp đồng đối tác với VNPost trước, một quyết định kinh doanh ngoài phạm vi tài liệu BA này). V1 vẫn giữ nguyên mô hình Khách hàng + hướng dẫn cấu hình Webhook thủ công (FR-01 bước 7, BR-vnpost-016) cho tới khi hợp đồng đối tác được ký.
- [ ] **Có API hoặc cách nào để EasyPOS kiểm tra xem 1 shop (theo `customerCode`) đã cấu hình đúng Webhook URL chưa không?** Nếu không có, cần tính phương án khác để phát hiện sớm shop "tưởng đã bật nhưng chưa bật" (vd nhắc nếu quá X ngày không nhận được webhook nào dù có vận đơn đang giao).

- [x] ~~Luồng kết nối trong thiết kế Figma có phải mô hình Đối tác (Partner) không, có khác FR-01 (Khách hàng) đang làm không?~~ — Đã đọc trực tiếp file Figma "14. Đơn vị vận chuyển (VNPost)" (node `11137:173747`, kiểm tra 2026-10-29): **Figma không thiết kế luồng Đối tác nào cho VNPost cả** — modal "Kết nối tài khoản Vietnam Post" trong Figma đúng là mô hình Khách hàng, field giống hệt FR-01 đang làm (Tên đăng nhập*, Mật khẩu*, Mã khách hàng CMS*, Mã hợp đồng không bắt buộc, link "Bạn chưa có tài khoản? Đăng ký", nút "Kết nối"). Cụm từ "Đối tác trung gian"/"Đối tác trực tiếp" tìm thấy trong file Figma **không liên quan gì tới mô hình Khách hàng/Đối tác của VNPost** — đó là cách EasyPOS tự phân nhóm các ĐVVC trong danh sách chọn vận chuyển lúc tạo đơn (Đối tác trung gian = Goship; Đối tác trực tiếp = GHN, Shopee Express, Viettel Post, Ahamove, **Vietnam Post**, Giao Hàng Tiết Kiệm...). Kết luận: **không cần sửa flow/SRS theo hướng Đối tác** — UI Figma đã khớp đúng FR-01 hiện tại.

  Tuy nhiên phát hiện 4 điểm trong file Figma nên báo lại bạn thiết kế (KhanhBui) để chỉnh, không phải lỗi BA nhưng ảnh hưởng tới UI thật nếu build theo nguyên bản:
  1. Mô tả modal copy nguyên văn từ GHN: "Nhập số điện thoại chủ shop để lấy mã OTP" (tên frame chứa modal còn giữ nguyên "Giới thiệu Giao Hàng Nhanh") — VNPost không có bước SĐT/OTP, cần sửa mô tả đúng cho luồng Username/Password.
  2. Field "Mã hợp đồng" đang gắn dấu bắt buộc (`*`) nhưng dòng hint lại ghi "Nhập nếu có" — mâu thuẫn với BR-vnpost-002 (field này không bắt buộc), cần bỏ dấu `*`.
  3. Có 1 nút placeholder thừa ghi "Button" nằm giữa "Hủy" và "Kết nối" ở footer modal — có vẻ là default chưa xoá, cần loại bỏ.
  4. Figma chưa có bước hiển thị + nút copy Webhook URL sau khi kết nối thành công (đúng theo FR-01 bước 7 / BR-vnpost-016). Màn "Kết nối thành công!" hiện ghi "Hệ thống sẽ tự động đồng bộ để tạo đơn và theo dõi vận chuyển" — dễ khiến shop hiểu nhầm là đã tự động nhận cập nhật trạng thái real-time, trong khi thực tế mô hình Khách hàng vẫn cần shop tự dán Webhook URL vào tài khoản VNPost của họ thì mới nhận được đẩy trạng thái (nếu không làm, vẫn hoạt động được nhưng chỉ cập nhật qua đồng bộ định kỳ, không tức thời).

✅ Các điểm khác không còn Open Question nào chặn tiến độ **cho giai đoạn UAT/phát triển** — đã xác nhận trực tiếp với VNPost (anh Đức Nam, 2026-10-26) toàn bộ các điểm quan trọng (TTL token, giới hạn cân nặng/kích thước 3 chiều/COD/khai giá, lỗi 400, webhook không retry, ngưỡng PTN001 không bắt buộc, ý nghĩa GTG015), kết quả đã đưa thẳng vào Mục 2 và các BR ở trên. 2 điểm còn lại (công thức phí bảo hiểm, tần suất polling hủy/hiệu chỉnh) đã **tự xử lý xong bằng quyết định an toàn phía EasyPOS** (xem FR-02/FR-05). Tính năng xem ảnh thu gom/phát (từng dự tính thêm vì API VNPost có sẵn) đã **loại khỏi phạm vi** — EasyPOS hiện chưa có nhu cầu/luồng nào cần xem ảnh thu gom/phát cho bất kỳ đơn vị vận chuyển nào.

- [ ] **Đối chiếu lại danh mục `serviceCode` trước khi lên production (FR-02)** — đối thủ MISA eShop hiển thị danh mục khác với danh mục trích từ trang UAT: MISA có `CTN028` (mình không có), không thấy `ETN013`/`PTN001` (mình có). Rủi ro thật: nếu `CTN028` là dịch vụ chạy thật ở production mà mình thiếu → dropdown chọn dịch vụ bị thiếu 1 lựa chọn hợp lệ; nếu `ETN013`/`PTN001` chỉ tồn tại ở UAT, không có ở production → shop chọn nhầm 1 trong 2 mã này sẽ khiến tạo đơn thật bị VNPost từ chối. **Không chặn UAT** (sandbox test sẽ tự lộ nếu mã nào không hợp lệ), nhưng **bắt buộc xác nhận lại danh mục dịch vụ production thật với VNPost trước khi golive**.

FR-08 (Đối soát COD): còn đúng 1 câu rất nhỏ, không chặn, chỉ để chắc chắn tuyệt đối — enum `0/1/2` của `paymentStatus` được VNPost viết rõ ở trang tài liệu Webhook, còn bảng field của chính `CreateOrder`/`getOrder` chỉ ghi mô tả chung "Trạng thái thanh toán" không lặp lại enum (cùng field dùng chung nên hợp lý suy ra cùng nghĩa): "`paymentStatus` trả về trong `getOrder`/`CreateOrder` có đúng cùng ý nghĩa 0/1/2 như mô tả ở trang Webhook không?"
