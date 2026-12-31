---
feature: kho-mobile-app
title: SRS — Nghiệp vụ Kho (EasyPOS Mobile App)
nguon_goc: SRS-EasyPOS-review/SRS-EasyPOS-review/srs-kho-mobile-app.html (viết lại từ bản reverse-engineer mã nguồn sang SRS chuẩn công ty)
ngay_viet: 2026-12-31
status: draft
---

# SRS — Nghiệp vụ Kho (EasyPOS Mobile App)

## Lịch sử thay đổi

| Ngày | Người viết | Mô tả |
|---|---|---|
| 2026-12-31 | BA (viết lại tự động) | Viết lại từ tài liệu reverse-engineer mã nguồn (file path code, danh mục API) sang đúng form SRS chuẩn công ty (US/FR/BR, viết thuần nghiệp vụ); đồng thời đề xuất lại toàn bộ nội dung Toast/Popup theo bộ quy tắc đang áp dụng cho các tài liệu Toast/Popup Web (Kho, Sản phẩm, Bán hàng, Đơn hàng, Hóa đơn). Bỏ mục "Danh mục API" và "Điểm cần xác minh" (phụ lục kỹ thuật, không thuộc phạm vi SRS nghiệp vụ) — hai mục này vẫn còn nguyên trong tài liệu nguồn nếu Dev cần tra cứu lại. |

> **Ghi chú phạm vi:** tài liệu nguồn mô tả đúng hành vi app Mobile/Tablet (Flutter) đang chạy hiện tại. SRS này giữ nguyên nghiệp vụ đã mô tả, chỉ viết lại cách trình bày cho đúng chuẩn và đề xuất lại văn án Toast/Popup — không tự thêm bớt nghiệp vụ ngoài những gì tài liệu nguồn đã ghi nhận. Chỗ nào tài liệu nguồn chỉ ghi "suy từ mã, chưa chạy app để kiểm chứng" thì giữ gắn `[cần xác nhận]`.

## 1. Tổng quan

### 1.1 Mục đích

Đặc tả nghiệp vụ Kho hàng trên EasyPOS Mobile & Tablet: khai báo kho, lập phiếu nhập/xuất/chuyển kho, theo dõi tồn kho, công nợ nhà cung cấp, và các liên kết với Bán hàng, Báo cáo.

### 1.2 Luồng chính

```mermaid
flowchart TD
    A[Khai báo kho hàng] --> B[Lập phiếu Nhập / Xuất / Chuyển kho]
    B --> C[Chọn sản phẩm cho phiếu]
    C --> D[Kiểm tra dữ liệu & Thanh toán]
    D --> E[Phiếu kho được tạo — tồn kho, công nợ cập nhật]
    E --> F[Xem chi tiết, in PDF, theo dõi công nợ, xoá nếu cần]
    G[Bán hàng / Trả hàng / Huỷ đơn] --> E
    E --> H[Báo cáo tồn kho]
```

## 2. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích | FR phục vụ |
|---|---|---|---|---|
| US-01 | Thủ kho | Xem danh sách phiếu nhập, xuất, chuyển theo thời gian và trạng thái thanh toán | Theo dõi biến động hàng hoá | FR-02 |
| US-02 | Thủ kho | Tạo phiếu nhập kho có giá vốn, lô, IMEI, thuế, chiết khấu | Ghi nhận hàng mua vào đúng giá trị | FR-03, FR-06, FR-07 |
| US-03 | Thủ kho | Tạo phiếu xuất kho | Ghi nhận hàng ra ngoài bán hàng | FR-04, FR-06, FR-07 |
| US-04 | Quản lý cửa hàng | Chuyển hàng giữa các kho | Cân đối tồn giữa các điểm | FR-05 |
| US-05 | Thủ kho | Quét mã vạch và chọn nhanh sản phẩm | Lập phiếu nhanh, ít sai sót | FR-06 |
| US-06 | Kế toán | Thanh toán phiếu còn nợ và xem lịch sử thanh toán | Quản lý công nợ nhà cung cấp | FR-08 |
| US-07 | Thủ kho | Xem, chia sẻ PDF phiếu kho | Gửi chứng từ cho đối tác | FR-09 |
| US-08 | Quản lý cửa hàng | Sửa hoặc xoá phiếu nhập sai | Giữ tồn kho chính xác | FR-03, FR-04, FR-10 |
| US-09 | Chủ cửa hàng | Thêm, sửa, ngừng, xoá kho và chọn kho được bán trực tiếp | Tổ chức mạng lưới kho | FR-11, FR-12 |
| US-10 | Chủ cửa hàng | Xem báo cáo giá trị và số lượng tồn | Ra quyết định nhập hàng | FR-14 |
| US-11 | Chủ cửa hàng | Cấm hoặc cho phép xuất quá tồn | Kiểm soát bán âm kho | FR-15 |
| US-12 | Thu ngân | Được cảnh báo khi bán quá tồn và chỉ định lô khi huỷ đơn | Tồn kho phản ánh đúng thực tế | FR-15, FR-16 |

## 3. Danh sách chức năng

| FR-ID | Tên chức năng | Ghi chú |
|---|---|---|
| FR-01 | Điểm vào, phân quyền và điều kiện chung của Kho | Áp dụng nền cho FR-02 → FR-13 |
| FR-02 | Danh sách phiếu kho | |
| FR-03 | Tạo / sửa phiếu Nhập kho | |
| FR-04 | Tạo / sửa phiếu Xuất kho | |
| FR-05 | Tạo / sửa phiếu Chuyển kho | |
| FR-06 | Chọn sản phẩm cho phiếu kho | |
| FR-07 | Sửa dòng hàng: giá, số lượng, IMEI, lô, giảm giá, thuế, bật tồn kho | |
| FR-08 | Thanh toán phiếu kho và công nợ | |
| FR-09 | Chi tiết phiếu, lịch sử thanh toán, PDF | |
| FR-10 | Xoá phiếu kho | |
| FR-11 | Danh sách kho hàng | |
| FR-12 | Thêm / cập nhật / ngừng / xoá kho | |
| FR-13 | Chọn kho | |
| FR-14 | Báo cáo tồn kho | Hỗ trợ một phần (chưa có bộ lọc ngày/kho trên Mobile) |
| FR-15 | Cấu hình xuất quá tồn và kiểm tồn khi bán hàng | |
| FR-16 | Hoàn tồn khi huỷ đơn (phân bổ lô) | |
| FR-17 | Liên kết phiếu kho và tồn kho với module Sản phẩm | |

## 4. Chi tiết các chức năng

### 4.1 FR-01 — Điểm vào, phân quyền và điều kiện chung của Kho

#### 4.1.1 Phạm vi

Quy định chung áp dụng cho toàn bộ phân hệ Kho: cách mở chức năng, phân quyền theo thao tác, điều kiện online/offline, yêu cầu mở ca trước khi lập/sửa phiếu.

#### 4.1.2 Luồng xử lý

1. Người dùng mở chức năng "Kho hàng" từ Trang chủ hoặc tìm kiếm.
2. Hệ thống kiểm tra quyền truy cập theo từng nhóm nghiệp vụ (Nhập, Xuất, Chuyển kho, Quản lý kho) — tài khoản chỉ thấy tab tương ứng với nhóm mình có ít nhất một quyền.
3. Trước khi tạo phiếu mới hoặc bấm Sửa, hệ thống kiểm tra ca làm việc: nếu cửa hàng có bật quản lý ca và nhân viên chưa mở ca thì yêu cầu nhập tiền mở ca trước; huỷ thì dừng thao tác. Chủ cửa hàng, hoặc đang mất kết nối mạng, không bị yêu cầu mở ca. Xoá phiếu và Thanh toán phiếu không yêu cầu mở ca.

3a. Chức năng Kho yêu cầu kết nối mạng, trừ danh sách kho hàng (FR-11) và màn chọn kho (FR-13) có thể dùng dữ liệu đã tải trước đó khi mất mạng.

3b. Bấm thao tác không có quyền tương ứng → xem Toast/Popup STT1.

#### 4.1.3 Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc |
|---|---|
| BR-kho-01-001 | Không đủ quyền khi bấm một thao tác: hệ thống cảnh báo và dừng thao tác đó. |
| BR-kho-01-002 | Tên hiển thị của 3 loại phiếu (Nhập, Xuất, Chuyển kho) lấy theo tên đã cấu hình; chưa cấu hình thì dùng tên mặc định. |

#### 4.1.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|
| 1 | Bấm thao tác không có quyền tương ứng | "Bạn không có quyền truy cập chức năng này" | "Không có quyền truy cập chức năng này." (bỏ đại từ "Bạn" theo chuẩn giọng văn; **câu dùng chung toàn hệ thống — đổi thì cần đồng bộ ở mọi phân hệ, không chỉ riêng Kho**) |

---

### 4.2 FR-02 — Danh sách phiếu kho

#### 4.2.1 Bảng UI

| Trường | Loại control | Mặc định |
|---|---|---|
| Ô tìm kiếm | Text input, placeholder "Mã giao dịch, Tên khách hàng" | Rỗng |
| Khoảng ngày | Bộ chọn khoảng ngày | Tháng này |
| Trạng thái thanh toán | Bottom sheet chọn 1: Tất cả / Đã thanh toán hết / Còn ghi nợ | Tất cả |

#### 4.2.2 Luồng xử lý

1. Người dùng mở "Kho hàng", chọn tab Nhập kho / Xuất kho / Chuyển kho (chỉ hiện tab đang bật cấu hình và có quyền) hoặc tab Quản lý kho hàng.
2. Danh sách hiển thị thẻ phiếu: trạng thái thanh toán, số chứng từ, số lượng, tổng tiền, thời gian, đối tượng (nhà cung cấp/khách hàng tuỳ loại phiếu).
3. Người dùng bấm nút "+" để tạo phiếu mới.

3a. Công ty đã kết nối EasyBooks → xem Toast/Popup STT1, dừng tạo mới.
3b. Chưa kết nối EasyBooks → mở sheet chọn loại phiếu (Nhập/Xuất/Chuyển kho, ẩn Chuyển kho nếu chỉ có 1 kho) → kiểm tra quyền tạo của loại đã chọn → nếu công ty có nhiều hơn 1 kho, mở popup chọn kho; chưa chọn kho mà bấm Áp dụng → xem Toast/Popup STT2 → chọn xong, kiểm tra mở ca (FR-01) rồi chuyển sang chọn sản phẩm (FR-06).

Trên mỗi thẻ phiếu, menu "⋮" cho phép Thanh toán (chỉ khi còn nợ, xem FR-08) và Xoá (nếu loại chứng từ cho phép, xem FR-10).

#### 4.2.3 Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc |
|---|---|
| BR-kho-02-001 | Cả cấu hình Nhập kho và Xuất kho đều tắt thì màn Kho hàng để trống (vẫn có thể còn tab Chuyển kho/Quản lý kho). |
| BR-kho-02-002 | Khoá xuất nhập kho thuần (khi đã kết nối EasyBooks) chỉ chặn việc tạo phiếu mới, không ảnh hưởng xem/sửa phiếu cũ. |
| BR-kho-02-003 | Phiếu chỉ hiện nút Thanh toán khi còn nợ. |

#### 4.2.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|
| 1 | Bấm "+" khi cửa hàng đã kết nối EasyBooks | "Do đã kết nối với EasyBooks, các chức năng xuất nhập kho thuần hiện không thể sử dụng trên EasyPos." | Popup — Tiêu đề: "Thông báo". Nội dung: "Không thể tạo phiếu do **cửa hàng đã kết nối EasyBooks**. Vui lòng **quản lý xuất nhập kho trên EasyBooks**." Nút: "Đóng". |
| 2 | Popup chọn kho, bấm "Áp dụng" khi chưa chọn kho | "Vui lòng chọn kho" | **Inline FE** — báo lỗi ngay trong popup chọn kho (dưới danh sách kho), bỏ toast. |

---

### 4.3 FR-03 — Tạo / sửa phiếu Nhập kho

#### 4.3.1 Bảng UI

| Trường | Bắt buộc | Loại control | Ghi chú |
|---|---|---|---|
| Nhà cung cấp | Có | Chọn từ danh bạ nhà cung cấp | Mặc định nhà cung cấp mã NCC01 |
| Kho hàng | Không | Dropdown | Ẩn khi cửa hàng chỉ có 1 kho |
| Ghi chú | Không | Text input | |
| Ngày (nhãn "Từ ngày") | Không | Date picker | Tối đa là hôm nay |
| Danh sách sản phẩm | Có (≥1 dòng) | Bảng dòng hàng | Mỗi dòng: tên, đơn vị, kho, đơn giá × số lượng, lô (nếu có); nút sao chép dòng, nút xoá dòng |

#### 4.3.2 Công thức tính tiền

| Chỉ tiêu | Công thức |
|---|---|
| Thành tiền dòng | Thành tiền gốc của dòng (số lượng × đơn giá, hoặc tổng theo lô nếu có lô) trừ giảm giá dòng, không âm |
| Tạm tính | Tổng thành tiền các dòng |
| Tổng chiết khấu | Giảm giá cho cả phiếu — nhập theo tiền (tối đa bằng tổng tiền hàng) hoặc theo % (tối đa 100) |
| Chi phí phát sinh | Nhập tay |
| Tổng tiền trước thuế | Tạm tính − Tổng chiết khấu + Chi phí phát sinh |
| Tiền thuế | Tổng (thành tiền dòng × thuế suất dòng), tính trước khi trừ chiết khấu phiếu |
| Tổng cộng | Tổng tiền trước thuế + Tiền thuế |

Sửa phiếu nhập đã có tiền thuế lớn hơn 0 thì giữ nguyên tiền thuế đã lưu cho tới khi hệ thống tính lại lần kế tiếp.

#### 4.3.3 Luồng xử lý

1. Người dùng chọn nhà cung cấp, thêm sản phẩm (FR-06), chỉnh dòng hàng nếu cần (FR-07).
2. Bấm gửi phiếu: hệ thống kiểm tra lần lượt — nhà cung cấp, danh sách sản phẩm không rỗng, có ít nhất một dòng số lượng khác 0.
3. Đạt điều kiện → mở màn Thanh toán (FR-08). Xác nhận thanh toán mới thật sự tạo (hoặc cập nhật) phiếu.
4. Tạo/sửa thành công: phiếu được lưu, tồn kho và công nợ cập nhật.

2a. Đang sửa phiếu, đổi kho khi đã có sản phẩm trong danh sách → xem Toast/Popup STT5 (xác nhận), đồng ý thì xoá danh sách sản phẩm đã chọn.

3a. Chưa chọn nhà cung cấp → Toast/Popup STT1.
3b. Danh sách sản phẩm rỗng → Toast/Popup STT2.
3c. Tất cả dòng có số lượng bằng 0 → Toast/Popup STT3.
3d. Nhập chiết khấu/chi phí khi danh sách sản phẩm đang rỗng → Toast/Popup STT4.

Ràng buộc khi sửa theo nguồn gốc phiếu: phiếu tồn đầu chỉ sửa được (không thêm sản phẩm, không đổi kho), không xoá được; phiếu nhập kho thường sửa và xoá được; phiếu sinh ra khi sửa tồn sản phẩm (FR-17) chỉ xoá được, không sửa; phiếu sinh từ nghiệp vụ khác (ví dụ từ bán hàng) không sửa, không xoá.

#### 4.3.4 Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc |
|---|---|
| BR-kho-03-001 | Bắt buộc có nhà cung cấp, ít nhất 1 dòng sản phẩm và ít nhất 1 dòng có số lượng khác 0. |
| BR-kho-03-002 | Chỉ cho ghi nợ khi nhà cung cấp không phải nhà cung cấp mặc định (xem FR-08). |
| BR-kho-03-003 | Nếu nhà cung cấp còn nợ cũ và số tiền trả nợ cũ lớn hơn 0 thì khoản trả nợ cũ được ghi nhận kèm theo phiếu. |
| BR-kho-03-004 | Tạo/sửa phiếu nhập thành công làm cập nhật lại tồn kho dùng cho màn Bán hàng. |

#### 4.3.5 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|
| 1 | Chưa chọn nhà cung cấp | "Nhà cung cấp không được để trống" | **Inline FE** — báo lỗi dưới ô "Nhà cung cấp" khi bấm gửi phiếu, bỏ toast. |
| 2 | Danh sách sản phẩm rỗng | "Danh sách đơn hàng không được để trống" | "**Phiếu chưa có sản phẩm nào**. Vui lòng **thêm sản phẩm**." |
| 3 | Tất cả dòng có số lượng 0 | "Số lượng sản phẩm phải khác 0" | "Không thể lưu phiếu do **tất cả sản phẩm có số lượng bằng 0**. Vui lòng **nhập lại số lượng**." |
| 4 | Nhập chiết khấu/chi phí khi danh sách sản phẩm rỗng | "Danh sách sản phẩm trống" | "Vui lòng **thêm sản phẩm** trước khi nhập chiết khấu hoặc chi phí." |
| 5 | Đổi kho khi đã có sản phẩm trong danh sách | "Nếu chuyển kho, sản phẩm trong kho đang chọn sẽ không được lưu?" | Popup xác nhận — Tiêu đề: "Đổi kho". Nội dung: "Đổi kho sẽ **xoá danh sách sản phẩm đã chọn**." Nút: "Đổi kho" / "Huỷ". |
| 6 | Sau khi gọi tạo/sửa phiếu | *Thông báo lỗi nghiệp vụ do hệ thống trả về* | Giữ nguyên — thông báo động theo lỗi hệ thống trả về tại thời điểm gửi, không cố định trước được. |

---

### 4.4 FR-04 — Tạo / sửa phiếu Xuất kho

#### 4.4.1 Khác biệt so với phiếu Nhập kho

| Nội dung | Phiếu Xuất kho |
|---|---|
| Đối tượng | Nhãn trường vẫn là "Nhà cung cấp" trên form, nhưng hiển thị ở danh sách và chi tiết là "Khách hàng". Bắt buộc, mặc định đối tượng mặc định. |
| Đơn giá mặc định | Lấy theo giá vốn của sản phẩm |
| Chiết khấu dòng, thuế, chiết khấu phiếu, chi phí phát sinh | Không có trên phiếu xuất |
| Công nợ | Phiếu xuất không phát sinh công nợ |
| Giới hạn tồn kho | Giới hạn theo cấu hình "Cho phép xuất quá tồn" (xem FR-15) |

Sau khi kiểm tra hợp lệ, phiếu xuất cũng đi qua màn Thanh toán (FR-08) như phiếu nhập.

Ràng buộc khi sửa theo nguồn gốc phiếu: phiếu xuất kho thường sửa và xoá được; phiếu sinh ra khi sửa tồn sản phẩm chỉ xoá được, không sửa; phiếu sinh từ nghiệp vụ khác không sửa, không xoá.

#### 4.4.2 Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc |
|---|---|
| BR-kho-04-001 | Điều kiện bắt buộc giống phiếu nhập: có đối tượng, danh sách sản phẩm không rỗng, có dòng số lượng khác 0. |
| BR-kho-04-002 | Không cho xuất vượt tồn khi cửa hàng cấu hình "Không cho phép xuất quá tồn". |

#### 4.4.3 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|
| 1 | Chưa chọn đối tượng | "Nhà cung cấp không được để trống" | **Inline FE** — báo lỗi dưới ô đối tượng, bỏ toast (dùng chung quy tắc với FR-03 STT1). |
| 2 | Danh sách sản phẩm rỗng | "Danh sách đơn hàng không được để trống" | Dùng chung câu với FR-03 STT2. |
| 3 | Tất cả dòng có số lượng 0 | "Số lượng sản phẩm phải khác 0" | Dùng chung câu với FR-03 STT3. |
| 4 | Đổi kho khi đã có sản phẩm trong danh sách | "Nếu chuyển kho, sản phẩm trong kho đang chọn sẽ không được lưu?" | Dùng chung câu với FR-03 STT5. |
| 5 | Sau khi gọi tạo/sửa phiếu | *Thông báo lỗi nghiệp vụ do hệ thống trả về* | Giữ nguyên — thông báo động, như FR-03 STT6. |

---

### 4.5 FR-05 — Tạo / sửa phiếu Chuyển kho

#### 4.5.1 Bảng UI

| Trường | Bắt buộc | Ghi chú |
|---|---|---|
| Từ kho | Có | Danh sách loại trừ kho đã chọn ở "Đến kho" |
| Đến kho | Có | Danh sách loại trừ kho đã chọn ở "Từ kho" |
| Ghi chú, Ngày, Danh sách sản phẩm | Như phiếu Nhập kho | Không có trường đối tượng (nhà cung cấp/khách hàng) |

#### 4.5.2 Luồng xử lý

1. Người dùng chọn Từ kho, Đến kho, thêm sản phẩm.
2. Phiếu chuyển kho chỉ có "Tạm tính" và "Tổng cộng", không tính thuế, không chiết khấu.
3. Bấm gửi phiếu: hệ thống kiểm tra đã chọn Đến kho, danh sách sản phẩm không rỗng, có dòng số lượng khác 0, rồi gửi ngay — không qua màn Thanh toán, không cần xác nhận thêm.
4. Thành công: tồn kho của kho đi và kho đến đều cập nhật.

Trên màn chọn sản phẩm cho phiếu chuyển kho, sản phẩm có theo dõi tồn mà tồn kho nguồn đã hết → xem Toast/Popup STT4, không thêm được vào phiếu.

Phiếu chuyển kho luôn sửa và xoá được (nếu có quyền), không phụ thuộc nguồn gốc phiếu.

#### 4.5.3 Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc |
|---|---|
| BR-kho-05-001 | Bắt buộc có kho đến; danh sách sản phẩm và số lượng áp dụng quy tắc như phiếu nhập. |
| BR-kho-05-002 | Đơn giá trên dòng chuyển kho chỉ để xem, không sửa được. |
| BR-kho-05-003 | Áp dụng cùng giới hạn vượt tồn như phiếu xuất (xem FR-15). |

#### 4.5.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|
| 1 | Chưa chọn Đến kho | "Không được để trống kho luân chuyển" | **Inline FE** — báo lỗi dưới ô "Đến kho", bỏ toast. |
| 2 | Danh sách sản phẩm rỗng | "Danh sách đơn hàng không được để trống" | Dùng chung câu với FR-03 STT2. |
| 3 | Tất cả dòng có số lượng 0 | "Số lượng sản phẩm phải khác 0" | Dùng chung câu với FR-03 STT3. |
| 4 | Chạm sản phẩm theo dõi tồn đã hết hàng ở kho nguồn | "Số lượng sản phẩm không đủ để chuyển kho" | "Sản phẩm **không đủ tồn ở kho nguồn** để chuyển." (dùng chung với FR-06 STT1) |
| 5 | Đổi kho đi khi đã có sản phẩm trong danh sách | "Nếu chuyển kho, sản phẩm trong kho đang chọn sẽ không được lưu?" | Dùng chung câu với FR-03 STT5. |
| 6 | Sau khi gọi tạo/sửa phiếu | *Thông báo lỗi nghiệp vụ do hệ thống trả về* | Giữ nguyên — thông báo động, như FR-03 STT6. |

---

### 4.6 FR-06 — Chọn sản phẩm cho phiếu kho

#### 4.6.1 Bảng UI

| Thành phần | Mô tả |
|---|---|
| Ô tìm kiếm | Theo tên hoặc mã vạch; có nút quét mã vạch bằng camera (Tablet có thêm đầu đọc mã vạch rời) |
| Bộ lọc nhóm hàng | Chọn 1 nhóm, chỉ hiện khi cửa hàng bật quản lý nhóm sản phẩm |
| Nút "+" | Thêm sản phẩm mới (mở màn thêm sản phẩm) |

#### 4.6.2 Luồng xử lý

1. Danh sách hiển thị sản phẩm thuộc kho đã chọn: tên, số lượng còn lại (nếu theo dõi tồn), giá vốn, huy hiệu số lượng đã chọn.
2. Người dùng chạm sản phẩm → mở sheet dòng hàng (FR-07) để nhập số lượng, giá, lô, IMEI...; hoặc "Thêm thông tin tồn kho" nếu sản phẩm chưa theo dõi tồn.
3. Tìm bằng mã vạch tự mở sản phẩm khớp đầu tiên.
4. Mobile: chọn xong bấm "Tiếp tục" để sang form phiếu. Tablet: form phiếu luôn hiện song song; "Quay lại" đặt lại dữ liệu đã chọn mà không hỏi xác nhận.

2a. Danh sách sản phẩm rỗng → hiển thị "Không có sản phẩm nào".
2b. Chạm sản phẩm theo dõi tồn đã hết hàng (phiếu chuyển kho) → Toast/Popup STT1.

#### 4.6.2 Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc |
|---|---|
| BR-kho-06-001 | Đơn giá mặc định của cả 3 loại phiếu là giá vốn của sản phẩm. |
| BR-kho-06-002 | Danh sách sản phẩm hiển thị theo kho nguồn đang chọn trên phiếu. |

#### 4.6.3 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|
| 1 | Phiếu chuyển kho, chạm sản phẩm theo dõi tồn đã hết hàng | "Số lượng sản phẩm không đủ để chuyển kho" | "Sản phẩm **không đủ tồn ở kho nguồn** để chuyển." |

---

### 4.7 FR-07 — Sửa dòng hàng: giá, số lượng, IMEI, lô, giảm giá, thuế, bật tồn kho

#### 4.7.1 Bảng UI

| Trường | Áp dụng | Bắt buộc | Ghi chú |
|---|---|---|---|
| Bật tồn kho (công tắc) | Sản phẩm chưa theo dõi tồn, đơn vị chính | - | Khi bật, hiện thêm "Giá vốn" và "Số lượng" |
| Giá vốn | Khi bật tồn kho | Có | |
| Số lượng (tồn ban đầu) | Khi bật tồn kho | Có | |
| Đơn giá ("Giá nhập kho" / "Giá xuất kho") | Nhập, Xuất | - | Sửa được; phiếu chuyển kho chỉ xem. Mặc định giá vốn |
| Số lượng | Cả 3 loại phiếu | Có | Mặc định 1; hàng có lô hiển thị dạng "SL: n" theo lô đã chọn |
| Giảm giá (tiền hoặc %) | Chỉ phiếu nhập | - | % tối đa 100; tiền tối đa bằng thành tiền dòng. **Yêu cầu chọn lô trước nếu sản phẩm có lô** |
| Thuế suất | Chỉ phiếu nhập | - | Chọn từ danh sách thuế suất cấu hình sẵn. **Yêu cầu chọn lô trước nếu sản phẩm có lô** |
| Lô hàng | Sản phẩm có theo dõi lô | Có (nếu sản phẩm có lô) | Phiếu nhập được tạo lô mới; phiếu xuất/chuyển chọn từ lô đang tồn ở kho nguồn |
| IMEI/Serial | Sản phẩm theo dõi IMEI | Có (nếu sản phẩm theo IMEI) | Phiếu nhập nhập IMEI mới; phiếu xuất/chuyển chọn từ IMEI đang có ở kho nguồn |

Công thức dòng hàng: Thành tiền trước thuế = thành tiền dòng trừ giảm giá (không âm); Tiền thuế = Thành tiền trước thuế × thuế suất (thuế suất âm thì tính là 0); Tổng dòng = Thành tiền trước thuế + Tiền thuế.

#### 4.7.2 Luồng xử lý

1. Người dùng chạm sản phẩm để mở sheet dòng hàng.
2. Nhập số lượng, đơn giá (nếu sửa được); với sản phẩm có lô thì bấm "Thêm lô" để chọn hoặc tạo lô trước khi nhập số lượng, giảm giá, thuế.
3. Bấm "Xác nhận"/"Cập nhật" để lưu dòng hàng vào phiếu.

2a. Nhập giảm giá khi chưa chọn lô → Toast/Popup STT4.
2b. Chọn thuế suất khi chưa chọn lô → Toast/Popup STT5.
2c. Số lượng nhập vào vượt tồn kho/tồn lô khi cửa hàng không cho phép xuất quá tồn (phiếu xuất, chuyển) → Toast/Popup STT3 (lỗi, chặn lưu dòng) hoặc STT2 (cảnh báo, vẫn cho lưu — xem ghi chú bên dưới).
3a. Bấm "Cập nhật" mà sản phẩm có lô nhưng chưa chọn lô nào → Toast/Popup STT6.
3b. Bật tồn kho thành công → Toast/Popup STT1.

> Ghi chú: cảnh báo vượt tồn (STT2) chỉ hiển thị từ lần thứ hai số lượng chạm mức tồn tối đa trở đi — lần đầu hệ thống chỉ ghi nhận, không cảnh báo. `[cần xác nhận]` hành vi này có giữ nguyên hay cảnh báo ngay từ lần đầu để nhất quán với các màn khác.

#### 4.7.3 Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc |
|---|---|
| BR-kho-07-001 | Bật tồn kho chỉ áp dụng cho đơn vị tính chính của sản phẩm. |
| BR-kho-07-002 | Sản phẩm có theo dõi lô phải chọn lô trước khi nhập giảm giá hoặc thuế suất cho dòng hàng đó. |
| BR-kho-07-003 | Sản phẩm có theo dõi lô bắt buộc chọn lô mới thêm được vào phiếu. |

#### 4.7.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|
| 1 | Bật theo dõi tồn kho thành công | "Chỉnh sửa sản phẩm thành công!" | "**Bật theo dõi tồn kho** thành công." |
| 2 | Cảnh báo vượt tồn (từ lần thứ hai chạm mức tồn) | "Sản phẩm @name vượt quá số lượng tồn kho (Tồn kho: @amount)" | "Sản phẩm {0} **vượt quá tồn kho** (còn {1}). Vui lòng **kiểm tra lại số lượng**." |
| 3 | Số lượng lô vượt tồn lô khi không cho phép xuất quá tồn | "Số lượng không được lớn hơn tồn kho" | **Inline FE** — báo lỗi dưới ô Số lượng của dòng/lô, bỏ toast. |
| 4 | Nhập giảm giá khi chưa chọn lô | "Vui lòng chọn lô trước khi nhập giảm giá" | **Inline FE** — báo lỗi ngay tại ô Giảm giá, bỏ toast. |
| 5 | Chọn thuế suất khi chưa chọn lô | "Vui lòng chọn lô trước khi áp dụng thuế" | **Inline FE** — báo lỗi ngay tại ô Thuế suất, bỏ toast. |
| 6 | Bấm "Cập nhật" với hàng có lô chưa chọn lô | "Vui lòng chọn lô để thêm" | **Inline FE** — báo lỗi ngay khu vực chọn lô, bỏ toast. |

---

### 4.8 FR-08 — Thanh toán phiếu kho và công nợ

#### 4.8.1 Bảng UI

Dùng màn Thanh toán chung của hệ thống (không có trường riêng của Kho). Khi vào từ phiếu nhập, màn thanh toán hiện thêm "Tổng tiền trước thuế" và "Tiền thuế". Không hiển thị thu hồi nợ ngược, thanh toán thẻ, tích điểm trong luồng Kho.

#### 4.8.2 Luồng xử lý

**Thanh toán khi tạo/sửa phiếu:**
1. Phiếu hợp lệ (FR-03/04/05) mở màn Thanh toán.
2. Người dùng xác nhận thanh toán → phiếu được tạo/cập nhật.

1a. Đang sửa phiếu đã có lịch sử thanh toán → Toast/Popup STT1 (xác nhận), đồng ý thì lịch sử thanh toán cũ bị thay bằng thông tin mới.
2a. Ghi nợ cho nhà cung cấp mặc định → Toast/Popup STT2, chặn lưu.
2b. Ghi nợ cho khách lẻ (phiếu xuất) → Toast/Popup STT3, chặn lưu.

**Trả nợ phiếu đã có:**
1. Người dùng bấm "Thanh toán" ở phiếu còn nợ.
2. Hệ thống lấy số nợ còn lại, mở màn thanh toán với số tiền bằng đúng số nợ.
3. Xác nhận → ghi nhận thanh toán, tải lại chi tiết phiếu.

3a. Sau khi gọi trả nợ → Toast/Popup STT4.

#### 4.8.3 Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc |
|---|---|
| BR-kho-08-001 | Nút Thanh toán chỉ hiện khi phiếu còn nợ. |
| BR-kho-08-002 | Không cho ghi nợ với nhà cung cấp mặc định hoặc khách lẻ. |

#### 4.8.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|
| 1 | Xác nhận thanh toán khi đang sửa phiếu đã có lịch sử thanh toán | "Sau khi xác nhận, tất cả lịch sử thanh toán trước đó sẽ mất, hệ thống sẽ ghi nhận thông tin thanh toán mới." | Popup xác nhận — Tiêu đề: "Xác nhận". Nội dung: "Lưu thay đổi sẽ **xoá lịch sử thanh toán cũ** và ghi nhận lại từ đầu." Nút: "Xác nhận" / "Huỷ". |
| 2 | Ghi nợ với nhà cung cấp mặc định | "Nhà cung cấp mặc định không được phép ghi nợ" | "Không thể ghi nợ cho **nhà cung cấp mặc định**. Vui lòng **chọn nhà cung cấp khác** hoặc thanh toán đủ." |
| 3 | Ghi nợ với khách lẻ | "Khách lẻ không được ghi nợ. Vui lòng nhập đủ số tiền thanh toán." | "Không thể ghi nợ cho **khách lẻ**. Vui lòng **thanh toán đủ số tiền**." |
| 4 | Sau khi gọi trả nợ | *Thông báo lỗi nghiệp vụ do hệ thống trả về* | Giữ nguyên — thông báo động theo kết quả trả về. |

---

### 4.9 FR-09 — Chi tiết phiếu, lịch sử thanh toán, PDF

#### 4.9.1 Luồng xử lý

1. Người dùng chạm phiếu ở danh sách (FR-02) để xem chi tiết: đầu phiếu (số chứng từ, ngày giờ, đối tượng, kho, mô tả, ghi chú), danh sách sản phẩm, thông tin thanh toán, lịch sử thanh toán.
2. Bấm "Sửa" (nếu loại chứng từ cho phép) để mở lại form phiếu (FR-03/04/05) với dữ liệu đã có.
3. Bấm "Xem PDF" để tải và xem file PDF phiếu, có thể chia sẻ.
4. Bấm "Thanh toán" nếu phiếu còn nợ (FR-08).

3a. Tải PDF lỗi → Toast/Popup STT1, có nút "Thử lại".
2a. Bấm "Sửa" không có quyền → Toast/Popup STT2.

Lịch sử thanh toán tải lỗi thì không báo lỗi riêng, chỉ không hiển thị.

#### 4.9.2 Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc |
|---|---|
| BR-kho-09-001 | Sửa phiếu mở lại đúng màn chọn sản phẩm/form đã dùng để tạo phiếu, có sẵn dữ liệu phiếu. |

#### 4.9.3 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|
| 1 | Tải PDF lỗi | "Có lỗi xảy ra, vui lòng thử lại sau!" | "Không thể tải PDF. Vui lòng **thử lại**." |
| 2 | Bấm "Sửa" không có quyền | "Bạn không có quyền truy cập chức năng này" | Dùng chung câu với FR-01 STT1. |

---

### 4.10 FR-10 — Xoá phiếu kho

#### 4.10.1 Luồng xử lý

1. Người dùng bấm "Xoá" từ menu thẻ phiếu hoặc màn chi tiết (chỉ hiện khi loại chứng từ cho phép xoá và có quyền).
2. Phiếu có hàng theo lô nhưng chưa gắn nhóm lô cụ thể → mở màn phân bổ lô để chỉ định lô nhận lại hàng trước khi xoá.
3. Phiếu không cần phân bổ lô → xem Toast/Popup STT1 (xác nhận xoá).
4. Xác nhận → phiếu bị xoá, tồn kho được hoàn lại.

2a. Màn phân bổ lô, chưa phân bổ đủ cho mọi sản phẩm mà bấm Xác nhận → Toast/Popup STT2.
2b. Màn phân bổ lô, thêm lô khi đã đủ số lượng cần phân bổ → Toast/Popup STT3.
4a. Sau khi gọi xoá → Toast/Popup STT4.

#### 4.10.2 Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc |
|---|---|
| BR-kho-10-001 | Không xoá được phiếu tồn đầu và chứng từ sinh ra từ nghiệp vụ khác (ví dụ từ bán hàng). |

#### 4.10.3 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|
| 1 | Xoá phiếu không cần phân bổ lô | "Bạn có chắc chắn muốn xoá chứng từ này không?" | Popup xác nhận — Tiêu đề: "Xoá phiếu". Nội dung: "Xoá phiếu {số chứng từ}?" Nút: "Xoá" / "Huỷ". |
| 2 | Màn phân bổ lô, chưa phân bổ đủ cho mọi sản phẩm | "Vui lòng phân bổ lô hàng cho tất cả sản phẩm" | "**Chưa phân bổ đủ lô hàng** cho tất cả sản phẩm." (giữ nguyên ý, thêm in đậm) |
| 3 | Màn phân bổ lô, thêm lô khi đã đủ số lượng | "Đã phân bổ đủ số lượng tối đa. Không thể thêm lô." | "**Đã phân bổ đủ số lượng**, không thể thêm lô." (giữ nguyên ý, thêm in đậm) |
| 4 | Sau khi gọi xoá phiếu | *Thông báo lỗi nghiệp vụ do hệ thống trả về* | Giữ nguyên — thông báo động theo kết quả trả về. |

---

### 4.11 FR-11 — Danh sách kho hàng

#### 4.11.1 Bảng UI

| Thành phần | Mô tả |
|---|---|
| Ô tìm kiếm | "Tìm kiếm kho hàng" |
| Trạng thái hoạt động | Bottom sheet: Tất cả / Đang hoạt động / Ngừng hoạt động |

#### 4.11.2 Luồng xử lý

1. Danh sách hiển thị thẻ kho: mã kho, trạng thái, tên, số điện thoại, địa chỉ, số lượng sản phẩm, mô tả.
2. Chạm thẻ kho → mở form sửa kho (FR-12).
3. Dữ liệu còn hiệu lực hoặc đang mất mạng → hiển thị từ dữ liệu đã tải trước đó; kéo để làm mới tải lại từ máy chủ.

2a. Chạm kho khi không đủ quyền → Toast/Popup STT1.

#### 4.11.3 Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc |
|---|---|
| BR-kho-11-001 | Nút "+" trên tab Quản lý kho hàng mở form thêm kho mới. |

#### 4.11.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|
| 1 | Chạm kho khi không đủ quyền | "Bạn không có quyền truy cập chức năng này" | Dùng chung câu với FR-01 STT1. |

---

### 4.12 FR-12 — Thêm / cập nhật / ngừng / xoá kho

#### 4.12.1 Bảng UI

| Trường | Bắt buộc | Loại control | Ghi chú |
|---|---|---|---|
| Tên kho | Có | Text input | |
| Mã kho | Chỉ khi sửa | Text input | Không sửa được khi tạo mới (tự sinh) |
| Số điện thoại | Không | Text input | Bắt đầu bằng số 0, 10–20 chữ số |
| Địa chỉ | Không | Text input | |
| Mô tả | Không | Text input | |
| Bán trực tiếp (công tắc) | - | Switch | Mặc định bật — cho phép kho và sản phẩm trong kho hiển thị trên màn Bán hàng |

#### 4.12.2 Luồng xử lý

1. Người dùng nhập thông tin kho, bấm "Xác nhận" (khi sửa, nút bị khoá nếu chưa thay đổi gì).
2. Hệ thống kiểm tra Tên kho, Mã kho (khi sửa) không được để trống; Số điện thoại đúng định dạng nếu có nhập.
3. Lưu thành công → quay lại danh sách.

Từ menu "⋮" (không có ở kho mặc định): "Ngừng hoạt động"/"Hoạt động lại" thực hiện ngay không cần xác nhận; "Xoá" → Toast/Popup STT3.

2a. Bỏ trống trường bắt buộc → Toast/Popup STT1.
2b. Số điện thoại sai định dạng → Toast/Popup STT2.
3a. Sau khi tạo/sửa/ngừng/xoá → Toast/Popup STT4.

#### 4.12.3 Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc |
|---|---|
| BR-kho-12-001 | Kho mặc định không ngừng hoạt động và không xoá được. |
| BR-kho-12-002 | Kho tắt "Bán trực tiếp" không được đưa ra màn Bán hàng (xem FR-15). |

#### 4.12.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|
| 1 | Bỏ trống Tên kho hoặc Mã kho (khi sửa) | "{Tên trường} không được để trống!" | **Inline FE** — báo lỗi dưới ô tương ứng (Tên kho / Mã kho), bỏ toast. |
| 2 | Số điện thoại sai định dạng | "Số điện thoại phải bắt đầu bằng số 0 và có 10-20 chữ số" | **Inline FE** — báo lỗi dưới ô Số điện thoại, bỏ toast. |
| 3 | Bấm "Xoá" | "Bạn có chắc chắn muốn xoá kho @name?" | Popup xác nhận — Tiêu đề: "Xoá kho". Nội dung: "Xoá kho {0}?" Nút: "Xoá" / "Huỷ". |
| 4 | Sau khi tạo/sửa/ngừng/xoá kho | *Thông báo lỗi nghiệp vụ do hệ thống trả về* | Giữ nguyên — thông báo động theo kết quả trả về. |

---

### 4.13 FR-13 — Chọn kho

#### 4.13.1 Luồng xử lý

1. Mở từ các điểm chọn kho trên form phiếu (Kho hàng / Từ kho / Đến kho).
2. Người dùng tìm theo tên (không phân biệt dấu), chạm để chọn; chạm lại kho đang chọn để bỏ chọn.
3. Bấm "Xác nhận" để áp dụng; không chọn gì thì giữ nguyên lựa chọn trước đó.

Danh sách rỗng hiển thị "Không có dữ liệu"; khi mất mạng dùng dữ liệu đã tải trước đó, không có thì để trống.

#### 4.13.2 Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc |
|---|---|
| BR-kho-13-001 | Khi chọn kho cho phiếu chuyển kho, loại trừ kho đã chọn ở đầu còn lại (Từ kho/Đến kho không được trùng nhau). |

#### 4.13.3 Đề xuất Toast/Popup

Không có Toast/Popup riêng trong phạm vi chức năng này.

---

### 4.14 FR-14 — Báo cáo tồn kho

#### 4.14.1 Luồng xử lý

1. Người dùng mở tab "Tồn kho" trong Báo cáo.
2. Hệ thống hiển thị tổng giá trị kho, tổng số lượng tồn, và danh sách tồn theo từng sản phẩm (tên, mã, số lượng, giá trị); có thể tìm theo từ khoá.
3. Khoảng thời gian cố định là hôm nay; màn Mobile hiện chưa có bộ lọc theo ngày hoặc theo kho. `[cần xác nhận]` đây có phải thiết kế có chủ đích hay còn thiếu so với bản Web.

Khi mất mạng, màn báo cáo không tải dữ liệu.

#### 4.14.2 Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc |
|---|---|
| BR-kho-14-001 | Báo cáo chỉ để xem, không sửa được số liệu tồn từ đây. |

#### 4.14.3 Đề xuất Toast/Popup

Không có Toast/Popup riêng trong phạm vi chức năng này.

---

### 4.15 FR-15 — Cấu hình xuất quá tồn và kiểm tồn khi bán hàng

#### 4.15.1 Bảng UI

| Trường | Loại control | Mặc định |
|---|---|---|
| Cho phép xuất quá số lượng tồn | Chọn 1: Cho phép / Không cho phép | Không cho phép |

#### 4.15.2 Luồng xử lý

Cấu hình này ảnh hưởng tới phiếu xuất/chuyển kho (FR-04, FR-05, FR-07) và thao tác thêm hàng khi bán:

1. Khi cấu hình "Không cho phép" và sản phẩm có theo dõi tồn, hệ thống kiểm tra số lượng so với tồn kho trước khi cho thêm vào đơn/phiếu.
2. Vượt tồn → cảnh báo (Toast/Popup STT1); hàng theo lô vượt tồn lô → Toast/Popup STT2; sản phẩm theo lô nhưng chưa có lô nào → Toast/Popup STT3.
3. Nếu việc kiểm tra tồn gặp lỗi kỹ thuật, hệ thống không chặn bán (ưu tiên không làm gián đoạn bán hàng).

Màn bán hàng chỉ đưa ra các kho đã bật "Bán trực tiếp" (xem FR-12); có thể chọn kho riêng cho từng dòng hàng.

#### 4.15.3 Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc |
|---|---|
| BR-kho-15-001 | Cấu hình "Cho phép xuất quá tồn" áp dụng chung cho toàn cửa hàng. |

#### 4.15.4 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|
| 1 | Bán vượt tồn kho | "Sản phẩm {tên} xuất quá số lượng tồn({tồn} {đơn vị})" | "Sản phẩm {0} **vượt quá tồn kho** ({1} {2})." |
| 2 | Số lượng theo lô không đủ tồn | "@productName: Số lô @lotNo không đủ số lượng tồn kho." | "Sản phẩm {0}, lô {1} **không đủ tồn kho**." |
| 3 | Bán sản phẩm theo lô nhưng chưa có lô nào | "Sản phẩm chưa có lô hàng. Vui lòng nhập kho trước khi bán" | "Sản phẩm **chưa có lô hàng**. Vui lòng **nhập kho trước khi bán**." (giữ nguyên ý, thêm in đậm) |

---

### 4.16 FR-16 — Hoàn tồn khi huỷ đơn (phân bổ lô)

#### 4.16.1 Luồng xử lý

1. Người dùng huỷ đơn hàng có sản phẩm theo dõi lô.
2. Hệ thống bắt buộc mở màn phân bổ lô để chỉ định kho/lô nhận lại hàng trước khi xác nhận huỷ.
3. Phân bổ đủ cho tất cả sản phẩm → huỷ đơn thành công, tồn kho theo lô được hoàn lại.

2a. Chưa phân bổ đủ lô cho tất cả sản phẩm → Toast/Popup STT1.
2b. Thêm lô khi đã đủ số lượng cần phân bổ → Toast/Popup STT2.

> `[cần xác nhận]` luồng Trả hàng (khác với Huỷ đơn) hiện chưa thấy bước phân bổ lô tương tự trong tài liệu nguồn — cần Dev/QA xác nhận có chủ đích hay là thiếu sót.

#### 4.16.2 Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc |
|---|---|
| BR-kho-16-001 | Phải phân bổ đủ lô cho tất cả sản phẩm theo lô trong đơn mới huỷ được. |

#### 4.16.3 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|
| 1 | Chưa phân bổ lô đủ cho tất cả sản phẩm | "Vui lòng phân bổ lô hàng cho tất cả sản phẩm" | Dùng chung câu với FR-10 STT2. |
| 2 | Thêm lô khi đã đủ số lượng | "Đã phân bổ đủ số lượng tối đa. Không thể thêm lô." | Dùng chung câu với FR-10 STT3. |

---

### 4.17 FR-17 — Liên kết phiếu kho và tồn kho với module Sản phẩm

#### 4.17.1 Luồng xử lý

1. Người dùng sửa số lượng tồn ngay tại màn chi tiết sản phẩm.
2. Hệ thống tự sinh một phiếu kho tương ứng (nhập nếu tăng, xuất nếu giảm) — phiếu này xem và xoá được ở phân hệ Kho, nhưng không sửa được từ đó (muốn đổi số lượng phải thao tác lại từ chi tiết sản phẩm hoặc lập phiếu nhập/xuất mới).
3. Phiếu tồn đầu (khởi tạo số lượng ban đầu) xem được chi tiết theo id phiếu: sửa được, không xoá được.

#### 4.17.2 Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc |
|---|---|
| BR-kho-17-001 | Thay đổi số lượng tồn sau khi khởi tạo phải thực hiện qua phiếu nhập/xuất kho, không sửa trực tiếp số đã sinh. |

#### 4.17.3 Đề xuất Toast/Popup

| STT | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|
| 1 | Ghi chú tại chi tiết sản phẩm, nhắc đổi số lượng phải qua phiếu kho | "Vui lòng nhập/xuất kho để thay đổi số lượng" | Giữ nguyên — đã đủ rõ nghĩa và ngắn gọn (đây là ghi chú hướng dẫn, không phải lỗi). |

## 5. Luồng ảnh hưởng

| Thao tác | Ảnh hưởng tới |
|---|---|
| Tạo/sửa phiếu nhập | Tồn kho, giá trị kho, công nợ nhà cung cấp, cache tồn ở màn Bán hàng |
| Tạo/sửa phiếu xuất | Tồn kho, cache tồn ở màn Bán hàng |
| Chuyển kho | Tồn kho của kho đi và kho đến |
| Sửa phiếu đã thanh toán | Toàn bộ lịch sử thanh toán cũ bị thay bằng thông tin mới |
| Xoá phiếu | Hoàn tồn kho; hàng theo lô cần phân bổ lô trước khi xoá |
| Trả nợ phiếu | Công nợ, lịch sử thanh toán, trạng thái phiếu |
| Bật tồn kho cho sản phẩm | Sản phẩm bắt đầu bị kiểm tồn khi bán và khi xuất/chuyển kho |
| Ngừng/xoá kho, tắt "Bán trực tiếp" | Danh sách kho có thể chọn khi lập phiếu và khi bán hàng |
| Đổi cấu hình xuất quá tồn | Phiếu xuất, phiếu chuyển kho và thao tác thêm hàng khi bán |
| Sửa tồn tại chi tiết sản phẩm | Tự sinh phiếu kho tương ứng |
| Huỷ đơn có hàng theo lô | Tồn theo lô và kho được phân bổ lại |
| Cửa hàng kết nối EasyBooks | Không tạo được phiếu xuất/nhập kho thuần trên EasyPOS nữa |

## Câu hỏi còn mở

| Câu hỏi | Người trả lời |
|---|---|
| FR-14: Báo cáo tồn kho trên Mobile chưa có bộ lọc ngày/kho — có chủ đích hay cần bổ sung cho đồng bộ với bản Web? | PO |
| FR-16: Luồng Trả hàng có cần bước phân bổ lô giống luồng Huỷ đơn không? | PO/Dev |
| FR-07: Cảnh báo vượt tồn chỉ hiện từ lần chạm thứ hai — có nên cảnh báo ngay từ lần đầu để nhất quán với các màn khác? | PO |
