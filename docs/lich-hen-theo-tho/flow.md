# Luồng nghiệp vụ — Đặt lịch hẹn theo thợ (Spa · Nail · Salon)

> Nguồn: `giai-phap-so-bo.md` (cùng thư mục), nghiệp vụ gốc [Đặt bàn trước – Web](https://confluence-sds.softdreams.vn:8090/spaces/EP/pages/50698265), UX `ux/EXPERIENCE.md`, mock `ux/mockups/lich-hen-web-theo-luong.html`.
> Phạm vi: loại hình Nail & Spa, Web · Tablet (Mobile làm T2, cùng nghiệp vụ). Điều gì không nêu thì giữ như Đặt bàn F&B.

## 1. Tổng quan

```mermaid
flowchart LR
  A[Khách gọi / nhắn / đến tiệm] --> C[Tạo lịch hẹn]
  C --> D{Đã chọn thợ cho mọi dịch vụ?}
  D -- Chưa --> E[Chờ xếp thợ]
  D -- Rồi --> F[Đã đặt]
  E -- Xếp thợ --> F
  F -- Tới giờ cảnh báo --> F1([nhãn Sắp đến])
  F -- Quá giờ hẹn + thời gian giữ lịch --> F2([nhãn Quá giờ])
  F --> G[Khách đến → mở đơn Bán hàng]
  E -- Khách đến, chọn thợ trên đơn --> G
  F1 --> G
  F2 --> G
  G --> H[Thanh toán: trừ lượt gói, tính hoa hồng theo thợ]
  G -- Hủy đơn trước thanh toán --> D
  H --> I[Hoàn tất]
  E -- Hủy --> X[Đã hủy]
  F -- Hủy / Khách không đến --> X
  X -- Khôi phục --> D
```

### Trạng thái lịch hẹn

| Trạng thái | Ý nghĩa | Thao tác được phép |
|---|---|---|
| Chờ xếp thợ | Có lịch, còn dịch vụ chưa có thợ | Sửa, Xếp thợ, Khách đến, Hủy |
| Đã đặt | Mọi dịch vụ đã có thợ | Sửa, Đổi thợ, Khách đến, In phiếu, Hủy; khi Quá giờ thêm Khách không đến |
| Đã đến | Đã bấm Khách đến, đơn bán hàng đã mở | Xem đơn. Đơn bị hủy trước thanh toán → lịch tự trở về Đã đặt / Chờ xếp thợ |
| Hoàn tất | Đơn từ Khách đến đã hoàn thành (kể cả ghi nợ, BR-LH-23) | Xem đơn |
| Đã hủy | Hủy, hoặc Khách không đến (lưu lý do kết thúc; nhãn hiển thị "Đã hủy" / "Không đến" / "Không đến · Tự động") | Khôi phục (trừ lịch ngày cũ, BR-LH-20) |

**Sắp đến** và **Quá giờ** là nhãn tính theo giờ trên lịch Đã đặt, không phải trạng thái riêng.

## 2. Luồng chi tiết

### FL-01 — Xem lịch

**Ai:** mọi người dùng của chi nhánh (không phân quyền riêng, BR-LH-25) · **Mở từ:** nút **Lịch hẹn** trên header Bán hàng (Desktop/Tablet), lối tắt Trang chủ (Mobile). Luôn có sẵn cho loại hình Nail & Spa, không cần bật/tắt.

1. Mở màn Lịch hẹn của **chi nhánh đang đăng nhập**, mặc định **hôm nay**.
   - Desktop/Tablet ngang: dạng **Lưới** (dòng = thợ, cột = giờ), cuộn tới giờ hiện tại; bên trái là **Lịch chờ xếp thợ**.
   - Tablet dọc, Mobile: dạng **Danh sách** theo giờ, nhóm "Chờ xếp thợ" ở đầu.
2. Bấm **⚙ Thiết lập** trên màn Lịch hẹn → chỉnh:
   - **Cảnh báo khách sắp đến trước** (mặc định 60 phút) và **Giữ lịch sau giờ hẹn** (mặc định 15 phút), số nguyên dương, đơn vị phút.
   - **Thợ hiện trên lịch**: tick nhân viên hiện làm dòng trên Lưới; mặc định tất cả nhân viên đang hoạt động của chi nhánh.
   - Bấm **Lưu** → áp dụng ngay cho cả chi nhánh, báo "Đã cập nhật thiết lập lịch hẹn."
   - Để trống thời gian → "Vui lòng nhập thời gian cảnh báo." / "Vui lòng nhập thời gian giữ lịch."; nhập 0, số âm, số lẻ → "Thời gian phải là số nguyên dương."; bỏ hết tick thợ → "Vui lòng chọn ít nhất một thợ." Có lỗi thì không lưu.
3. Lọc theo ngày, thợ, trạng thái; tìm theo tên khách, SĐT, mã lịch. Đổi Lưới ↔ Danh sách giữ nguyên bộ lọc.
4. Lịch Đã hủy chỉ hiện khi chọn lọc Đã hủy. Lọc **Không đến** hiện riêng các lịch hủy với lý do Khách không đến; lịch này mang nhãn "Không đến" thay cho "Đã hủy".
   - Lịch do hệ thống tự ghi không đến (FL-06) mang nhãn **"Không đến · Tự động"**; xem nhanh hiện dòng "Hệ thống ghi nhận khách không đến lúc {giờ} {ngày} vì lịch không có thao tác."
   - Lần mở màn Lịch hẹn đầu tiên sau khi hệ thống tự ghi: thông báo đầu màn "Hệ thống đã tự ghi nhận khách không đến cho {n} lịch ngày {ngày} chưa được xử lý." kèm **Xem** (mở lọc Không đến) và **Đóng**. Đóng rồi không hiện lại cho lần tự ghi đó.
5. Bấm vào một lịch → xem nhanh (khách, SĐT, giờ, dịch vụ – thợ, cọc, kênh đặt lịch, ghi chú) kèm thao tác theo trạng thái (bảng mục 1).
   - Lịch Chờ xếp thợ / Đã đặt có ô **Đã nhắc khách**: lễ tân gọi / nhắn nhắc xong thì tích, lịch hiện dấu đã nhắc; bỏ tích được. Lịch chưa nhắc lọc được bằng "Chưa nhắc".
6. Không có lịch → "Chưa có lịch hẹn trong ngày." + nút Đặt lịch. Không khớp bộ lọc → "Không tìm thấy lịch hẹn phù hợp."

#### Luồng thay thế

| Mã | Tình huống | Xử lý |
|---|---|---|
| AC-LH-01-01 | Đổi ngày (‹ › hoặc chọn ngày) | Hiện lịch của ngày đã chọn, giữ bộ lọc. Ngày đã qua chỉ xem, ô trống không mở form tạo |
| AC-LH-01-02 | Đổi Lưới ↔ Danh sách | Giữ nguyên ngày, bộ lọc, từ khóa tìm |
| AC-LH-01-03 | Lịch nhiều thợ | Lưới: hiện ở dòng từng thợ, đúng khoảng giờ dịch vụ của thợ đó, cùng mã lịch. Lọc theo một thợ: hiện lịch có ít nhất một dịch vụ của thợ đó |
| AC-LH-01-04 | Bỏ tick thợ đang có lịch chưa diễn ra trong Thợ hiện trên lịch | Bấm Lưu → hỏi "Bỏ {n} thợ khỏi lịch? {m} lịch chưa diễn ra sẽ về Chờ xếp thợ." → Đồng ý: lưu, các lịch đó về Chờ xếp thợ (FL-06) · Đóng: giữ nguyên |
| AC-LH-01-08 | Thêm nhân viên mới vào chi nhánh | Tự được tích vào Thợ hiện trên lịch, có dòng trên Lưới ngay; ai không làm dịch vụ (thu ngân, tạp vụ) thì bỏ tích trong ⚙ Thiết lập |
| AC-LH-01-05 | Tick lại thợ đã bỏ | Dòng thợ hiện lại trên Lưới; lịch đã về Chờ xếp thợ **không** tự gán lại thợ |
| AC-LH-01-06 | Lịch Đã đến / Hoàn tất của thợ không còn trên lịch | Danh sách vẫn hiện đủ; Lưới không có dòng của thợ đó |
| AC-LH-01-07 | Bỏ tích Đã nhắc khách | Lịch trở lại Chưa nhắc, báo "Đã bỏ đánh dấu nhắc khách." |

#### Ngoại lệ

| Mã | Tình huống | Xử lý |
|---|---|---|
| EC-LH-01-01 | Tải lịch không thành công | "Chưa tải được lịch hẹn. Vui lòng thử lại." + nút Thử lại; không hiện dữ liệu cũ như dữ liệu mới |
| EC-LH-01-03 | Chi nhánh chưa có nhân viên đang hoạt động | Lưới không có dòng, hiện "Chi nhánh chưa có nhân viên đang hoạt động."; Danh sách và Đặt lịch vẫn dùng được, lịch mới vào Chờ xếp thợ |
| EC-LH-01-04 | Thiết lập: bỏ hết tick thợ / để trống hoặc nhập sai thời gian rồi Lưu | Báo lỗi tại từng trường (bước 2), giữ dữ liệu đang nhập, không lưu |
| EC-LH-01-05 | Thao tác trên lịch (xem nhanh, tích Đã nhắc) trong khi người khác vừa đổi lịch đó | "Lịch hẹn đã được cập nhật. Vui lòng tải lại.", không ghi thao tác, tải lại lịch |

### FL-02 — Tạo / sửa lịch hẹn

**Ai:** mọi người dùng của chi nhánh · **Mở từ:** nút **Đặt lịch**, bấm ô trống trên lưới (điền sẵn giờ + thợ), hoặc **Sửa** trên một lịch

1. Chọn **khách hàng**: tìm theo tên/SĐT; chưa có thì nhập tên + SĐT để tạo khách mới. SĐT trùng khách có sẵn → tự gắn khách đó.
2. Chọn **ngày, giờ hẹn**.
3. Thêm **dịch vụ đặt trước** (không bắt buộc):
   - Chọn dịch vụ lẻ, hoặc dịch vụ trong **gói liệu trình còn lượt** của khách (hiện số lượt còn lại).
   - Chọn **thợ chính** cho từng dịch vụ (có thể bỏ trống). Thợ phụ chọn trên đơn khi thanh toán.
   - **Giờ bắt đầu** từng dịch vụ tự tính nối tiếp theo thứ tự dòng (dòng đầu = giờ hẹn, dòng sau = giờ kết thúc dòng trước); sửa tay được khi hai thợ làm cùng lúc.
4. **Thời lượng** mỗi dịch vụ lấy theo khai báo (chưa khai báo tính 60 phút); tổng thời lượng lịch tự tính (chưa có dịch vụ thì 60 phút); sửa tay được.
5. Chọn **kênh đặt lịch** (Gọi điện · Zalo · Facebook · Đến trực tiếp · Khác; mặc định Gọi điện). Nhập **tiền cọc, hình thức cọc** (chỉ ghi nhận thông tin, không lập phiếu thu), **ghi chú** (không bắt buộc).
6. Hệ thống kiểm tra **trùng lịch thợ** mỗi khi đổi giờ, thời lượng, thợ:
   - Khoảng giờ dịch vụ của thợ chồng lên dịch vụ khác của cùng thợ trong chi nhánh (trừ lịch Đã hủy) → cảnh báo "Thợ {tên} đã có lịch {giờ}–{giờ}. Vẫn có thể lưu." **Không chặn.**
   - Thợ đang có dòng bán walk-in (không qua lịch hẹn) chồng giờ (BR-LH-12) → cảnh báo tương tự, cũng không chặn.
7. Bấm **Lưu** (hoặc **Lưu & In**):
   - Thiếu tên khách, SĐT, ngày giờ → báo tại trường, giữ dữ liệu, không lưu.
   - Hợp lệ → lưu lịch: mọi dịch vụ có thợ → **Đã đặt**; còn dịch vụ chưa có thợ hoặc chưa có dịch vụ nào → **Chờ xếp thợ**. Báo "Đã lưu lịch hẹn."
   - Lưu & In: lưu xong mới in; in lỗi → vẫn lưu, báo "Đã lưu lịch hẹn. Chưa in được phiếu."
8. Lịch mới hoặc đổi giờ/thợ → phát sinh sự kiện cho tin Zalo **Xác nhận lịch hẹn** (nếu cửa hàng bật hành động này, xem lộ trình T2).
9. Đóng form khi đã sửa mà chưa lưu → hỏi "Thoát mà không lưu thay đổi?".
10. Lịch **Đã đến, Hoàn tất, Đã hủy** không mở được form sửa.

#### Luồng thay thế

| Mã | Tình huống | Xử lý |
|---|---|---|
| AC-LH-02-01 | Tạo từ ô trống trên Lưới | Điền sẵn ngày, giờ = mốc 15 phút của ô, thợ của dòng cho dòng dịch vụ đầu |
| AC-LH-02-02 | Tạo từ nút Đặt lịch | Ngày đang xem; giờ = mốc 15 phút kế tiếp (hôm nay) hoặc 09:00 (ngày sau); chưa có thợ |
| AC-LH-02-03 | Nhập SĐT mới trùng khách có sẵn | Tự gắn khách có sẵn, hiện tên khách; không tạo khách trùng |
| AC-LH-02-04 | Khách có nhiều gói còn lượt chứa cùng dịch vụ | Mỗi gói là một lựa chọn riêng (tên gói · còn x/y lượt), người dùng chọn gói nào trừ |
| AC-LH-02-05 | Số lịch chưa thanh toán đang chọn cùng một gói ≥ số lượt còn lại | Cảnh báo "Gói {tên gói} còn {n} lượt, đã có {m} lịch chờ dùng." **Không chặn** |
| AC-LH-02-06 | Sửa giờ bắt đầu một dòng cho hai thợ làm cùng lúc | Các dòng sau không tự dời; tổng thời lượng lịch = từ giờ hẹn tới giờ kết thúc muộn nhất |
| AC-LH-02-07 | Cùng khách đã có lịch khác chồng giờ (trừ Đã hủy) | Cảnh báo "Khách đã có lịch {giờ}–{giờ}." **Không chặn** |
| AC-LH-02-08 | Sửa lịch Đã đặt, bỏ thợ khỏi một dịch vụ | Lưu → lịch về Chờ xếp thợ |
| AC-LH-02-09 | Sửa giờ lịch đang Quá giờ sang giờ sau | Nhãn Sắp đến / Quá giờ tính lại theo giờ mới |
| AC-LH-02-10 | Bấm Lưu & In | Lưu xong mới in phiếu lịch hẹn; in không được vẫn giữ lịch đã lưu (bước 7) |

#### Ngoại lệ

| Mã | Tình huống | Xử lý |
|---|---|---|
| EC-LH-02-01 | Thiếu tên khách / SĐT / ngày / giờ / kênh đặt lịch | "Vui lòng nhập {tên trường}." tại trường, focus trường lỗi đầu tiên, giữ dữ liệu |
| EC-LH-02-02 | SĐT sai định dạng | "Số điện thoại chưa đúng định dạng.", không lưu |
| EC-LH-02-03 | Tạo mới hoặc đổi giờ sang thời điểm đã qua | "Giờ hẹn phải sau thời điểm hiện tại.", không lưu. Sửa nội dung khác của lịch đang Quá giờ mà giữ nguyên giờ vẫn lưu được |
| EC-LH-02-04 | Thời lượng ≤ 0 hoặc không phải số | "Thời lượng phải lớn hơn 0.", không lưu |
| EC-LH-02-05 | Tiền cọc âm hoặc không phải số | "Tiền cọc không hợp lệ.", không lưu |
| EC-LH-02-06 | Dịch vụ trên lịch đã ngừng kinh doanh khi mở sửa | Dòng hiện nhãn "Ngừng kinh doanh", vẫn lưu được; danh sách chọn dịch vụ mới không còn dịch vụ đó |
| EC-LH-02-07 | Gói đã hết lượt / hết hạn khi mở sửa | Dòng hiện "Gói {tên gói} đã hết lượt."; người dùng đổi sang dịch vụ lẻ hoặc gói khác, không chặn lưu |
| EC-LH-02-08 | Lịch bị người khác đổi trạng thái (Khách đến, Hủy) trong lúc đang sửa | Bấm Lưu → "Lịch hẹn đã được cập nhật. Vui lòng tải lại.", không lưu, đóng form |
| EC-LH-02-09 | Lưu không thành công | "Chưa lưu được lịch hẹn. Vui lòng thử lại.", giữ form và dữ liệu |

### FL-03 — Xếp thợ / đổi thợ

**Ai:** mọi người dùng của chi nhánh

1. Từ **Lịch chờ xếp thợ** (hoặc lịch Đã đặt cần đổi) bấm **Xếp thợ** / **Sửa** → mở form tại phần dịch vụ.
2. Chọn thợ cho từng dịch vụ; danh sách là **Thợ hiện trên lịch**, thợ đang có lịch chồng giờ vẫn chọn được, kèm ghi chú "Có lịch {giờ}–{giờ}".
3. Lưu → mọi dịch vụ có thợ thì chuyển **Đã đặt**, lịch lên dòng của từng thợ. Bỏ hết thợ → về **Chờ xếp thợ**.
4. Xếp thợ chỉ giữ chỗ, chưa phát sinh đơn, chưa ghi doanh thu.

#### Luồng thay thế

| Mã | Tình huống | Xử lý |
|---|---|---|
| AC-LH-03-01 | Xếp thợ cho một phần dịch vụ | Lưu được; còn dịch vụ chưa có thợ → lịch vẫn Chờ xếp thợ |
| AC-LH-03-02 | Đổi thợ lịch Đã đặt | Lịch chuyển sang dòng thợ mới; phát sinh sự kiện đổi lịch cho tin Zalo (T2) |
| AC-LH-03-03 | Chọn thợ đang có lịch / dòng bán chồng giờ | Chọn được, cảnh báo như FL-02 bước 6 |

#### Ngoại lệ

| Mã | Tình huống | Xử lý |
|---|---|---|
| EC-LH-03-01 | Lịch đã được người khác xếp thợ, Khách đến hoặc Hủy | "Lịch hẹn đã được cập nhật. Vui lòng tải lại.", không lưu |
| EC-LH-03-02 | Thợ được chọn vừa bị bỏ khỏi lịch / ngừng làm việc | "Thợ {tên} không còn trên lịch.", bỏ chọn thợ đó, không lưu |
| EC-LH-03-03 | Lưu không thành công | "Chưa lưu được lịch hẹn. Vui lòng thử lại.", giữ lựa chọn |

### FL-04 — Khách đến

**Điều kiện:** lịch **Đã đặt** (kể cả đang Sắp đến / Quá giờ) hoặc **Chờ xếp thợ** (dịch vụ chưa có thợ thì chọn thợ trên đơn).

1. Bấm **Khách đến** trên lịch.
2. Lịch chuyển **Đã đến**; mở màn **Bán hàng** với đơn mới có sẵn:
   - Khách hàng của lịch.
   - Từng dòng dịch vụ kèm **thợ thực hiện** (dùng để tính hoa hồng).
   - Dịch vụ thuộc gói liệu trình → chọn sẵn gói để trừ lượt. Gói đã hết lượt / hết hạn → dòng đó vào đơn dạng dịch vụ lẻ, giá bán thường, báo "Gói {tên gói} đã hết lượt."
   - Tiền cọc → hiện dòng thông tin "Khách đã cọc {số tiền} ({hình thức})." để thu ngân đối chiếu; **không tự trừ** vào tổng đơn.
3. Thu ngân thêm/bớt dịch vụ, đổi thợ như bán hàng bình thường.
4. **Thanh toán** như bán hàng bình thường → trừ lượt gói, tính hoa hồng theo thợ trên đơn; lịch chuyển **Hoàn tất**. Cọc thu ngân tự đối chiếu với khách (như Đặt bàn F&B).
5. Hủy đơn trước khi thanh toán → lịch **trở về trạng thái trước khi bấm Khách đến**: Đã đặt (đủ thợ) hoặc Chờ xếp thợ; bỏ liên kết với đơn đã hủy; báo "Lịch hẹn đã trở về trạng thái trước khi khách đến." Từ đây bấm Khách đến lại (tạo đơn mới), hủy lịch hoặc ghi nhận khách không đến như bình thường.

#### Luồng thay thế

| Mã | Tình huống | Xử lý |
|---|---|---|
| AC-LH-04-01 | Khách đến sớm trước giờ hẹn | Cho Khách đến bình thường; giờ đến thực tế là thời điểm bấm |
| AC-LH-04-02 | Khách đến muộn (Quá giờ) | Cho Khách đến bình thường, không chặn |
| AC-LH-04-03 | Lịch Chờ xếp thợ | Đơn mở có dòng dịch vụ với NV thực hiện để trống; thu ngân chọn trên đơn |
| AC-LH-04-04 | Lịch chưa có dịch vụ | Đơn mở chỉ có khách; thu ngân chọn dịch vụ như bán thường |
| AC-LH-04-05 | Lưu đơn chưa thanh toán | Lịch giữ Đã đến; Xem đơn mở lại đơn đó |
| AC-LH-04-06 | Thanh toán thiếu (ghi nợ) | Đơn hoàn thành theo luồng bán hàng → lịch Hoàn tất |
| AC-LH-04-08 | Gộp đơn từ Khách đến với đơn khác (chưa thanh toán) | Cho gộp; lịch trỏ sang đơn sau gộp, Hoàn tất khi đơn đó hoàn thành. Gộp hai đơn cùng từ lịch hẹn → cả hai lịch trỏ sang đơn sau gộp (BR-LH-28) |
| AC-LH-04-07 | Đơn đã thanh toán sau đó trả hàng / thay thế | Lịch giữ Hoàn tất; xử lý theo luồng hậu bán hàng hiện tại |

#### Ngoại lệ

| Mã | Tình huống | Xử lý |
|---|---|---|
| EC-LH-04-01 | Tạo đơn không thành công | Lịch giữ trạng thái cũ, "Chưa tạo được đơn. Vui lòng thử lại." |
| EC-LH-04-02 | Lịch đã được người khác bấm Khách đến | "Lịch hẹn đã được cập nhật. Vui lòng tải lại."; lịch hiện nút Xem đơn, không tạo đơn thứ hai |
| EC-LH-04-03 | Lịch đã bị người khác hủy | "Lịch hẹn đã được cập nhật. Vui lòng tải lại.", không tạo đơn |
| EC-LH-04-04 | Gói hết lượt / hết hạn | Dòng vào đơn dạng dịch vụ lẻ, giá thường, báo "Gói {tên gói} đã hết lượt." |
| EC-LH-04-05 | Dịch vụ đã ngừng kinh doanh | Không đưa dòng đó vào đơn, báo "Dịch vụ {tên} đã ngừng kinh doanh."; các dòng khác vẫn vào đơn |
| EC-LH-04-06 | Thợ trên lịch đã ngừng làm việc | Dòng vào đơn với NV thực hiện để trống |
| EC-LH-04-08 | Tách đơn từ Khách đến | Không cho tách, báo "Đơn từ lịch hẹn không tách được." (BR-LH-28) |
| EC-LH-04-09 | Hủy đơn sau gộp khi chưa thanh toán | Mọi lịch trỏ tới đơn đó trở về trạng thái trước khi khách đến (BR-LH-26) |
| EC-LH-04-07 | Hủy đơn trước khi thanh toán | Lịch trở về Đã đặt / Chờ xếp thợ, bỏ liên kết đơn đã hủy (BR-LH-26). Thợ trên lịch lấy lại theo lịch, không theo thợ đã đổi trên đơn |

### FL-05 — Hủy lịch, khách không đến, khôi phục

**Ai:** mọi người dùng của chi nhánh

1. **Hủy:** áp dụng cho Chờ xếp thợ, Đã đặt (kể cả Sắp đến / Quá giờ). Bấm **Hủy lịch** → xác nhận "Hủy lịch hẹn?" / "Lịch của {khách} lúc {giờ} sẽ chuyển sang Đã hủy." → **Đã hủy**, báo "Đã hủy lịch hẹn." Lịch rời lưới, không còn tính vào trùng lịch thợ. Có thể nhập lý do (ghi vào ghi chú).
2. **Khách không đến:** lịch hiện **Quá giờ** → nhân viên chọn **Khách đến** (khách tới muộn) hoặc **Khách không đến** → xác nhận "Ghi nhận khách không đến?" → **Đã hủy**, lý do kết thúc "Khách không đến", báo "Đã ghi nhận khách không đến." Trong ngày hệ thống không tự hủy; qua 0h mới tự ghi (FL-06).
3. **Khôi phục:** lọc Đã hủy → **Khôi phục** → về Đã đặt (đủ thợ) hoặc Chờ xếp thợ; kiểm tra lại trùng lịch như FL-02 bước 6. Báo "Đã khôi phục lịch hẹn."
4. Tiền cọc của lịch hủy: giữ thông tin trên lịch để tra cứu; hộp xác nhận hủy nhắc số tiền cọc để đối chiếu; hoàn / giữ cọc xử lý ngoài hệ thống (như Đặt bàn F&B).

#### Luồng thay thế

| Mã | Tình huống | Xử lý |
|---|---|---|
| AC-LH-05-01 | Hủy lịch nhiều thợ | Lịch rời khỏi dòng của mọi thợ |
| AC-LH-05-02 | Khôi phục lịch Khách không đến | Bỏ lý do Khách không đến; về Đã đặt hoặc Chờ xếp thợ |
| AC-LH-05-06 | Lịch Không đến · Tự động | Không có nút Khôi phục (lịch ngày cũ, BR-LH-20); vẫn xem được, lọc được, vào báo cáo tỷ lệ không đến tách riêng nguồn Tự động / Nhân viên ghi |
| AC-LH-05-03 | Khôi phục khi thợ trên lịch đã bỏ khỏi lịch / ngừng làm việc | Dịch vụ của thợ đó bỏ thợ → lịch về Chờ xếp thợ |
| AC-LH-05-04 | Khôi phục mà thợ đã có lịch khác chồng giờ | Cảnh báo như FL-02 bước 6, vẫn khôi phục |
| AC-LH-05-05 | Khôi phục lịch hôm nay đã quá giờ hẹn + giữ lịch | Khôi phục được, lịch hiện Quá giờ |

#### Ngoại lệ

| Mã | Tình huống | Xử lý |
|---|---|---|
| EC-LH-05-01 | Lịch đã được người khác Khách đến / hủy / khôi phục | "Lịch hẹn đã được cập nhật. Vui lòng tải lại.", không ghi thao tác |
| EC-LH-05-02 | Khôi phục lịch của ngày đã qua | "Chỉ khôi phục được lịch từ hôm nay trở đi.", không khôi phục |
| EC-LH-05-03 | Lịch có tiền cọc khi hủy / ghi nhận khách không đến | Hộp xác nhận hiện "Lịch có tiền cọc {số tiền}. Vui lòng đối chiếu với khách." |
| EC-LH-05-04 | Lịch chưa Quá giờ | Không có thao tác Khách không đến (chỉ Hủy lịch) |
| EC-LH-05-05 | Lịch Đã đến / Hoàn tất | Không có Hủy lịch; dừng dịch vụ xử lý bằng hủy đơn |
| EC-LH-05-06 | Hủy / khôi phục không thành công | "Chưa cập nhật được lịch hẹn. Vui lòng thử lại.", lịch giữ trạng thái cũ |

### FL-06 — Tự động theo giờ

| Thời điểm | Hệ thống làm |
|---|---|
| Trước giờ hẹn = thời gian cảnh báo | Lịch Đã đặt hiện nhãn **Sắp đến**; badge số lịch sắp đến trên nút Lịch hẹn ở Bán hàng |
| Giờ hẹn + thời gian giữ lịch | Lịch Đã đặt chưa bấm Khách đến hiện nhãn **Quá giờ** |
| 0h ngày hôm sau | Lịch của ngày cũ còn **Đã đặt / Chờ xếp thợ** → tự chuyển **Đã hủy**, lý do Khách không đến, nguồn **Tự động** (BR-LH-27); ghi thời điểm tự ghi. Lịch Đã đến / Hoàn tất / Đã hủy không đổi |
| Thợ bị bỏ khỏi Thợ hiện trên lịch / ngừng làm việc | Lịch chưa diễn ra của thợ đó: dịch vụ bỏ thợ, lịch về **Chờ xếp thợ** |
| Tới giờ nhắc (khi bật tin Zalo, T2) | Gửi tin nhắc lịch cho lịch còn Đã đặt; lịch Đã hủy / Đã đến không gửi |

> Thời gian cảnh báo / giữ lịch lấy từ **⚙ Thiết lập** trên màn Lịch hẹn (FL-01 bước 2, BR-LH-13).

#### Luồng thay thế / ngoại lệ

| Mã | Tình huống | Xử lý |
|---|---|---|
| AC-LH-06-01 | Giờ trên máy người dùng lệch | Nhãn Sắp đến / Quá giờ tính theo giờ hệ thống, không theo giờ máy |
| AC-LH-06-02 | Thợ ngừng làm việc có lịch Đã đến / Hoàn tất | Không đổi các lịch đó; chỉ lịch chưa diễn ra về Chờ xếp thợ |
| AC-LH-06-03 | Lịch đổi giờ sau khi đã nhắc | Bỏ dấu Đã nhắc khách; tới mốc nhắc mới thì gửi lại (T2) |
| EC-LH-06-01 | Gửi tin Zalo nhắc lịch không thành công / khách chưa có Zalo (T2) | Không đánh dấu Đã nhắc; lịch vẫn hiện trong lọc Chưa nhắc để lễ tân gọi |
| EC-LH-06-02 | Lịch bị hủy / Khách đến trước mốc nhắc | Không gửi tin nhắc |

## 3. Quy tắc nghiệp vụ

| Mã | Quy tắc |
|---|---|
| BR-LH-01 | Chỉ loại hình Nail & Spa; mặc định bật sẵn cho mọi chi nhánh, không có công tắc bật/tắt riêng |
| BR-LH-02 | Bắt buộc: tên khách, SĐT (đúng định dạng), ngày giờ hẹn, kênh đặt lịch, thời lượng > 0 |
| BR-LH-03 | Trùng lịch thợ = cùng thợ, cùng chi nhánh, khoảng [giờ bắt đầu dịch vụ, giờ bắt đầu + thời lượng dịch vụ] giao nhau, trừ lịch Đã hủy → **cảnh báo, không chặn**. Khoảng giờ luôn tính theo giờ trên lịch, kể cả khi khách đến sớm / muộn (chốt T1, xem lại khi có phản hồi thực tế) |
| BR-LH-04 | Một lịch nhiều dịch vụ, mỗi dịch vụ một thợ chính; giờ bắt đầu mặc định nối tiếp theo thứ tự dòng, sửa tay được; mỗi thợ hiện trên dòng của mình đúng khoảng giờ dịch vụ, cùng mã lịch |
| BR-LH-05 | Gói liệu trình chọn khi đặt lịch chỉ ghi nhớ, **không trừ lượt**; trừ lượt khi thanh toán đơn |
| BR-LH-06 | Lịch hẹn không phát sinh đơn, không ghi doanh thu; đơn phát sinh khi bấm Khách đến |
| BR-LH-07 | Hoa hồng tính theo thợ trên đơn lúc thanh toán; đổi thợ trên đơn thì hoa hồng theo thợ mới |
| BR-LH-08 | Sắp đến / Quá giờ là nhãn theo giờ, không lưu trạng thái; Quá giờ không tự hủy |
| BR-LH-09 | Đã hủy là trạng thái kết thúc, không sửa; chỉ Khôi phục |
| BR-LH-10 | Khách đến không có lịch: bán hàng bình thường, không bắt buộc tạo lịch |
| BR-LH-11 | Dịch vụ có trường Thời lượng (phút), không bắt buộc; trống tính 60 phút; chỉ dùng xếp lịch, không đổi giá |
| BR-LH-12 | Trùng giờ nhân viên giữa Lịch hẹn và Bán hàng: khung giờ bận của 1 người = [giờ bắt đầu dịch vụ, giờ bắt đầu + thời lượng dịch vụ] theo lịch (lịch hẹn, trừ Đã hủy; lịch Đã đến vẫn tính theo giờ trên lịch, không theo giờ khách đến thực tế) hoặc [giờ thêm dòng bán, giờ thêm dòng bán + thời lượng dịch vụ] (dòng bán không qua lịch hẹn, đơn chưa hủy/trả hết dòng đó). Hai khung giờ của cùng 1 người giao nhau — dù một bên là lịch hẹn, bên kia là dòng bán — đều **cảnh báo, không chặn**, cùng kiểu cảnh báo như BR-LH-03. Áp dụng cả khi xếp thợ cho lịch hẹn (FL-02/FL-03) lẫn khi chọn Nhân viên phục vụ trên dòng bán (màn Bán hàng, theo FR-06 Tính hoa hồng) |
| BR-LH-13 | Thiết lập lịch hẹn nằm ngay trên màn Lịch hẹn (nút ⚙ Thiết lập), không có màn cấu hình riêng: Cảnh báo sắp đến trước (mặc định 60 phút), Giữ lịch sau giờ hẹn (mặc định 15 phút), Thợ hiện trên lịch (mặc định tất cả nhân viên đang hoạt động). Lưu chung theo chi nhánh, ai cũng chỉnh được (BR-LH-25). Nhân viên mới thêm vào chi nhánh sau này **tự được tích** vào Thợ hiện trên lịch; nhân viên ngừng làm việc tự bỏ tích (FL-06) |
| BR-LH-14 | Tiền cọc chỉ là thông tin trên lịch và đơn: không lập phiếu thu, không tự trừ vào đơn; hoàn / giữ cọc xử lý ngoài hệ thống |
| BR-LH-15 | Gói chọn khi đặt lịch mà lúc Khách đến đã hết lượt / hết hạn → vào đơn dạng dịch vụ lẻ, giá bán thường |
| BR-LH-16 | Kết thúc lịch không thành đơn lưu lý do: Hủy lịch hoặc Khách không đến |
| BR-LH-17 | Lịch và Thợ hiện trên lịch theo chi nhánh đang đăng nhập |
| BR-LH-18 | Đã nhắc khách là đánh dấu tay trên lịch Chờ xếp thợ / Đã đặt, không gửi tin; khi có tin Zalo nhắc lịch (T2) gửi thành công thì tự đánh dấu |
| BR-LH-19 | Kênh đặt lịch bắt buộc, danh sách cố định: Gọi điện, Zalo, Facebook, Đến trực tiếp, Khác; dùng cho báo cáo lịch hẹn |
| BR-LH-20 | Không tạo mới hoặc đổi giờ lịch hẹn sang thời điểm đã qua; khôi phục chỉ áp dụng lịch từ hôm nay trở đi |
| BR-LH-21 | Cùng khách có hai lịch chồng giờ, hoặc số lịch chưa thanh toán dùng cùng một gói ≥ lượt còn lại → cảnh báo, không chặn |
| BR-LH-22 | Thao tác trên lịch đã bị người khác đổi trạng thái → không ghi, yêu cầu tải lại; một lịch chỉ sinh một đơn |
| BR-LH-23 | Lịch chuyển Hoàn tất khi đơn từ Khách đến hoàn thành theo luồng bán hàng (kể cả ghi nợ); trả hàng / thay thế sau đó không đổi trạng thái lịch |
| BR-LH-24 | Đổi giờ lịch bỏ dấu Đã nhắc khách |
| BR-LH-25 | Lịch hẹn không phân quyền riêng: mọi người dùng đăng nhập chi nhánh (loại hình Nail & Spa) đều xem, tạo, sửa, xếp thợ, Khách đến, hủy, khôi phục được |
| BR-LH-26 | Đơn tạo từ Khách đến bị hủy khi chưa thanh toán → lịch trở về Đã đặt (đủ thợ) hoặc Chờ xếp thợ, bỏ liên kết đơn; đơn đã thanh toán rồi hủy / trả hàng thì lịch giữ Hoàn tất (BR-LH-23) |
| BR-LH-27 | 0h ngày hôm sau, lịch ngày cũ còn Đã đặt / Chờ xếp thợ tự ghi Khách không đến, nguồn Tự động, lưu thời điểm tự ghi. Cửa hàng thấy qua: thông báo đầu màn lần mở đầu tiên, nhãn "Không đến · Tự động", dòng giải thích ở xem nhanh. Không đụng tiền, đơn, gói |
| BR-LH-28 | Đơn tạo từ Khách đến: được gộp với đơn khác (lịch đi theo đơn sau gộp), không được tách |
| BR-LH-29 | Chặn xóa dịch vụ / khách hàng còn lịch chưa diễn ra (Đã đặt, Chờ xếp thợ). Hộp thông báo liệt kê từng lịch: mã lịch, ngày giờ, khách, dịch vụ; mỗi lịch là link mở màn Lịch hẹn đúng ngày đó và mở sẵn xem nhanh lịch đó. Quá 5 lịch: hiện 5 lịch gần nhất + "và {n} lịch khác" + link **Xem tất cả** (mở Danh sách lọc theo dịch vụ / khách đó). Xóa hàng loạt: mục bị chặn báo riêng, các mục khác vẫn xóa. Ngừng kinh doanh / ngừng hoạt động vẫn cho, lịch giữ nguyên |
| BR-LH-30 | (Dự phòng) Cửa hàng đổi khỏi loại hình Nail & Spa: ẩn Lịch hẹn, giữ nguyên dữ liệu; đổi lại thì hiện như cũ. Hiện EasyPOS chưa có chức năng đổi loại hình |

## 4. Ảnh hưởng

| Chức năng | Ảnh hưởng |
|---|---|
| Danh mục dịch vụ | **Thêm mới** trường Thời lượng (phút) trên màn thêm / sửa dịch vụ (hiện chưa có), không bắt buộc, chỉ dùng xếp lịch; dịch vụ cũ để trống = 60 phút; nhập / xuất Excel không thêm cột đợt này. Xóa dịch vụ còn lịch chưa diễn ra → chặn, liệt kê lịch kèm link (BR-LH-29) |
| Khách hàng | Tạo khách mới từ lịch hẹn theo SĐT. Xóa khách còn lịch chưa diễn ra → chặn, liệt kê lịch kèm link (BR-LH-29) |
| Bán hàng | Gộp đơn: đơn từ Khách đến gộp được, lịch đi theo đơn sau gộp; tách đơn: chặn với đơn từ Khách đến (BR-LH-28). Hủy đơn chưa thanh toán tạo từ Khách đến → trả lịch về trước khi khách đến (BR-LH-26); nút Lịch hẹn + badge; đơn từ Khách đến mang sẵn khách, dịch vụ, thợ, gói; cọc chỉ hiện thông tin |
| Phân quyền | Không đổi: không thêm quyền; mọi người dùng chi nhánh dùng được Lịch hẹn (BR-LH-25). Người thao tác được ghi trên lịch để tra cứu |
| Thiết lập in | Thêm mẫu in Phiếu lịch hẹn; tạo sẵn mẫu mặc định cho mọi cửa hàng Nail & Spa hiện có |
| Nhật ký hệ thống | Ghi tạo, sửa, xếp thợ, Khách đến, hủy, khôi phục, khách không đến (cả tự động), đổi thiết lập lịch hẹn; kèm người thao tác, thời điểm |
| Bán hàng offline / Mobile | Cảnh báo trùng giờ nhân viên (BR-LH-12) chỉ ở Bán hàng Web / Tablet khi có mạng; offline không cảnh báo; Mobile làm T2 |
| Loại hình kinh doanh | Hiện không có chức năng đổi loại hình. Nếu sau này có: đổi khỏi Nail & Spa thì ẩn Lịch hẹn, giữ nguyên dữ liệu, cảnh báo trước "Còn {n} lịch hẹn chưa diễn ra. Đổi loại hình sẽ ẩn Lịch hẹn." (BR-LH-30) |
| Tiền, sổ quỹ, kết ca, công nợ | Không đổi: cọc không lập phiếu thu |
| Hóa đơn, thuế, báo cáo doanh thu, EasyBooks | Không đổi: lịch không sinh chứng từ |
| Liệu trình | Hiện gói còn lượt khi đặt lịch; trừ lượt vẫn theo thanh toán |
| Tính hoa hồng | Không đổi cách tính; chọn Nhân viên phục vụ trên dòng bán (FR-06) nay cảnh báo (không chặn) nếu nhân viên trùng giờ với 1 lịch hẹn khác của người đó (BR-LH-12) |
| Nhân viên | Ngừng làm việc / bỏ khỏi lịch → lịch chưa diễn ra về Chờ xếp thợ |
| Zalo OA – Gửi tin tự động | Sự kiện tạo / đổi lịch, mốc nhắc trước giờ hẹn (làm ở T2) |
| Đặt bàn F&B | Không đổi |

## 5. Câu hỏi mở

- [x] Đặt bàn F&B đã lên sản phẩm → dựng trên nghiệp vụ Đặt bàn đang chạy. (PO xác nhận 02/01/2027)
- [x] Dịch vụ chưa có trường Thời lượng → thêm mới (BR-LH-11, mục 4). (PO xác nhận 02/01/2027)
- [x] Đơn mở từ Khách đến bị hủy trước khi thanh toán → lịch trở về trạng thái trước khi khách đến (BR-LH-26). (PO chốt 02/01/2027; khác Đặt bàn F&B, làm trong phạm vi Lịch hẹn)
- [x] Thời gian cảnh báo / giữ lịch → chỉnh trong ⚙ Thiết lập ngay trên màn Lịch hẹn, mặc định 60 / 15 phút (BR-LH-13). (PO chốt 02/01/2027)
