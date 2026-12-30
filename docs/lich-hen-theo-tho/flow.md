# Luồng nghiệp vụ — Đặt lịch hẹn theo thợ (Spa · Nail · Salon)

> Nguồn: `giai-phap-so-bo.md` (cùng thư mục), nghiệp vụ gốc [Đặt bàn trước – Web](https://confluence-sds.softdreams.vn:8090/spaces/EP/pages/50698265), UX `ux/EXPERIENCE.md`, mock `ux/mockups/lich-hen-theo-tho.html`.
> Phạm vi: loại hình Nail & Spa, Web · Tablet · Mobile. Điều gì không nêu thì giữ như Đặt bàn F&B.

## 1. Tổng quan

```mermaid
flowchart LR
  A[Khách gọi / nhắn / đến tiệm] --> B{Công tắc Lịch hẹn bật?}
  B -- Không --> Z[Bán hàng bình thường]
  B -- Có --> C[Tạo lịch hẹn]
  C --> D{Đã chọn thợ cho mọi dịch vụ?}
  D -- Chưa --> E[Chờ xếp thợ]
  D -- Rồi --> F[Đã đặt]
  E -- Xếp thợ --> F
  F -- Tới giờ cảnh báo --> F1([nhãn Sắp đến])
  F -- Quá giờ hẹn + thời gian giữ lịch --> F2([nhãn Quá giờ])
  F --> G[Khách đến → mở đơn Bán hàng]
  F1 --> G
  F2 --> G
  G --> H[Thanh toán: trừ lượt gói, trừ cọc, tính hoa hồng theo thợ]
  H --> I[Hoàn tất]
  E -- Hủy --> X[Đã hủy]
  F -- Hủy / khách không đến --> X
  X -- Khôi phục --> D
```

### Trạng thái lịch hẹn

| Trạng thái | Ý nghĩa | Thao tác được phép |
|---|---|---|
| Chờ xếp thợ | Có lịch, còn dịch vụ chưa có thợ | Sửa, Xếp thợ, Hủy |
| Đã đặt | Mọi dịch vụ đã có thợ | Sửa, Đổi thợ, Khách đến, In phiếu, Hủy |
| Đã đến | Đã bấm Khách đến, đơn bán hàng đã mở | Xem đơn |
| Hoàn tất | Đơn đã thanh toán | Xem đơn |
| Đã hủy | Hủy hoặc khách không đến | Khôi phục |

**Sắp đến** và **Quá giờ** là nhãn tính theo giờ trên lịch Đã đặt, không phải trạng thái riêng.

## 2. Luồng chi tiết

### FL-01 — Cấu hình Lịch hẹn

**Ai:** Quản lý cửa hàng · **Ở đâu:** Thiết lập chung › Bán hàng › Lịch hẹn (chỉ loại hình Nail & Spa)

1. Bật công tắc **Lịch hẹn**.
2. Nhập **Cảnh báo khách sắp đến trước** (mặc định 60 phút) và **Thời gian giữ lịch sau giờ hẹn** (mặc định 15 phút); đơn vị phút hoặc giờ.
3. Chọn **Thợ hiện trên lịch** (mặc định tất cả nhân viên chi nhánh).
4. Bấm **Cập nhật** → lưu, báo "Cập nhật cấu hình thành công."
   - Để trống thời gian → báo tại trường, không lưu.
   - Không chọn thợ nào → báo "Vui lòng chọn ít nhất một thợ.", không lưu.
5. Tắt công tắc → ẩn nút Lịch hẹn ở Bán hàng; lịch đã tạo giữ nguyên.

### FL-02 — Xem lịch

**Ai:** Thu ngân, lễ tân, thợ, quản lý · **Mở từ:** nút **Lịch hẹn** trên header Bán hàng (Desktop/Tablet), lối tắt Trang chủ (Mobile)

1. Mở màn Lịch hẹn, mặc định **hôm nay**.
   - Desktop/Tablet ngang: dạng **Lưới** (dòng = thợ, cột = giờ), cuộn tới giờ hiện tại; bên trái là **Lịch chờ xếp thợ**.
   - Tablet dọc, Mobile: dạng **Danh sách** theo giờ, nhóm "Chờ xếp thợ" ở đầu.
2. Lọc theo ngày, thợ, trạng thái; tìm theo tên khách, SĐT, mã lịch. Đổi Lưới ↔ Danh sách giữ nguyên bộ lọc.
3. Lịch Đã hủy chỉ hiện khi chọn lọc Đã hủy.
4. Bấm vào một lịch → xem nhanh (khách, SĐT, giờ, dịch vụ – thợ, cọc, ghi chú) kèm thao tác theo trạng thái (bảng mục 1).
5. Không có lịch → "Chưa có lịch hẹn trong ngày." + nút Đặt lịch. Không khớp bộ lọc → "Không tìm thấy lịch hẹn phù hợp."

### FL-03 — Tạo / sửa lịch hẹn

**Ai:** Thu ngân, lễ tân, quản lý (có quyền) · **Mở từ:** nút **Đặt lịch**, bấm ô trống trên lưới (điền sẵn giờ + thợ), hoặc **Sửa** trên một lịch

1. Chọn **khách hàng**: tìm theo tên/SĐT; chưa có thì nhập tên + SĐT để tạo khách mới. SĐT trùng khách có sẵn → tự gắn khách đó.
2. Chọn **ngày, giờ hẹn**.
3. Thêm **dịch vụ đặt trước** (không bắt buộc):
   - Chọn dịch vụ lẻ, hoặc dịch vụ trong **gói liệu trình còn lượt** của khách (hiện số lượt còn lại).
   - Chọn **thợ** cho từng dịch vụ (có thể bỏ trống).
4. **Thời lượng** tự cộng từ thời lượng các dịch vụ (dịch vụ chưa khai báo tính 60 phút; chưa có dịch vụ thì 60 phút); sửa tay được.
5. Nhập **tiền cọc, hình thức cọc**, **ghi chú** (không bắt buộc).
6. Hệ thống kiểm tra **trùng lịch thợ** mỗi khi đổi giờ, thời lượng, thợ:
   - Thợ đã có lịch chồng giờ (trừ lịch Đã hủy) → cảnh báo "Thợ {tên} đã có lịch {giờ}–{giờ}. Vẫn có thể lưu." **Không chặn.**
7. Bấm **Lưu** (hoặc **Lưu & In**):
   - Thiếu tên khách, SĐT, ngày giờ → báo tại trường, giữ dữ liệu, không lưu.
   - Hợp lệ → lưu lịch: mọi dịch vụ có thợ → **Đã đặt**; còn dịch vụ chưa có thợ hoặc chưa có dịch vụ nào → **Chờ xếp thợ**. Báo "Đã lưu lịch hẹn."
   - Lưu & In: lưu xong mới in; in lỗi → vẫn lưu, báo "Đã lưu lịch hẹn. Chưa in được phiếu."
8. Lịch mới hoặc đổi giờ/thợ → phát sinh sự kiện cho tin Zalo **Xác nhận lịch hẹn** (nếu cửa hàng bật hành động này, xem lộ trình T2).
9. Đóng form khi đã sửa mà chưa lưu → hỏi "Thoát mà không lưu thay đổi?".
10. Lịch **Đã đến, Hoàn tất, Đã hủy** không mở được form sửa.

### FL-04 — Xếp thợ / đổi thợ

1. Từ **Lịch chờ xếp thợ** (hoặc lịch Đã đặt cần đổi) bấm **Xếp thợ** / **Sửa** → mở form tại phần dịch vụ.
2. Chọn thợ cho từng dịch vụ; danh sách là **Thợ hiện trên lịch**, thợ đang có lịch chồng giờ vẫn chọn được, kèm ghi chú "Có lịch {giờ}–{giờ}".
3. Lưu → mọi dịch vụ có thợ thì chuyển **Đã đặt**, lịch lên dòng của từng thợ. Bỏ hết thợ → về **Chờ xếp thợ**.
4. Xếp thợ chỉ giữ chỗ, chưa phát sinh đơn, chưa ghi doanh thu.

### FL-05 — Khách đến

**Điều kiện:** lịch **Đã đặt** (kể cả đang Sắp đến / Quá giờ). Lịch Chờ xếp thợ phải xếp thợ trước.

1. Bấm **Khách đến** trên lịch.
2. Lịch chuyển **Đã đến**; mở màn **Bán hàng** với đơn mới có sẵn:
   - Khách hàng của lịch.
   - Từng dòng dịch vụ kèm **thợ thực hiện** (dùng để tính hoa hồng).
   - Dịch vụ thuộc gói liệu trình → chọn sẵn gói để trừ lượt.
   - Tiền cọc → hiện để trừ khi thanh toán.
3. Thu ngân thêm/bớt dịch vụ, đổi thợ như bán hàng bình thường.
4. **Thanh toán** → trừ lượt gói, trừ cọc, tính hoa hồng theo thợ trên đơn; lịch chuyển **Hoàn tất**.
5. Hủy đơn trước khi thanh toán → lịch giữ **Đã đến** (theo luồng hủy đơn hiện tại).

### FL-06 — Hủy lịch, khách không đến, khôi phục

1. **Hủy:** áp dụng cho Chờ xếp thợ, Đã đặt (kể cả Sắp đến / Quá giờ). Bấm **Hủy lịch** → xác nhận "Hủy lịch hẹn?" / "Lịch của {khách} lúc {giờ} sẽ chuyển sang Đã hủy." → **Đã hủy**, báo "Đã hủy lịch hẹn." Lịch rời lưới, không còn tính vào trùng lịch thợ. Có thể nhập lý do (ghi vào ghi chú).
2. **Khách không đến:** lịch hiện **Quá giờ** → nhân viên chọn **Khách đến** (khách tới muộn) hoặc **Hủy lịch**. Hệ thống không tự hủy.
3. **Khôi phục:** lọc Đã hủy → **Khôi phục** → về Đã đặt (đủ thợ) hoặc Chờ xếp thợ; kiểm tra lại trùng lịch như FL-03 bước 6. Báo "Đã khôi phục lịch hẹn."
4. Tiền cọc của lịch hủy: giữ thông tin trên lịch để tra cứu; hoàn cọc xử lý như Đặt bàn F&B.

### FL-07 — Tự động theo giờ

| Thời điểm | Hệ thống làm |
|---|---|
| Trước giờ hẹn = thời gian cảnh báo | Lịch Đã đặt hiện nhãn **Sắp đến**; badge số lịch sắp đến trên nút Lịch hẹn ở Bán hàng |
| Giờ hẹn + thời gian giữ lịch | Lịch Đã đặt chưa bấm Khách đến hiện nhãn **Quá giờ** |
| Thợ bị bỏ khỏi Thợ hiện trên lịch / nghỉ việc | Lịch chưa diễn ra của thợ đó: dịch vụ bỏ thợ, lịch về **Chờ xếp thợ** |
| Tới giờ nhắc (khi bật tin Zalo, T2) | Gửi tin nhắc lịch cho lịch còn Đã đặt; lịch Đã hủy / Đã đến không gửi |

## 3. Quy tắc nghiệp vụ

| Mã | Quy tắc |
|---|---|
| BR-LH-01 | Chỉ loại hình Nail & Spa; chỉ dùng khi công tắc Lịch hẹn bật. Tắt không mất dữ liệu |
| BR-LH-02 | Bắt buộc: tên khách, SĐT (đúng định dạng), ngày giờ hẹn, thời lượng > 0 |
| BR-LH-03 | Trùng lịch thợ = cùng thợ, khoảng [giờ hẹn, giờ hẹn + thời lượng dịch vụ] giao nhau, trừ lịch Đã hủy → **cảnh báo, không chặn** |
| BR-LH-04 | Một lịch nhiều dịch vụ, mỗi dịch vụ một thợ; lịch hiện trên dòng của từng thợ, cùng mã lịch |
| BR-LH-05 | Gói liệu trình chọn khi đặt lịch chỉ ghi nhớ, **không trừ lượt**; trừ lượt khi thanh toán đơn |
| BR-LH-06 | Lịch hẹn không phát sinh đơn, không ghi doanh thu; đơn phát sinh khi bấm Khách đến |
| BR-LH-07 | Hoa hồng tính theo thợ trên đơn lúc thanh toán; đổi thợ trên đơn thì hoa hồng theo thợ mới |
| BR-LH-08 | Sắp đến / Quá giờ là nhãn theo giờ, không lưu trạng thái; Quá giờ không tự hủy |
| BR-LH-09 | Đã hủy là trạng thái kết thúc, không sửa; chỉ Khôi phục |
| BR-LH-10 | Khách đến không có lịch: bán hàng bình thường, không bắt buộc tạo lịch |
| BR-LH-11 | Dịch vụ có trường Thời lượng (phút), không bắt buộc; trống tính 60 phút |

## 4. Ảnh hưởng

| Chức năng | Ảnh hưởng |
|---|---|
| Thiết lập chung › Bán hàng | Thêm nhóm Lịch hẹn (Nail & Spa) |
| Danh mục dịch vụ | Thêm trường Thời lượng (phút) |
| Khách hàng | Tạo khách mới từ lịch hẹn theo SĐT |
| Bán hàng | Nút Lịch hẹn + badge; đơn từ Khách đến mang sẵn khách, dịch vụ, thợ, gói, cọc |
| Liệu trình | Hiện gói còn lượt khi đặt lịch; trừ lượt vẫn theo thanh toán |
| Tính hoa hồng | Không đổi cách tính |
| Nhân viên | Nghỉ việc / bỏ khỏi lịch → lịch chưa diễn ra về Chờ xếp thợ |
| Zalo OA – Gửi tin tự động | Sự kiện tạo / đổi lịch, mốc nhắc trước giờ hẹn (làm ở T2) |
| Đặt bàn F&B | Không đổi |

## 5. Câu hỏi mở

- [ ] Đặt bàn F&B đã lên sản phẩm chưa? Chưa → làm chung cho F&B và Nail & Spa. (BA kiểm tra)
- [ ] Dịch vụ đã có trường Thời lượng chưa? (BA kiểm tra)
