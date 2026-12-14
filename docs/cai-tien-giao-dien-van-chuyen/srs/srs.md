---
title: Cải tiến giao diện vận chuyển (màn Bán hàng, thông báo trạng thái vận đơn, In vận đơn hàng loạt) — SRS
type: srs
feature: cai-tien-giao-dien-van-chuyen
status: draft
version: 2
created: 2026-12-14
updated: 2026-12-14
inputs: [confluence]
confluence_page_id: 64536655
---

# Cải tiến giao diện vận chuyển (màn Bán hàng, thông báo trạng thái vận đơn, In vận đơn hàng loạt)

## Lịch sử thay đổi tài liệu

| Ngày thay đổi | Vị trí thay đổi | Người viết | Mô tả thay đổi |
| :---- | :---- | :---- | :---- |
| 10-11/12/2026 | Toàn bộ | BA | Tạo mới trên Confluence (v22) |
| 14/12/2026 | Mục 3 (FR-04), Mục 4.4 (toàn bộ) | Thu Hồng (PO) | **Viết lại luồng FR-04 – In vận đơn hàng loạt.** Lý do: khi in nhiều vận đơn thuộc nhiều hãng cùng lúc qua popup cũ, phát sinh 4 vấn đề — (1) có thể chọn nhầm hãng không hỗ trợ in chung với hãng khác; (2) phải gọi API nhiều hãng cùng lúc gây tải hệ thống; (3) khó gộp thành 1 file PDF vì mỗi hãng trả kết quả khác nhau (PDF trực tiếp / link tải), gộp bằng server cần cài thêm Chromium; (4) in 20 vận đơn nhiều hãng mất 20-30 giây, người dùng phải đứng chờ. Đổi từ "mở popup chọn + lọc theo hãng" sang "chọn ngay trên danh sách bằng checkbox có sẵn (dùng chung cơ chế bulk action đã có trên màn) → bấm In trong thanh bulk action → mở popup tổng kết theo từng hãng, in riêng từng hãng". Bỏ BR-vanchuyen-004 bản cũ (áp cho popup), thay bằng bản sửa áp cho checkbox trên danh sách; thêm BR-vanchuyen-006, 007, 008. |
| 14/12/2026 | Mục 4.4.1, 4.4.2, 4.4.4 (mới) | BA | Bổ sung đủ thành phần theo mock HTML luồng in: checkbox "Chọn tất cả", cột "Trạng thái in", đếm số đã chọn, nút "Bỏ chọn", dòng phụ cách trả kết quả, 4 trạng thái dòng hãng, dòng tiến độ, hộp thoại in / tab mới; thêm luồng rẽ nhánh 4c–4e, 1b; thêm danh mục toast/tooltip. |
| 14/12/2026 | Mục 1.4, 4.4.1, 4.4.2, 4.4.3, 4.4.4 | BA (theo PO) | Ahamove và Green Express (GreenSM) — 2 hãng không hỗ trợ in hàng loạt — **vẫn cho chọn** trên danh sách, báo trong popup thay vì khoá checkbox. Sửa BR-vanchuyen-004 chỉ khoá theo trạng thái vận đơn; thêm BR-vanchuyen-009; thêm dòng 11a, luồng 3a. |

## Tài liệu liên quan

| Tên tài liệu | Nguồn/Link |
| :---- | :---- |
| SRS gốc trên Confluence (FR-01, FR-02, FR-03 giữ nguyên, chưa đổi) | https://confluence-sds.softdreams.vn:8090/spaces/EP/pages/64536655 |
| Figma BA | https://www.figma.com/design/hohvLHTDW8bHhdBRcxFWPM/Untitled?node-id=3845-202412 |
| Figma design (màn Bán hàng, popup kết nối) | https://www.figma.com/design/7yOQ1RJx3slIOkZeT2j7sY/EasyPos---KhanhBui---Design |
| Wireframe trắng đen FR-04 (luồng mới) | docs/cai-tien-giao-dien-van-chuyen/ux/wireframes/flow-in-van-don-hang-loat.excalidraw |
| Mock HTML bấm thử được FR-04 (đủ 5 bước, token EasyPOS) | docs/cai-tien-giao-dien-van-chuyen/ux/mockups/flow-in-van-don-hang-loat.html |
| DESIGN.md / EXPERIENCE.md (chi tiết hành vi UI, state, key flow) | docs/cai-tien-giao-dien-van-chuyen/ux/ |

## 1. Tổng Quan

### 1.1 Mục đích

Chức năng Cải tiến giao diện vận chuyển được xây dựng nhằm giúp nhân viên bán hàng so sánh và chọn đơn vị vận chuyển (ĐVVC) nhanh hơn ở màn Bán hàng loại Vận chuyển, báo rõ lý do khi không huỷ kết nối được Ahamove, thông báo kịp thời trạng thái vận đơn và in nhiều vận đơn một lần — kể cả khi các vận đơn đó thuộc nhiều hãng khác nhau. Tài liệu chỉ mô tả phần giao diện thay đổi, không mô tả lại các phần giữ nguyên.

### 1.2 Đối tượng sử dụng

| Role | Mô tả |
| :---- | :---- |
| Nhân viên bán hàng | Chọn ĐVVC ở màn Bán hàng, nhận thông báo trạng thái vận đơn, in vận đơn hàng loạt ở màn Quản lý vận đơn |
| Chủ shop | Quản lý kết nối ĐVVC ở màn Thiết lập vận chuyển |

### 1.3 Phạm vi áp dụng

Áp dụng cho loại hình kinh doanh có dùng vận chuyển.

Áp dụng cho nền tảng: Web (FR-04 chỉ áp dụng Web — màn Quản lý vận đơn). FR-01 có áp dụng Mobile cho riêng pop-up kết nối ĐVVC (xem link Figma mobile ở mục 4.1.1 bản gốc).

### 1.4 Tổng quan luồng nghiệp vụ (Business process)

```mermaid
flowchart TD
    A[Nhân viên bán hàng mở màn Quản lý vận đơn] --> B[Tick chọn các vận đơn muốn in]
    B --> C{Trạng thái cho phép in?}
    C -->|Không, vd đã huỷ| D[Checkbox mờ, không chọn được]
    C -->|Có, kể cả hãng không hỗ trợ in hàng loạt| E[Hiện thanh bulk action]
    E --> F[Bấm 'In vận đơn hàng loạt']
    F --> G[Mở popup tổng kết theo từng hãng]
    G -->|Hãng không hỗ trợ in hàng loạt: Ahamove, Green Express| L[Dòng báo 'Không hỗ trợ in hàng loạt', không có nút In]
    G -->|Hãng hỗ trợ| H[Bấm 'In' ở 1 hãng]
    H -->|Hãng trả PDF| I[In ngay trong phần mềm]
    H -->|Hãng trả link| J[Mở tab mới]
    I --> K[Vận đơn hãng đó chuyển 'Đã in']
    J --> K
```

## 2. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích |
| :---- | :---- | :---- | :---- |
| US-01 | Nhân viên bán hàng | Thấy các ĐVVC chia theo nhóm Tiết kiệm, Tiêu chuẩn, Nhanh, có giải thích từng nhóm và ưu điểm từng hãng, giá thấp xếp trước | Chọn nhanh hãng phù hợp với đơn hàng |
| US-02 | Nhân viên bán hàng | Thấy hãng chưa kết nối ở cuối danh sách kèm lối kết nối ngay | Kết nối thêm hãng mà không phải tìm màn thiết lập |
| US-03 | Chủ shop | Thấy rõ lý do khi không huỷ kết nối được Ahamove | Biết cần làm gì tiếp |
| US-04 | Nhân viên bán hàng | Nhận thông báo khi vận đơn đã lấy hàng, giao thành công, giao thất bại, chuyển hoàn | Xử lý đơn kịp thời mà không phải mở màn Vận đơn |
| US-05 | Nhân viên bán hàng | In nhiều vận đơn một lần **kể cả khi các vận đơn thuộc nhiều hãng khác nhau**, không phải chờ lâu, biết ngay hãng nào không in hàng loạt được | Tiết kiệm thời gian đóng gói, không phải đứng chờ hệ thống xử lý |

## 3. Danh sách các chức năng

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng | Độ ưu tiên |
| :---- | :---- | :---- | :---- | :---- | :---- |
| FR-01 | Nhân viên bán hàng | Bán hàng, loại Vận chuyển | Chọn đơn vị vận chuyển | Tab nhóm dịch vụ, tooltip, sắp xếp giá, hãng chưa kết nối, trạng thái trống | P1 [ASSUMPTION] |
| FR-02 | Chủ shop | Màn Thiết lập vận chuyển | Thông báo lỗi khi huỷ kết nối Ahamove | Toast báo lý do không huỷ kết nối được (còn vận đơn đang vận chuyển; Ahamove từ chối) | P2 [ASSUMPTION] |
| FR-03 | Nhân viên bán hàng | Mọi màn web | Thông báo trạng thái vận đơn | Toast khi vận đơn sang Đã lấy hàng, Giao thành công, Giao thất bại, Chuyển hoàn | P2 [ASSUMPTION] |
| FR-04 | Nhân viên bán hàng | Quản lý vận đơn | In vận đơn hàng loạt | Chọn vận đơn bằng checkbox trên danh sách (dùng chung cơ chế bulk action sẵn có) → thanh bulk action → popup tổng kết, in riêng theo từng hãng | P1 [ASSUMPTION] |

*[ASSUMPTION] Cột Độ ưu tiên không có trên bản gốc Confluence — gán tạm theo mức độ cả 4 FR đều đã/đang triển khai thực tế; đề nghị PO xác nhận lại nếu cần dùng để sắp lịch dev.*

*FR-02 chưa có mục 4.x chi tiết trên Confluence gốc (xem open-questions.md) — tài liệu này không bổ sung thay, nằm ngoài phạm vi yêu cầu lần này.*

## 4. Chi tiết các chức năng

### 4.1. FR-01 – Chọn đơn vị vận chuyển

*(Giữ nguyên như bản gốc Confluence — xem link mục "Tài liệu liên quan". Không nằm trong phạm vi thay đổi lần này.)*

### 4.3. FR-03 – Thông báo trạng thái vận đơn

*(Giữ nguyên như bản gốc Confluence. Không nằm trong phạm vi thay đổi lần này.)*

### 4.4. FR-04 – In vận đơn hàng loạt

#### 4.4.1. Màn hình chức năng

Bỏ popup "In vận đơn hàng loạt" kiểu cũ (mở từ nút riêng, có 2 dropdown lọc hãng + trạng thái in). Thay bằng: chọn vận đơn ngay trên danh sách màn Quản lý vận đơn bằng checkbox đã có sẵn cho các bulk action khác, in theo từng hãng qua popup tổng kết.

*Đã có wireframe trắng đen và mock HTML bấm thử được (`ux/mockups/flow-in-van-don-hang-loat.html`, mục "Tài liệu liên quan") khớp với bảng dưới đây. Nhãn nút, câu chữ popup vẫn là bản nháp [ASSUMPTION] — chưa qua PO/content duyệt từ ngữ cuối, xem open-questions.md #5.*

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Danh sách vận đơn | Checkbox dòng vận đơn | Checkbox | Không chọn | Có | Dùng chung checkbox đã có sẵn cho các bulk action khác trên màn. Chỉ làm mờ ở vận đơn đang ở trạng thái không cho phép in, vd đã huỷ (BR-vanchuyen-004). Vận đơn thuộc hãng không hỗ trợ in hàng loạt (Ahamove, Green Express) **vẫn chọn được bình thường**, được báo trong popup (BR-vanchuyen-009). Hover vào checkbox bị khoá: hiện tooltip lý do (xem 4.4.4) |
| 2 | Danh sách vận đơn | Checkbox "Chọn tất cả" (tiêu đề cột) | Checkbox | Không chọn | Không | Bấm: chọn toàn bộ vận đơn trên trang hiện tại, bỏ qua dòng bị khoá (gồm cả vận đơn hãng không hỗ trợ in hàng loạt). Hiện 3 trạng thái: không chọn / chọn một phần (dấu –) / chọn hết. Bấm lần nữa khi đang chọn hết: bỏ chọn tất cả. Vẫn tuân giới hạn 100 (BR-vanchuyen-006) [ASSUMPTION] |
| 3 | Danh sách vận đơn | Giới hạn số lượng chọn | — | — | — | Tối đa 100 vận đơn/lần (BR-vanchuyen-006). Tick thêm vận đơn thứ 101 bị chặn, hiện toast lỗi (xem 4.4.4) |
| 4 | Danh sách vận đơn | Cột "Trạng thái in" | Tag | "Chưa in" | — | Tag xám "Chưa in" / tag xanh "Đã in". Cập nhật ngay sau khi in xong hãng tương ứng trong popup, không cần tải lại trang (BR-vanchuyen-005) |
| 5 | Thanh bulk action | Đếm số đã chọn | Chữ | "Đã chọn 0 vận đơn" | — | Thanh bulk action (nền xanh nhạt) thay chỗ bộ lọc khi có ≥1 vận đơn được chọn. Hiện "Đã chọn N vận đơn · tối đa 100", N cập nhật ngay khi tick/bỏ tick |
| 6 | Thanh bulk action | Nút "Bỏ chọn" | Button (ghost) | — | Không | Bấm: bỏ chọn toàn bộ, ẩn thanh bulk action, hiện lại bộ lọc. Trạng thái in trong popup được làm mới ở lần mở sau |
| 7 | Thanh bulk action | Nút "In vận đơn hàng loạt" | Button | Ẩn | Không | Thêm vào thanh bulk action sẵn có, cạnh các nút action khác (vd "Cập nhật trạng thái", "Xuất file"), **cùng kiểu nút viền**, không làm nổi bật riêng. Hiện khi có ≥1 vận đơn được chọn. Bấm: mở popup "In vận đơn hàng loạt". *(Nhãn "MỚI" trên mock chỉ để chú thích, không phải yêu cầu)* |
| 8 | Popup "In vận đơn hàng loạt" | Tiêu đề | Chữ đậm | "In vận đơn hàng loạt" | Không | Có nút đóng ✕ |
| 9 | Popup | Dòng giải thích | Chữ + icon thông tin | "Mỗi hãng vận chuyển có cách in vận đơn hàng loạt khác nhau nên hệ thống xử lý riêng theo từng hãng." | Không | Nằm dưới tiêu đề, trên bảng tổng kết, nền xanh nhạt |
| 10 | Popup | Bảng tổng kết theo hãng | Bảng | — | Có | Cột: Đơn vị vận chuyển, Số vận đơn đã chọn, cột thao tác. Mỗi dòng là 1 hãng đang có vận đơn được chọn (BR-vanchuyen-007). Hãng hỗ trợ in xếp trước; hãng không hỗ trợ in hàng loạt xếp cuối bảng, nền xám nhạt (BR-vanchuyen-009) |
| 11 | Popup | Cột Đơn vị vận chuyển | Logo + chữ | — | — | Logo hãng + tên hãng; dòng phụ nhỏ cho biết cách hãng trả kết quả: "Trả file PDF, in trong phần mềm" hoặc "Trả link, mở tab mới" (BR-vanchuyen-008) [ASSUMPTION] |
| 11a | Popup | Dòng hãng không hỗ trợ in hàng loạt | Logo + chữ + tag | — | — | Áp dụng cho Ahamove và Green Express (GreenSM): tên hãng, số vận đơn đã chọn, cột thao tác hiện tag vàng "Không hỗ trợ in hàng loạt" thay cho nút In. Không tính vào dòng tiến độ (BR-vanchuyen-009) |
| 12 | Popup | Nút "In" theo từng dòng hãng | Button (viền) | "In" | Không | Bấm: xử lý in vận đơn của riêng hãng đó (BR-vanchuyen-008). Các dòng độc lập: đang chờ hãng này vẫn bấm In được hãng khác. Đổi theo 4 trạng thái dòng ở STT 13 |
| 13 | Popup | Trạng thái dòng hãng | — | Chưa in | — | **Chưa in**: nút "In". **Đang in**: nút chuyển "Đang in" có vòng xoay + chữ "Đang lấy vận đơn…", khoá tạm nút dòng đó. **Đã in**: chữ xanh "✓ Đã in" + nút "In lại" (BR-vanchuyen-005). **Lỗi**: icon + chữ đỏ báo lỗi (xem 4.4.4) + nút "In lại"; không khoá các dòng khác |
| 14 | Popup | Dòng tiến độ (chân popup) | Chữ | "Đã in 0/N hãng" | — | Trái: "Đã in x/N hãng" — N chỉ đếm hãng hỗ trợ in hàng loạt, x cập nhật theo số dòng ở trạng thái Đã in. Phải: "Đóng popup không làm mất vận đơn đã chọn" |
| 15 | Popup | Nút đóng ✕ | Icon | Không | Không | Bấm: đóng popup. Hãng chưa bấm in vẫn giữ nguyên "Chưa in"; trạng thái từng dòng (Đã in / Lỗi) được giữ khi mở lại; tick chọn trên danh sách không bị mất, có thể mở lại popup qua thanh bulk action |
| 16 | Kết quả in — hãng trả PDF | Hộp thoại in | Hộp thoại hệ thống | — | — | Mở hộp thoại in của trình duyệt ngay trong phần mềm (không rời tab), gồm đủ vận đơn của hãng đó. Bấm In: dòng chuyển Đã in + toast thành công. Bấm Hủy: dòng quay về Chưa in, không đánh dấu Đã in |
| 17 | Kết quả in — hãng trả link | Tab trình duyệt mới | — | — | — | Mở tab mới tới trang in của hãng; popup ở tab gốc giữ nguyên, dòng chuyển Đã in. Hệ thống không tải file từ link về để gộp (BR-vanchuyen-008) |

#### 4.4.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Cho nhân viên in nhiều vận đơn thuộc nhiều hãng khác nhau trong một lượt thao tác, biết rõ hãng nào không in hàng loạt được và không phải chờ hệ thống xử lý đồng thời tất cả hãng |
| Điều kiện kích hoạt | Có ít nhất 1 vận đơn ở trạng thái cho phép in trên danh sách Quản lý vận đơn |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Tick chọn từng vận đơn, hoặc bấm "Chọn tất cả" ở tiêu đề cột | Bỏ qua vận đơn bị khoá; cập nhật số lượng đã chọn (BR-vanchuyen-004, 006) |
| 2 | — | Thanh bulk action thay chỗ bộ lọc: "Đã chọn N vận đơn · tối đa 100", nút "Bỏ chọn" và nút "In vận đơn hàng loạt" cùng các action hàng loạt khác đã có sẵn |
| 3 | Bấm nút "In vận đơn hàng loạt" | Mở popup "In vận đơn hàng loạt", hiện dòng giải thích, bảng tổng kết theo từng hãng (Hãng + cách trả kết quả, Số vận đơn đã chọn, nút "In" riêng; hãng không hỗ trợ in hàng loạt ở cuối bảng với tag "Không hỗ trợ in hàng loạt") và dòng tiến độ "Đã in 0/N hãng" (BR-vanchuyen-007) |
| 4 | Bấm nút "In" ở dòng của một hãng | Dòng chuyển "Đang in". Hãng trả PDF trực tiếp: mở hộp thoại in ngay trong phần mềm. Hãng chỉ trả link tải: mở tab mới tới link đó (BR-vanchuyen-008) |
| 5 | Xác nhận in (PDF) / tab mới đã mở (link) | Dòng chuyển "Đã in" + nút "In lại"; dòng tiến độ tăng 1; cột "Trạng thái in" trên danh sách của các vận đơn hãng đó chuyển "Đã in" (BR-vanchuyen-005). Hãng PDF: hiện toast thành công |
| 6 | Lặp lại bước 4–5 với các hãng còn lại, rồi bấm ✕ | Đóng popup, giữ nguyên lựa chọn trên danh sách |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 4a | Hãng xử lý in bị lỗi (hãng trả lỗi hoặc quá thời gian chờ) | Báo lỗi riêng ở dòng hãng đó trong popup (xem 4.4.4), nút đổi thành "In lại" để bấm lại; không ảnh hưởng các hãng khác trong popup |
| 4b | Đóng popup khi còn hãng chưa bấm "In" | Đóng popup; vận đơn của hãng chưa in giữ "Chưa in"; tick chọn trên danh sách vẫn giữ nguyên, mở lại popup qua thanh bulk action để in tiếp — trạng thái từng dòng (Đã in / Lỗi) được giữ |
| 3a | Chỉ chọn vận đơn của hãng không hỗ trợ in hàng loạt | Popup chỉ có dòng hãng đó với tag "Không hỗ trợ in hàng loạt", không có nút In; dòng tiến độ ẩn [ASSUMPTION] |
| 4c | Bấm Hủy trên hộp thoại in (hãng PDF) | Dòng quay về "Chưa in", không đánh dấu "Đã in", không hiện toast |
| 4d | Bấm "In" hãng khác khi một hãng đang "Đang in" | Cho phép; mỗi dòng xử lý độc lập, không chờ nhau |
| 4e | Bấm "In lại" ở dòng đã in | Chạy lại bước 4–5 cho hãng đó; vận đơn vẫn giữ "Đã in" (BR-vanchuyen-005) |
| 1b | Bấm "Bỏ chọn" trên thanh bulk action | Bỏ toàn bộ lựa chọn, ẩn thanh bulk action, hiện lại bộ lọc |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1a | Đã chọn đủ 100 vận đơn mà tick chọn thêm | "Chỉ được chọn tối đa 100 vận đơn mỗi lần in" | Không cho tick thêm, giữ nguyên 100 vận đơn đã chọn |

#### 4.4.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-vanchuyen-004 | *(sửa so với bản gốc — trước đây áp dụng cho popup, nay áp dụng cho checkbox trên danh sách)* Checkbox chọn vận đơn trên danh sách Quản lý vận đơn làm mờ ở vận đơn đang ở trạng thái không cho phép in (ví dụ đã huỷ) — người dùng không thể tick chọn các vận đơn này. **Không** khoá theo hãng: vận đơn hãng không hỗ trợ in hàng loạt vẫn chọn được (xem BR-vanchuyen-009) |
| BR-vanchuyen-005 | Vận đơn in thành công được đánh dấu "Đã in"; in lại vẫn được |
| BR-vanchuyen-006 | Chọn tối đa 100 vận đơn mỗi lần (quy định chung do mỗi hãng có giới hạn riêng, lấy giới hạn nhỏ nhất làm mốc chung) |
| BR-vanchuyen-007 | Khi bấm "In vận đơn hàng loạt" từ thanh bulk action, hệ thống mở popup tổng kết liệt kê riêng theo từng hãng đang có vận đơn được chọn (hãng – số lượng – nút "In" riêng); mỗi hãng xử lý in độc lập, không gộp in nhiều hãng trong một lần bấm |
| BR-vanchuyen-009 | Vận đơn thuộc hãng không hỗ trợ in hàng loạt (hiện có: Ahamove, Green Express/GreenSM) vẫn được chọn trên danh sách. Trong popup, hãng đó hiện thành một dòng riêng ở cuối bảng với tag "Không hỗ trợ in hàng loạt", không có nút In, không tính vào tiến độ in |
| BR-vanchuyen-008 | Khi bấm "In" ở dòng của một hãng trong popup: hãng trả PDF trực tiếp thì in ngay trong phần mềm; hãng chỉ trả link tải thì mở tab mới tới link đó — hệ thống không tải file từ link về để gộp |

#### 4.4.4. Danh mục Toast / Tooltip / Thông báo

*Câu chữ đánh dấu [ASSUMPTION] là bản nháp theo mock HTML, chờ PO chốt (open-questions.md #5).*

| STT | Loại | Điều kiện kích hoạt | Nguyên văn tiếng Việt |
| :---- | :---- | :---- | :---- |
| 1 | Tag tại dòng popup | Dòng hãng không hỗ trợ in hàng loạt (BR-vanchuyen-009) | "Không hỗ trợ in hàng loạt" [ASSUMPTION] |
| 2 | Tooltip | Hover checkbox bị khoá — vận đơn ở trạng thái không cho in | "Vận đơn đã hủy, không thể in" [ASSUMPTION] |
| 3 | Toast lỗi | Đã chọn đủ 100 vận đơn mà tick thêm | "Chỉ được chọn tối đa 100 vận đơn mỗi lần in" |
| 4 | Thông báo tại dòng (lỗi) | Hãng trả lỗi hoặc quá thời gian chờ (luồng 4a) | "Không in được. Vui lòng in lại." [ASSUMPTION] |
| 5 | Chữ tại dòng | Dòng đang ở trạng thái Đang in | "Đang lấy vận đơn…" [ASSUMPTION] |
| 6 | Toast thành công | Xác nhận in xong vận đơn hãng trả PDF | "Đã in &lt;N&gt; vận đơn &lt;Tên hãng&gt;" [ASSUMPTION] |

## 5. Luồng ảnh hưởng

*Chưa có tài liệu Phân tích ảnh hưởng cho thay đổi FR-04 này — mục này để trống. Đề nghị chạy `impact-analysis` trước khi bàn giao cho dev nếu cần biết chức năng nào khác (vd lịch sử in, báo cáo vận chuyển) bị ảnh hưởng bởi việc bỏ popup cũ.*
