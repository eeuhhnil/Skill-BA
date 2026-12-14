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

## Tài liệu liên quan

| Tên tài liệu | Nguồn/Link |
| :---- | :---- |
| SRS gốc trên Confluence (FR-01, FR-02, FR-03 giữ nguyên, chưa đổi) | https://confluence-sds.softdreams.vn:8090/spaces/EP/pages/64536655 |
| Figma BA | https://www.figma.com/design/hohvLHTDW8bHhdBRcxFWPM/Untitled?node-id=3845-202412 |
| Figma design (màn Bán hàng, popup kết nối) | https://www.figma.com/design/7yOQ1RJx3slIOkZeT2j7sY/EasyPos---KhanhBui---Design |
| Wireframe trắng đen FR-04 (luồng mới) | docs/cai-tien-giao-dien-van-chuyen/ux/wireframes/flow-in-van-don-hang-loat.excalidraw |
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
    B --> C{Đủ điều kiện in?}
    C -->|Hãng không hỗ trợ in / trạng thái không cho in| D[Checkbox ẩn/mờ, không chọn được]
    C -->|Đủ điều kiện| E[Hiện thanh bulk action]
    E --> F[Bấm 'In vận đơn hàng loạt']
    F --> G[Mở popup tổng kết theo từng hãng]
    G --> H[Bấm 'In' ở 1 hãng]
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
| US-05 | Nhân viên bán hàng | In nhiều vận đơn một lần **kể cả khi các vận đơn thuộc nhiều hãng khác nhau**, không phải chờ lâu, không chọn nhầm hãng không in được | Tiết kiệm thời gian đóng gói, không phải đứng chờ hệ thống xử lý |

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

*Đã có wireframe trắng đen (mục "Tài liệu liên quan") khớp với bảng dưới đây. Nhãn nút, câu chữ popup vẫn là bản nháp [ASSUMPTION] — chưa qua PO/content duyệt từ ngữ cuối, xem open-questions.md #5.*

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Danh sách vận đơn | Checkbox dòng vận đơn | Checkbox | Không chọn | Có | Dùng chung checkbox đã có sẵn cho các bulk action khác trên màn. Ẩn hoặc làm mờ ở vận đơn thuộc hãng không hỗ trợ in hàng loạt hoặc đang ở trạng thái không cho phép in (BR-vanchuyen-004), kèm tooltip lý do khi hover |
| 2 | Danh sách vận đơn | Giới hạn số lượng chọn | — | — | — | Tối đa 100 vận đơn/lần (BR-vanchuyen-006). Tick thêm vận đơn thứ 101 bị chặn |
| 3 | Thanh bulk action | Nút "In vận đơn hàng loạt" | Button | Ẩn | Không | Thêm vào thanh bulk action sẵn có, cạnh các nút action khác. Chỉ hiện khi có ≥1 vận đơn đủ điều kiện in được chọn. Bấm: mở popup "In vận đơn hàng loạt" |
| 4 | Popup "In vận đơn hàng loạt" | Tiêu đề | Chữ đậm | "In vận đơn hàng loạt" | Không | Có nút đóng ✕ |
| 5 | Popup | Dòng giải thích | Chữ | "Mỗi hãng vận chuyển có cách in vận đơn hàng loạt khác nhau nên hệ thống xử lý riêng theo từng hãng." | Không | Nằm dưới tiêu đề, trên bảng tổng kết |
| 6 | Popup | Bảng tổng kết theo hãng | Bảng | — | Có | Cột: Đơn vị vận chuyển, Số vận đơn đã chọn, Nút "In". Mỗi dòng là 1 hãng đang có vận đơn được chọn (chỉ các hãng đủ điều kiện in, do checkbox đã chặn từ bước chọn) (BR-vanchuyen-007) |
| 7 | Popup | Nút "In" theo từng dòng hãng | Button | Không khoá | Không | Bấm: xử lý in vận đơn của riêng hãng đó (BR-vanchuyen-008). Sau khi in xong, đổi trạng thái hiển thị dòng đó (vd "Đã in" + nút đổi thành "In lại") |
| 8 | Popup | Nút đóng ✕ | Icon | Không | Không | Bấm: đóng popup. Hãng chưa bấm in vẫn giữ nguyên "Chưa in"; tick chọn trên danh sách không bị mất, có thể mở lại popup qua thanh bulk action |

#### 4.4.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Cho nhân viên in nhiều vận đơn thuộc nhiều hãng khác nhau trong một lượt thao tác, không chọn nhầm hãng không in được và không phải chờ hệ thống xử lý đồng thời tất cả hãng |
| Điều kiện kích hoạt | Có ít nhất 1 vận đơn đủ điều kiện in trên danh sách Quản lý vận đơn |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Tick chọn các vận đơn muốn in trên danh sách Quản lý vận đơn | Cập nhật số lượng đã chọn (BR-vanchuyen-006) |
| 2 | — | Hiện thanh bulk action với nút "In vận đơn hàng loạt" cùng các action hàng loạt khác đã có sẵn |
| 3 | Bấm nút "In vận đơn hàng loạt" | Mở popup "In vận đơn hàng loạt", hiện dòng giải thích và bảng tổng kết theo từng hãng: Hãng, Số vận đơn đã chọn, nút "In" riêng (BR-vanchuyen-007) |
| 4 | Bấm nút "In" ở dòng của một hãng | Hãng trả PDF trực tiếp: in ngay trong phần mềm. Hãng chỉ trả link tải: mở tab mới tới link đó (BR-vanchuyen-008). Vận đơn của hãng đó chuyển "Đã in" (BR-vanchuyen-005) |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 4a | Hãng xử lý in bị lỗi (hãng trả lỗi hoặc quá thời gian chờ) | Báo lỗi riêng ở dòng hãng đó trong popup, giữ nguyên nút "In" để bấm lại; không ảnh hưởng các hãng khác trong popup |
| 4b | Đóng popup khi còn hãng chưa bấm "In" | Đóng popup; vận đơn của hãng chưa in giữ "Chưa in"; tick chọn trên danh sách vẫn giữ nguyên, mở lại popup qua thanh bulk action để in tiếp |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1a | Đã chọn đủ 100 vận đơn mà tick chọn thêm | "Chỉ được chọn tối đa 100 vận đơn mỗi lần in" | Không cho tick thêm, giữ nguyên 100 vận đơn đã chọn |

#### 4.4.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-vanchuyen-004 | *(sửa so với bản gốc — trước đây áp dụng cho popup, nay áp dụng cho checkbox trên danh sách)* Checkbox chọn vận đơn trên danh sách Quản lý vận đơn ẩn hoặc làm mờ ở vận đơn thuộc hãng không hỗ trợ in hàng loạt hoặc đang ở trạng thái không cho phép in (ví dụ đã huỷ) — người dùng không thể tick chọn các vận đơn này |
| BR-vanchuyen-005 | Vận đơn in thành công được đánh dấu "Đã in"; in lại vẫn được |
| BR-vanchuyen-006 | Chọn tối đa 100 vận đơn mỗi lần (quy định chung do mỗi hãng có giới hạn riêng, lấy giới hạn nhỏ nhất làm mốc chung) |
| BR-vanchuyen-007 | Khi bấm "In vận đơn hàng loạt" từ thanh bulk action, hệ thống mở popup tổng kết liệt kê riêng theo từng hãng đang có vận đơn được chọn (hãng – số lượng – nút "In" riêng); mỗi hãng xử lý in độc lập, không gộp in nhiều hãng trong một lần bấm |
| BR-vanchuyen-008 | Khi bấm "In" ở dòng của một hãng trong popup: hãng trả PDF trực tiếp thì in ngay trong phần mềm; hãng chỉ trả link tải thì mở tab mới tới link đó — hệ thống không tải file từ link về để gộp |

## 5. Luồng ảnh hưởng

*Chưa có tài liệu Phân tích ảnh hưởng cho thay đổi FR-04 này — mục này để trống. Đề nghị chạy `impact-analysis` trước khi bàn giao cho dev nếu cần biết chức năng nào khác (vd lịch sử in, báo cáo vận chuyển) bị ảnh hưởng bởi việc bỏ popup cũ.*
