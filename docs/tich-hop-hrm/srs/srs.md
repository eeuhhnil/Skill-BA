---
title: Tích hợp HRM — SRS
type: srs
feature: tich-hop-hrm
status: draft
version: 2
created: 2026-10-31
updated: 2026-11-06
inputs: ["confluence:60562967", "api-spec:TaiLieuDacTaApi_HoSoNhanVien.docx"]
confluence_page_id: 60562967
---

# Tích hợp HRM

## Lịch sử thay đổi tài liệu

| Ngày thay đổi | Vị trí thay đổi | Người viết | Mô tả thay đổi |
| :---- | :---- | :---- | :---- |
| 31/10/2026 | Toàn bộ | Nguyễn Thành Trung | Tạo mới |
| 06/11/2026 | 4.2 (thêm 4.2.4), 4.4 (thêm 4.4.4), Tài liệu liên quan, Open Questions | Thu Hồng (qua Claude) | Đối chiếu "Tài liệu đặc tả API EasyHRM — Nhóm API Hồ sơ nhân viên" với luồng nghiệp vụ FR-02/FR-04; bổ sung bảng mapping field API ↔ field màn hình; ghi nhận các điểm chưa khớp/chưa chốt vào `open-questions.md` |
| 06/11/2026 | 1.4 (thêm mới), 4.1.3 (ghi chú), Open Questions (OQ-HRM-10) | Thu Hồng (qua Claude) | Reviewer Gate: bổ sung mục 1.4 còn thiếu; phát hiện và ghi nhận gap API "kết nối" (FR-01 bước 4) chưa được tài liệu hóa ở đâu — chặn triển khai FR-01 |

## Tài liệu liên quan

| Tên tài liệu | Nguồn/Link |
| :---- | :---- |
| Tài liệu đặc tả API EasyHRM — Nhóm API Hồ sơ nhân viên (v1.00) | `TaiLieuDacTaApi_HoSoNhanVien.docx` (local, 05/11/2026) — 2 API: lấy danh sách hồ sơ nhân viên theo trang, lấy chi tiết hồ sơ nhân viên |
| SRS gốc trên Confluence | https://confluence-sds.softdreams.vn:8090/spaces/EP/pages/60562967 (v14, sửa 04/11/2026 bởi Nguyễn Thành Trung BA EP) |

## 1. Tổng Quan

### 1.1 Mục đích

Chức năng Kết nối EasyHRM được xây dựng nhằm liên kết tài khoản EasyHRM của doanh nghiệp với EasyPOS, giúp chủ cửa hàng có thể dùng dữ liệu nhân sự từ EasyHRM ngay trong EasyPOS mà không phải nhập lại thủ công, và tiến hành cung cấp tài khoản cho nhân viên theo tài khoản của HRM.

EasyHRM là sản phẩm của Softdreams.

### 1.2 Đối tượng sử dụng

| Role | Mô tả |
| :---- | :---- |
| Chủ cửa hàng / người được phân quyền quản lý Đối tác tích hợp | Kết nối tới EasyHRM; lấy nhân viên về EasyPOS; đẩy hoa hồng sang EasyHRM. |

### 1.3 Phạm vi áp dụng

Áp dụng cho loại hình kinh doanh: Spa & Nails

Áp dụng cho nền tảng: Web và Mobile

### 1.4 Tổng quan luồng nghiệp vụ (Business process)

*Bản gốc trên Confluence chưa có mục này — tóm tắt dưới đây dựng lại từ mục đích của 4 FR ở mục 3, chỉ để nắm bức tranh tổng quan.*

```mermaid
flowchart LR
    A[Chủ cửa hàng kết nối EasyHRM\nFR-01] --> B[Lấy nhân viên từ EasyHRM\nFR-02]
    B --> C[Nhân viên bán hàng trên EasyPOS]
    C --> D[Hoa hồng phát sinh theo ngày]
    D --> E[Đẩy hoa hồng sang EasyHRM\nFR-03]
    F[Nhân viên nghỉ việc trên EasyHRM] --> G[Tự động ngừng hoạt động tài khoản EasyPOS\nFR-04]
    B -.cung cấp nhân viên theo dõi.-> G
```

## 2. Yêu cầu người dùng

**Câu chuyện người dùng.** Doanh nghiệp bán hàng trên EasyPOS, còn hồ sơ nhân sự, chấm công và tính lương nằm trên EasyHRM. Hai hệ thống không liên kết với nhau, nên mọi thông tin đi từ hệ thống này sang hệ thống kia đều do chủ cửa hàng (hoặc người làm lương) tự tay đưa sang: tạo lại từng nhân viên, chép hoa hồng cuối kỳ, khoá tài khoản khi có người nghỉ. Mỗi việc đều tốn công, dễ sót hoặc sai, và khi sai thì hậu quả rơi vào lương nhân viên hoặc an toàn dữ liệu bán hàng.

| US-ID | Vai trò | Vấn đề gặp phải | Mong muốn | Giá trị đem lại |
| :---- | :---- | :---- | :---- | :---- |
| US-01 | Chủ cửa hàng | Nhân viên và lương nằm trên EasyHRM nhưng EasyPOS không có đường nào để lấy dữ liệu từ EasyHRM hay gửi dữ liệu sang EasyHRM. Muốn hai bên dùng chung thông tin thì chỉ còn cách tự nhập lại ở cả hai nơi | Kết nối EasyHRM vào EasyPOS bằng mã số thuế, tên đăng nhập và mật khẩu EasyHRM mà tôi đang dùng | Thiết lập một lần là EasyPOS dùng được dữ liệu EasyHRM; tôi tự làm được, không phải nhờ ai cài đặt |
| US-05 | Chủ cửa hàng | Nhân viên đã có đủ hồ sơ trên EasyHRM nhưng để họ đăng nhập bán hàng, tôi phải mở EasyPOS tạo từng tài khoản: gõ lại tên, số điện thoại, email, chọn chi nhánh, chọn vai trò. Nhiều nhân viên hoặc nhiều chi nhánh thì mất nhiều thời gian; gõ sai số điện thoại hoặc email thì nhân viên không đăng nhập được hoặc thông tin lệch giữa hai hệ thống | Lấy nhân viên từ EasyHRM về EasyPOS và chọn trước chi nhánh làm việc, vai trò của họ | Nhân viên có tài khoản đăng nhập EasyPOS nhanh, thông tin khớp EasyHRM, không phải gõ lại từng người |
| US-06 | Chủ cửa hàng | Có người đã được tạo tay trên EasyPOS (đã bán hàng, đã có hoa hồng) và cũng có trên EasyHRM với cùng số điện thoại. Nếu lấy về mà hệ thống tạo thêm tài khoản mới thì một người thành hai người, đơn hàng và hoa hồng bị chia đôi; nếu tự ghi đè thì thông tin đang dùng bị đổi mà tôi không hay biết | Được cảnh báo khi số điện thoại của nhân viên EasyHRM đã được đăng ký trên EasyPOS | Không tạo trùng người, không mất hoặc bị đổi dữ liệu nhân viên đang dùng ngoài ý muốn |
| US-07 | Chủ cửa hàng | Hoa hồng được tính trên EasyPOS (theo đơn hàng, theo chi nhánh) nhưng lương lại tính trên EasyHRM. Đến kỳ lương, người làm lương phải lấy báo cáo hoa hồng từ EasyPOS, tự cộng hoa hồng của từng nhân viên (bán ở nhiều chi nhánh thì cộng nhiều nơi) rồi gõ sang EasyHRM. Việc này lặp lại mỗi kỳ, dễ cộng sót chi nhánh, gõ nhầm số, nhập nhầm người; sai thì lương nhân viên sai và phải tra ngược từng ngày để sửa | Hoa hồng của nhân viên tự gửi sang EasyHRM khi hết ngày; khi cần (đã tắt gửi tự động, cần gửi lại) thì xem trước số liệu của một ngày rồi gửi thủ công | EasyHRM tính lương đúng và đủ hoa hồng mà không phải nhập tay; tôi vẫn kiểm soát được số liệu từng ngày trước khi gửi |
| US-08 | Chủ cửa hàng | Nhân viên nghỉ việc trên EasyHRM nhưng EasyPOS không biết, tôi phải tự nhớ vào Danh sách nhân viên khoá tài khoản đúng ngày. Quên hoặc khoá chậm thì người đã nghỉ vẫn đăng nhập, bán hàng và xem được dữ liệu theo quyền đã gán; nhiều chi nhánh, nhiều người nghỉ thì rất dễ sót | Tài khoản EasyPOS của nhân viên tự ngừng hoạt động đúng ngày ngừng làm việc trên EasyHRM | Nhân viên đã nghỉ không còn đăng nhập và bán hàng được; tôi không phải nhớ và không phải khoá tay từng tài khoản |

## 3. Danh sách các chức năng

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng | Độ ưu tiên |
| :---- | :---- | :---- | :---- | :---- | :---- |
| FR-01 | Chủ cửa hàng | Đối tác tích hợp; popup Kết nối EasyHRM; màn chi tiết EasyHRM | Kết nối EasyHRM | Kết nối, xem thông tin kết nối, cập nhật tài khoản, gỡ kết nối EasyHRM | P1 |
| FR-02 | Chủ cửa hàng | Danh sách nhân viên; Lấy nhân viên từ EasyHRM | Lấy nhân viên từ EasyHRM | Lấy nhân viên mới từ EasyHRM, chọn chi nhánh làm việc (nhiều chi nhánh), gán vai trò (mặc định Nhân viên bán hàng), tạo tài khoản đăng nhập EasyPOS | P1 |
| FR-03 | Chủ cửa hàng | Gửi dữ liệu hoa hồng sang HRM | Đẩy hoa hồng sang EasyHRM | Gửi hoa hồng bán hàng của nhân viên từ EasyPOS sang EasyHRM để hỗ trợ tính lương | P1 |
| FR-04 | Chủ cửa hàng | Tự động ngầm | Tự động ngưng hoạt động của nhân viên trên EasyPOS khi nhân viên trên EasyHRM nghỉ việc | Tự động ngưng hoạt động nhân viên trên EasyPOS khi nhân viên EasyHRM nghỉ việc để chặn truy cập tài khoản vào cửa hàng | P1 |

| Priority | Ý nghĩa |
| :---- | :---- |
| P1 | Bắt buộc, ảnh hưởng trực tiếp đến nghiệp vụ chính |

## 4. Chi tiết các chức năng

### 4.1. FR-01 – Kết nối EasyHRM

#### 4.1.1. Màn hình chức năng

**Màn Đối tác tích hợp — thẻ EasyHRM** (nhóm "Nhân sự")

| Tên trường | Kiểu dữ liệu | Mô tả | Rule | Xử lý |
| :---- | :---- | :---- | :---- | :---- |
| Nhóm "Nhân sự" | Tiêu đề nhóm | Nhóm chứa thẻ EasyHRM, nằm sau các nhóm Vận chuyển, F&B, Thương mại điện tử | | |
| Thẻ EasyHRM | Card | Gồm icon EasyHRM, tên "EasyHRM", tag trạng thái, mô tả, nút hành động | | |
| ↳ Tag "Đã kết nối" | Tag | Báo EasyHRM đã kết nối | Chỉ hiển thị khi đã kết nối | |
| ↳ Mô tả | Text | "Kết nối EasyHRM để liên kết danh sách nhân viên." | | |
| ↳ Nút "Kết nối ngay" | Button (primary) | Mở popup Kết nối EasyHRM | Chỉ hiển thị khi chưa kết nối | Mở popup Kết nối EasyHRM |

**Popup Kết nối EasyHRM** — Hiển thị khi bấm "Kết nối ngay"

| Tên trường | Kiểu dữ liệu | Mô tả | Rule | Xử lý |
| :---- | :---- | :---- | :---- | :---- |
| Phần đầu popup | Hình minh hoạ | Logo EasyPOS và logo EasyHRM nối nhau bằng biểu tượng liên kết; tiêu đề "Kết nối EasyHRM"; mô tả "Kết nối EasyHRM với EasyPOS để quản lý nhân sự thuận tiện và hiệu quả hơn." | | |
| Nút đóng (X) | Button | Đóng popup | | Đóng popup, không lưu |
| Mã số thuế | Text Input | Mã số thuế của doanh nghiệp trên EasyHRM; placeholder "Nhập mã số thuế" | Bắt buộc; chỉ được nhập số; tối đa 50 ký tự | |
| Tên đăng nhập | Text Input | Tên đăng nhập EasyHRM; placeholder "Nhập tên đăng nhập EasyHRM" | Bắt buộc; tối đa 50 ký tự; tự cắt khoảng trắng đầu/cuối | |
| Mật khẩu | Password Input | Mật khẩu EasyHRM; placeholder "Nhập mật khẩu" | Bắt buộc; tối đa 50 ký tự; mặc định ẩn ký tự | |
| ↳ Biểu tượng con mắt | Icon button | Hiện/ẩn mật khẩu | | Bấm để chuyển giữa hiện và ẩn mật khẩu |
| Nút "Thoát" | Button (secondary) | Đóng popup | | Đóng popup, không lưu |
| Nút "Kết nối" | Button (primary) | Lưu kết nối | | Thực hiện luồng chính bước 4 |

Validate & thông báo lỗi (popup Kết nối EasyHRM):

| Trường | Điều kiện lỗi | Thông báo hiển thị |
| :---- | :---- | :---- |
| Mã số thuế | Để trống | "Vui lòng nhập mã số thuế" |
| Tên đăng nhập | Để trống | "Vui lòng nhập tên đăng nhập" |
| Mật khẩu | Để trống | "Vui lòng nhập mật khẩu" |

Khi bấm "Kết nối" mà còn lỗi: không lưu, giữ nguyên popup, hiện thông báo lỗi dưới từng trường lỗi (chữ đỏ) và viền đỏ ô nhập.

**Popup Kết nối thành công**

| Tên trường | Kiểu dữ liệu | Mô tả | Rule | Xử lý |
| :---- | :---- | :---- | :---- | :---- |
| Icon EasyHRM | Hình ảnh | | | |
| Tiêu đề | Text | "Kết nối EasyHRM thành công" | | |
| Nội dung | Text | "Tự động tạo tài khoản đăng nhập EasyPOS cho nhân viên từ danh sách trên EasyHRM." | | |
| Nút "Để sau" | Button (secondary) | Đóng popup, ở lại màn Đối tác tích hợp | | Đóng popup |
| Nút "Đồng bộ nhân viên ngay" | Button (primary) | Chuyển sang lấy nhân viên | Tên nút chốt theo FR-02 | Đóng popup, chuyển sang màn Danh sách nhân viên và bắt đầu lấy nhân viên (FR-02) |

**Thông báo (toast):** Toast "Kết nối thành công".

**Popup Chi tiết** — Hiển thị khi bấm "Chi tiết"

| Tên trường | Kiểu dữ liệu | Mô tả | Rule | Xử lý |
| :---- | :---- | :---- | :---- | :---- |
| Biểu tượng cảnh báo | Icon | Cảnh báo | | |
| Tiêu đề | Text | "Gỡ EasyHRM?" | | |
| Nội dung | Text | "Gỡ EasyHRM sẽ ngừng hoạt động các nhân viên được tạo từ EasyHRM ({số} nhân viên). Họ sẽ không đăng nhập được. Lịch sử đơn hàng và hoa hồng được giữ nguyên." | {số} = số nhân viên đang hoạt động được tạo từ EasyHRM (FR-02) | |
| Nút "Hủy bỏ" | Button (secondary) | Đóng popup | | Đóng popup, không gỡ |
| Nút "Gỡ" | Button (destructive) | Xác nhận gỡ | | Thực hiện luồng rẽ nhánh 6a |

**Popup Gỡ EasyHRM?** — Hiển thị khi bấm "Gỡ kết nối" trong popup Kết nối EasyHRM (chế độ đã kết nối)

| Tên trường | Kiểu dữ liệu | Mô tả | Rule | Xử lý |
| :---- | :---- | :---- | :---- | :---- |
| Tiêu đề | Text | "Cảnh báo" | | |
| Nút đóng (X) | Button | Đóng popup | | Đóng popup, không ngắt kết nối |
| Nội dung | Text | "Ngắt kết nối sẽ ngừng hoạt động các nhân viên tạo từ EasyHRM. Bạn có muốn tiếp tục không?" | | |
| Nút "Hủy bỏ" | Button (tertiary) | Đóng popup | | Đóng popup, giữ nguyên kết nối |
| Nút "Xác nhận" | Button (primary) | Xác nhận ngắt kết nối | | Thực hiện luồng rẽ nhánh 6a |

#### 4.1.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Liên kết, xem, cập nhật và gỡ kết nối giữa EasyPOS và tài khoản EasyHRM của doanh nghiệp |
| Điều kiện kích hoạt | Người dùng có quyền quản lý Đối tác tích hợp và mở màn Đối tác tích hợp |
| Điều kiện tiên quyết | Doanh nghiệp đã có tài khoản EasyHRM (mã số thuế, tên đăng nhập, mật khẩu) |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Vào màn Đối tác tích hợp | Hiển thị nhóm Nhân sự với thẻ EasyHRM; chưa kết nối thì hiện nút "Kết nối ngay" (BR-hrm-001) |
| 2 | Bấm "Kết nối ngay" | Mở popup Kết nối EasyHRM, các ô để trống |
| 3 | Nhập mã số thuế, tên đăng nhập, mật khẩu EasyHRM | |
| 4 | Bấm "Kết nối" | Kiểm tra các thông tin bắt buộc. BE: Lưu kết nối cho doanh nghiệp. Đóng popup, thẻ EasyHRM chuyển sang tag "Đã kết nối" |
| 5 | Bấm "Để sau" hoặc "Đồng bộ nhân viên ngay" | "Để sau" đóng popup. "Đồng bộ nhân viên ngay" đóng popup và chuyển sang chức năng lấy nhân viên (FR-02) |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | EasyHRM đã kết nối | Thẻ EasyHRM hiện tag "Đã kết nối" và chi tiết thay cho kết nối ngay |
| 4a | Bấm "Thoát" hoặc X khi chưa lưu | Đóng popup, không lưu, thẻ EasyHRM giữ nguyên trạng thái chưa kết nối |
| 5a | Từ màn chi tiết, bấm "Cập nhật tài khoản", sửa tên đăng nhập/mật khẩu, bấm "Lưu" | Kiểm tra validate các trường bắt buộc. Lưu tài khoản mới, mã số thuế giữ nguyên. Đóng popup, hiện toast "Cập nhật tài khoản thành công" |
| 6a | Từ màn chi tiết, bấm "Gỡ EasyHRM", bấm "Gỡ" ở popup xác nhận | Xoá kết nối; ngừng hoạt động các nhân viên được tạo từ EasyHRM, giữ nguyên lịch sử đơn hàng và hoa hồng (BR-hrm-006). Đóng popup, quay về màn Đối tác tích hợp, thẻ EasyHRM về trạng thái chưa kết nối, hiện toast "Đã gỡ EasyHRM" |
| 6b | Bấm "Hủy bỏ" ở popup Gỡ EasyHRM? | Đóng popup, giữ nguyên kết nối |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 4b | Bỏ trống mã số thuế | "Vui lòng nhập mã số thuế" | Không lưu, giữ popup, viền đỏ ô Mã số thuế |
| 4c | Bỏ trống tên đăng nhập | "Vui lòng nhập tên đăng nhập" | Không lưu, giữ popup, viền đỏ ô Tên đăng nhập |
| 4d | Bỏ trống mật khẩu | "Vui lòng nhập mật khẩu" | Không lưu, giữ popup, viền đỏ ô Mật khẩu |

#### 4.1.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hrm-001 | Mỗi doanh nghiệp chỉ có tối đa một kết nối EasyHRM. Chưa kết nối thì thẻ hiện nút "Kết nối ngay"; đã kết nối thì thẻ hiện tag "Đã kết nối" và nút "Quản lý". |
| BR-hrm-004 | Khi bấm "Kết nối", hệ thống lưu kết nối ngay sau khi kiểm tra các ô bắt buộc mà không kiểm tra tài khoản có đăng nhập được EasyHRM hay không. |
| BR-hrm-006 | Khi gỡ EasyHRM: ngừng hoạt động các nhân viên được tạo từ EasyHRM, các nhân viên này không đăng nhập được EasyPOS. Lịch sử đơn hàng và hoa hồng của họ được giữ nguyên. Nhân viên không tạo từ EasyHRM không bị ảnh hưởng. |

> [!WARNING] **Chưa có tài liệu cho API "kết nối" dùng ở bước 4.** Tài liệu API chỉ mô tả xác thực bằng **ApiKey tĩnh** cấp sẵn ngoài phạm vi tài liệu (mục III) — không có endpoint nào nhận mã số thuế/tên đăng nhập/mật khẩu để xác thực hoặc đổi lấy ApiKey. BR-hrm-004 ("không kiểm tra tài khoản có đăng nhập được EasyHRM hay không") càng cho thấy EasyPOS hiện cũng chưa gọi API nào để xác thực 3 trường này lúc "Kết nối". Cần làm rõ cách EasyPOS lấy ApiKey cho từng doanh nghiệp và mục đích thật sự của popup này — xem Open Question **OQ-HRM-10** (chặn triển khai FR-01).

### 4.2. FR-02 – Lấy nhân viên từ EasyHRM

#### 4.2.1. Màn hình chức năng

**Màn Danh sách nhân viên — phần bổ sung** (các cột và chức năng sẵn có của màn giữ nguyên)

| Tên trường | Kiểu dữ liệu | Mô tả | Rule | Xử lý |
| :---- | :---- | :---- | :---- | :---- |
| Nút "Lấy nhân viên từ EasyHRM" | Button (primary, có icon đồng bộ) | Nằm bên phải thanh công cụ phía trên bảng | Chưa kết nối EasyHRM thì bấm vào sẽ hiện popup gợi ý chuyển sang Đối tác tích hợp | Đã kết nối: mở popup hỏi lấy danh sách |
| Cột "Tên nhân viên" | Table column | Tên nhân viên | | |
| ↳ Tag "EasyHRM" | Tag (xanh) | Đứng sau tên nhân viên | Chỉ hiện ở nhân viên được tạo từ EasyHRM | |
| Cột "Trạng thái" | Table column | Tag trạng thái của nhân viên | Nhân viên mới tạo từ EasyHRM có tag "Đang hoạt động" | |

**Popup Lấy nhân viên từ EasyHRM — trạng thái đang lấy** — Hiển thị ngay khi popup mở, đến khi lấy xong thì tự chuyển sang bước 1 (nhiều chi nhánh) hoặc màn xác nhận (một chi nhánh) trong cùng popup. Chỉ có nút đóng (X); không có nút nào khác.

| Tên trường | Kiểu dữ liệu | Mô tả |
| :---- | :---- | :---- |
| Icon EasyHRM và biểu tượng đang tải | Hình ảnh + Spinner | Icon EasyHRM cạnh vòng quay đang tải, căn giữa |
| Tiêu đề | Text | "Đang lấy nhân viên từ EasyHRM" |
| Mô tả | Text | "Vui lòng chờ trong giây lát. Chưa có dữ liệu nào được ghi vào EasyPOS." |

**Popup Lấy nhân viên từ EasyHRM — bước 1: Chọn chi nhánh** (chỉ doanh nghiệp nhiều chi nhánh)

| Tên trường | Kiểu dữ liệu | Mô tả | Rule | Xử lý |
| :---- | :---- | :---- | :---- | :---- |
| Thanh bước | Stepper | Hai bước: "1 Chọn chi nhánh" — "2 Gán vai trò" | Bước hiện tại tô xanh; bước đã xong hiện dấu tick | |
| Cảnh báo SĐT đã được đăng ký | Banner cảnh báo (nền vàng) | "{N} nhân viên có SĐT đã được đăng ký trên EasyPOS. Nếu tiếp tục, thông tin nhân viên hiện tại sẽ bị thay thế bằng dữ liệu từ EasyHRM. Bấm "Bỏ qua" để giữ nguyên thông tin cũ." | Chỉ hiện khi còn ít nhất 1 dòng đã đăng ký SĐT | |
| Ô tìm kiếm | Text Input | Placeholder "Tìm theo tên, số điện thoại, email" | Tìm không phân biệt hoa thường; lọc ngay khi gõ và khi bấm "Tìm kiếm" | |
| Ô chọn nhanh chi nhánh | Multi-select (chip + dropdown) | Placeholder "Chọn chi nhánh"; nguồn là danh sách chi nhánh của doanh nghiệp | Chọn nhiều được; áp dụng ngay cho toàn bộ nhân viên mới, ghi đè lựa chọn riêng từng dòng; mặc định để trống | Mở dropdown danh sách chi nhánh |
| Bảng nhân viên mới | Table | Mỗi dòng là một nhân viên có trên EasyHRM nhưng chưa có trên EasyPOS | Trống thì hiện "Không có nhân viên trên EasyHRM" | |
| ↳ Tên nhân viên | Text | Lấy từ EasyHRM | Dòng có SĐT đã đăng ký có thêm tag "SĐT đã được đăng ký" | |
| ↳ Số điện thoại | Text | Lấy từ EasyHRM | | |
| ↳ Email | Text | Lấy từ EasyHRM | | |
| ↳ Chi nhánh làm việc | Multi-select (chip + dropdown) | Chi nhánh nhân viên làm việc; nguồn là danh sách chi nhánh của doanh nghiệp | Chọn nhiều được; mặc định để trống; bỏ một chi nhánh thì vai trò đã chọn ở chi nhánh đó bị xoá | Chọn chi nhánh thì tự gán vai trò mặc định ở chi nhánh đó |
| ↳ Thao tác: nút "Bỏ qua" | Button (secondary) | Cột "Thao tác" cuối dòng | Chỉ hiện ở dòng có SĐT đã được đăng ký | Bỏ dòng khỏi danh sách: không tạo, không thay thế |
| Nút "Tiếp tục" | Button (primary) | Sang bước 2 | Khoá khi danh sách trống hoặc còn nhân viên chưa chọn chi nhánh | Đóng popup bước 1, mở popup bước 2; thực hiện luồng chính bước 6 |

**Popup Lấy nhân viên từ EasyHRM — bước 2: Gán vai trò**

| Tên trường | Kiểu dữ liệu | Mô tả | Rule | Xử lý |
| :---- | :---- | :---- | :---- | :---- |
| Tab chi nhánh | Tab | Mỗi tab là một chi nhánh, hiện tên chi nhánh và số nhân viên làm ở chi nhánh đó | Chỉ hiện chi nhánh có ít nhất một nhân viên được chọn ở bước 1 | Bấm tab: bảng chỉ hiện nhân viên làm ở chi nhánh đó |
| ↳ Tên nhân viên, Số điện thoại, Email | Text | Như bước 1 | Chỉ đọc | |
| ↳ Vai trò tại {tên chi nhánh} | Multi-select (chip + dropdown) | Vai trò của nhân viên tại chi nhánh đang chọn; placeholder "Chưa có vai trò" | Bắt buộc có ít nhất một vai trò; mặc định "Nhân viên bán hàng"; nguồn là danh sách vai trò hiện có trên EasyPOS của chi nhánh | |
| Nút "Quay lại" | Button (secondary) | Quay về bước 1 | | Giữ nguyên các lựa chọn |
| Nút "Xác nhận đồng bộ" | Button (primary) | Tạo nhân viên trên EasyPOS | Khoá khi còn nhân viên chưa có vai trò ở bất kỳ chi nhánh nào | |

#### 4.2.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Lấy nhân viên mới từ EasyHRM về EasyPOS, chọn chi nhánh làm việc, gán vai trò và tạo tài khoản đăng nhập EasyPOS cho họ |
| Điều kiện kích hoạt | Người dùng có quyền xem Danh sách nhân viên và quyền thêm nhân viên |
| Điều kiện tiên quyết | EasyHRM đã kết nối (FR-01); thông tin kết nối còn đúng |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Vào màn Danh sách nhân viên | Hiển thị danh sách nhân viên và nút "Lấy nhân viên từ EasyHRM" |
| 2 | Bấm "Lấy nhân viên từ EasyHRM" | Mở popup hỏi lấy danh sách |
| 3 | Bấm "Lấy dữ liệu" | Đóng popup hỏi, mở popup Lấy nhân viên ở trạng thái đang lấy. **BE:** Gọi API lấy danh sách hồ sơ nhân viên (4.2.4) để lấy danh sách nhân viên đang hoạt động trên EasyHRM, đối chiếu SĐT với nhân viên đã có trên EasyPOS để đánh dấu dòng đã đăng ký (BR-hrm-009); chưa ghi gì vào EasyPOS |
| 4 | | Lấy xong, popup chuyển sang bước 1 trong cùng popup, hiện danh sách nhân viên mới, ô chi nhánh để trống; nếu có dòng đã đăng ký SĐT thì hiện banner cảnh báo và tag |
| 5 | Chọn chi nhánh làm việc cho từng nhân viên, hoặc dùng ô chọn nhanh (BR-hrm-011) | Nút "Tiếp tục" luôn mở để chuyển sang bước tiếp theo |
| 6 | Bấm "Tiếp tục" | Đóng popup bước 1, mở popup bước 2 "Gán vai trò", mỗi nhân viên có sẵn vai trò mặc định ở mỗi chi nhánh đã chọn |
| 7 | Đổi vai trò nếu cần, chuyển tab sang từng chi nhánh | Nút "Xác nhận đồng bộ" mở khi mọi nhân viên có vai trò ở mọi chi nhánh đã chọn |
| 8 | Bấm "Xác nhận đồng bộ" | Trong một giao dịch, tạo tài khoản nhân viên cho từng người, gán chi nhánh và vai trò, đánh dấu nguồn EasyHRM, ghi thời điểm lấy lần cuối. Đóng popup, chuyển về màn Đối tác tích hợp, mở popup Kết quả với số nhân viên tạo mới |
| 9 | Bấm "Đóng" ở popup Kết quả | Đóng popup. Khi vào lại Danh sách nhân viên thấy nhân viên mới được thêm thành công |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Vừa kết nối thành công, bấm "Lấy danh sách nhân viên" ở popup Kết nối thành công (FR-01 bước 6) | Chuyển sang màn Danh sách nhân viên và thực hiện từ bước 3 |
| 3a | Bấm "Thoát" hoặc X ở popup hỏi | Đóng popup, không lấy |
| 3b | Bấm X khi popup đang ở trạng thái đang lấy | Đóng popup. Bỏ kết quả lấy về. Không ghi gì vào EasyPOS |
| 4a | EasyHRM không có nhân viên mới (mọi nhân viên đã có trên EasyPOS hoặc EasyHRM không có nhân viên) | Bước 1 hiện trạng thái trống "Không có nhân viên mới trên EasyHRM"; nút "Tiếp tục" khoá |
| 5a | Gõ từ khoá hoặc bấm "Tìm kiếm" | Lọc danh sách theo tên, số điện thoại, email; từ khoá giữ nguyên khi sang bước 2 và quay lại |
| 5b | Chọn chi nhánh ở ô chọn nhanh | Áp dụng cho toàn bộ nhân viên mới, ghi đè lựa chọn riêng |
| 5c | Bỏ một chi nhánh của nhân viên | Chip chi nhánh biến mất; vai trò của nhân viên ở chi nhánh đó bị xoá; nếu không còn chi nhánh nào thì nút "Tiếp tục" khoá |
| 6a | Bấm "Thoát" hoặc X ở bước 1 hoặc bước 2 | Đóng popup, bỏ dữ liệu đã chọn. Không ghi gì vào EasyPOS |
| 7a | Bấm "Quay lại" ở bước 2 | Mở lại bước 1, giữ nguyên chi nhánh đã chọn |
| 7b | Bấm tab chi nhánh khác | Bảng hiện nhân viên của chi nhánh đó |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 3c | API lấy danh sách hồ sơ nhân viên trả lỗi (HTTP 401/403, hoặc `code` khác "00" — 4.2.4) | Chưa chốt | Không mở được bước 1; xem OQ-HRM-01 |
| 8a | Tạo nhân viên thất bại do lỗi hệ thống | Toast "Không thể tạo nhân viên. Vui lòng thử lại." | Rollback toàn bộ, không tạo nhân viên nào; giữ popup và các lựa chọn đã chọn |

#### 4.2.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hrm-008 | Nút "Lấy nhân viên từ EasyHRM" chỉ thao tác được khi doanh nghiệp đã kết nối EasyHRM. Sau khi kết nối thành công, nút "Lấy danh sách nhân viên" ở popup Kết nối thành công đưa người dùng vào thẳng bước lấy, không hỏi lại. Nếu chưa kết nối thì điều hướng về kết nối đối tác tích hợp |
| BR-hrm-009 *(tham chiếu ở 4.2.2 bước 3, chưa có định nghĩa trong bản gốc Confluence — xem OQ-HRM-04)* | Quy tắc đối chiếu SĐT để đánh dấu dòng "đã đăng ký" trong bảng nhân viên mới |
| BR-hrm-010 | Từ lúc lấy đến lúc bấm "Xác nhận đồng bộ", hệ thống chưa ghi dữ liệu nào vào EasyPOS. Thoát, đóng popup hoặc bấm X ở bất kỳ bước nào đều không để lại dữ liệu |
| BR-hrm-011 *(tham chiếu ở 4.2.2 bước 5, chưa có định nghĩa trong bản gốc Confluence — xem OQ-HRM-04)* | Quy tắc áp dụng ô chọn nhanh chi nhánh |
| BR-hrm-015 | Tên, số điện thoại và email của nhân viên lấy từ EasyHRM và không sửa trong popup. Mật khẩu đăng nhập EasyPOS lấy từ EasyHRM và không hiển thị theo mô tả trên giao diện. Tài khoản tạo xong ở trạng thái "Đang hoạt động", đăng nhập EasyPOS được ngay. Tên đăng nhập của tài khoản và cách lấy mật khẩu chưa chốt — xem OQ-HRM-07 |

#### 4.2.4. Mapping dữ liệu API EasyHRM (Hồ sơ nhân viên)

*Bổ sung 06/11/2026, đối chiếu từ "Tài liệu đặc tả API EasyHRM — Nhóm API Hồ sơ nhân viên" v1.00.*

API dùng cho bước 3 (4.2.2): **GET `/api/StaffProfile/staff-profile-page`** — lấy danh sách hồ sơ nhân viên theo trang, xác thực bằng header `ApiKey` (quyền "Lấy thông tin hồ sơ nhân viên" — mã quyền 1). Tham số lọc hỗ trợ: `search` (tên), `departmentId`, `departmentName`, `unitCode`, `pageIndex`, `pageSize` (mặc định 20, khuyến nghị ≤ 100).

**Mapping field API ↔ field màn hình (bước 1 — bảng nhân viên mới):**

| Field hiển thị (FR-02) | Field API (`result.data[]`) | Ghi chú |
| :---- | :---- | :---- |
| Tên nhân viên | `name` | |
| Số điện thoại (dùng đối chiếu BR-hrm-009) | `phone` | |
| Email | `companyEmail` **hoặc** `personalEmail` — chưa chốt API trả về `companyEmail` ở bản ghi rút gọn của API danh sách; `personalEmail` chỉ có trong bảng mô tả đầy đủ (VI.2) | Xem OQ-HRM-02 |
| *(khoá liên kết nội bộ, không hiển thị)* | `id` (chuỗi 32 ký tự) | Lưu làm khoá liên kết nhân viên EasyHRM ↔ tài khoản EasyPOS; dùng để gọi lại API chi tiết (IV.2) và để FR-04 theo dõi `workStatus`/`leaveJobDate` sau này |
| *(không hiển thị ở bảng bước 1, nhưng có trong API)* | `code`, `attendanceCode`, `department`, `title`, `avatar`, `unitCode` | Không được dùng ở FR-02 hiện tại; `department`/`title` là phòng ban/chức danh **nội bộ EasyHRM**, khác khái niệm "Chi nhánh làm việc"/"Vai trò" của EasyPOS — xem OQ-HRM-05 |
| Chi nhánh làm việc, Vai trò tại {chi nhánh} | *(không có field API tương ứng)* | Người dùng chọn tay trong EasyPOS; EasyHRM không cung cấp khái niệm chi nhánh bán hàng |

**Lọc nhân viên "đang hoạt động":** API `staff-profile-page` trả về **cả nhân viên đã nghỉ việc** (ghi chú tại IV.1: "Kết quả gồm cả nhân viên đã nghỉ việc; dùng trường `workStatus` để phân biệt"), trong khi bước 3 của luồng chính (4.2.2) yêu cầu "lấy danh sách nhân viên **đang hoạt động**". → BE cần tự lọc `workStatus = 0` ("Đang làm việc", theo Bảng mô tả 5 của API) khi dựng danh sách cho FR-02; API không có tham số lọc theo `workStatus`. Xem OQ-HRM-03.

**Khoá chống trùng (BR-hrm-009):** đối chiếu theo `phone` của API với số điện thoại nhân viên đã có trên EasyPOS — đúng với mô tả US-06 (chỉ nói "số điện thoại"), chưa thấy fallback theo `code` (mã nhân viên HRM) nếu một nhân viên EasyPOS không còn số điện thoại gốc hoặc đổi số. Ghi nhận cùng OQ-HRM-04 vì BR-hrm-009 chưa có định nghĩa chính thức.

**Mã lỗi/xác thực (dùng cho luồng lỗi 3c):** API trả `code` trong body (00 thành công, 01 thiếu/sai dữ liệu, 02 không tìm thấy, 09 vượt rate-limit, 99 lỗi xử lý khác) hoặc HTTP 401/403 khi thiếu/sai ApiKey — hai trường hợp 401/403 **không** có `result/code/errorMessage`. Luồng lỗi 3c của FR-02 hiện chưa mô tả cách hiển thị các trường hợp này cho người dùng.

### 4.3. FR-03 – Đẩy hoa hồng sang EasyHRM

#### 4.3.1. Màn hình chức năng

**Popup Gửi hoa hồng sang EasyHRM** — Hiển thị khi bấm "Gửi EasyHRM" và EasyHRM đã kết nối

| Tên trường | Kiểu dữ liệu | Mô tả | Rule | Xử lý |
| :---- | :---- | :---- | :---- | :---- |
| Khung "Gửi tự động" | Khung có tiêu đề, mô tả, công tắc | Bật/tắt việc hệ thống tự gửi hoa hồng hết ngày (BR-hrm-022) | | |
| ↳ Công tắc | Switch | Bật/tắt Gửi tự động | Mặc định bật; đổi là lưu ngay | Hiện toast "Đã bật/tắt gửi tự động" |
| Ngày hoa hồng | Date picker | Chọn ngày hoa hồng cần xem và gửi | Mặc định hôm qua; chỉ chọn từ hôm qua trở về trước (BR-hrm-023) | Đổi ngày thì bảng tải lại |
| Bảng xem trước | Table | Dữ liệu hoa hồng của ngày đang chọn sẽ được gửi sang EasyHRM; chỉ để xem trước, không có cột trạng thái gửi (BR-hrm-024) | Chỉ gồm nhân viên đã liên kết EasyHRM có hoa hồng phát sinh trong ngày (BR-hrm-021) | |
| ↳ Nhân viên, Số sản phẩm, Hoa hồng thực nhận | Text/Number | Hoa hồng thực nhận gộp tất cả chi nhánh (BR-hrm-021) | | |
| Thông tin nhân viên không thuộc EasyHRM | Banner thông tin | "{N} nhân viên có hoa hồng nhưng không thuộc EasyHRM nên không được gửi." | Chỉ hiện khi có | |
| Nút "Gửi sang EasyHRM" | Button (primary) | Gửi thủ công hoa hồng của ngày đang chọn | Khoá khi bảng trống | Thực hiện luồng chính bước 4 |

**Thông báo (toast):** "Gửi hoa hồng thành công sang EasyHRM" / "Đã bật/tắt gửi tự động" / "Gửi hoa hồng sang EasyHRM thất bại. Vui lòng thử lại." (mockup chưa có).

#### 4.3.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Đẩy hoa hồng thực nhận theo ngày của nhân viên đã liên kết EasyHRM từ EasyPOS sang EasyHRM để EasyHRM tính lương, bằng hai cách: hệ thống tự gửi hết ngày, hoặc chủ cửa hàng gửi thủ công cho một ngày |
| Điều kiện kích hoạt | Gửi thủ công: người dùng mở màn Báo cáo hoa hồng nhân viên và bấm "Gửi EasyHRM". Gửi tự động: hết ngày, hệ thống tự chạy khi Gửi tự động đang bật |
| Điều kiện tiên quyết | EasyHRM đã kết nối (FR-01); nhân viên đã được lấy từ EasyHRM (FR-02) |

**Main flow – Luồng chính (gửi thủ công)**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Vào màn Báo cáo hoa hồng nhân viên | Hiển thị báo cáo; nhân viên đã liên kết EasyHRM có tag "EasyHRM"; thanh nút có "Gửi EasyHRM" |
| 2 | Bấm "Gửi EasyHRM" | Mở popup "Gửi hoa hồng sang EasyHRM", ngày hoa hồng mặc định là hôm qua. BE: Lấy hoa hồng thực nhận của ngày đó, gộp các chi nhánh, của từng nhân viên đã liên kết (BR-hrm-021) |
| 3 | Chọn "Ngày hoa hồng" khác nếu cần | Bảng tải lại theo ngày chọn (BR-hrm-023) |
| 4 | Bấm "Gửi sang EasyHRM" | **BE: Gửi hoa hồng sang EasyHRM — chưa có tài liệu API cho chiều gửi này, xem OQ-HRM-06.** FE: Hiện toast "Gửi hoa hồng thành công sang EasyHRM"; popup giữ nguyên |
| 5 | Bấm "Đóng" hoặc X | Đóng popup, quay về màn báo cáo |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Hết ngày, Gửi tự động đang bật, EasyHRM đã kết nối | Tự động gửi hoa hồng thực nhận của ngày vừa hết (BR-hrm-022) |
| 2b | Chưa kết nối EasyHRM | Điều hướng về màn đối tác tích hợp |
| 3a | Ngày đang chọn không có nhân viên đã liên kết nào có hoa hồng | "Không có hoa hồng phát sinh trong ngày này để gửi."; nút "Gửi sang EasyHRM" khoá |
| 4a | Gửi lại cho ngày đã gửi | Số liệu mới thay thế số liệu cũ của ngày đó trên EasyHRM (BR-hrm-023) |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1b | Gửi tự động thất bại | Không có (không có người dùng thao tác) | Chưa chốt: có tự gửi bù ở lần chạy sau không, ai được báo — OQ-HRM-08 |
| 4b | Gửi thủ công thất bại (mất kết nối EasyHRM, EasyHRM từ chối, kỳ lương đã khoá…) | "Gửi hoa hồng sang EasyHRM thất bại. Vui lòng thử lại." | Không coi là đã gửi; popup giữ nguyên. Gửi thất bại một phần hay toàn bộ chưa chốt — OQ-HRM-08 |

#### 4.3.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hrm-021 | Chỉ nhân viên đã liên kết EasyHRM (lấy từ EasyHRM, FR-02) mới được gửi hoa hồng; nhân viên tạo thủ công không được gửi. Mỗi nhân viên mỗi ngày gửi một số duy nhất là hoa hồng thực nhận trong ngày, gộp tất cả chi nhánh. Nhân viên đã ngừng hoạt động (FR-04) vẫn được gửi hoa hồng của những ngày trước ngày ngừng. Dữ liệu gửi sang EasyHRM gồm nhân viên, ngày và hoa hồng thực nhận |
| BR-hrm-022 | Gửi tự động: công tắc mặc định bật, áp dụng cho toàn doanh nghiệp. Chỉ gửi những ngày từ ngày nhân viên được liên kết; không gửi bù tự động các ngày trước đó khi bật lại muộn |
| BR-hrm-023 | Gửi thủ công: chọn một ngày từ hôm qua trở về trước, không phụ thuộc công tắc "Gửi tự động". Gửi lại cho ngày đã gửi thì số liệu mới thay thế số liệu cũ trên EasyHRM |
| BR-hrm-024 | Bảng trong popup chỉ là dữ liệu xem trước, không hiển thị trạng thái đã gửi hay lỗi |
| BR-hrm-025 | Khi EasyHRM chưa kết nối, hệ thống không gửi hoa hồng (cả tự động lẫn thủ công). Gỡ kết nối thì ngừng gửi; kết nối lại thì hoa hồng gửi tiếp từ ngày kết nối lại, không gửi bù tự động |

> [!NOTE] "Tài liệu đặc tả API EasyHRM — Nhóm API Hồ sơ nhân viên" chỉ có 2 API **chiều EasyHRM → EasyPOS** (GET danh sách, GET chi tiết hồ sơ). FR-03 cần một API **chiều EasyPOS → EasyHRM** (nhận hoa hồng) hoàn toàn khác, không nằm trong tài liệu này — xem OQ-HRM-06.

### 4.4. FR-04 – Ngừng hoạt động tài khoản khi nhân viên nghỉ việc trên EasyHRM

#### 4.4.1. Màn hình chức năng

Không thêm màn hình mới. Chức năng chạy tự động; kết quả hiện ở cột "Trạng thái" của màn Danh sách nhân viên.

| Tên trường | Kiểu dữ liệu | Mô tả |
| :---- | :---- | :---- |
| Cột "Trạng thái" | Cột bảng | Trạng thái hoạt động của từng nhân viên, căn giữa |
| ↳ Tag "Đang hoạt động" | Tag (nền xanh) | Tài khoản đăng nhập được EasyPOS |
| ↳ Tag "Ngừng hoạt động" | Tag (nền xám) | Tài khoản đã ngừng, không đăng nhập được EasyPOS |

#### 4.4.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Tự động ngừng hoạt động tài khoản EasyPOS của nhân viên khi nhân viên đó nghỉ việc trên EasyHRM |
| Điều kiện kích hoạt | Nhân viên lấy từ EasyHRM (FR-02) có ngày ngừng làm việc trên EasyHRM, và ngày đó tới |
| Điều kiện tiên quyết | EasyHRM đang kết nối (FR-01); nhân viên đã được lấy về EasyPOS và đang "Đang hoạt động" |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Không có, hệ thống tự thực hiện khi ngày ngừng làm việc của nhân viên tới | **BE:** Kiểm tra dữ liệu hồ sơ nhân viên từ EasyHRM (4.4.4), chuyển tài khoản EasyPOS sang "Ngừng hoạt động"; nhân viên không đăng nhập được EasyPOS; giữ nguyên lịch sử đơn hàng và hoa hồng (BR-hrm-019, BR-hrm-020) |
| 2 | Chủ cửa hàng vào màn Danh sách nhân viên | FE: Nhân viên đó hiện tag "Ngừng hoạt động" |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Nhân viên đã có ngày ngừng làm việc nhưng ngày đó chưa tới | Tài khoản vẫn "Đang hoạt động", đăng nhập bình thường |
| 1b | Nhân viên không lấy từ EasyHRM (tạo thủ công) | Không bị ảnh hưởng |
| 2a | Nhân viên đã ngừng hoạt động đăng nhập EasyPOS | Không đăng nhập được |

**Exception flow – Luồng lỗi:** chưa mô tả — xem OQ-HRM-09 (bước 1 phụ thuộc cơ chế polling, chưa rõ cách xử lý khi gọi API thất bại).

#### 4.4.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hrm-019 | Nhân viên lấy từ EasyHRM (FR-02) mà trên EasyHRM có ngày ngừng làm việc thì đến ngày đó, hệ thống đồng thời chuyển tài khoản EasyPOS sang "Ngừng hoạt động". Ví dụ: ngừng làm việc ngày 15 thì tài khoản ngừng hoạt động từ ngày 15. Ngày ngừng làm việc chưa tới thì tài khoản vẫn "Đang hoạt động". Nhân viên không lấy từ EasyHRM không bị ảnh hưởng. "Ngày ngừng làm việc" là ngày đầu tiên nhân viên không làm, tài khoản ngừng từ 00:00 ngày đó |
| BR-hrm-020 | Khi tài khoản ngừng hoạt động vì nghỉ việc: chỉ đổi trạng thái, không xoá nhân viên; giữ nguyên lịch sử đơn hàng và hoa hồng (cùng nguyên tắc BR-hrm-006) |

#### 4.4.4. Mapping dữ liệu API EasyHRM (Hồ sơ nhân viên)

*Bổ sung 06/11/2026.*

Không có endpoint push/webhook trong tài liệu API — cả 2 API (`staff-profile-page`, `staff-profile-detail/{id}`) đều là **GET do EasyPOS chủ động gọi**. Để phát hiện nhân viên nghỉ việc, BE cần **tự polling định kỳ** (gọi lại theo `id` đã lưu từ FR-02, hoặc quét lại `staff-profile-page`) và kiểm tra:

| Khái niệm nghiệp vụ (BR-hrm-019) | Field API | Ghi chú |
| :---- | :---- | :---- |
| "Ngày ngừng làm việc" | `leaveJobDate` (datetime, nhóm "Thông tin công việc" — chỉ có ở API chi tiết IV.2) | Dùng để biết chính xác ngày 00:00 cần chuyển trạng thái |
| Xác nhận đã nghỉ việc | `workStatus = 1` ("Đã nghỉ việc", Bảng mô tả 5) | API danh sách (IV.1) cũng trả `workStatus` nên có thể dùng để lọc nhanh nhân viên cần kiểm tra chi tiết, trước khi gọi IV.2 lấy `leaveJobDate` chính xác |

Tần suất polling, vào thời điểm nào trong ngày, và cách BE biết cần theo dõi những `id` nào (chỉ nhân viên lấy từ EasyHRM qua FR-02) chưa được mô tả trong cả hai tài liệu nguồn — xem OQ-HRM-09.

## 5. Luồng ảnh hưởng

*Chưa có tài liệu Phân tích ảnh hưởng cho nghiệp vụ này.* Đề xuất chạy skill `impact-analysis` trước khi chuyển sang dev — ít nhất cần rà: màn Danh sách nhân viên (thêm cột/tag/nút), màn Đối tác tích hợp (thêm nhóm "Nhân sự"), Báo cáo hoa hồng nhân viên (thêm nút "Gửi EasyHRM"), cơ chế tạo tài khoản nhân viên hiện có (ảnh hưởng bởi tài khoản tạo từ nguồn EasyHRM), và job nền (scheduler) nếu EasyPOS hiện chưa có hạ tầng polling định kỳ cho tích hợp ngoài.
