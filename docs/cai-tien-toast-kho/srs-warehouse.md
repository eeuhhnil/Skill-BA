---
title: Module Kho (Warehouse) — Danh mục Toast/Popup/Message lỗi
type: srs
feature: warehouse
status: draft
version: 1
created: 2026-12-05
updated: 2026-12-05
inputs: [warehouse-service source code, warehouse-model, easyposmodel]
confluence_page_id:
---

# Module Kho (Warehouse) — Danh mục Toast/Popup/Message lỗi

## Lịch sử thay đổi tài liệu

| Ngày thay đổi | Vị trí thay đổi | Người viết | Mô tả thay đổi |
| :---- | :---- | :---- | :---- |
| 05/12/2026 | Toàn bộ | BA (AI-assisted) | Tạo mới — trích xuất từ source code `warehouse-service`, `warehouse-model`, `easyposmodel` toàn bộ toast/popup/message lỗi phục vụ cải tiến UX màn bán hàng |

## Tài liệu liên quan

| Tên tài liệu | Nguồn/Link |
| :---- | :---- |
| Source code warehouse-service | `C:/Projects/warehouse-service` |
| Source code warehouse-model | `C:/Projects/warehouse-model` |
| Source code easyposmodel (shared) | `C:/Projects/easyposmodel` |
| SRS Nghiệp vụ Bán hàng (tài liệu mẫu) | `C:\Users\ADMIN\Downloads\srs.md` |

**Lưu ý:** Tài liệu này trích xuất trực tiếp từ code backend. Các message tiếng Việt lấy từ file `messages_vi.properties` và error code enum. Một số message có placeholder `{0}`, `{1}` — khi hiển thị sẽ được thay bằng giá trị thực (tên sản phẩm, mã kho, số lô…).

## 1. Tổng Quan

### 1.1 Mục đích

Liệt kê **đầy đủ mọi toast, popup, message lỗi/cảnh báo/thông báo** phát sinh trong module Kho (Warehouse) của EasyPOS, bao gồm: quản lý kho, phiếu nhập/xuất kho, chuyển kho, kiểm kê, quản lý lô hàng, serial/IMEI, tính giá vốn, và import Excel/XML. Mục đích phục vụ:
- Cải tiến UX màn bán hàng: đảm bảo thông báo lỗi rõ ràng, hướng dẫn người dùng sửa đúng chỗ
- Kiểm thử: CSKH/Test tra cứu nguyên văn toast khi người dùng phản ánh
- Dev: đối chiếu mã lỗi khi sửa hoặc bổ sung chức năng

### 1.2 Đối tượng sử dụng

| Role | Mô tả |
| :---- | :---- |
| Thu ngân / Nhân viên bán hàng | Người thao tác trên màn bán hàng, gặp lỗi liên quan tồn kho, lô hàng, serial |
| Nhân viên kho | Người trực tiếp thao tác nhập/xuất kho, kiểm kê, chuyển kho |
| Quản lý cửa hàng | Phân quyền, cấu hình kho, bật theo dõi tồn kho |
| CSKH / Test | Tra cứu toast lỗi khi người dùng phản ánh |
| Dev | Đối chiếu mã lỗi, điều kiện nghiệp vụ |

### 1.3 Phạm vi áp dụng

Áp dụng cho toàn bộ nghiệp vụ kho trong hệ thống EasyPOS:
* Quản lý danh mục kho (thêm, sửa, xoá, import)
* Phiếu nhập kho, xuất kho, chuyển kho
* Kiểm kê kho (tạo nháp, cân bằng, in phiếu)
* Quản lý lô hàng (thêm, sửa, xoá lô)
* Bật theo dõi tồn kho cho sản phẩm
* Tính giá vốn bình quân cuối kỳ (COGS)
* Import phiếu từ Excel/XML
* Ghép kho EasyBooks
* Quản lý Serial/IMEI trong kho

Nền tảng: Web. **[ASSUMPTION — chưa xác nhận khác biệt trên Mobile app]**

### 1.4 Tổng quan luồng nghiệp vụ

```mermaid
flowchart TD
    A[Quản lý kho - FR-01] --> B[Nhập kho - FR-02]
    A --> C[Xuất kho - FR-03]
    A --> D[Chuyển kho - FR-04]
    B --> E[Import Excel/XML - FR-06/FR-07]
    B --> F[Quản lý lô hàng - FR-09]
    C --> F
    D --> F
    A --> G[Kiểm kê kho - FR-08]
    G -->|Cân bằng| B2[Sinh phiếu nhập/xuất tự động]
    A --> H[Tính giá vốn - FR-11]
    A --> I[Bật theo dõi tồn - FR-10]
    A --> J[Quản lý Serial/IMEI - FR-13]
    A --> K[Ghép kho EasyBooks - FR-12]
```

## 2. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích |
| :---- | :---- | :---- | :---- |
| US-01 | Nhân viên kho | Khi nhập/xuất kho bị lỗi, thấy thông báo nói rõ sản phẩm nào, lô nào, kho nào bị vấn đề | Tự sửa được ngay mà không phải hỏi CSKH |
| US-02 | Thu ngân | Khi bán hàng bị chặn vì hết tồn hoặc lô hết hạn, thông báo chỉ đúng sản phẩm cần xử lý | Không phải đoán sản phẩm nào gây lỗi |
| US-03 | Nhân viên kho | Import Excel/XML phiếu kho mà gặp lỗi, thấy dòng nào sai và sai cái gì | Sửa file rồi import lại thay vì nhập tay |
| US-04 | Quản lý | Kiểm kê kho, cân bằng mà gặp xung đột dữ liệu, hệ thống nói rõ nguyên nhân | Quyết định thử lại hay huỷ kiểm kê |
| US-05 | CSKH / Test | Tra cứu đúng nguyên văn toast và điều kiện phát sinh khi người dùng phản ánh lỗi kho | Xác định nhanh nguyên nhân |

## 3. Danh sách các chức năng

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng | Độ ưu tiên |
| :---- | :---- | :---- | :---- | :---- | :---- |
| FR-01 | Quản lý, NV kho | Quản lý kho | Quản lý danh mục kho | CRUD kho hàng: thêm, sửa, xoá, import từ Excel | P1 |
| FR-02 | NV kho | Phiếu nhập kho | Tạo/sửa phiếu nhập kho | Tạo mới hoặc cập nhật phiếu nhập kho (mua hàng, trả hàng, khởi tạo, sản xuất…) | P1 |
| FR-03 | NV kho | Phiếu xuất kho | Tạo/sửa phiếu xuất kho | Tạo mới hoặc cập nhật phiếu xuất kho (bán hàng, huỷ hàng, xuất thuần…) | P1 |
| FR-04 | NV kho | Chuyển kho | Tạo/sửa phiếu chuyển kho | Luân chuyển hàng hoá giữa các kho | P2 |
| FR-05 | NV kho, Quản lý | Danh sách phiếu kho | Xoá phiếu nhập/xuất/chuyển kho | Xoá phiếu kho, kèm hoàn tác tồn kho | P2 |
| FR-06 | NV kho | Import Excel | Import phiếu nhập/xuất kho từ Excel | Validate file Excel rồi lưu phiếu hàng loạt | P2 |
| FR-07 | NV kho | Import XML | Import phiếu nhập kho từ XML hoá đơn | Đọc XML hoá đơn thành phiếu nhập kho | P3 |
| FR-08 | NV kho, Quản lý | Kiểm kê kho | Kiểm kê kho | Tạo nháp, chuẩn bị dòng sản phẩm, cân bằng kho, in phiếu kiểm kê | P2 |
| FR-09 | NV kho | Quản lý lô hàng | Quản lý lô hàng | CRUD lô: thêm, sửa, xoá, xem chi tiết tồn theo lô | P1 |
| FR-10 | Quản lý | Cài đặt sản phẩm | Bật theo dõi tồn kho | Bật tính năng theo dõi tồn kho cho sản phẩm chưa bật | P2 |
| FR-11 | Quản lý | Báo cáo kho | Tính giá vốn (COGS) | Tính giá vốn bình quân cuối kỳ cho sản phẩm | P3 |
| FR-12 | Quản lý | Tích hợp EasyBooks | Ghép kho EasyBooks | Ghép kho EasyPOS với kho EasyBooks cho đồng bộ | P3 |
| FR-13 | NV kho | Phiếu kho | Quản lý Serial/IMEI trong kho | Nhập, kiểm tra, validate serial/IMEI khi nhập/xuất kho | P2 |
| FR-14 | Quản lý | Cài đặt sản phẩm | Đổi ngày khởi tạo kho | Thay đổi ngày phiếu khởi tạo kho của sản phẩm | P3 |

| Priority | Ý nghĩa |
| :---- | :---- |
| P1 | Bắt buộc, ảnh hưởng trực tiếp đến nghiệp vụ chính |
| P2 | Quan trọng nhưng có thể triển khai sau P1 |
| P3 | Có thể thực hiện ở phase sau |

## 4. Chi tiết các chức năng

---

### 4.1. FR-01 – Quản lý danh mục kho

#### 4.1.1. Danh mục đầy đủ Toast/Popup — FR-01

| STT | Thao tác | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Thêm kho | Lỗi | Id công ty rỗng | "Id công ty không được bỏ trống" | Chặn, không tạo kho |
| 2 | Thêm kho | Lỗi | Tên kho để trống | "Tên kho hàng trống" | Chặn, không tạo kho |
| 3 | Thêm kho | Lỗi | Mã kho đã tồn tại trong công ty | "Mã kho đã tồn tại" | Chặn, không tạo kho |
| 4 | Thêm kho | Lỗi | Tên kho đã tồn tại trong công ty | "Tên kho hàng đã tồn tại" | Chặn, không tạo kho |
| 5 | Thêm kho | Thành công | Tạo kho thành công | "Tạo mới thành công!" | Kho được tạo |
| 6 | Sửa kho | Lỗi | Kho không tồn tại | "Kho hàng không tồn tại" | Chặn, không lưu |
| 7 | Sửa kho | Lỗi | Mã kho mới trùng kho khác | "Mã kho đã tồn tại" | Chặn, không lưu |
| 8 | Sửa kho | Lỗi | Tên kho mới trùng kho khác | "Tên kho hàng đã tồn tại" | Chặn, không lưu |
| 9 | Sửa kho | Lỗi | Cập nhật trạng thái/bán trực tiếp cho kho mặc định | "Kho mặc định không được cập nhật trạng thái hoặc bán trực tiếp" | Chặn, không lưu |
| 10 | Sửa kho | Lỗi | Ngừng hoạt động kho đang có đơn hàng chưa xử lý | "Kho {0} có đơn hàng chưa xử lý. Vui lòng cập nhật hoặc huỷ đơn hàng trước khi ngừng hoạt động kho" | Chặn, không lưu |
| 11 | Sửa kho | Thành công | Cập nhật kho thành công | "Cập nhật thành công!" | Kho được cập nhật |
| 12 | Xoá kho | Lỗi | Xoá kho mặc định | "Kho mặc định không được xoá" | Chặn, không xoá |
| 13 | Xoá kho | Lỗi | Kho còn sản phẩm tồn kho | "Kho hàng có sản phẩm còn tồn kho" | Chặn, không xoá |
| 14 | Xoá kho | Lỗi | Kho đã phát sinh chứng từ nhập/xuất | "Kho hàng đã phát sinh chứng từ" | Chặn, không xoá |
| 15 | Import kho | Lỗi | Danh sách import rỗng | "Danh sách kho hàng trống" | Chặn, không import |
| 16 | Import kho | Lỗi | File import không đúng định dạng | "File import không hợp lệ" | Chặn, không import |
| 17 | Import kho | Lỗi | Không có kho hợp lệ trong file | "Không có kho hàng hợp lệ" | Chặn, không import |
| 18 | Import kho | Lỗi (dòng) | Tên kho để trống | "Tên kho không được để trống" | Đánh dấu dòng lỗi |
| 19 | Import kho | Lỗi (dòng) | Trùng tên kho trong file | "Trùng tên kho hàng" | Đánh dấu dòng lỗi |
| 20 | Import kho | Lỗi (dòng) | Mã kho trống khi cập nhật | "Mã kho không được để trống khi cập nhật kho hàng" | Đánh dấu dòng lỗi |
| 21 | Import kho | Lỗi (dòng) | Trùng mã kho trong file | "Trùng mã kho hàng" | Đánh dấu dòng lỗi |
| 22 | Import kho | Lỗi (dòng) | Số điện thoại sai định dạng | "Số điện thoại không hợp lệ" | Đánh dấu dòng lỗi |
| 23 | Import kho | Lỗi (dòng) | Mã kho không tồn tại (cập nhật) | "Không tìm thấy mã kho hàng" | Đánh dấu dòng lỗi |
| 24 | Import kho | Lỗi (dòng) | Cập nhật trạng thái kho mặc định | "Không thể thay đổi trạng thái hoặc ẩn bán trực tiếp kho mặc định" | Đánh dấu dòng lỗi |
| 25 | Import kho | Lỗi (dòng) | Tên kho đã tồn tại trong hệ thống | "Tên kho hàng đã tồn tại" | Đánh dấu dòng lỗi |
| 26 | Import kho | Lỗi (dòng) | Mã kho đã tồn tại trong hệ thống | "Mã kho hàng đã tồn tại" | Đánh dấu dòng lỗi |
| 27 | Import kho | Thành công | Import danh sách kho thành công | "Nhập danh sách kho hàng thành công" | Kho được tạo/cập nhật |
| 28 | Import kho | Thành công | Validate file thành công | "Kiểm tra danh sách kho hàng thành công" | Cho phép bước lưu |
| 29 | Chung | Lỗi | Lỗi hệ thống bất kỳ | "Lỗi hệ thống" | Chặn thao tác |
| 30 | Chung | Lỗi | Phiên đăng nhập hết hạn | "Phiên đăng nhập đã hết hạn" | Chuyển về đăng nhập |
| 31 | Chung | Lỗi | Công ty không tồn tại | "Công ty không tồn tại" | Chặn thao tác |
| 32 | Chung | Lỗi | Công ty không khớp người dùng đang đăng nhập | "Công ty không khớp với công ty của người dùng đang đăng nhập" | Chặn thao tác |

---

### 4.2. FR-02 – Tạo/sửa phiếu nhập kho

#### 4.2.1. Danh mục đầy đủ Toast/Popup — FR-02

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | Loại chứng từ để trống | "Loại giao dịch không để trống" | Chặn, không tạo phiếu |
| 2 | Lỗi | Loại chứng từ không hợp lệ (không phải 1=nhập hoặc 2=xuất) | "Loại giao dịch không hợp lệ" | Chặn, không tạo phiếu |
| 3 | Lỗi | Loại chứng từ không được hỗ trợ | "Loại chứng từ chỉ nhận 1 (nhập kho) hoặc 2 (xuất kho)" | Chặn, không tạo phiếu |
| 4 | Lỗi | Chưa chọn kho và công ty chưa có kho mặc định | "Không xác định được kho của chứng từ nhập/xuất: chưa chọn kho và công ty chưa có kho mặc định" | Chặn, không tạo phiếu |
| 5 | Lỗi | Kho không tồn tại trong công ty | "Không tìm thấy kho có id={0} trong công ty" | Chặn, không tạo phiếu |
| 6 | Lỗi | Số chứng từ không hợp lệ (tạo mới phải được cấp số, cập nhật giữ nguyên) | "Số chứng từ nhập/xuất kho không hợp lệ: chứng từ mới phải được cấp số, chứng từ cập nhật giữ nguyên số đã phát hành" | Chặn, không tạo phiếu |
| 7 | Lỗi | Mã chứng từ không hợp lệ | "Chứng từ nhập/xuất kho không hợp lệ" | Chặn, không tạo phiếu |
| 8 | Lỗi | Id chứng từ để trống (khi cập nhật) | "Id chứng từ không để trống" | Chặn, không lưu |
| 9 | Lỗi | Phiếu nhập kho có nợ — không cho sửa | "Phiếu nhập kho có nợ không cho phép chỉnh sửa" | Chặn, không lưu |
| 10 | Lỗi | Thiếu dữ liệu phiếu nguồn | "Thiếu dữ liệu phiếu nguồn để lập chứng từ nhập/xuất kho" | Chặn, không tạo phiếu |
| 11 | Lỗi | Thời gian để trống | "Thời gian không để trống" | Chặn, không tạo phiếu |
| 12 | Lỗi | Thời gian không hợp lệ | "Thời gian không hợp lệ" | Chặn, không tạo phiếu |
| 13 | Lỗi | Tổng tiền hàng để trống | "Tổng tiền hàng không để trống" | Chặn, không tạo phiếu |
| 14 | Lỗi | Tổng tiền chiết khấu để trống | "Tổng tiền chiết khấu không để trống" | Chặn, không tạo phiếu |
| 15 | Lỗi | Tổng tiền chi phí phát sinh để trống | "Tổng tiền chi phí phát sinh không để trống" | Chặn, không tạo phiếu |
| 16 | Lỗi | Tổng tiền thanh toán để trống | "Tổng tiền thanh toán không để trống" | Chặn, không tạo phiếu |
| 17 | Lỗi | Tổng tiền thanh toán không hợp lệ | "Tổng tiền thanh toán không hợp lệ" | Chặn, không tạo phiếu |
| 18 | Lỗi | Số tiền đã trả để trống | "Số tiền đã trả không được để trống" | Chặn, không tạo phiếu |
| 19 | Lỗi | Số tiền đã thanh toán lớn hơn tổng tiền | "Số tiền đã thanh toán không được phép lớn hơn tổng tiền" | Chặn, không tạo phiếu |
| 20 | Lỗi | Tổng tiền nợ để trống | "Tổng tiền nợ không được để trống" | Chặn, không tạo phiếu |
| 21 | Lỗi | Số tiền nợ tính sai | "Số tiền nợ không chính xác" | Chặn, không tạo phiếu |
| 22 | Lỗi | Hình thức thanh toán để trống | "Hình thức thanh toán không để trống" | Chặn, không tạo phiếu |
| 23 | Lỗi | Ghi chú vượt quá 250 ký tự | "Ghi chú của chứng từ nhập/xuất kho không được vượt quá 250 ký tự" | Chặn, không tạo phiếu |
| 24 | Lỗi | Danh sách dòng hàng rỗng | "Danh sách dòng hàng của chứng từ nhập/xuất kho không được để trống" | Chặn, không tạo phiếu |
| 25 | Lỗi | Dòng hàng thiếu sản phẩm/đơn vị tính | "Sản phẩm và đơn vị tính trên dòng chứng từ không được để trống" | Chặn, không tạo phiếu |
| 26 | Lỗi | Dòng hàng thiếu tên sản phẩm | "Tên sản phẩm trên dòng chứng từ không được để trống" | Chặn, không tạo phiếu |
| 27 | Lỗi | Dòng hàng thiếu mã sản phẩm | "Mã sản phẩm trên dòng chứng từ không được để trống" | Chặn, không tạo phiếu |
| 28 | Lỗi | Số lượng để trống | "Số lượng không được để trống" | Chặn, không tạo phiếu |
| 29 | Lỗi | Số lượng âm | "Số lượng trên dòng chứng từ nhập/xuất kho phải lớn hơn hoặc bằng 0" | Chặn, không tạo phiếu |
| 30 | Lỗi | Đơn giá để trống | "Đơn giá trên dòng chứng từ không được để trống" | Chặn, không tạo phiếu |
| 31 | Lỗi | Thành tiền sản phẩm để trống | "Thành tiền trên dòng chứng từ không được để trống" | Chặn, không tạo phiếu |
| 32 | Lỗi | Tiền chiết khấu sản phẩm để trống | "Tiền chiết khấu sản phẩm không để trống" | Chặn, không tạo phiếu |
| 33 | Lỗi | Tiền chi phí sản phẩm để trống | "Tiền chi phí phát sinh sản phẩm không để trống" | Chặn, không tạo phiếu |
| 34 | Lỗi | Tổng tiền dòng hàng để trống | "Tổng tiền thanh toán cho sản phẩm không để trống" | Chặn, không tạo phiếu |
| 35 | Lỗi | Tổng tiền dòng hàng (có lô) âm | "Tổng tiền thanh toán cho sản phẩm lô hàng {0} phải lớn hơn hoặc bằng 0" | Chặn, không tạo phiếu |
| 36 | Lỗi | Danh sách sản phẩm không hợp lệ | "Danh sách sản phẩm không hợp lệ" | Chặn, không tạo phiếu |
| 37 | Lỗi | Danh sách sản phẩm và đơn vị tính không khớp | "Danh sách sản phẩm và đơn vị tính không hợp lệ" | Chặn, không tạo phiếu |
| 38 | Lỗi | Sản phẩm có theo dõi lô nhưng chưa chọn lô | "Vui lòng bổ sung lô hàng cho sản phẩm {0}" | Chặn, không tạo phiếu |
| 39 | Lỗi | Lô hàng không tồn tại | "Thông tin lô hàng không tồn tại trong hệ thống" | Chặn, không tạo phiếu |
| 40 | Lỗi | Nhập kho vào lô đã hết hạn | "Không được nhập kho vào lô đã hết hạn" | Chặn, không tạo phiếu |
| 41 | Lỗi | Sản phẩm là đơn vị chuyển đổi — không bật tồn kho | "Sản phẩm là đơn vị tính chuyển đổi không thể bật tồn kho" | Chặn, không tạo phiếu |
| 42 | Lỗi | Sửa phiếu điều chỉnh tồn do hệ thống sinh | "Không được sửa phiếu điều chỉnh tồn kho do hệ thống sinh" | Chặn, không lưu |
| 43 | Lỗi | Sửa phiếu sinh từ kiểm kê | "Không được sửa phiếu nhập/xuất do cân bằng kiểm kê sinh ra" | Chặn, không lưu |
| 44 | Lỗi | Phiếu đã đồng bộ Dược Quốc gia — không sửa | "Phiếu đã được đồng bộ lên Cơ sở dữ liệu Dược Quốc gia thành công nên không thể thực hiện cập nhật" | Chặn, không lưu |
| 45 | Lỗi | Không tìm thấy khách hàng | "Không tìm thấy thông tin khách hàng" | Chặn, không tạo phiếu |
| 46 | Lỗi | Đơn hàng nguồn không tồn tại | "Đơn hàng không tồn tại" | Chặn, không tạo phiếu |
| 47 | Lỗi | Không lưu được chứng từ | "Không lưu được chứng từ nhập/xuất kho" | Chặn, hiện lỗi hệ thống |
| 48 | Thành công | Tạo phiếu nhập kho thành công | "Tạo mới chứng từ nhập/xuất kho thành công" | Phiếu được lưu |
| 49 | Thành công | Cập nhật phiếu nhập kho thành công | "Cập nhật chứng từ nhập/xuất kho thành công" | Phiếu được cập nhật |

---

### 4.3. FR-03 – Tạo/sửa phiếu xuất kho

#### 4.3.1. Danh mục đầy đủ Toast/Popup — FR-03

Phiếu xuất kho dùng chung error codes với phiếu nhập kho (FR-02). Ngoài toàn bộ toast ở FR-02, phiếu xuất kho có thêm:

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | Sản phẩm vượt quá tồn kho (cửa hàng không cho bán âm) | "Sản phẩm {0} vượt quá số lượng tồn kho" | Chặn, không tạo phiếu |
| 2 | Lỗi | Sản phẩm không đủ tồn kho | "Sản phẩm không đủ tồn kho để thực hiện giao dịch" | Chặn, không tạo phiếu |
| 3 | Lỗi | Lô không đủ tồn kho | "Sản phẩm [{0} - {1}]: Số lô [{2}] không đủ số lượng tồn kho" | Chặn, không tạo phiếu |
| 4 | Lỗi | Lô không đủ tồn (cần chọn lô khác) | "Sản phẩm [{0}]: Số lô [{1}] không đủ số lượng tồn, vui lòng chọn lô khác và nhập số lượng để xoá" | Chặn, không tạo phiếu |
| 5 | Lỗi | Lô không đủ tồn kho (dạng 3) | "Sản phẩm [{0}]: Số lô [{1}] không đủ số lượng tồn kho" | Chặn, không tạo phiếu |
| 6 | Lỗi | Chưa chọn lô cho sản phẩm theo dõi lô | "Vui lòng chọn lô hàng cho sản phẩm [{0}]" | Chặn, không tạo phiếu |
| 7 | Lỗi | Lô không tìm thấy | "Lô [{0}] không tìm thấy" | Chặn, không tạo phiếu |
| 8 | Lỗi | Sản phẩm không có trong kho | "Sản phẩm {0} không có trong kho {1}" | Chặn, không tạo phiếu |
| 9 | Lỗi | Sản phẩm + lô không có trong kho | "Sản phẩm [{0}], lô hàng [{2}] không có trong kho [{1}]" | Chặn, không tạo phiếu |
| 10 | Lỗi | Mô tả giao dịch kho vượt 250 ký tự | "Mô tả giao dịch kho không được vượt quá 250 kí tự" | Chặn, không tạo phiếu |
| 11 | Lỗi | Xoá phiếu điều chỉnh tồn do hệ thống sinh | "Không được xoá phiếu điều chỉnh tồn kho do hệ thống sinh" | Chặn, không xoá |
| 12 | Lỗi | Xoá phiếu sinh từ kiểm kê | "Không được xoá phiếu nhập/xuất do cân bằng kiểm kê sinh ra" | Chặn, không xoá |
| 13 | Lỗi | Phiếu đã đồng bộ Dược Quốc gia — không xoá | "Phiếu đã được đồng bộ lên Cơ sở dữ liệu Dược Quốc gia thành công nên không thể thực hiện xóa" | Chặn, không xoá |
| 14 | Lỗi | Trạng thái thanh toán không hợp lệ | "Trạng thái thanh toán không hợp lệ" | Chặn, không tạo phiếu |
| 15 | Lỗi | Phiếu nhập kho không còn nợ | "Phiếu nhập kho không còn nợ" | Chặn thao tác thanh toán nợ |
| 16 | Thành công | Xoá phiếu thành công | "Xóa đơn nhập/xuất hàng thành công" | Phiếu bị xoá, tồn kho hoàn tác |

---

### 4.4. FR-04 – Chuyển kho

#### 4.4.1. Danh mục đầy đủ Toast/Popup — FR-04

Ngoài các toast chung với FR-02/FR-03, chuyển kho có thêm:

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | Kho chuyển đi trống | "Id kho hàng trống" | Chặn, không tạo phiếu |
| 2 | Lỗi | Kho nhận để trống | "Không được để trống kho luân chuyển" | Chặn, không tạo phiếu |
| 3 | Lỗi | Kho chuyển đi và kho nhận giống nhau | "Kho chuyển đi và kho nhận phải khác nhau" | Chặn, không tạo phiếu |
| 4 | Lỗi | Số lượng chuyển kho không hợp lệ | "Số lượng luân chuyển kho không hợp lệ" | Chặn, không tạo phiếu |
| 5 | Lỗi | Sản phẩm là đơn vị chuyển đổi — không cho chuyển kho | "Sản phẩm {0}({1}) là đơn vị tính chuyển đổi, không được phép luân chuyển kho" | Chặn, không tạo phiếu |
| 6 | Lỗi | Sản phẩm vượt tồn kho chuyển | "Sản phẩm {0} vượt quá số lượng tồn kho" | Chặn, không tạo phiếu |
| 7 | Lỗi | Lô không đủ tồn kho chuyển | "Sản phẩm [{0} - {1}]: Số lô [{2}] không đủ số lượng tồn kho" | Chặn, không tạo phiếu |

---

### 4.5. FR-05 – Xoá phiếu nhập/xuất/chuyển kho

#### 4.5.1. Danh mục đầy đủ Toast/Popup — FR-05

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | Id phiếu để trống | "Id chứng từ nhập/xuất kho không được để trống" | Chặn, không xoá |
| 2 | Lỗi | Phiếu không tồn tại | "Không tìm thấy chứng từ nhập/xuất kho có id={0}" | Chặn, không xoá |
| 3 | Lỗi | Phiếu điều chỉnh tồn do hệ thống sinh | "Không được xoá phiếu điều chỉnh tồn kho do hệ thống sinh" | Chặn, không xoá |
| 4 | Lỗi | Phiếu sinh từ cân bằng kiểm kê | "Không được xoá phiếu nhập/xuất do cân bằng kiểm kê sinh ra" | Chặn, không xoá |
| 5 | Lỗi | Phiếu đã đồng bộ Dược Quốc gia | "Phiếu đã được đồng bộ lên Cơ sở dữ liệu Dược Quốc gia thành công nên không thể thực hiện xóa" | Chặn, không xoá |
| 6 | Thành công | Xoá phiếu thành công | "Xóa đơn nhập/xuất hàng thành công" | Tồn kho hoàn tác |

---

### 4.6. FR-06 – Import phiếu nhập/xuất kho từ Excel

#### 4.6.1. Danh mục đầy đủ Toast/Popup — FR-06

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | File không đúng định dạng | "Tệp không hợp lệ" | Chặn import |
| 2 | Lỗi | File có tham chiếu ngoài (external reference) | "File Excel có tham chiếu ngoài" | Chặn import |
| 3 | Lỗi | File không đúng template phiên bản mới | "Vui lòng tải tệp mẫu phiên bản mới nhất!" | Chặn import |
| 4 | Lỗi | Đang có tiến trình import khác | "Bạn đang có tiến trình khác đang chạy. Vui lòng thử lại sau" | Chặn import |
| 5 | Lỗi | Không lưu được phiếu nào | "Không lưu được phiếu nào từ file Excel" | Chặn import |
| 6 | Lỗi | Danh sách không hợp lệ | "Danh sách không hợp lệ" | Chặn import |
| 7 | Lỗi (dòng) | Số chứng từ trống | "Số chứng từ trống" | Đánh dấu dòng lỗi |
| 8 | Lỗi (dòng) | Số chứng từ không hợp lệ | "Số chứng từ không hợp lệ" | Đánh dấu dòng lỗi |
| 9 | Lỗi (dòng) | Số chứng từ vượt 18 ký tự | "Số chứng từ tối đa 18 ký tự" | Đánh dấu dòng lỗi |
| 10 | Lỗi (dòng) | Số chứng từ trùng | "Số chứng từ đã tồn tại" | Đánh dấu dòng lỗi |
| 11 | Lỗi (dòng) | Ngày chứng từ trống | "Ngày chứng từ trống" | Đánh dấu dòng lỗi |
| 12 | Lỗi (dòng) | Ngày chứng từ không hợp lệ | "Ngày chứng từ không hợp lệ" | Đánh dấu dòng lỗi |
| 13 | Lỗi (dòng) | Ngày chứng từ nhỏ hơn ngày khởi tạo kho sản phẩm | "Ngày chứng từ không được nhỏ hơn ngày của phiếu khởi tạo kho sản phẩm" | Đánh dấu dòng lỗi |
| 14 | Lỗi (dòng) | Dữ liệu không khớp dòng thông tin chung | "Dữ liệu không khớp với dòng Thông tin chung" | Đánh dấu dòng lỗi |
| 15 | Lỗi (dòng) | Mã khách hàng không tồn tại | "Mã khách hàng không tồn tại" | Đánh dấu dòng lỗi |
| 16 | Lỗi (dòng) | Khách hàng không tồn tại | "Khách hàng không tồn tại" | Đánh dấu dòng lỗi |
| 17 | Lỗi (dòng) | Mã khách hàng trống | "Mã khách hàng trống" | Đánh dấu dòng lỗi |
| 18 | Lỗi (dòng) | Chiết khấu không hợp lệ | "Chiết khấu không hợp lệ" | Đánh dấu dòng lỗi |
| 19 | Lỗi (dòng) | Chiết khấu phiếu lớn hơn tổng tiền + chi phí | "Chiết khấu phiếu không được lớn hơn tổng tiền hàng và chi phí" | Đánh dấu dòng lỗi |
| 20 | Lỗi (dòng) | Chi phí phát sinh không hợp lệ | "Chi phí phát sinh không hợp lệ" | Đánh dấu dòng lỗi |
| 21 | Lỗi (dòng) | Định dạng giảm giá không đúng | "Cột định dạng giảm giá không đúng" | Đánh dấu dòng lỗi |
| 22 | Lỗi (dòng) | Giảm giá % chỉ cho 1 giá trị | "Cột giảm giá chỉ được phép nhập một giá trị" | Đánh dấu dòng lỗi |
| 23 | Lỗi (dòng) | Giảm giá âm | "Giảm giá không được phép nhỏ hơn 0" | Đánh dấu dòng lỗi |
| 24 | Lỗi (dòng) | Giảm giá % vượt 100% | "Giảm giá (%) không được phép vượt quá 100%" | Đánh dấu dòng lỗi |
| 25 | Lỗi (dòng) | Giảm giá lớn hơn thành tiền | "Giảm giá không được phép lớn hơn thành tiền" | Đánh dấu dòng lỗi |
| 26 | Lỗi (dòng) | Định dạng số không đúng | "Định dạng số không đúng" | Đánh dấu dòng lỗi |
| 27 | Lỗi (dòng) | Tên sản phẩm trống | "Tên sản phẩm trống" | Đánh dấu dòng lỗi |
| 28 | Lỗi (dòng) | Mã hàng không hợp lệ | "Mã hàng không hợp lệ" | Đánh dấu dòng lỗi |
| 29 | Lỗi (dòng) | Mã hàng trống | "Mã hàng trống" | Đánh dấu dòng lỗi |
| 30 | Lỗi (dòng) | Sản phẩm và đơn vị tính không khớp | "Sản phẩm và Đơn vị tính không khớp" | Đánh dấu dòng lỗi |
| 31 | Lỗi (dòng) | Sản phẩm chưa bật theo dõi tồn kho | "Sản phẩm chưa bật theo dõi tồn kho" | Đánh dấu dòng lỗi |
| 32 | Lỗi (dòng) | Sản phẩm không hợp lệ | "Sản phẩm không hợp lệ" | Đánh dấu dòng lỗi |
| 33 | Lỗi (dòng) | Không thể nhập kho sản phẩm sản xuất | "Không thể nhập kho sản phẩm sản xuất" | Đánh dấu dòng lỗi |
| 34 | Lỗi (dòng) | Đơn vị tính không hợp lệ | "Đơn vị tính không hợp lệ" | Đánh dấu dòng lỗi |
| 35 | Lỗi (dòng) | Sản phẩm không có trong kho | "Sản phẩm không có trong kho" | Đánh dấu dòng lỗi |
| 36 | Lỗi (dòng) | Sản phẩm đã ngừng kinh doanh | "Sản phẩm đã ngừng kinh doanh" | Đánh dấu dòng lỗi |
| 37 | Lỗi (dòng) | Số lượng trống | "Số lượng trống" | Đánh dấu dòng lỗi |
| 38 | Lỗi (dòng) | Số lượng không hợp lệ | "Số lượng không hợp lệ" | Đánh dấu dòng lỗi |
| 39 | Lỗi (dòng) | Số lượng vượt tồn kho (xuất kho) | "Số lượng vượt quá số lượng tồn kho" | Đánh dấu dòng lỗi |
| 40 | Lỗi (dòng) | Vượt quá số lượng cho phép | "Vượt quá số lượng cho phép" | Đánh dấu dòng lỗi |
| 41 | Lỗi (dòng) | Đơn giá trống | "Đơn giá trống" | Đánh dấu dòng lỗi |
| 42 | Lỗi (dòng) | Đơn giá không hợp lệ | "Đơn giá không hợp lệ" | Đánh dấu dòng lỗi |
| 43 | Lỗi (dòng) | Thuế suất không hợp lệ | "Vui lòng chọn mức thuế suất hợp lệ trong danh sách" | Đánh dấu dòng lỗi |
| 44 | Lỗi (dòng) | Định dạng thuế suất không hợp lệ | "Định dạng thuế suất không hợp lệ" | Đánh dấu dòng lỗi |
| 45 | Lỗi (dòng) | Thành tiền trống | "Thành tiền trống" | Đánh dấu dòng lỗi |
| 46 | Lỗi (dòng) | Thành tiền không hợp lệ | "Thành tiền không hợp lệ" | Đánh dấu dòng lỗi |
| 47 | Lỗi (dòng) | Mã lô trống (sản phẩm theo dõi lô) | "Mã lô không để trống với sản phẩm theo dõi Số lô" | Đánh dấu dòng lỗi |
| 48 | Lỗi (dòng) | Lượng hàng lô trống | "Lượng hàng không để trống với sản phẩm theo dõi Số lô" | Đánh dấu dòng lỗi |
| 49 | Lỗi (dòng) | Mã lô không tồn tại | "Mã lô hàng không tồn tại" | Đánh dấu dòng lỗi |
| 50 | Lỗi (dòng) | Lô đã hết hạn | "Không thể nhập kho vào lô đã hết hạn" | Đánh dấu dòng lỗi |
| 51 | Lỗi (dòng) | Lô hàng không hợp lệ | "Lô hàng không hợp lệ" | Đánh dấu dòng lỗi |
| 52 | Lỗi (dòng) | Ngày sản xuất không hợp lệ | "Ngày sản xuất không hợp lệ" | Đánh dấu dòng lỗi |
| 53 | Lỗi (dòng) | Hạn sử dụng không hợp lệ | "Hạn sử dụng không hợp lệ" | Đánh dấu dòng lỗi |
| 54 | Lỗi (dòng) | Nguồn tiền không còn hoạt động | "Nguồn tiền '{0}' không còn hoạt động" | Đánh dấu dòng lỗi |
| 55 | Lỗi (dòng) | Nguồn tiền chưa tồn tại | "Nguồn tiền '{0}' chưa tồn tại trong hệ thống" | Đánh dấu dòng lỗi |
| 56 | Lỗi (dòng) | Hình thức thanh toán Điểm hoặc Thẻ | "Không được import đơn hàng với hình thức thanh toán là Điểm hoặc Thẻ khách hàng" | Đánh dấu dòng lỗi |
| 57 | Lỗi (dòng) | SP có quản lý lô — không được cập nhật tồn kho | "Sản phẩm có quản lý lô không được phép cập nhật số lượng tồn kho" | Đánh dấu dòng lỗi |
| 58 | Lỗi (dòng) | Kho hàng không tồn tại trong chi nhánh | "Kho hàng không tồn tại trong chi nhánh này" | Đánh dấu dòng lỗi |
| 59 | Lỗi (dòng) | Mã kho không tồn tại | "Mã kho không tồn tại trong chi nhánh này" | Đánh dấu dòng lỗi |
| 60 | Lỗi (dòng) | Không tìm thấy kho mặc định | "Không tìm thấy kho mặc định của chi nhánh" | Đánh dấu dòng lỗi |
| 61 | Lỗi (dòng) | Không thể import thành phẩm chứa NVL theo dõi lô | "Không thể import thành phẩm chứa nguyên vật liệu theo dõi số lô" | Đánh dấu dòng lỗi |
| 62 | Thành công | Validate file thành công | "Kiểm tra tệp thành công" | Cho phép bước lưu |
| 63 | Thành công | Lưu phiếu thành công | "Tạo mới thành công!" | Phiếu được lưu |
| 64 | Thông báo | Dữ liệu đang xử lý (async) | "Dữ liệu đang được xử lý" | Chờ hoàn thành |

---

### 4.7. FR-07 – Import phiếu nhập kho từ XML

#### 4.7.1. Danh mục đầy đủ Toast/Popup — FR-07

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | File không đúng định dạng | "File không đúng định dạng" | Chặn import |
| 2 | Lỗi | Không thể xử lý file XML | "Không thể xử lý file XML" | Chặn import |
| 3 | Lỗi (dòng) | Số chứng từ trống hoặc trùng | "Số chứng từ không được để trống hoặc trùng lặp" | Đánh dấu dòng lỗi |
| 4 | Lỗi (dòng) | Ngày không hợp lệ hoặc sai format | "Ngày không hợp lệ hoặc sai định dạng (dd/MM/yyyy)" | Đánh dấu dòng lỗi |
| 5 | Lỗi (dòng) | Không có nhà cung cấp | "Không có nhà cung cấp. Mặc định là khách lẻ, bạn có thể thay đổi" | Cảnh báo, dùng khách lẻ |
| 6 | Lỗi (dòng) | Tên sản phẩm trống | "Tên sản phẩm không được bỏ trống" | Đánh dấu dòng lỗi |
| 7 | Lỗi (dòng) | Sản phẩm không còn hoạt động | "Sản phẩm không còn trong trạng thái hoạt động" | Đánh dấu dòng lỗi |
| 8 | Lỗi (dòng) | Đơn vị tính không hợp lệ | "Đơn vị tính của sản phẩm không hợp lệ" | Đánh dấu dòng lỗi |
| 9 | Lỗi (dòng) | SP chưa có số lô/hạn dùng (khi bắt buộc) | "Sản phẩm chưa có số lô hạn dùng" | Đánh dấu dòng lỗi |
| 10 | Lỗi (dòng) | SP không bật theo dõi tồn kho | "Sản phẩm không bật theo dõi tồn kho" | Đánh dấu dòng lỗi |
| 11 | Lỗi (dòng) | SP không sử dụng lô | "Sản phẩm không sử dụng lô" | Đánh dấu dòng lỗi |
| 12 | Lỗi (dòng) | Số lô/hạn dùng không khớp hệ thống | "Số lô hạn dùng không khớp với số lô hạn dùng của hệ thống" | Đánh dấu dòng lỗi |
| 13 | Lỗi (dòng) | Lô của SP không hợp lệ | "Lô của sản phẩm không hợp lệ" | Đánh dấu dòng lỗi |
| 14 | Lỗi (dòng) | Lô không tồn tại trong kho | "Lô không tồn tại trong kho" | Đánh dấu dòng lỗi |
| 15 | Lỗi (dòng) | SP không tồn tại trong hệ thống | "Sản phẩm không tồn tại trong hệ thống" | Đánh dấu dòng lỗi |
| 16 | Lỗi (dòng) | Đơn vị tính không tồn tại | "Đơn vị tính không tồn tại trong hệ thống" | Đánh dấu dòng lỗi |
| 17 | Lỗi (dòng) | Dữ liệu số vượt giới hạn (15 số nguyên, 6 thập phân) | "Yêu cầu maxlength = 15 số nguyên và 6 chữ số thập phân" | Đánh dấu dòng lỗi |

---

### 4.8. FR-08 – Kiểm kê kho

#### 4.8.1. Danh mục đầy đủ Toast/Popup — FR-08

| STT | Thao tác | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Tạo nháp | Lỗi | Truyền id khi tạo mới | "Tạo mới phiếu kiểm kê không được truyền id" | Chặn, không tạo |
| 2 | Tạo nháp | Lỗi | Công ty để trống | "Công ty của phiếu kiểm kê không được để trống" | Chặn, không tạo |
| 3 | Tạo nháp | Lỗi | Kho để trống | "Kho kiểm kê không được để trống" | Chặn, không tạo |
| 4 | Tạo nháp | Lỗi | Kho không tồn tại hoặc ngừng hoạt động | "Kho kiểm kê không tồn tại hoặc đã ngừng hoạt động" | Chặn, không tạo |
| 5 | Tạo nháp | Lỗi | Ngày kiểm kê để trống | "Ngày kiểm kê không được để trống" | Chặn, không tạo |
| 6 | Tạo nháp | Lỗi | Ngày kiểm kê > ngày hiện tại | "Ngày kiểm kê không được lớn hơn ngày hiện tại" | Chặn, không tạo |
| 7 | Tạo/Sửa | Lỗi | Ghi chú vượt 500 ký tự | "Ghi chú phiếu kiểm kê tối đa 500 ký tự" | Chặn, không lưu |
| 8 | Tạo/Sửa | Lỗi | Phiếu không có sản phẩm nào | "Phiếu kiểm kê phải có ít nhất một sản phẩm" | Chặn, không lưu |
| 9 | Tạo/Sửa | Lỗi | Sản phẩm kiểm kê để trống | "Sản phẩm kiểm kê không được để trống" | Chặn, không lưu |
| 10 | Tạo/Sửa | Lỗi | Đơn vị tính sản phẩm để trống | "Đơn vị tính sản phẩm kiểm kê không được để trống" | Chặn, không lưu |
| 11 | Tạo/Sửa | Lỗi | SP kiểm kê bị trùng | "Sản phẩm kiểm kê bị trùng" | Chặn, không lưu |
| 12 | Tạo/Sửa | Lỗi | SP kiểm kê không hợp lệ | "Sản phẩm kiểm kê không hợp lệ" | Chặn, không lưu |
| 13 | Tạo/Sửa | Lỗi | Mã, tên SP hoặc lý do vượt độ dài | "Mã, tên sản phẩm hoặc lý do kiểm kê vượt quá độ dài cho phép" | Chặn, không lưu |
| 14 | Tạo/Sửa | Lỗi | Không sinh được mã phiếu không trùng | "Không sinh được mã phiếu kiểm kê không trùng, vui lòng thử lại" | Chặn, hiện lỗi |
| 15 | Sửa | Lỗi | Id phiếu để trống | "Id phiếu kiểm kê không được để trống" | Chặn, không lưu |
| 16 | Sửa | Lỗi | Phiếu không tồn tại | "Phiếu kiểm kê không tồn tại" | Chặn, không lưu |
| 17 | Sửa | Lỗi | Phiếu đã được xử lý (cân bằng rồi) | "Phiếu kiểm kê đã được xử lý, không thể thao tác" | Chặn, không lưu |
| 18 | Tra cứu | Lỗi | Từ ngày > đến ngày | "Từ ngày không được lớn hơn đến ngày" | Chặn, không tìm |
| 19 | Cân bằng | Lỗi | Phiếu chưa có SP nào được kiểm | "Phiếu kiểm kê chưa có sản phẩm nào được kiểm" | Chặn, không cân bằng |
| 20 | Cân bằng | Lỗi | Đang cân bằng (request khác chạy trước) | "Phiếu kiểm kê đang được cân bằng" | Chặn, chờ hoàn thành |
| 21 | Cân bằng | Lỗi | Chi tiết phiếu thay đổi trong lúc cân bằng | "Chi tiết phiếu kiểm kê đã thay đổi trong lúc cân bằng, vui lòng thử lại" | Chặn, yêu cầu thử lại |
| 22 | Cân bằng | Lỗi | Tồn kho thay đổi trong lúc cân bằng | "Tồn kho đã thay đổi trong lúc cân bằng, vui lòng thử lại" | Chặn, yêu cầu thử lại |
| 23 | In phiếu | Lỗi | Không tìm thấy mẫu in | "Không tìm thấy mẫu in" | Chặn, không in |
| 24 | In phiếu | Lỗi | Mẫu in thiếu phần dòng SP | "Mẫu in phiếu kiểm kê thiếu phần dòng sản phẩm" | Chặn, không in |
| 25 | Tạo nháp | Thành công | Tạo phiếu kiểm kê thành công | "Tạo mới thành công!" | Phiếu được tạo |
| 26 | Sửa | Thành công | Cập nhật phiếu kiểm kê | "Cập nhật thành công!" | Phiếu được cập nhật |

---

### 4.9. FR-09 – Quản lý lô hàng

#### 4.9.1. Danh mục đầy đủ Toast/Popup — FR-09

| STT | Thao tác | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Thêm lô | Lỗi | Id công ty trống | "Id công ty không được bỏ trống" | Chặn, không tạo |
| 2 | Thêm lô | Lỗi | Số lô để trống | "Số lô không được để trống" | Chặn, không tạo |
| 3 | Thêm lô | Lỗi | Số lô vượt 50 ký tự | "Số lô không được vượt quá 50 ký tự" | Chặn, không tạo |
| 4 | Thêm lô | Lỗi | Số lô đã tồn tại | "Thông tin lô hàng đã tồn tại trong hệ thống" | Chặn, không tạo |
| 5 | Thêm lô | Lỗi | Hạn sử dụng để trống | "Hạn sử dụng không được để trống" | Chặn, không tạo |
| 6 | Thêm lô | Lỗi | Ngày sản xuất > hạn sử dụng | "Ngày sản xuất không được vượt quá hạn sử dụng" | Chặn, không tạo |
| 7 | Thêm lô | Lỗi | Thời gian cảnh báo để trống | "Thời gian cảnh báo không được để trống" | Chặn, không tạo |
| 8 | Thêm lô | Lỗi | Thời gian cảnh báo âm | "Thời gian cảnh báo không được âm" | Chặn, không tạo |
| 9 | Thêm lô | Lỗi | Đơn vị thời gian cảnh báo để trống | "Đơn vị thời gian cảnh báo không được để trống" | Chặn, không tạo |
| 10 | Thêm lô | Lỗi | Đơn vị cảnh báo ngoài khoảng [1,3] | "Đơn vị thời gian cảnh báo phải nằm trong khoảng [1,3]" | Chặn, không tạo |
| 11 | Thêm lô | Lỗi | Thời gian cảnh báo vượt 36000 ngày | "Thời gian cảnh báo không được vượt quá 36000 ngày" | Chặn, không tạo |
| 12 | Thêm lô | Lỗi | Thời gian cảnh báo vượt 1200 tháng | "Thời gian cảnh báo không được vượt quá 1200 tháng" | Chặn, không tạo |
| 13 | Thêm lô | Lỗi | Thời gian cảnh báo vượt 100 năm | "Thời gian cảnh báo không được vượt quá 100 năm" | Chặn, không tạo |
| 14 | Thêm lô | Thành công | Tạo lô thành công | "Tạo mới thành công!" | Lô được tạo |
| 15 | Sửa lô | Lỗi | Lô không tìm thấy | "Không tìm thấy lô/số" | Chặn, không lưu |
| 16 | Sửa lô | Lỗi | Số lô không tồn tại | "Số lô không tồn tại" | Chặn, không lưu |
| 17 | Sửa lô | Thành công | Cập nhật lô thành công | "Cập nhật thành công!" | Lô được cập nhật |
| 18 | Xoá lô | Lỗi | Lô đã phát sinh giao dịch | "Số lô đã phát sinh giao dịch, không được xóa" | Chặn, không xoá |
| 19 | Xoá lô | Lỗi | Lô không tìm thấy | "Không tìm thấy lô/số" | Chặn, không xoá |
| 20 | Xoá lô | Thành công | Xoá lô thành công | "Xóa lô thành công" | Lô bị xoá |
| 21 | Xoá lô | Lỗi | Lô không hợp lệ | "Lô không hợp lệ" | Chặn, không xoá |

---

### 4.10. FR-10 – Bật theo dõi tồn kho

#### 4.10.1. Danh mục đầy đủ Toast/Popup — FR-10

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | Id sản phẩm để trống | "Id sản phẩm không được để trống" | Chặn, không bật |
| 2 | Lỗi | ID công ty để trống | "ID công ty không được để trống" | Chặn, không bật |
| 3 | Lỗi | Sản phẩm không tìm thấy | "Không tìm thấy thông tin sản phẩm" | Chặn, không bật |
| 4 | Lỗi | Sản phẩm đã bật theo dõi tồn kho | "Sản phẩm này đã bật theo dõi tồn kho" | Chặn, không bật |
| 5 | Lỗi | Sản phẩm chưa bật theo dõi tồn kho | "Sản phẩm này chưa bật theo dõi tồn kho" | Chặn khi yêu cầu tắt |
| 6 | Lỗi | Sản phẩm có đơn vị chuyển đổi — không bật được | "Không bật tồn kho với sản phẩm có đơn vị tính chuyển đổi" | Chặn, không bật |
| 7 | Lỗi | Số lượng tồn kho để trống | "Số lượng tồn kho không được để trống" | Chặn, không bật |
| 8 | Lỗi | Giá nhập để trống | "Giá nhập không được để trống" | Chặn, không bật |
| 9 | Lỗi | Số lượng âm | "Số lượng không được âm" | Chặn, không bật |
| 10 | Lỗi | Theo dõi đơn hàng để trống | "Theo dõi đơn hàng không được để trống" | Chặn, không bật |
| 11 | Lỗi | SP đã bật tồn kho — không chuyển trạng thái | "Sản phẩm đã bật theo dõi tồn kho không được phép chuyển trạng thái" | Chặn thao tác |
| 12 | Thành công | Bật tồn kho thành công | "Cập nhật thông tin sản phẩm thành công" | Phiếu khởi tạo tồn được sinh |

---

### 4.11. FR-11 – Tính giá vốn (COGS)

#### 4.11.1. Danh mục đầy đủ Toast/Popup — FR-11

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | Danh sách sản phẩm rỗng | "Danh sách sản phẩm không được rỗng." | Chặn, không tính |
| 2 | Lỗi | Không có dữ liệu xử lý | "Không có dữ liệu được xử lý" | Thông báo, không tính |
| 3 | Lỗi | Lỗi hệ thống | "Lỗi hệ thống" | Chặn thao tác |
| 4 | Thành công | Tính giá vốn thành công | "Tính giá xuất kho thành công" | Giá vốn được cập nhật |

---

### 4.12. FR-12 – Ghép kho EasyBooks

#### 4.12.1. Danh mục đầy đủ Toast/Popup — FR-12

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | Mã công ty không hợp lệ | "Mã công ty phải lớn hơn 0" | Chặn, không ghép |
| 2 | Lỗi | Thiếu mã công ty | "Thiếu mã công ty" | Chặn, không ghép |
| 3 | Lỗi | Không có kho EasyBooks nào đang hoạt động | "Không có kho EasyBooks nào đang hoạt động" | Chặn, không ghép |
| 4 | Lỗi | Kho EasyBooks không có khoá liên kết | "Kho EasyBooks không có khoá liên kết" | Chặn, không ghép |
| 5 | Lỗi | Kho EasyBooks không có mã kho | "Kho EasyBooks không có mã kho" | Chặn, không ghép |
| 6 | Lỗi | Danh sách ghép kho không hợp lệ | "Danh sách ghép kho không hợp lệ {0}" | Chặn, không ghép |
| 7 | Lỗi | Không tìm thấy kho EB theo mã | "Không tìm thấy kho EasyBooks có mã {0}" | Chặn, không ghép |
| 8 | Lỗi | Có kho EB chưa được ghép | "Chưa ghép các kho EasyBooks {0}" | Chặn, không ghép |
| 9 | Lỗi | Không sinh được mã kho mới | "Không sinh được mã kho không trùng" | Chặn, hiện lỗi |
| 10 | Thành công | Lấy danh sách ghép kho | "Lấy danh sách ghép kho thành công" | Hiển thị danh sách |
| 11 | Thành công | Ghép kho thành công | "Ghép kho thành công" | Kho được ghép |

---

### 4.13. FR-13 – Quản lý Serial/IMEI trong kho

#### 4.13.1. Danh mục đầy đủ Toast/Popup — FR-13

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | Serial/IMEI không hợp lệ (ký tự đặc biệt) | "Serial/IMEI {0} không hợp lệ" | Chặn, không lưu |
| 2 | Lỗi | Serial/IMEI trùng trong cùng request | "Serial/IMEI {0} bị trùng lặp trong yêu cầu" | Chặn, không lưu |
| 3 | Lỗi | Serial/IMEI đã tồn tại trong hệ thống | "Đã tồn tại Serial/IMEI" | Chặn, không lưu |
| 4 | Lỗi | Số lượng serial vượt quá số lượng nhập được | "Số lượng Serial/IMEI của sản phẩm {0} vượt quá số lượng có thể nhập" | Chặn, không lưu |
| 5 | Lỗi | Phải chọn kho khi nhập serial | "Phải chọn kho khi nhập IMEI/Serial" | Chặn, không lưu |
| 6 | Lỗi | Số lượng <= 0 khi nhập serial | "Số lượng phải lớn hơn 0 khi nhập IMEI/Serial" | Chặn, không lưu |
| 7 | Lỗi | Serial vượt quá tồn kho | "Số IMEI/Serial vượt quá số lượng tồn của kho" | Chặn, không lưu |
| 8 | Lỗi | Serial trùng trong cùng kho | "IMEI/Serial bị trùng trong cùng kho" | Chặn, không lưu |
| 9 | Lỗi | Serial trùng giữa các kho | "IMEI/Serial bị trùng giữa các kho" | Chặn, không lưu |
| 10 | Lỗi | Serial đã tồn tại trong hệ thống | "IMEI/Serial đã tồn tại trong hệ thống" | Chặn, không lưu |
| 11 | Lỗi | Serial đã bán — không bán lại | "Mã serial/imei {0} đã bán không thể bán lại" | Chặn, không lưu |
| 12 | Lỗi | Số lượng IMEI phải đúng bằng tồn kho | "Số lượng IMEI nhập vào phải đúng bằng số lượng tồn kho" | Chặn, không lưu |
| 13 | Lỗi | Serial không tồn tại trong hệ thống | "IMEI/Serial {0} không tồn tại trong hệ thống" | Chặn, không lưu |
| 14 | Lỗi | Serial đã bán — không xoá | "Mã serial/imei {0} đã bán không thể xóa" | Chặn, không xoá |
| 15 | Lỗi | Có sản phẩm thiếu serial/IMEI | "Có sản phẩm thiếu Serial/IMEI" | Chặn, không lưu phiếu |

---

### 4.14. FR-14 – Đổi ngày khởi tạo kho

#### 4.14.1. Danh mục đầy đủ Toast/Popup — FR-14

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | Sản phẩm đã có phiếu nhập/xuất kho sau ngày khởi tạo mới | "Sản phẩm {0} có phiếu nhập/xuất kho ({1}) lớn hơn ngày khởi tạo. Vui lòng chọn ngày khởi tạo nhỏ hơn" | Chặn, không đổi ngày |
| 2 | Lỗi | Sản phẩm không tìm thấy | "Không tìm thấy thông tin sản phẩm" | Chặn, không đổi ngày |
| 3 | Lỗi | SP đã phát sinh phiếu khác phiếu khởi tạo | "Sản phẩm đã phát sinh phiếu nhập/xuất kho khác phiếu khởi tạo" | Thông báo cho biết |
| 4 | Thông báo | SP chưa phát sinh phiếu khác | "Sản phẩm chưa phát sinh phiếu nhập/xuất kho khác phiếu khởi tạo" | Cho phép đổi ngày |

---

## 5. Tổng hợp Toast/Popup theo loại

| FR | Chức năng | Lỗi | Cảnh báo | Thành công | Thông báo | Tổng |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| FR-01 | Quản lý danh mục kho | 27 | 0 | 4 | 1 | 32 |
| FR-02 | Tạo/sửa phiếu nhập kho | 47 | 0 | 2 | 0 | 49 |
| FR-03 | Tạo/sửa phiếu xuất kho | 14 | 0 | 1 | 1 | 16 |
| FR-04 | Chuyển kho | 7 | 0 | 0 | 0 | 7 |
| FR-05 | Xoá phiếu kho | 5 | 0 | 1 | 0 | 6 |
| FR-06 | Import Excel phiếu kho | 59 | 0 | 2 | 1 | 62 |
| FR-07 | Import XML phiếu nhập kho | 17 | 0 | 0 | 0 | 17 |
| FR-08 | Kiểm kê kho | 22 | 0 | 2 | 2 | 26 |
| FR-09 | Quản lý lô hàng | 17 | 0 | 4 | 0 | 21 |
| FR-10 | Bật theo dõi tồn kho | 11 | 0 | 1 | 0 | 12 |
| FR-11 | Tính giá vốn (COGS) | 3 | 0 | 1 | 0 | 4 |
| FR-12 | Ghép kho EasyBooks | 9 | 0 | 2 | 0 | 11 |
| FR-13 | Serial/IMEI trong kho | 15 | 0 | 0 | 0 | 15 |
| FR-14 | Đổi ngày khởi tạo kho | 3 | 0 | 0 | 1 | 4 |
| **Tổng** | | **256** | **0** | **20** | **6** | **282** |

## 6. Luồng ảnh hưởng

Các phân hệ bị ảnh hưởng khi thay đổi message/toast trong module Kho:

| Phân hệ | Ảnh hưởng |
| :---- | :---- |
| Bán hàng | Toast tồn kho (`WAREHOUSE_OVER_STOCK`, `BATCH_OVER_STOCK`) hiển thị trên màn bán hàng khi tạo đơn vượt tồn |
| Sản phẩm | Bật theo dõi tồn kho (`PRODUCT_ENABLE_TRACKING_*`) từ màn quản lý sản phẩm |
| Công nợ | Phiếu nhập kho có nợ (`RS_IN_OUT_WARD_DEBT_*`) ảnh hưởng công nợ nhà cung cấp |
| Hoá đơn điện tử (Dược) | Phiếu đồng bộ Dược Quốc gia (`RS_INOUT_WARD_PHARMA_SYNCED_*`) không được sửa/xoá |
| EasyBooks | Ghép kho (`EB_WAREHOUSE_*`) ảnh hưởng đồng bộ kế toán |
| Báo cáo | Tính giá vốn (`COGS`) ảnh hưởng báo cáo lãi/lỗ |
| Sản xuất | Phiếu nhập/xuất sản xuất (`N10`, `X10`) ảnh hưởng định mức NVL |
