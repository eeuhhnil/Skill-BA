# Luồng nghiệp vụ — Đặt lịch hẹn theo thợ (Spa · Nail · Salon)

> Nguồn: `giai-phap-so-bo.md`, nghiệp vụ gốc [Đặt bàn trước – Web](https://confluence-sds.softdreams.vn:8090/spaces/EP/pages/50698265) (đã chạy trên sản phẩm), UX `ux/EXPERIENCE.md`, mock `ux/mockups/lich-hen-web-theo-luong.html`, tham khảo `doi-thu.md`.
> Phạm vi: loại hình Nail & Spa, Web · Tablet (Mobile làm T2, cùng nghiệp vụ). Điều gì không nêu thì giữ như Đặt bàn F&B.

## 1. Tóm tắt

- Tiệm ghi lịch khách đặt **theo thợ**: nhìn lưới là biết thợ nào trống, giờ nào kín.
- Đặt lịch chỉ cần **khách, giờ, dịch vụ + thợ**; phần còn lại hệ thống tự điền.
- Lịch chỉ **giữ chỗ**: không sinh đơn, không thu tiền, không trừ gói. Tiền cọc chỉ ghi để nhớ.
- Khách tới → bấm **Khách đến** → màn Bán hàng mở đơn có sẵn khách, dịch vụ, thợ, gói. Thanh toán như bán hàng thường.
- Thợ trùng giờ chỉ **cảnh báo**, không chặn (tiệm nhỏ hay làm chồng).
- Không có màn cấu hình riêng, không phân quyền: mọi người dùng chi nhánh đều dùng được.

## 2. Trạng thái lịch

Tên trạng thái dùng đúng cách tiệm vẫn nói (BR-LH-31).

```mermaid
flowchart LR
  C[Tạo lịch] --> D{Mọi dịch vụ đã có thợ?}
  D -- Chưa --> E[Chưa có thợ]
  D -- Rồi --> F[Đã hẹn]
  E -- Xếp thợ --> F
  E -- Khách đến --> G[Đang làm: đơn Bán hàng mở]
  F -- Khách đến --> G
  G -- Thanh toán xong --> H[Xong]
  G -- Hủy đơn chưa thanh toán --> D
  E -- Hủy lịch --> X[Đã hủy]
  F -- Hủy lịch --> X
  X -- Khôi phục --> D
  X -- Sửa: khách đã đến (lịch ngày cũ) --> H
```

| Trạng thái | Nghĩa là | Làm được gì |
|---|---|---|
| Chưa có thợ | Còn dịch vụ chưa chọn thợ (hoặc chưa có dịch vụ) | Xếp thợ · Khách đến · Sửa · Hủy lịch |
| Đã hẹn | Mọi dịch vụ đã có thợ | Khách đến · Zalo · Sửa · In phiếu · Hủy lịch |
| Đang làm | Đã bấm Khách đến, đơn đang mở | Xem đơn |
| Xong | Đơn đã hoàn thành (kể cả ghi nợ) | Xem đơn |
| Đã hủy | Hủy lịch, có lý do | Khôi phục (lịch từ hôm nay) hoặc Sửa kết quả (lịch ngày đã qua) |

Nhãn màu tự đổi theo giờ trên lịch Đã hẹn (không phải trạng thái): **Sắp đến** (vàng, trước giờ hẹn X phút) · **Quá giờ** (đỏ, sau giờ hẹn Y phút mà khách chưa đến). Lịch Đã hủy hiện **Đã hủy** hoặc **Không đến**; lịch hệ thống tự ghi không đến có thêm biểu tượng ⓘ, chạm vào xem giải thích. Màn lịch luôn có **chú thích màu** (BR-LH-33).

## 3. Luồng

### FL-01 — Xem lịch và thiết lập

**Mở từ:** nút **Lịch hẹn** trên màn Bán hàng (có số lịch Sắp đến).

1. Màn Lịch hẹn mở **hôm nay**: **Lưới** thợ × giờ, bên trái là nhóm **Chưa có thợ** (gợi ý "Chọn thợ để lịch hiện trên lưới."). Dưới thanh lọc có chú thích màu. Tablet dọc xem dạng **Danh sách**.
2. Lọc nhanh bằng 5 nút: **Tất cả · Chưa có thợ · Quá giờ · Chưa nhắc · Đã hủy**; chọn ngày, chọn thợ, tìm theo tên / SĐT / mã lịch.
3. Bấm một lịch → **xem nhanh**: khách, giờ, dịch vụ – thợ, cọc, ghi chú, các nút theo trạng thái. Nút **Zalo** để nhắc khách (FL-02b).
   - Cuối xem nhanh có dòng **"Sửa lần cuối {giờ} · {người làm} ▸"**; bấm mở **Lịch sử** từ lúc tạo lịch (BR-LH-37).
4. **⚙ Thiết lập** (ai cũng chỉnh được, áp dụng cả chi nhánh), mỗi ô có câu ví dụ:
   - Cảnh báo sắp đến trước — mặc định 60 phút ("Lịch hiện màu vàng trước giờ hẹn 60 phút.")
   - Giữ lịch sau giờ hẹn — mặc định 15 phút ("Quá 15 phút khách chưa đến, lịch hiện màu đỏ.")
   - Thợ hiện trên lịch — mặc định mọi nhân viên đang làm ("Bỏ tích thu ngân, tạp vụ không làm dịch vụ."). Dưới danh sách có **+ Thêm nhân viên** → chuyển sang màn **Cài đặt › Nhân viên** với pop-up Thêm nhân viên mở sẵn; lưu xong nhân viên mới tự hiện trên lịch, quay lại bằng nút **← Quay lại Lịch hẹn** (BR-LH-35).

**Cần biết**
- **Lần đầu dùng / ngày trống:** màn hiện 3 bước "1. Bấm ô trống để đặt lịch · 2. Khách tới, bấm Khách đến · 3. Thanh toán như bán hàng thường" kèm nút **Đặt lịch** (BR-LH-34).
- Lịch nhiều thợ hiện ở dòng của từng thợ, đúng khoảng giờ thợ đó làm.
- Nhân viên mới tự có dòng trên lịch. Bỏ tích một thợ đang có lịch → hỏi "Bỏ {n} thợ khỏi lịch? {m} lịch chưa xử lý sẽ về Chưa có thợ."
- Sáng hôm sau, nếu hệ thống đã tự ghi không đến (FL-05), đầu màn hiện "{n} lịch ngày {ngày} chưa xử lý đã được ghi Khách không đến." kèm **Xem**; dòng này hiện suốt ngày hôm đó, không cần đóng.
- Ngày đã qua chỉ xem, không tạo lịch.

### FL-02 — Đặt lịch / sửa lịch

**Mở từ:** nút **Đặt lịch**, bấm ô trống trên lưới (điền sẵn giờ + thợ), hoặc **Sửa**.

1. **Khách:** gõ SĐT hoặc tên để tìm; chưa có thì nhập tên + SĐT là tạo khách mới (SĐT đã có thì tự lấy khách đó).
2. **Ngày, giờ:** điền sẵn theo ô đã bấm (hoặc mốc 15 phút kế tiếp).
3. **Dịch vụ + thợ** (không bắt buộc): mỗi dòng chọn dịch vụ và thợ chính. Khách có gói còn lượt thì gói hiện đầu danh sách, kèm số lượt còn. Giờ từng dịch vụ hệ thống tự xếp nối tiếp, hiện dạng chữ "14:00–14:45"; bấm vào mới chỉnh (khi hai thợ làm cùng lúc).
4. **Thêm thông tin** (thu gọn, không bắt buộc): kênh đặt (mặc định Gọi điện), tiền cọc ("Chỉ để đối chiếu, không tính vào tiền thu."), ghi chú.
5. Bấm **Lưu** (hoặc **Lưu & In**) → đủ thợ thì **Đã hẹn**, thiếu thợ thì **Chưa có thợ**. Báo "Đã lưu lịch hẹn."

**Cần biết**
- Thợ bận giờ đó (lịch khác hoặc đang làm khách vào thẳng) → cảnh báo ngay dưới dòng: "Thợ {tên} bận {giờ}–{giờ}." **Không chặn.** Đây là cảnh báo duy nhất (BR-LH-03, BR-LH-12).
- Thợ phụ không chọn ở lịch, chọn trên đơn khi thanh toán.
- Lịch Đang làm / Xong / Đã hủy không sửa được.
- Lưu & In mà in lỗi thì lịch vẫn lưu, báo "Đã lưu lịch hẹn. Chưa in được phiếu."

### FL-02b — Nhắc khách

1. Ở xem nhanh lịch Đã hẹn / Chưa có thợ, bấm **Zalo** (mở Zalo trò chuyện với SĐT khách ở tab mới). Lịch Quá giờ vẫn nhắn được.
2. Quay lại màn lịch → hỏi "Đánh dấu đã nhắc khách?" → **Có** → lịch hiện **"Đã nhắc {giờ}"**.

**Cần biết**
- Nhắc bằng cách khác (nhắn tin ngoài) thì tích ô **Đã nhắc khách** trực tiếp; bỏ tích được.
- Nút lọc **Chưa nhắc** để lễ tân gọi lần lượt. Đổi giờ hẹn thì lịch quay về Chưa nhắc.

### FL-03 — Xếp thợ

1. Bấm một lịch trong nhóm **Chưa có thợ** → xem nhanh hiện danh sách thợ: **thợ trống giờ đó lên đầu** ("Trống"), thợ bận ghi "Bận {giờ}–{giờ}".
2. **Chạm một thợ** → xong: lịch lên dòng của thợ (Đã hẹn), báo "Đã xếp thợ {tên}."

**Cần biết**
- Lịch có nhiều dịch vụ → bấm **Xếp thợ** mở form để chọn thợ từng dịch vụ.
- Lịch chưa có dịch vụ → không chọn được thợ (thợ gắn theo dịch vụ); xem nhanh có nút **Thêm dịch vụ** mở form.
- Đổi thợ cho lịch Đã hẹn → **Sửa**.

### FL-04 — Khách đến

1. Bấm **Khách đến** trên lịch **hôm nay** (Đã hẹn, kể cả Sắp đến / Quá giờ; hoặc Chưa có thợ). Lịch ngày khác không có nút này nhưng vẫn sửa được; khách tới khác ngày hẹn thì sửa ngày về hôm nay rồi bấm.
2. Màn **Bán hàng** mở đơn có sẵn: khách, dịch vụ kèm thợ thực hiện, gói chọn sẵn để trừ lượt, dòng "Khách đã cọc {số tiền} ({hình thức})." để đối chiếu (**không** trừ vào tổng).
3. Thu ngân thêm / bớt dịch vụ, đổi thợ nếu cần, rồi **thanh toán** như thường → trừ lượt gói, tính hoa hồng theo thợ trên đơn, lịch **Xong**.

**Cần biết**
- Khách đến sớm hay muộn đều bấm được.
- Dịch vụ chưa có thợ → chọn thợ ngay trên đơn.
- Gói đã hết lượt / hết hạn → dòng đó tính giá thường, báo "Gói {tên gói} đã hết lượt." / "Gói {tên gói} đã hết hạn." Dịch vụ đã ngừng kinh doanh → không đưa vào đơn, báo "Dịch vụ {tên} đã ngừng kinh doanh."
- **Hủy đơn khi chưa thanh toán** → lịch quay về như trước khi bấm Khách đến, báo "Đã mở lại lịch hẹn."
- Đơn này **gộp** với đơn khác được (lịch đi theo đơn sau gộp); **không tách** được ("Không tách được đơn tạo từ lịch hẹn.").
- Đơn đã thanh toán rồi mới trả hàng / thay thế → lịch vẫn Xong.

### FL-04b — Khách vào thẳng: chọn nhân viên ở màn Bán hàng

Áp dụng khi bán cho khách **không qua lịch hẹn** (BR-LH-12).

1. Thu ngân thêm dịch vụ vào đơn, chọn **Nhân viên phục vụ** như hiện tại (SRS Tính hoa hồng, FR-06): chọn nhanh ở ô 👤 ngay dưới tên dịch vụ trên dòng bán, hoặc trong drawer Chi tiết sản phẩm. Cả hai chỗ hiện giống nhau.
2. Danh sách nhân viên ghi ngay cạnh tên: **"Trống"** hoặc **"Có lịch hẹn {giờ}–{giờ}"**; người trống lên đầu.
3. Chọn người đang có lịch hẹn chồng giờ → dưới dòng dịch vụ hiện cảnh báo vàng: **"{Tên} có lịch hẹn {giờ}–{giờ} với {khách}."** **Không chặn**; thu ngân đổi người khác hoặc giữ nguyên.

**Cần biết**
- Giờ bận của dòng bán = từ lúc thêm dòng + thời lượng dịch vụ (dịch vụ chưa khai báo tính 60 phút). Ví dụ 13:50 thêm Massage chân 45 phút cho Lan → Lan bận 13:50–14:35, chồng lịch chị Mai 14:00.
- Chỉ so với lịch Đã hẹn / Chưa có thợ chưa xử lý của ngày hôm nay; lịch Đã hủy không tính.
- Chiều ngược lại đã có ở FL-02: đặt lịch cho thợ đang làm khách vào thẳng cũng hiện "Thợ {tên} bận…".
- Chỉ có ở Bán hàng Web / Tablet khi có mạng; offline không cảnh báo, vẫn bán bình thường.
- Đơn mở từ Khách đến không tự cảnh báo với chính lịch của nó.

### FL-05 — Hủy lịch, khách không đến, khôi phục

1. Bấm **Hủy lịch** → lý do đã chọn sẵn: **Khách không đến** (khi lịch Quá giờ) hoặc **Khách báo hủy** (còn lại); đổi sang **Khác** nếu cần → **Xác nhận**.
2. Lịch chuyển **Đã hủy**, rời lưới, thợ trống giờ đó. Báo "Đã hủy lịch hẹn."
3. Khách quay lại → lọc Đã hủy → **Khôi phục** → lịch về Đã hẹn (hoặc Chưa có thợ). Báo "Đã khôi phục lịch hẹn."

**Cần biết**
- Lịch có cọc → hộp xác nhận nhắc "Khách đã cọc {số tiền}." Hoàn / giữ cọc xử lý ngoài hệ thống.
- **0h hôm sau**, lịch ngày cũ chưa ai xử lý (còn Đã hẹn / Chưa có thợ) **tự hủy với lý do Khách không đến**, nhãn "Không đến" kèm ⓘ: "Tự ghi Khách không đến lúc {giờ} {ngày} do lịch chưa được xử lý."
- Chỉ khôi phục lịch từ hôm nay trở đi ("Chỉ khôi phục được lịch từ hôm nay trở đi.").
- **Sửa kết quả** (lịch ngày đã qua, kể cả lịch hệ thống tự ghi; sửa lại được nhiều lần): bấm **Sửa kết quả** → chọn lại: Khách không đến / Khách báo hủy / Khác, hoặc **Khách đã đến** (chỉ lịch ngày đã qua) → Lưu, báo "Đã cập nhật kết quả lịch hẹn." Lần sửa được thêm một mốc vào mục **Lịch sử** của lịch; mốc do hệ thống tự ghi hiện người làm là "Hệ thống" (BR-LH-37). Lịch tự ghi sau khi sửa bỏ ⓘ. Báo cáo tỷ lệ không đến tính theo kết quả mới.
- **Khách đã đến (ghi bổ sung):** dùng khi khách có đến nhưng quên bấm Khách đến. Chỉ ghi nhận → lịch chuyển "Xong · ghi bổ sung", không liên kết đơn. **Không tạo đơn mới, không đổi tiền, doanh thu, gói, hoa hồng** — đơn thật đã bán lúc đó vẫn giữ nguyên (BR-LH-36). Lịch hôm nay hủy nhầm mà khách đang ở tiệm thì dùng Khôi phục rồi bấm Khách đến như thường.
- Lịch Đang làm / Xong không hủy được; khách bỏ về thì hủy đơn (FL-04).

### FL-06 — Hệ thống tự làm

| Khi nào | Hệ thống làm |
|---|---|
| Trước giờ hẹn X phút | Lịch Đã hẹn hiện **Sắp đến** (vàng); nút Lịch hẹn ở Bán hàng đếm số lịch này |
| Sau giờ hẹn Y phút, khách chưa đến | Hiện **Quá giờ** (đỏ) |
| 0h hôm sau | Lịch ngày cũ còn Đã hẹn / Chưa có thợ → tự hủy, lý do Khách không đến (tự động) |
| Thợ bị bỏ khỏi lịch / ngừng làm việc / bị xóa | Lịch chưa xử lý của thợ đó bỏ thợ, về **Chưa có thợ** |
| Tới giờ nhắc (khi có tin Zalo, T2) | Gửi tin nhắc cho lịch còn Đã hẹn; gửi được thì tự ghi "Đã nhắc {giờ}". Gửi lỗi / khách chưa có Zalo → để ở lọc Chưa nhắc |

## 4. Quy tắc chung cho mọi thao tác

- **Người khác vừa đổi lịch** (đã Khách đến, đã hủy…) → thao tác không ghi, báo "Lịch hẹn đã được cập nhật. Vui lòng tải lại." Một lịch chỉ sinh một đơn.
- **Lưu / tải không thành công** → giữ nguyên dữ liệu đang nhập và trạng thái cũ, báo "Chưa lưu được lịch hẹn. Vui lòng thử lại." / "Chưa tải được lịch hẹn. Vui lòng thử lại."
- **Đóng form khi chưa lưu** → hỏi "Thoát mà không lưu thay đổi?".
- Giờ tính theo **giờ hệ thống**, không theo giờ máy người dùng.
- Mọi thao tác trên lịch và thiết lập được ghi **nhật ký** (người làm, thời điểm).

## 5. Kiểm tra khi lưu

| Trường hợp | Thông báo | Lưu? |
|---|---|---|
| Thiếu tên khách, SĐT, ngày, giờ | Vui lòng nhập {tên trường}. | Không |
| SĐT sai định dạng | Số điện thoại chưa đúng định dạng. | Không |
| Giờ hẹn đã qua (tạo mới / đổi giờ) | Giờ hẹn phải sau thời điểm hiện tại. | Không |
| Tiền cọc âm / không phải số | Tiền cọc không hợp lệ. | Không |
| Thiết lập: trống thời gian | Vui lòng nhập thời gian cảnh báo. / Vui lòng nhập thời gian giữ lịch. | Không |
| Thiết lập: 0, số âm, số lẻ, quá 1440 | Thời gian phải từ 1 đến 1440 phút. | Không |
| Thiết lập: bỏ hết thợ | Vui lòng chọn ít nhất một thợ. | Không |
| Thợ bận giờ đó | Thợ {tên} bận {giờ}–{giờ}. | Có |
| Bán hàng: chọn nhân viên phục vụ đang có lịch hẹn | {Tên} có lịch hẹn {giờ}–{giờ} với {khách}. | Có |

## 6. Quy tắc nghiệp vụ

**Phạm vi, quyền, thiết lập, hiển thị**

| Mã | Quy tắc |
|---|---|
| BR-LH-01 | Chỉ loại hình Nail & Spa, luôn bật sẵn |
| BR-LH-25 | Không phân quyền riêng: mọi người dùng chi nhánh làm được mọi thao tác |
| BR-LH-13 | Thiết lập ngay trên màn Lịch hẹn: cảnh báo trước (60'), giữ lịch (15'), thợ hiện trên lịch (mọi nhân viên đang làm; nhân viên mới tự có, ngừng làm việc tự bỏ). Lưu chung theo chi nhánh |
| BR-LH-17 | Lịch và thợ theo chi nhánh đang đăng nhập |
| BR-LH-31 | Tên trạng thái hiển thị: Chưa có thợ · Đã hẹn · Đang làm · Xong · Đã hủy; nhãn Sắp đến (vàng) · Quá giờ (đỏ) · Không đến |
| BR-LH-32 | Bộ lọc nhanh 5 nút: Tất cả · Chưa có thợ · Quá giờ · Chưa nhắc · Đã hủy |
| BR-LH-33 | Màn lịch luôn có chú thích màu; các chỗ dễ hiểu nhầm (cọc, trùng thợ, chưa có thợ, thiết lập) có câu giải thích ngay tại chỗ |
| BR-LH-34 | Ngày chưa có lịch hiện hướng dẫn 3 bước + nút Đặt lịch |
| BR-LH-35 | Thiết lập lịch hẹn có lối tắt **+ Thêm nhân viên**: mở màn Nhân viên với pop-up Thêm nhân viên mở sẵn (thêm nhân viên theo đúng luồng Nhân viên hiện có, không làm form riêng). Thay đổi chưa lưu trong Thiết lập → hỏi "Thoát mà không lưu thay đổi?" trước khi chuyển. Màn Nhân viên mở từ lối tắt này có nút Quay lại Lịch hẹn |
| BR-LH-36 | Sửa lịch Đã hủy ngày cũ thành **Khách đã đến**: lịch chuyển Xong (ghi bổ sung), chỉ ghi nhận, không tạo / liên kết đơn, không đụng tiền, doanh thu, thuế, gói, hoa hồng |
| BR-LH-37 | Mọi lịch có mục **Lịch sử** trong xem nhanh, **thu gọn mặc định**: chỉ hiện một dòng "Sửa lần cuối {giờ} · {người làm} ▸", bấm mới mở toàn bộ. Ghi từ lúc tạo, chỉ các mốc cần truy vết: tạo lịch, đổi giờ / thợ / dịch vụ, Khách đến, hủy đơn, hủy lịch, tự ghi không đến, sửa kết quả, khôi phục (không ghi nhắc khách, thanh toán — đã hiện ở chỗ khác). Mỗi mốc: thời điểm · người làm (hoặc "Hệ thống") · việc đã làm. Mới nhất trên cùng; chỉ xem. Dữ liệu lấy từ Nhật ký hệ thống; phần hiển thị có thể dời T2 nếu thiếu công |
| BR-LH-30 | (Dự phòng) Nếu sau này cho đổi loại hình: rời Nail & Spa thì ẩn Lịch hẹn, giữ dữ liệu. Hiện chưa có chức năng đổi loại hình |

**Đặt lịch, nhắc khách**

| Mã | Quy tắc |
|---|---|
| BR-LH-02 | Bắt buộc: tên khách, SĐT, ngày giờ. Dịch vụ, thợ, kênh, cọc, ghi chú không bắt buộc |
| BR-LH-19 | Kênh đặt: Gọi điện (mặc định), Zalo, Facebook, Đến trực tiếp, Khác; nằm trong "Thêm thông tin" |
| BR-LH-04 | Mỗi dịch vụ một thợ chính; giờ từng dịch vụ tự xếp nối tiếp, hiện dạng chữ, bấm vào mới chỉnh |
| BR-LH-11 | Dịch vụ có trường Thời lượng (phút, mới), trống tính 60; chỉ để xếp lịch, không đổi giá |
| BR-LH-20 | Không đặt / đổi giờ về quá khứ; chỉ khôi phục lịch từ hôm nay |
| BR-LH-18 | Nhắc khách: nút Zalo trên xem nhanh (mở tab Zalo) thì tự đánh dấu đã nhắc; nhắc cách khác thì tích tay. Lưu giờ nhắc, hiện "Đã nhắc {giờ}". Tin Zalo (T2) gửi được thì tự ghi |
| BR-LH-24 | Đổi giờ hẹn thì bỏ dấu đã nhắc |

**Trùng lịch (chỉ cảnh báo, không chặn)**

| Mã | Quy tắc |
|---|---|
| BR-LH-03 | Cùng thợ, khoảng giờ dịch vụ chồng nhau (trừ lịch Đã hủy). Luôn tính theo giờ trên lịch, kể cả khách đến sớm / muộn |
| BR-LH-12 | Lịch hẹn và dòng bán của khách vào thẳng cùng tính giờ bận của thợ: dòng bán bận từ lúc thêm dòng + thời lượng dịch vụ. Cảnh báo cả khi xếp thợ ở lịch lẫn khi chọn nhân viên phục vụ ở Bán hàng (Web / Tablet khi có mạng) |
| BR-LH-21 | (Bỏ 02/01/2027) Không cảnh báo khách trùng lịch, không cảnh báo đặt quá lượt gói — chỉ giữ một loại cảnh báo thợ trùng giờ |

**Khách đến, đơn, tiền**

| Mã | Quy tắc |
|---|---|
| BR-LH-06 | Lịch không sinh đơn, không ghi doanh thu; đơn sinh khi bấm Khách đến |
| BR-LH-05 | Gói chọn ở lịch chỉ ghi nhớ; trừ lượt khi thanh toán |
| BR-LH-15 | Gói hết lượt / hết hạn lúc Khách đến → tính giá thường |
| BR-LH-14 | Cọc chỉ là thông tin: không phiếu thu, không tự trừ; hoàn / giữ cọc ngoài hệ thống |
| BR-LH-07 | Hoa hồng theo thợ trên đơn lúc thanh toán |
| BR-LH-22 | Lịch đã bị người khác đổi → không ghi thao tác; một lịch một đơn |
| BR-LH-23 | Đơn hoàn thành (kể cả ghi nợ) → lịch Xong; trả hàng / thay thế sau đó không đổi lịch |
| BR-LH-26 | Hủy đơn chưa thanh toán → lịch về trạng thái trước Khách đến |
| BR-LH-28 | Đơn từ Khách đến gộp được (lịch theo đơn sau gộp), không tách được |
| BR-LH-10 | Khách không đặt lịch vẫn bán bình thường |

**Hủy, không đến, tự động**

| Mã | Quy tắc |
|---|---|
| BR-LH-16 | Hủy lịch luôn có lý do, chọn sẵn: Khách không đến (lịch Quá giờ) / Khách báo hủy (còn lại) / Khác |
| BR-LH-09 | Đã hủy chỉ sửa được **kết quả và ghi chú** (không sửa giờ, thợ, dịch vụ); muốn đổi nội dung thì khôi phục (lịch từ hôm nay) rồi sửa. Sửa được cả lịch ngày cũ và lịch hệ thống tự ghi; ghi người sửa, thời điểm, kết quả trước đó |
| BR-LH-08 | Sắp đến / Quá giờ là nhãn theo giờ; trong ngày không tự hủy |
| BR-LH-27 | 0h hôm sau tự hủy lịch ngày cũ chưa xử lý, lý do Khách không đến (tự động); báo đầu màn + nhãn Không đến ⓘ. Cửa hàng sửa lại lý do được (BR-LH-09). Không đụng tiền, đơn, gói |

**Dữ liệu liên quan**

| Mã | Quy tắc |
|---|---|
| BR-LH-29 | Chặn xóa dịch vụ / khách còn lịch chưa xử lý; thông báo liệt kê từng lịch (mã, ngày giờ, khách, dịch vụ) có link mở đúng lịch đó; quá 5 lịch thì "và {n} lịch khác · Xem tất cả". Ngừng kinh doanh / ngừng hoạt động vẫn cho |

## 7. Ảnh hưởng

| Chức năng | Ảnh hưởng |
|---|---|
| Danh mục dịch vụ | Thêm trường Thời lượng (phút) trên màn thêm / sửa dịch vụ, không bắt buộc; Excel chưa thêm cột. Chặn xóa dịch vụ còn lịch (BR-LH-29) |
| Khách hàng | Tạo khách mới từ lịch theo SĐT. Chặn xóa khách còn lịch (BR-LH-29) |
| Bán hàng | Nút Lịch hẹn + số Sắp đến; đơn từ Khách đến mang sẵn khách, dịch vụ, thợ, gói, dòng thông tin cọc. Hủy đơn chưa thanh toán trả lịch về (BR-LH-26); gộp được, không tách (BR-LH-28). Cảnh báo trùng giờ khi chọn nhân viên phục vụ (BR-LH-12), offline không cảnh báo |
| Nhân viên | Nhận lối tắt từ Lịch hẹn: mở màn Nhân viên với pop-up Thêm nhân viên mở sẵn, có nút Quay lại Lịch hẹn (BR-LH-35). Ngừng làm việc / xóa nhân viên → lịch chưa xử lý về Chưa có thợ; nhân viên mới tự có dòng trên lịch |
| Liệu trình | Hiện gói còn lượt khi đặt lịch; trừ lượt vẫn theo thanh toán |
| Tính hoa hồng | Không đổi cách tính |
| Thiết lập in | Thêm mẫu Phiếu lịch hẹn, tạo sẵn cho mọi cửa hàng Nail & Spa hiện có |
| Nhật ký hệ thống | Ghi mọi thao tác lịch hẹn và thiết lập |
| Phân quyền | Không đổi (không thêm quyền) |
| Tiền, sổ quỹ, kết ca, công nợ, hóa đơn, thuế, báo cáo doanh thu, EasyBooks | Không đổi: lịch không sinh chứng từ, cọc không lập phiếu thu |
| Zalo OA – Gửi tin tự động | Sự kiện tạo / đổi lịch, mốc nhắc (T2) |
| Đặt bàn F&B | Không đổi |

## 8. Đã chốt (02/01/2027)

- Đặt bàn F&B đã chạy → dựng trên nghiệp vụ đó. Dịch vụ chưa có Thời lượng → thêm mới.
- Hủy đơn chưa thanh toán → lịch quay về (BR-LH-26). Thời gian cảnh báo / giữ lịch → Thiết lập trên màn lịch (BR-LH-13).
- 0h tự ghi không đến, có báo (BR-LH-27). Trùng giờ tính theo giờ trên lịch (BR-LH-03). Thiết lập lưu chung chi nhánh (BR-LH-13).
- Gộp được, không tách (BR-LH-28). Chặn xóa dịch vụ / khách còn lịch, báo kèm link (BR-LH-29). Không phân quyền (BR-LH-25).
- Gọn cho người dùng (tham khảo EasySalon, Salo): một nút Hủy lịch có lý do chọn sẵn; form chỉ bắt buộc khách + giờ, phần phụ thu gọn; xếp thợ một chạm; 5 nút lọc; một loại cảnh báo; tên trạng thái đời thường; chú thích màu + câu giải thích + hướng dẫn lần đầu; nút Zalo nhắc khách, lưu giờ nhắc.

- Bước chọn nhân viên phục vụ ở BR-LH-12 / FL-04b là FR-06 "Chọn nhân viên thực hiện khi bán hàng" của [SRS Tính hoa hồng](https://confluence-sds.softdreams.vn:8090/spaces/EP/pages/60555704) (đã đối chiếu 02/01/2027).
