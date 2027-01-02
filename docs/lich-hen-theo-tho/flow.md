# Luồng nghiệp vụ — Đặt lịch hẹn theo thợ (Spa · Nail · Salon)

> Nguồn: `giai-phap-so-bo.md` (cùng thư mục), nghiệp vụ gốc [Đặt bàn trước – Web](https://confluence-sds.softdreams.vn:8090/spaces/EP/pages/50698265), UX `ux/EXPERIENCE.md`, mock `ux/mockups/lich-hen-theo-tho.html`.
> Phạm vi: loại hình Nail & Spa, Web · Tablet · Mobile. Điều gì không nêu thì giữ như Đặt bàn F&B.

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
| Đã đến | Đã bấm Khách đến, đơn bán hàng đã mở | Xem đơn |
| Hoàn tất | Đơn đã thanh toán | Xem đơn |
| Đã hủy | Hủy, hoặc Khách không đến (lưu lý do kết thúc) | Khôi phục |

**Sắp đến** và **Quá giờ** là nhãn tính theo giờ trên lịch Đã đặt, không phải trạng thái riêng.

## 2. Luồng chi tiết

### FL-01 — Xem lịch

**Ai:** Thu ngân, lễ tân, thợ, quản lý (quyền Lịch hẹn › Xem) · **Mở từ:** nút **Lịch hẹn** trên header Bán hàng (Desktop/Tablet), lối tắt Trang chủ (Mobile). Luôn có sẵn cho loại hình Nail & Spa, không cần bật/tắt.

1. Mở màn Lịch hẹn của **chi nhánh đang đăng nhập**, mặc định **hôm nay**.
   - Desktop/Tablet ngang: dạng **Lưới** (dòng = thợ, cột = giờ), cuộn tới giờ hiện tại; bên trái là **Lịch chờ xếp thợ**.
   - Tablet dọc, Mobile: dạng **Danh sách** theo giờ, nhóm "Chờ xếp thợ" ở đầu.
2. Bấm biểu tượng **Thợ hiện trên lịch** (cạnh bộ lọc thợ) → tick chọn nhân viên muốn hiện làm dòng trên Lưới, mặc định tất cả nhân viên đang hoạt động của chi nhánh được tích sẵn → **Lưu**.
   - Bỏ hết tick → báo "Vui lòng chọn ít nhất một thợ.", không lưu.
3. Lọc theo ngày, thợ, trạng thái; tìm theo tên khách, SĐT, mã lịch. Đổi Lưới ↔ Danh sách giữ nguyên bộ lọc.
4. Lịch Đã hủy chỉ hiện khi chọn lọc Đã hủy. Lọc **Không đến** hiện riêng các lịch hủy với lý do Khách không đến; lịch này mang nhãn "Không đến" thay cho "Đã hủy".
5. Bấm vào một lịch → xem nhanh (khách, SĐT, giờ, dịch vụ – thợ, cọc, kênh đặt lịch, ghi chú) kèm thao tác theo trạng thái (bảng mục 1).
   - Lịch Chờ xếp thợ / Đã đặt có ô **Đã nhắc khách**: lễ tân gọi / nhắn nhắc xong thì tích, lịch hiện dấu đã nhắc; bỏ tích được. Lịch chưa nhắc lọc được bằng "Chưa nhắc".
6. Không có lịch → "Chưa có lịch hẹn trong ngày." + nút Đặt lịch. Không khớp bộ lọc → "Không tìm thấy lịch hẹn phù hợp."

### FL-02 — Tạo / sửa lịch hẹn

**Ai:** Thu ngân, lễ tân, quản lý (quyền Lịch hẹn › Tạo / sửa) · **Mở từ:** nút **Đặt lịch**, bấm ô trống trên lưới (điền sẵn giờ + thợ), hoặc **Sửa** trên một lịch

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

### FL-03 — Xếp thợ / đổi thợ

1. Từ **Lịch chờ xếp thợ** (hoặc lịch Đã đặt cần đổi) bấm **Xếp thợ** / **Sửa** → mở form tại phần dịch vụ.
2. Chọn thợ cho từng dịch vụ; danh sách là **Thợ hiện trên lịch**, thợ đang có lịch chồng giờ vẫn chọn được, kèm ghi chú "Có lịch {giờ}–{giờ}".
3. Lưu → mọi dịch vụ có thợ thì chuyển **Đã đặt**, lịch lên dòng của từng thợ. Bỏ hết thợ → về **Chờ xếp thợ**.
4. Xếp thợ chỉ giữ chỗ, chưa phát sinh đơn, chưa ghi doanh thu.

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
5. Hủy đơn trước khi thanh toán → lịch giữ **Đã đến** (theo luồng hủy đơn hiện tại).

### FL-05 — Hủy lịch, khách không đến, khôi phục

**Ai:** quyền Lịch hẹn › Hủy / khôi phục

1. **Hủy:** áp dụng cho Chờ xếp thợ, Đã đặt (kể cả Sắp đến / Quá giờ). Bấm **Hủy lịch** → xác nhận "Hủy lịch hẹn?" / "Lịch của {khách} lúc {giờ} sẽ chuyển sang Đã hủy." → **Đã hủy**, báo "Đã hủy lịch hẹn." Lịch rời lưới, không còn tính vào trùng lịch thợ. Có thể nhập lý do (ghi vào ghi chú).
2. **Khách không đến:** lịch hiện **Quá giờ** → nhân viên chọn **Khách đến** (khách tới muộn) hoặc **Khách không đến** → xác nhận "Ghi nhận khách không đến?" → **Đã hủy**, lý do kết thúc "Khách không đến", báo "Đã ghi nhận khách không đến." Hệ thống không tự hủy.
3. **Khôi phục:** lọc Đã hủy → **Khôi phục** → về Đã đặt (đủ thợ) hoặc Chờ xếp thợ; kiểm tra lại trùng lịch như FL-02 bước 6. Báo "Đã khôi phục lịch hẹn."
4. Tiền cọc của lịch hủy: giữ thông tin trên lịch để tra cứu; hộp xác nhận hủy nhắc số tiền cọc để đối chiếu; hoàn / giữ cọc xử lý ngoài hệ thống (như Đặt bàn F&B).

### FL-06 — Tự động theo giờ

| Thời điểm | Hệ thống làm |
|---|---|
| Trước giờ hẹn = thời gian cảnh báo | Lịch Đã đặt hiện nhãn **Sắp đến**; badge số lịch sắp đến trên nút Lịch hẹn ở Bán hàng |
| Giờ hẹn + thời gian giữ lịch | Lịch Đã đặt chưa bấm Khách đến hiện nhãn **Quá giờ** |
| Thợ bị bỏ khỏi Thợ hiện trên lịch / ngừng làm việc | Lịch chưa diễn ra của thợ đó: dịch vụ bỏ thợ, lịch về **Chờ xếp thợ** |
| Tới giờ nhắc (khi bật tin Zalo, T2) | Gửi tin nhắc lịch cho lịch còn Đã đặt; lịch Đã hủy / Đã đến không gửi |

> Thời gian cảnh báo / giữ lịch dùng ở bảng trên không còn có màn cấu hình riêng (xem câu hỏi mở mục 5) — sẽ cấu hình chung với tính năng nhắc/gửi tin (chat, lộ trình T2).

## 3. Quy tắc nghiệp vụ

| Mã | Quy tắc |
|---|---|
| BR-LH-01 | Chỉ loại hình Nail & Spa; mặc định bật sẵn cho mọi chi nhánh, không có công tắc bật/tắt riêng |
| BR-LH-02 | Bắt buộc: tên khách, SĐT (đúng định dạng), ngày giờ hẹn, thời lượng > 0 |
| BR-LH-03 | Trùng lịch thợ = cùng thợ, cùng chi nhánh, khoảng [giờ bắt đầu dịch vụ, giờ bắt đầu + thời lượng dịch vụ] giao nhau, trừ lịch Đã hủy → **cảnh báo, không chặn** |
| BR-LH-04 | Một lịch nhiều dịch vụ, mỗi dịch vụ một thợ chính; giờ bắt đầu mặc định nối tiếp theo thứ tự dòng, sửa tay được; mỗi thợ hiện trên dòng của mình đúng khoảng giờ dịch vụ, cùng mã lịch |
| BR-LH-05 | Gói liệu trình chọn khi đặt lịch chỉ ghi nhớ, **không trừ lượt**; trừ lượt khi thanh toán đơn |
| BR-LH-06 | Lịch hẹn không phát sinh đơn, không ghi doanh thu; đơn phát sinh khi bấm Khách đến |
| BR-LH-07 | Hoa hồng tính theo thợ trên đơn lúc thanh toán; đổi thợ trên đơn thì hoa hồng theo thợ mới |
| BR-LH-08 | Sắp đến / Quá giờ là nhãn theo giờ, không lưu trạng thái; Quá giờ không tự hủy |
| BR-LH-09 | Đã hủy là trạng thái kết thúc, không sửa; chỉ Khôi phục |
| BR-LH-10 | Khách đến không có lịch: bán hàng bình thường, không bắt buộc tạo lịch |
| BR-LH-11 | Dịch vụ có trường Thời lượng (phút), không bắt buộc; trống tính 60 phút; chỉ dùng xếp lịch, không đổi giá |
| BR-LH-12 | Trùng giờ nhân viên giữa Lịch hẹn và Bán hàng: khung giờ bận của 1 người = [giờ hẹn, giờ hẹn + thời lượng dịch vụ] (lịch hẹn, trừ Đã hủy) hoặc [giờ thêm dòng bán, giờ thêm dòng bán + thời lượng dịch vụ] (dòng bán không qua lịch hẹn, đơn chưa hủy/trả hết dòng đó). Hai khung giờ của cùng 1 người giao nhau — dù một bên là lịch hẹn, bên kia là dòng bán — đều **cảnh báo, không chặn**, cùng kiểu cảnh báo như BR-LH-03. Áp dụng cả khi xếp thợ cho lịch hẹn (FL-02/FL-03) lẫn khi chọn Nhân viên phục vụ trên dòng bán (màn Bán hàng, theo FR-06 Tính hoa hồng) |
| BR-LH-13 | Thợ hiện trên lịch chọn trực tiếp trên màn Xem lịch (FL-01), không qua màn cấu hình riêng; mặc định tất cả nhân viên đang hoạt động của chi nhánh |
| BR-LH-14 | Tiền cọc chỉ là thông tin trên lịch và đơn: không lập phiếu thu, không tự trừ vào đơn; hoàn / giữ cọc xử lý ngoài hệ thống |
| BR-LH-15 | Gói chọn khi đặt lịch mà lúc Khách đến đã hết lượt / hết hạn → vào đơn dạng dịch vụ lẻ, giá bán thường |
| BR-LH-16 | Kết thúc lịch không thành đơn lưu lý do: Hủy lịch hoặc Khách không đến |
| BR-LH-17 | Lịch và Thợ hiện trên lịch theo chi nhánh đang đăng nhập |
| BR-LH-18 | Đã nhắc khách là đánh dấu tay trên lịch Chờ xếp thợ / Đã đặt, không gửi tin; khi có tin Zalo nhắc lịch (T2) gửi thành công thì tự đánh dấu |
| BR-LH-19 | Kênh đặt lịch bắt buộc, danh sách cố định: Gọi điện, Zalo, Facebook, Đến trực tiếp, Khác; dùng cho báo cáo lịch hẹn |

## 4. Ảnh hưởng

| Chức năng | Ảnh hưởng |
|---|---|
| Danh mục dịch vụ | Thêm trường Thời lượng (phút), chỉ dùng xếp lịch; nhập / xuất Excel không thêm cột đợt này |
| Khách hàng | Tạo khách mới từ lịch hẹn theo SĐT |
| Bán hàng | Nút Lịch hẹn + badge; đơn từ Khách đến mang sẵn khách, dịch vụ, thợ, gói; cọc chỉ hiện thông tin |
| Phân quyền | Thêm nhóm quyền Lịch hẹn: Xem · Tạo / sửa · Hủy / khôi phục |
| Thiết lập in | Thêm mẫu in Phiếu lịch hẹn |
| Tiền, sổ quỹ, kết ca, công nợ | Không đổi: cọc không lập phiếu thu |
| Hóa đơn, thuế, báo cáo doanh thu, EasyBooks | Không đổi: lịch không sinh chứng từ |
| Liệu trình | Hiện gói còn lượt khi đặt lịch; trừ lượt vẫn theo thanh toán |
| Tính hoa hồng | Không đổi cách tính; chọn Nhân viên phục vụ trên dòng bán (FR-06) nay cảnh báo (không chặn) nếu nhân viên trùng giờ với 1 lịch hẹn khác của người đó (BR-LH-12) |
| Nhân viên | Ngừng làm việc / bỏ khỏi lịch → lịch chưa diễn ra về Chờ xếp thợ |
| Zalo OA – Gửi tin tự động | Sự kiện tạo / đổi lịch, mốc nhắc trước giờ hẹn (làm ở T2) |
| Đặt bàn F&B | Không đổi |

## 5. Câu hỏi mở

- [ ] Đặt bàn F&B đã lên sản phẩm chưa? Chưa → làm chung cho F&B và Nail & Spa. (BA kiểm tra)
- [ ] Dịch vụ đã có trường Thời lượng chưa? (BA kiểm tra)
- [ ] Đơn mở từ Khách đến bị hủy trước khi thanh toán: lịch giữ Đã đến hay cho mở lại? (dev xác nhận)
- [ ] Cảnh báo khách sắp đến trước / Thời gian giữ lịch sau giờ hẹn (FL-06) không còn màn cấu hình riêng — giá trị lấy từ đâu: cố định cứng 60/15 phút, hay đọc chung từ cấu hình trigger của tính năng chat (đang làm sau)? (PO quyết, chưa chốt)
