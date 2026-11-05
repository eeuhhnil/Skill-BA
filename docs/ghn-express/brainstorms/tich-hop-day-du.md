# Tích hợp GHN (Giao Hàng Nhanh) — Brainstorm

> Feature: ghn-express | Idea: tich-hop-day-du

## 1. Idea Seed

> "Tích hợp GHN với đối tác EPos — làm luồng tích hợp đầy đủ như Shopee Express đã có. Tài liệu API GHN affiliate: Lấy OTP, Tạo shop bằng OTP, Thêm nhân viên bằng OTP."

Phạm vi xác nhận trong phiên brainstorm: **toàn bộ** luồng (kết nối tài khoản, phí ship, tạo đơn, theo dõi, hủy, đối soát COD) — không chỉ riêng 3 API affiliate ban đầu. Hiện trạng: EasyPOS **chưa có** cách nào để seller gửi hàng qua GHN ngay trong POS.

## 2. Context

- EasyPOS đã tích hợp trực tiếp **SPX Express (Shopee Express)**: seller kết nối bằng User ID + Secret Key có sẵn (hoặc được điều hướng sang website SPX đăng ký), sau đó EasyPOS gọi thẳng các API check phí / tạo đơn / webhook / đối soát COD. GHN dùng tài liệu tham khảo cho lần này.
- GHN kết nối bằng **Số điện thoại chủ shop + mã OTP + Mã shop GHN**: chủ shop nhập SĐT, GHN gửi OTP, sau đó nhập Mã shop GHN để gắn đúng shop — chỉ hỗ trợ shop GHN đã có sẵn, không có nhánh đăng ký tài khoản mới. *(Trước đó brainstorm từng đổi sang Token API dán tay (quyết định 2026-10-07), nhưng đã PIVOT lần 2 quay lại OTP theo thiết kế Figma mới nhất ngày 2026-10-19 — xem changelog.)*
- Lý do/động lực cụ thể và deadline: chưa có thông tin — bổ sung GHN như kênh vận chuyển trực tiếp thứ hai, mở rộng lựa chọn ngoài SPX (và Goship cho các hãng khác).

## 3. User Types & Roles

| User Type | Pain Point | Primary Need |
|-----------|-----------|--------------|
| Chủ shop (người có quyền cấu hình vận chuyển, tự kết nối GHN) | Phải tự xác thực OTP và (nếu đã có tài khoản) tra đúng Mã shop GHN để nhập | Kết nối nhanh, rõ ràng, không phải nhờ ai khác |
| Nhân viên bán hàng | Hiện phải gửi GHN thủ công bên ngoài POS | Tạo đơn, check phí, in nhãn ngay trong màn bán hàng |
| Kế toán | Không có số liệu thu hộ (COD) GHN tập trung | Đối soát COD, phí vận chuyển GHN giống Goship/SPX |

## 4. Capabilities Breakdown (P0/P1/P2) — tentative

### P0 — must have
- Kết nối tài khoản GHN bằng Số điện thoại chủ shop + mã OTP + Mã shop GHN — chỉ hỗ trợ shop GHN đã có sẵn, không có nhánh "tạo shop mới"/đăng ký tài khoản mới.
- Thiết lập mặc định (địa chỉ lấy hàng, dịch vụ mặc định).
- Kiểm tra phí vận chuyển GHN realtime.
- Tạo đơn giao vận GHN, nhận mã vận đơn.
- Theo dõi trạng thái đơn qua webhook GHN.
- Hủy đơn (khi còn cho phép).

### P1 — should have
- In nhãn vận đơn.
- Đối soát COD GHN.
- Cảnh báo nổi bật khi đơn gặp sự cố (giao thất bại, thất lạc, hư hỏng).
- Hoàn hàng (return flow).

### P2 — nice to have
- Tạo hàng loạt vận đơn (batch).
- Chọn khung giờ lấy hàng.
- Áp dụng voucher GHN (nếu GHN hỗ trợ cho affiliate).

> P0/P1/P2 là tentative, chốt formal ở `/prd ghn-express`.

## 5. Core Flows (Happy Path)

### Flow 1 — Kết nối tài khoản GHN bằng Số điện thoại + OTP

**Actor:** Người có quyền cấu hình vận chuyển (thường chính là chủ shop — tự thao tác, không qua trung gian).

> **Quyết định (2026-10-19, theo Figma node 7644:19108 — PIVOT lần 2):** Bỏ Token API (dùng tạm từ quyết định 2026-10-07). Quay lại **Số điện thoại chủ shop + mã OTP + Mã shop GHN**, bỏ hẳn bước "Chọn chi nhánh" (không còn khái niệm 1 tài khoản nhiều chi nhánh qua Token).
>
> <!-- 📝 Ghi chú cập nhật (2026-10-19): bỏ nhánh "Shop đã có tài khoản GHN chưa?" (Chưa có/Đã có) theo yêu cầu user — chỉ làm luồng Mã shop GHN đã có sẵn, không làm nhánh đăng ký tài khoản mới. Mã shop GHN là trường bắt buộc, luôn hiện, giống đúng tinh thần bản gốc "chỉ hỗ trợ shop GHN đã có sẵn, không có lựa chọn tạo shop mới". -->

1. Người dùng vào Cấu hình vận chuyển, bấm "Kết nối GHN" → modal mở ra.
2. Đầu modal hiện dòng "Trước khi kết nối, bạn cần định danh tài khoản GHN:" kèm 2 link hỗ trợ: "Hướng dẫn định danh tài khoản cá nhân" / "Hướng dẫn định danh tài khoản doanh nghiệp" — dẫn tới bài hướng dẫn chính thức của GHN (Facebook GHN Express), không đổi.
3. Người dùng nhập **Số điện thoại chủ shop**, bấm "Lấy OTP" → GHN gửi mã OTP tới số đó.
4. Màn nhập OTP hiện: ô **Mã OTP** (label kèm số điện thoại đã che, vd "Mã OTP (đã gửi tới 09xx***789)") kèm đồng hồ đếm ngược hết hạn + link "Gửi lại OTP"; và ô **Mã shop GHN**.
5. Người dùng nhập mã OTP và Mã shop GHN, bấm "Kết nối".
6. Hệ thống xác thực OTP và kiểm tra Mã shop GHN, gắn kết nối vào đúng shop.
7. Thành công → lưu kết nối, trạng thái CONNECTED, hiển thị "Đã kết nối" trên thẻ đơn vị vận chuyển.

```
[Người cấu hình] Bấm "Kết nối GHN"
        │
        ▼
Modal hiện 2 link hướng dẫn định danh tài khoản (cá nhân/doanh nghiệp)
        │
        ▼
Nhập Số điện thoại chủ shop ──► Bấm "Lấy OTP" ──► GHN gửi mã OTP tới số đó
                                                          │
                                                          ▼
                          Màn nhập OTP: ô Mã OTP + đồng hồ đếm ngược
                          + ô "Mã shop GHN"
                                                          │
                                                          ▼
                           Nhập mã OTP + Mã shop GHN, bấm "Kết nối"
                                             │
                                             ▼
                      Hệ thống xác thực OTP + kiểm tra Mã shop GHN
                         ┌──────────YES─────────┴─────────NO─────────┐
                         ▼                                           ▼
          Gắn kết nối vào đúng shop theo        Báo lỗi (OTP sai/hết hạn/
          Mã shop GHN                            Mã shop GHN không hợp lệ...)
                         │
                         ▼
              Kết nối thành công (CONNECTED)
```

> ⚠️ Số liệu cụ thể (thời hạn OTP, cooldown gửi lại, giới hạn số lần gửi/giờ) chưa xác nhận — Figma chỉ hiện số ví dụ ("09:48", "00:02"), xem Open Questions.

### Flow 2 — Tạo đơn giao vận GHN

> Màn "Chi tiết đơn hàng" + tab "ĐVVC" so sánh phí giữa các đơn vị đã có sẵn (đang dùng cho Goship/SPX), giữ nguyên thao tác — chỉ bổ sung thêm option "GHN" vào danh sách, hiển thị giá tương ứng.

1. Seller tạo đơn hàng, ở tab "Chi tiết đơn hàng" nhập địa chỉ người nhận + thông tin kiện hàng (cân nặng, kích thước) — chưa cần chọn đơn vị vận chuyển.
2. Chuyển sang tab "ĐVVC" → danh sách đơn vị vận chuyển (đã có Goship, SPX) giờ có thêm **option GHN**, hệ thống gọi "Kiểm tra phí vận chuyển" GHN y như cách đang làm với các đơn vị khác → hiện giá tương ứng để seller so sánh.
3. Seller chọn "GHN" trong danh sách → hệ thống hiện khối field riêng của GHN — theo đúng pattern field-riêng-theo-đơn-vị đã có:
   - Thu hộ (COD): radio "Thu hộ (COD)" / "Không COD" + số tiền (tối đa 50.000.000đ).
   - Bảo hiểm hàng hóa: radio "Mua bảo hiểm hàng hóa" / "Không mua" + giá trị khai báo (tối đa 5.000.000đ).
   - Hình thức kiểm hàng: không cho xem / cho xem không thử / cho xem và thử.
   - Phương thức gửi hàng: GHN đến lấy tại shop (mặc định) hoặc gửi tại bưu cục GHN.
   - Mã giảm giá GHN (coupon — nếu seller có).
   - Ghi chú cho tài xế (note — tùy chọn).
   - Gói dịch vụ theo cân nặng (dưới/từ 20kg) do hệ thống tự xác định — GHN không có lựa chọn tốc độ "Nhanh/Tiêu chuẩn" như SPX (xem OQ-12).
   - **Đơn đạt tổng khối lượng từ 20kg trở lên:** khối field GHN hiện thêm cảnh báo "Đơn hàng có tổng khối lượng {X}kg (>20kg)" + nội dung "Vui lòng khai báo khối lượng cho từng mặt hàng để tiếp tục tạo vận đơn. Thông tin bên dưới sẽ được kích hoạt sau khi hoàn thành.". Seller phải nhập khối lượng riêng cho từng sản phẩm trong đơn (đơn vị g/kg lấy theo đơn vị đã chọn sẵn cho sản phẩm đó ở khối thông tin sản phẩm bên trái, không đổi được ở đây); các trường COD, Bảo hiểm, Hình thức kiểm hàng, Phương thức gửi hàng bị khóa tới khi khai đủ. Hệ thống tự cộng dồn hiển thị "Tổng khối lượng đơn hàng" (vd "24.5 kg") read-only. Tổng này không khớp khối lượng kiện hàng đã nhập ở bước 1 → báo lỗi "Tổng khối lượng khai báo từng sản phẩm ({Y}kg) không khớp với khối lượng kiện hàng đã nhập ({X}kg).", giữ dữ liệu, chưa mở khóa. Đây chính là nguồn cho `items[]`/khối lượng từng sản phẩm bắt buộc gửi GHN khi tạo đơn "Hàng nặng" (xem Flow 2 bước 4).
   - Đổi COD/bảo hiểm/mã giảm giá → tính lại phí.
4. Seller bấm "Tạo vận đơn" → hệ thống gọi "Tạo đơn" GHN.
5. Thành công → nhận mã vận đơn + phí cuối cùng → in nhãn → chờ GHN đến lấy hàng.

```
[Seller] Nhập địa chỉ người nhận + thông tin kiện hàng (tab "Chi tiết đơn hàng")
        │
        ▼
Chuyển tab "ĐVVC" → hệ thống tự tính phí TẤT CẢ đơn vị đã kết nối
        │
        ▼
   ┌─────────────┬─────────────┬─────────────┐
   Goship: [phí]   SPX: [phí]     GHN: [phí]
   └─────────────┴──────┬──────┴─────────────┘
                         ▼ (seller chọn GHN)
          Hiện thêm field riêng GHN: COD, bảo hiểm, hình thức kiểm hàng, phương thức gửi
                         │
                         ▼ (tổng khối lượng ≥20kg?)
                  ┌──────┴──────┐
                 CÓ             KHÔNG
                  │               │
     Cảnh báo "Đơn hàng có       │
     tổng khối lượng Xkg          │
     (>20kg)" → khai khối        │
     lượng từng sản phẩm,        │
     khóa COD/bảo hiểm/kiểm      │
     hàng/gửi hàng tới khi       │
     khai đủ                     │
                  └──────┬──────┘
                         ▼
          Tính lại phí theo lựa chọn → Bấm "Tạo vận đơn" → gọi "Tạo đơn" (GHN)
                         │
          ├── Thành công ──► Nhận mã vận đơn + phí cuối ──► In nhãn ──► Chờ GHN đến lấy hàng
          │
          └── Lỗi (địa chỉ không hỗ trợ / thiếu thông tin) ──► Báo lỗi tại form, seller sửa lại
```

### Flow 3 — Theo dõi trạng thái & xử lý sự cố (webhook)

```
GHN gửi Webhook cập nhật trạng thái đơn (1 status_code)
        │
        ▼
Gom theo bảng ánh xạ (Mục 6.3) — status_code thuộc nhóm nào?
   ├─ Giao đi (chờ lấy hàng...đã giao) → cập nhật tracking bình thường; "đã giao" → đẩy đối soát COD (nếu có)
   ├─ Ngoại lệ (giao thất bại, hư hỏng, thất lạc...) → cảnh báo nổi bật cho seller
   ├─ Hoàn trả → đơn tự vào tab "Đơn hoàn vận chuyển"
   └─ Hủy → đóng tracking
```

Seller/chủ shop mở popup "Chi tiết đơn hàng" bất kỳ lúc nào (từ màn danh sách) → **2 tab**: "Thông tin" (toàn bộ field đơn + phí, xem Mục 6) và "Lịch sử giao hàng" (timeline các status_code đã nhận, hiển thị theo đúng bảng ánh xạ Mục 6.3). Khi mở popup, EasyPOS gọi API GHN **Lấy thông tin đơn hàng** (`order/info`, theo `order_code`) để làm mới dữ liệu — không chỉ dựa vào dữ liệu đã lưu + webhook (xem OQ-14, đã xác nhận API này tồn tại).

### Flow 4 — Hủy đơn

1. Seller mở đơn hàng GHN, bấm "Hủy vận đơn".
2. Hệ thống kiểm tra trạng thái hiện tại — chỉ cho hủy khi đơn chưa được GHN lấy hàng.
3. Gọi API hủy → cập nhật trạng thái "Đã hủy".

### Flow 5 — Đối soát COD

1. Kế toán vào màn Báo cáo/Đối soát vận chuyển.
2. Chọn kênh "GHN" → hệ thống tổng hợp số tiền thu hộ, phí vận chuyển, trạng thái chuyển khoản từ webhook GHN (tương tự cách làm với SPX).

## 6. System Behavior Deep Dive

### 6.1 Decision Points

| ID | Flow | Khi nào | YES | NO |
|----|------|---------|-----|-----|
| D2 | Tạo đơn | Đơn có thu hộ (COD) không? | Truyền số tiền COD, GHN thu hộ khi giao | Đơn đã thanh toán trước, không COD |
| D3 | Hủy đơn | Đơn đã được GHN lấy hàng (picked) chưa? | Không cho hủy qua hệ thống, hướng dẫn seller liên hệ GHN | Cho hủy, gọi API hủy đơn |
| D4 | Webhook | Trạng thái nhận được thuộc nhóm sự cố không? | Hiện cảnh báo nổi bật cho seller | Cập nhật tracking bình thường |
| D5 | Tạo đơn | Sau khi thấy phí so sánh giữa các đơn vị, seller chọn đơn vị nào? | Chọn GHN → hiện field riêng GHN (dịch vụ/COD), tính lại phí | Chọn Goship/SPX → theo luồng hiện có của đơn vị đó, không liên quan GHN |

### 6.2 Scenario Matrix — Trạng thái kết nối tài khoản GHN

| From | To | Rule | Action | Result |
|------|-----|------|--------|--------|
| NOT_CONNECTED | CONNECTED | Người dùng xác thực OTP hợp lệ + Mã shop GHN hợp lệ, bấm "Kết nối" | Gọi GHN xác thực OTP, gắn vào shop theo Mã shop GHN | Lưu kết nối, status CONNECTED |
| NOT_CONNECTED | NOT_CONNECTED | Mã OTP sai/hết hạn, hoặc Mã shop GHN không hợp lệ | Báo lỗi | Giữ modal, cho nhập lại |

### 6.3 State Transitions — Đơn hàng vận chuyển GHN

| Nhóm | Trạng thái | Ý nghĩa |
|------|-----------|---------|
| Đang xử lý | ready_to_pick → picking → picked → storing → sorting → transporting | Từ "đã tạo đơn, chờ lấy hàng" đến "đang vận chuyển giữa các kho GHN" |
| Đang giao | delivering | Đang giao cho người nhận |
| Thành công | delivered | Giao thành công (trạng thái cuối, không quay lại) |
| Thất bại | delivery_fail → waiting_to_return | Giao thất bại, chờ quay lại người gửi |
| Trả hàng | return → return_transporting → return_sorting → returning → returned (hoặc return_fail) | Luồng hoàn hàng về shop |
| Hủy & ngoại lệ | cancel / exception / lost / damage / scrap | Trạng thái cuối do hủy hoặc sự cố — cần xử lý thủ công/cảnh báo |

**Bảng ánh xạ trạng thái đơn (status_code) — gom theo đúng 4 nhóm hiển thị phần mềm đang dùng (giống SPX):**

| status_code (GHN) | Trạng thái (GHN) | Hiển thị | Nhóm | Cuối? |
|---|---|---|---|---|
| ready_to_pick | Ready To Pick | Chờ lấy hàng | Giao đi | |
| picking | Picking | Đang lấy hàng | Giao đi | |
| money_collect_picking | Money Collect Picking | Thu tiền khi lấy hàng | Giao đi | |
| picked | Picked | Đã lấy hàng | Giao đi | |
| storing | Storing | Đang ở kho GHN | Giao đi | |
| sorting | Sorting | Đang phân loại | Giao đi | |
| transporting | Transporting | Đang vận chuyển | Giao đi | |
| delivering | Delivering | Đang giao hàng | Giao đi | |
| money_collect_delivering | Money Collect Delivering | Thu tiền khi giao hàng | Giao đi | |
| delivered | Delivered | Đã giao | Giao đi | ✓ |
| delivery_fail | Delivery Fail | Giao thất bại | Ngoại lệ | |
| exception | Exception | Sự cố — cần xử lý thủ công | Ngoại lệ | ✓ |
| lost | Lost | Thất lạc | Ngoại lệ | ✓ |
| damage | Damage | Hư hỏng | Ngoại lệ | ✓ |
| scrap | Scrap | Đã tiêu hủy | Ngoại lệ | ✓ |
| waiting_to_return | Waiting To Return | Chờ hoàn về người gửi | Hoàn trả | |
| return | Return | Yêu cầu hoàn | Hoàn trả | |
| return_transporting | Return Transporting | Đang vận chuyển hoàn | Hoàn trả | |
| return_sorting | Return Sorting | Đang phân loại hoàn | Hoàn trả | |
| returning | Returning | Đang hoàn về người gửi | Hoàn trả | |
| return_fail | Return Fail | Hoàn thất bại | Hoàn trả | |
| returned | Returned | Đã hoàn | Hoàn trả | ✓ |
| cancel | Cancel | Đã hủy | Hủy | ✓ |

> ⚠️ `status_code`, tên tiếng Anh, "Hiển thị" và cột **"Cuối"** (✓ = trạng thái kết thúc, không chuyển tiếp nữa) lấy nguyên văn từ tài liệu GHN (`master-data/order-status`, đã xác nhận nguồn — chính GHN đánh dấu, không phải suy luận). Chỉ 7 trạng thái cuối: `delivered`, `returned`, `cancel`, `exception`, `lost`, `damage`, `scrap`. Lưu ý `delivery_fail` và `return_fail` **không** phải trạng thái cuối — vẫn có thể chuyển tiếp (vd `delivery_fail` → `waiting_to_return` → vào luồng hoàn). Cột **"Nhóm"** là đề xuất ánh xạ theo đúng 4 nhóm EasyPOS đang dùng cho SPX — GHN không tự định nghĩa khái niệm "Nhóm" này, cần BA/Dev duyệt lại trước khi lên `/srs`, đặc biệt vị trí "Giao thất bại" và "Chờ hoàn về người gửi" (xem OQ-15).

Quy tắc chung (theo đúng cột "Cuối" GHN xác nhận, xem bảng ánh xạ bên dưới): đơn vào 1 trong 7 trạng thái cuối (`delivered`, `returned`, `cancel`, `exception`, `lost`, `damage`, `scrap`) thì không chuyển tiếp nữa — mọi xử lý tiếp theo (khiếu nại, đền bù) nằm ngoài phạm vi webhook trạng thái. `delivery_fail` và `return_fail` KHÔNG phải trạng thái cuối, vẫn có thể chuyển tiếp.

### 6.4 Interrupted Transactions

| Tình huống | State còn lại | Resume/Xử lý |
|-----------|----------------|--------------|
| Người dùng đóng modal giữa chừng (đã nhận OTP nhưng chưa bấm "Kết nối") | NOT_CONNECTED | Mở lại modal, mã OTP đã cấp vẫn còn hiệu lực tới khi hết hạn tự nhiên; phải bắt đầu lại từ nhập số điện thoại (không lưu tạm OTP đã nhận) |
| 2 thiết bị cùng xác thực OTP cho cùng 1 số điện thoại gần như đồng thời | ⚠️ Chưa xác nhận GHN cho phép bao nhiêu OTP hiệu lực song song cho 1 số | Cần hỏi GHN/xác nhận qua test — tạm giả định thiết bị xác thực trước thắng, thiết bị sau nhận lỗi và phải lấy OTP mới |
| Mất mạng ngay sau khi bấm "Tạo vận đơn", không rõ đơn đã tạo chưa | Không chắc đơn đã tạo ở GHN hay chưa | GHN hỗ trợ mã đơn riêng theo shop để tránh tạo trùng khi gọi lại — cần áp dụng khi retry (chi tiết kỹ thuật dành cho `/srs`) |
| Webhook đến trễ hoặc không đến | Đơn hiển thị trạng thái cũ trên POS | Cần cơ chế đối chiếu định kỳ — tần suất TBD (OQ-4) |

### 6.5 Other edge cases

- Một shop EasyPOS xác thực OTP với Mã shop GHN đã được shop EasyPOS khác kết nối trước đó — đã có xử lý: báo "Shop này đã được kết nối với EasyPOS.", không tạo kết nối trùng.
- Chủ shop đổi số điện thoại hoặc hủy liên kết bên phía GHN (ngoài EasyPOS) — EasyPOS không biết ngay, chỉ phát hiện khi gọi API thất bại; cần xử lý giống "Kết nối GHN đã hết hiệu lực" ở FR-02.

## 7. External Services & System Context (business-level)

- **Dịch vụ ngoài**: GHN OTP API (gửi/xác thực mã OTP theo số điện thoại) — để kết nối tài khoản; GHN Order API (tính phí, tạo đơn, hủy đơn) — để vận hành đơn hàng; GHN Webhook — để nhận cập nhật trạng thái.
- **Thông tin nghiệp vụ cần lưu thêm**: trạng thái kết nối GHN theo từng shop, mã vận đơn GHN theo từng đơn hàng, lịch sử trạng thái vận chuyển, số tiền COD thu hộ theo từng đơn.
- **Notification**: cảnh báo trong app khi đơn gặp sự cố (giao thất bại/thất lạc/hư hỏng); kênh chính xác (in-app/email/push) — TBD (OQ-10 liên quan wording, kênh để `/urd` chốt).
- **Xử lý nền**: cần cơ chế đối chiếu định kỳ trạng thái đơn phòng khi webhook không tới — tần suất TBD (OQ-4).
- **Real-time**: cần cập nhật trạng thái đơn gần như ngay khi GHN gửi webhook.

## 8. Validation, Limits & Wording

- Số điện thoại chủ shop: bắt buộc, đúng định dạng số điện thoại VN. Mã OTP: bắt buộc, freetext số, hiệu lực **10 phút (600 giây)** (xác nhận qua GHN developer docs `affiliate/get-otp`, trường response `data.TTL`). Mã shop GHN: bắt buộc, freetext, luôn hiện (không có nhánh "chưa có tài khoản"). Cooldown gửi lại OTP, giới hạn số lần gửi/giờ — chưa có trong tài liệu GHN, vẫn chưa xác nhận (xem Open Questions).
- Hủy đơn: chỉ cho phép khi đơn chưa ở trạng thái đã lấy hàng trở về sau.
- Thu hộ (COD): tối đa **50.000.000đ**/đơn (giới hạn cứng từ GHN).
- Bảo hiểm hàng hóa: giá trị khai báo tối đa **5.000.000đ**/đơn (giới hạn cứng từ GHN).
- Cân nặng tối đa **50kg**, kích thước mỗi chiều tối đa **200cm** (giới hạn cứng từ GHN).

**Wording mẫu (error/success/info)** — đã viết nháp đầy đủ cho FR-01/FR-02, ngắn gọn dễ hiểu; BA/UX duyệt lại câu chữ cuối ở `/urd` nếu cần sửa, không phải TBD nữa:

| Nhóm | Case | Nội dung |
|------|------|---------|
| Error | Chưa nhập số điện thoại | "Vui lòng nhập số điện thoại." |
| Error | Sai định dạng số điện thoại | "Vui lòng nhập đúng số điện thoại." |
| Error | Số điện thoại chưa có tài khoản GHN | "Số điện thoại này chưa đăng ký tài khoản GHN." |
| Error | Mã OTP sai hoặc hết hạn (GHN trả cùng 1 mã lỗi, không phân biệt được) | "Mã OTP không đúng hoặc đã hết hạn. Vui lòng kiểm tra lại hoặc gửi lại mã mới." |
| Error | Chưa nhập Mã shop GHN | "Vui lòng nhập Mã shop GHN." |
| Error | Mã shop GHN không tồn tại | "Mã shop GHN không tồn tại. Vui lòng kiểm tra lại." |
| Error | Số điện thoại không thuộc shop theo Mã shop GHN đã nhập | "Số điện thoại không thuộc shop này. Vui lòng kiểm tra lại Mã shop GHN." |
| Error | Shop đã được kết nối (bởi chính EasyPOS này hoặc nơi khác) | "Shop này đã được kết nối với EasyPOS." |
| Error | Lỗi khác/chưa rõ kết quả khi xác nhận | "Không thể kết nối lúc này. Vui lòng thử lại sau." |
| Error | GHN không phục vụ địa chỉ giao | "GHN chưa hỗ trợ giao đến khu vực này." |
| Error | Không tính được phí (lỗi tạm thời) | "Không thể tính phí lúc này. Vui lòng thử lại." |
| Error | Vượt giới hạn thu hộ (COD) | "Số tiền thu hộ tối đa 50.000.000đ." |
| Error | Vượt giới hạn bảo hiểm | "Giá trị khai báo tối đa 5.000.000đ." |
| Error | Vượt cân nặng cho phép | "Cân nặng tối đa 50kg." |
| Error | Vượt kích thước cho phép | "Mỗi chiều (dài/rộng/cao) tối đa 200cm." |
| Error | GHN trả lỗi dữ liệu khi tạo đơn | "Thông tin chưa hợp lệ, vui lòng kiểm tra lại {tên trường}." |
| Error | Kết nối GHN đã hết hiệu lực khi tạo đơn | "Kết nối GHN đã hết hiệu lực. Vui lòng kết nối lại." |
| Success | Kết nối GHN thành công | "Kết nối Giao Hàng Nhanh thành công!" |
| Success | Tạo vận đơn thành công | "Tạo vận đơn GHN thành công. Mã vận đơn: {mã}." |
| Info | Đơn đang xác minh kết quả với GHN (mất kết nối/timeout) | "Đang xác minh kết quả với GHN, vui lòng đợi trong giây lát." |
| Info | Cảnh báo đơn gặp sự cố (nhóm Ngoại lệ) | "Đơn {mã đơn} đang gặp sự cố: {lý do GHN trả về}." |

> Kênh cảnh báo khi đơn gặp sự cố: **quyết định v1 dùng in-app (toast + badge trên danh sách đơn)**, không làm thêm email/SMS — đơn giản, đủ dùng, bổ sung sau nếu khách yêu cầu.

## 9. Assumptions

- EasyPOS giữ nguyên Goship cho các hãng vận chuyển khác — GHN là kênh trực tiếp bổ sung, không thay thế, giống tinh thần SPX Express.
- Một shop EasyPOS chỉ kết nối 1 tài khoản GHN tại một thời điểm (tương tự quy tắc đã áp dụng cho SPX).
- **PIVOT lần 2 (2026-10-19):** quay lại xác thực bằng số điện thoại + OTP + Mã shop GHN (đúng tinh thần bản brainstorm gốc — chỉ hỗ trợ shop đã có sẵn), không còn Token API dán tay. Không làm nhánh "Shop đã có tài khoản GHN chưa?"/đăng ký tài khoản mới.
- Phạm vi áp dụng GHN: mọi loại hình kinh doanh, trừ Xăng dầu và Taxi — giống quy tắc đang áp dụng cho SPX Express (đã chốt, xem SRS Mục 3).

## 10. Risks (IT-BA framing)

| Rủi ro | Khả năng | Hậu quả nghiệp vụ | Cách phòng |
|--------|----------|---------------------|-----------|
| Webhook không đến hoặc đến trễ (vendor) | Thỉnh thoảng | Seller thấy trạng thái đơn cũ, quyết định sai (vd tưởng chưa giao mà đã giao) | Cơ chế đối chiếu định kỳ + nút "Làm mới trạng thái" thủ công |
| Khách không nhớ/không nhận được mã OTP, hoặc không biết Mã shop GHN của mình (adoption) | Thường xuyên lúc đầu | Không kết nối được, phải liên hệ hỗ trợ | 2 link hướng dẫn định danh tài khoản + link "Gửi lại OTP"; hướng dẫn rõ cách tra Mã shop GHN |
| Chủ shop đổi số điện thoại hoặc hủy liên kết bên phía GHN mà EasyPOS không biết ngay (vendor) | Thỉnh thoảng | Các lệnh gọi GHN thất bại đột ngột, seller không hiểu vì sao | Phát hiện lỗi xác thực ở lần gọi API đầu tiên thất bại, báo "Kết nối GHN đã hết hiệu lực", hướng dẫn kết nối lại |
| GHN đổi địa giới hành chính (2 cấp/3 cấp) giữa chừng (compliance/data) | Thỉnh thoảng | Tạo đơn/tính phí sai địa chỉ | Đồng bộ bộ địa chỉ GHN theo mốc chuyển đổi, test kỹ giai đoạn giao thoa (giống rủi ro đã ghi nhận ở SPX) |

## 11. Success Criteria (preliminary)

- % seller kết nối GHN thành công trong lần thử đầu tiên ≥ **TBD** (OQ-8).
- Thời gian trung bình từ bấm "Kết nối" đến CONNECTED ≤ **TBD** (OQ-8).
- % đơn GHN cập nhật trạng thái đúng thời gian thực (qua webhook, không cần đối chiếu thủ công) ≥ **TBD** (OQ-8).
- Giảm số đơn seller phải thao tác thủ công ngoài GHN xuống gần 0.

*Final metrics chốt ở `/brd ghn-express`.*

## 12. Open Questions

> PIVOT lần 2 (2026-10-19, theo Figma node 7644:19108): quay lại OTP nên các câu hỏi vốn thuộc giai đoạn Token API (OQ-NEW-1, OQ-NEW-2 — chọn chi nhánh) **hết liên quan**. Mở lại các câu hỏi thuộc cơ chế OTP, chưa có nguồn xác nhận:

- [x] OQ-16: Thời hạn hiệu lực mã OTP — **10 phút (600 giây)**, xác nhận qua GHN developer docs `affiliate/get-otp` (trường response `data.TTL`).
- [ ] OQ-17: Cooldown giữa 2 lần "Gửi lại OTP" bao nhiêu giây, và giới hạn số lần gửi OTP/giờ cho 1 số điện thoại? — không có trong tài liệu GHN đã đọc, cần hỏi GHN/dev hoặc test thực tế.
- [x] OQ-18: Nội dung thông báo lỗi — xác nhận qua GHN developer docs `affiliate/get-otp` + `affiliate/add-staff-by-otp`: OTP sai/hết hạn dùng chung 1 mã lỗi (`OTP_NOT_VALID`), Mã shop GHN không tồn tại ("Shop khong ton tai"), SĐT không thuộc shop (`CLIENT_NOT_BELONG_OF_SHOP`), đã kết nối trước đó (`CLIENT_HAVE_EXISTED`) — đã viết lại bảng Wording cho khớp.
- [ ] OQ-8: **CẦN HỎI PM/BA** — chốt con số success metrics cụ thể (tỷ lệ kết nối thành công, thời gian, % realtime), thuộc `/brd`.

## 13. Next Steps

Sau khi BA review + approve brainstorm này:
- `/urd ghn-express` — góc nhìn người dùng (chủ shop, seller, kế toán), resolve các OQ liên quan UX/wording.
- `/brd ghn-express` — business case, chốt success metrics (OQ-8).
- `/prd ghn-express` — chốt phạm vi P0/P1/P2, roadmap.
- `/srs ghn-express` — đặc tả chi tiết cấp API/DB/luồng xử lý dữ liệu, tương đương độ chi tiết của tài liệu "Tích hợp Shopee Express" trên Confluence.

*Không nhảy thẳng `/srs` — đi qua URD/BRD/PRD trước để giữ đúng quy trình BA như đã làm với SPX Express.*
