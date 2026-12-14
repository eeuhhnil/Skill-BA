# Template SRS của công ty

Khung chuẩn của công ty. Giữ nguyên thứ tự và tên các mục chính (1–5). Phần chữ nghiêng trong `{…}` là hướng dẫn, xóa khi viết. File `srs.md` sinh ra có thêm YAML frontmatter (xem cuối file).

~~~markdown
# {TÊN CHỨC NĂNG}

## Lịch sử thay đổi tài liệu

| Ngày thay đổi | Vị trí thay đổi | Người viết | Mô tả thay đổi |
| :---- | :---- | :---- | :---- |
| {DD/MM/YYYY} | {Toàn bộ / mục …} | {BA} | {Tạo mới / Sửa …} |

## Tài liệu liên quan

| Tên tài liệu | Nguồn/Link |
| :---- | :---- |
| {Giải pháp sơ bộ / Phân tích ảnh hưởng / Wireframe / Figma / SRS liên quan} | {Đường dẫn} |

## 1. Tổng Quan

### 1.1 Mục đích

**Vấn đề hiện tại**

{Một câu: hệ thống / cách làm hiện tại đang hoạt động thế nào.} Cách làm này gây ra các khó khăn sau:

- **{Đối tượng} {gặp khó khăn gì}.** {Hậu quả cụ thể: mất thời gian, nhầm lẫn, thất thoát…}
- **{…}** {…}

**Mục đích**

Chức năng {Tên chức năng} được xây dựng nhằm giải quyết các vấn đề trên cho {loại hình / khách hàng}. {Một câu: chức năng bổ sung / thay đổi gì.} Chức năng giúp:

- **{Đối tượng sử dụng}** {có thể làm gì — kết quả mong muốn, ứng với vấn đề tương ứng ở trên}.
- **{…}** {…}

**Phạm vi tài liệu:** {Nghiệp vụ làm lại / cải tiến: "Tài liệu chỉ mô tả phần thêm mới / thay đổi. Phần không nêu giữ nguyên như hiện tại (xem SRS … ở mục Tài liệu liên quan)." Nghiệp vụ mới hoàn toàn thì bỏ dòng này.}

### 1.2 Đối tượng sử dụng

| Role | Mô tả |
| :---- | :---- |
| {Role} | {Vai trò và mục đích sử dụng} |

### 1.3 Phạm vi áp dụng

Áp dụng cho loại hình kinh doanh:
* {Loại hình 1}
* {Loại hình 2}

Áp dụng cho nền tảng: {Web / App / Cả hai}

### 1.4 Tổng quan luồng nghiệp vụ (Business process)

{Flowchart / BPMN — chỉ bức tranh tổng quan, chưa đi vào từng field/button.}

## 2. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích |
| :---- | :---- | :---- | :---- |
| US-01 | {Role} | {Mong muốn} | {Mục đích} |

{Mỗi dòng đọc được thành câu: Là **[Vai trò]**, tôi muốn **[Mong muốn]**, để **[Mục đích]**.}

## 3. Danh sách các chức năng

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng | Độ ưu tiên |
| :---- | :---- | :---- | :---- | :---- | :---- |
| FR-01 | {Tác nhân} | {Màn hình} | {Tên chức năng} | {Mô tả ngắn} | {P1/P2/P3} |

| Priority | Ý nghĩa |
| :---- | :---- |
| P1 | Bắt buộc, ảnh hưởng trực tiếp đến nghiệp vụ chính |
| P2 | Quan trọng nhưng có thể triển khai sau P1 |
| P3 | Có thể thực hiện ở phase sau |

## 4. Chi tiết các chức năng

{Mỗi FR ở mục 3 phải có một mục 4.x tương ứng.}

### 4.0. Quy tắc nghiệp vụ dùng chung

{Chỉ có mục này khi có BR áp dụng cho từ 2 FR trở lên. BR dùng chung định nghĩa một lần ở đây, các FR tham chiếu mã — không chép nguyên văn sang từng FR. Không có BR dùng chung thì bỏ mục 4.0.}

| BR-ID | Quy tắc nghiệp vụ | Áp dụng cho |
| :---- | :---- | :---- |
| BR-{feature}-001 | {Một nguyên tắc nghiệp vụ, nêu rõ đối tượng/trạng thái áp dụng — vd: Mỗi phiếu kiểm kê chỉ thuộc một kho hàng.} | {FR-01, FR-03, …} |

### 4.1. FR-01 – {Tên chức năng}

#### 4.1.1. Màn hình chức năng

{Link Figma / ảnh màn hình}

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | {Khối} | {Tên trường} | {Textbox/Dropdown/…} | {…} | {Có/Không} | {Max length · Format · Kiểu dữ liệu · Ký tự cho phép · Nguồn dữ liệu} |

#### 4.1.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | {Chức năng này dùng để làm gì} |
| Điều kiện kích hoạt | {…} |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Truy cập màn hình {X} | Hệ thống hiển thị màn hình {Tên màn hình} |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| {3a} | {…} | {…} |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| {3b} | {…} | "{…}" | {…} |

#### 4.1.3. Quy tắc nghiệp vụ

Áp dụng BR dùng chung: {BR-{feature}-001, … — tham chiếu mục 4.0; ghi "Không có" nếu không áp dụng}

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-{feature}-00N | {Quy tắc riêng của FR này. Viết theo "Nguyên tắc viết BR" bên dưới. Chỉ thêm BR khác với BR dùng chung khi có khác biệt nghiệp vụ thật sự — nêu rõ khác ở điểm nào.} |

## 5. Luồng ảnh hưởng

{Chức năng này ảnh hưởng đến những chức năng nào khác — lấy từ tài liệu Phân tích ảnh hưởng nếu có.}
~~~

## Nguyên tắc viết BR (mục 4.0 và 4.x.3)

BR trả lời câu hỏi **"Nghiệp vụ quy định như thế nào?"**; FR/luồng xử lý trả lời **"Hệ thống phải làm gì để đáp ứng quy tắc đó?"**. Mỗi BR phải đạt cả 10 nguyên tắc dưới đây. BR vi phạm thì viết lại trước khi chốt FR.

| # | Nguyên tắc | Nên viết | Không nên viết |
| :---- | :---- | :---- | :---- |
| 1 | **Một BR — một ý nghĩa nghiệp vụ.** Không gộp nhiều quy tắc độc lập (hiển thị, tìm kiếm, lọc, thêm, kiểm tồn…) vào một BR chỉ vì cùng một chức năng. Một BR có thể có nhiều điều kiện liên quan, miễn là cùng phục vụ một nguyên tắc. Không bắt buộc mỗi thao tác một BR — chỉ tách khi quy tắc độc lập, có điều kiện hoặc kết quả xử lý riêng. | BR-kiemke-001: Mỗi phiếu kiểm kê chỉ thuộc một kho hàng. | Mỗi phiếu thuộc một kho, chỉ được sửa khi là Nháp, khi cân bằng thì cập nhật tồn kho. *(3 quy tắc → tách 3 BR)* |
| 2 | **Rõ ràng, không mơ hồ.** Không dùng "hợp lý", "phù hợp", "thông thường", "nhanh chóng", "nếu cần"… khi không kèm tiêu chí cụ thể. | Chỉ cho phép sửa phiếu kiểm kê khi trạng thái là Nháp. | Chỉ cho phép sửa phiếu khi phù hợp với trạng thái hiện tại. |
| 3 | **Mô tả nghiệp vụ, không mô tả giao diện.** BR không phụ thuộc vào nút bấm, checkbox hay dropdown. Hành vi giao diện (ẩn/hiện, disable…) thuộc bảng UI 4.x.1 hoặc luồng 4.x.2 — đó là *cách triển khai* BR, không thay thế BR. | Phiếu kiểm kê đã hoàn tất không được phép chỉnh sửa dữ liệu kiểm kê. | Ẩn nút Sửa trên màn hình khi phiếu đã hoàn tất. |
| 4 | **Kiểm chứng được.** Người đọc xác định được tình huống nào tuân thủ, tình huống nào vi phạm. Công thức ghi rõ toán hạng và phép tính. | Chênh lệch kiểm kê = Tồn thực tế − Tồn sổ sách. | Hệ thống tự động tính toán chênh lệch theo nghiệp vụ. |
| 5 | **Xác định phạm vi áp dụng.** Nêu rõ áp dụng cho đối tượng, module, trạng thái hoặc loại nghiệp vụ nào. | Đối với sản phẩm có bật theo dõi lô, số lượng tồn thực tế được ghi nhận theo từng lô. | Số lượng được ghi nhận theo lô. |
| 6 | **Nhất quán với các quy tắc khác.** Không mâu thuẫn với quy tắc về trạng thái, dữ liệu, phân quyền hoặc module liên quan. Mọi đường thay đổi dữ liệu (sửa đơn lẻ, sửa hàng loạt, import, API) đều phải tuân thủ; ngoại lệ phải viết thành BR riêng, nêu rõ điều kiện ngoại lệ. | Phiếu đã cân bằng không được sửa → chức năng sửa hàng loạt cũng không được sửa phiếu đã cân bằng. | Cấm sửa phiếu đã cân bằng ở màn chi tiết nhưng sửa hàng loạt vẫn cho sửa mà không có BR ngoại lệ. |
| 7 | **Nghiệp vụ, không phải cách triển khai kỹ thuật.** Không nêu tên bảng, tên trường DB, tên biến, endpoint API — trừ khi đó thực sự là yêu cầu kỹ thuật cần đặc tả. | Khi cân bằng kho thành công, hệ thống cập nhật số lượng tồn theo kết quả kiểm kê. | Khi nhấn nút, gọi API X rồi update trường on_hand trong bảng Y. |
| 8 | **Không trùng lặp, không đặc tả quá mức.** Quy tắc dùng chung nhiều FR → định nghĩa một lần ở mục 4.0, các FR tham chiếu mã. Chỉ thêm BR riêng khi có khác biệt nghiệp vụ; không tạo nhiều BR gần giống nhau. | 4.0: BR-kiemke-002 Chỉ cho phép sửa phiếu kiểm kê khi trạng thái là Nháp. FR-02, FR-04 ghi "Áp dụng BR dùng chung: BR-kiemke-002". | Chép nguyên văn "Chỉ sửa khi Nháp" thành BR-kiemke-005 ở FR-02 và BR-kiemke-009 ở FR-04. |
| 9 | **Viết theo cấu trúc Điều kiện → Quy tắc → Kết quả, và xét ngoại lệ.** Nêu điều kiện áp dụng cụ thể (trạng thái, cấu hình, quyền), kết quả nghiệp vụ khi điều kiện xảy ra. Nghĩ tới trường hợp đặc biệt ảnh hưởng quy tắc (vd đã hủy nhưng đã có mã vận đơn) — ngoại lệ ghi cùng BR hoặc thành BR riêng. Mô tả *quy tắc*, không chỉ mô tả *chức năng*. | Khi sản phẩm có tồn kho bằng 0 và cửa hàng tắt cấu hình bán âm kho, không cho phép thêm sản phẩm vào đơn hàng. | Hệ thống cho phép nhân viên hủy đơn hàng. *(chỉ là chức năng — phải nêu ai/điều kiện nào được hủy)* |
| 10 | **Thuật ngữ nhất quán, dẫn chiếu thay vì chép lại.** Một khái niệm một tên xuyên suốt (Đơn hàng / Sản phẩm / Trả hàng / Hủy đơn… không dùng lẫn nếu nghĩa nghiệp vụ khác nhau). BR dựa trên quy tắc đã có thì dẫn chiếu mã BR đó. | BR-002: Gửi thẻ đơn hàng; áp dụng điều kiện gửi tin nhắn theo BR-001. | Chép lại toàn bộ điều kiện gửi tin nhắn của BR-001 vào BR-002. |

### Phân biệt BR và FR (tự kiểm khi viết)

| BR — nghiệp vụ quy định | FR / luồng — hệ thống làm gì |
| :---- | :---- |
| Chỉ được trả hàng khi sản phẩm đủ điều kiện trả hàng. | Khi mở chi tiết đơn hàng, hệ thống kiểm tra điều kiện trả hàng của từng sản phẩm. |
| Mỗi phiếu kiểm kê chỉ thuộc một kho. | Khi tạo phiếu kiểm kê, hệ thống yêu cầu chọn kho. |
| Sản phẩm hết tồn không được bán nếu cửa hàng tắt cấu hình bán âm kho. | Khi thêm sản phẩm vào đơn, hệ thống kiểm tra tồn kho và cấu hình bán âm kho. |

Lỗi hay gặp cần tránh: BR gộp nhiều quy tắc · viết BR như mô tả chức năng · thiếu điều kiện áp dụng · thiếu ngoại lệ · sa vào chi tiết UI · từ chung chung · lặp nội dung giữa các BR · tự suy diễn quy tắc chưa được xác nhận (chưa chắc thì hỏi, không tự bịa).

## Frontmatter của `srs.md`

```yaml
---
title: {Tên chức năng} — SRS
type: srs
feature: {feature-slug}
status: draft          # draft → final
version: 1
created: {YYYY-MM-DD}
updated: {YYYY-MM-DD}
inputs: []             # brief, impact, wireframe, figma, SRS cũ
confluence_page_id:    # điền khi SRS được cập nhật từ một trang Confluence có sẵn
---
```

## Ghi chú so với bản gốc của công ty

- Bản gốc đánh số trùng `4.1.1` cho cả "Màn chính chức năng" và "Luồng xử lý"; template này dùng 4.1.1 / 4.1.2 / 4.1.3.
- Bản gốc ghi "Luồng ảnh hướng" → sửa chính tả "Luồng ảnh hưởng".
- Thêm cột FR-ID ở mục 3 để nối với mục 4.x.
- Thêm mục 4.0 "Quy tắc nghiệp vụ dùng chung" (tùy chọn) và dòng "Áp dụng BR dùng chung" ở mỗi 4.x.3 để BR dùng chung chỉ định nghĩa một lần.
