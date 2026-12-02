---
title: EasyPos Connect (Tool In) — SRS
type: srs
feature: easypos-connect-tool-in
status: final
version: 2
created: 2026-11-26
updated: 2026-11-27
inputs: ["Mô tả chức năng đọc trực tiếp từ source code project AppEasyposTool, nhánh vtuan/feat/tool-in-v3 (do người dùng cung cấp trong hội thoại)"]
confluence_page_id: 64530601
---

# EasyPos Connect (Tool In)

## Lịch sử thay đổi tài liệu

| Ngày thay đổi | Vị trí thay đổi | Người viết | Mô tả thay đổi |
| :---- | :---- | :---- | :---- |
| 26/11/2026 | Toàn bộ | Thu Hồng (BA) | Tạo mới — chuyển tài liệu mô tả chức năng đọc từ source code (AppEasyposTool, nhánh `vtuan/feat/tool-in-v3`) sang template SRS chuẩn công ty. |
| 27/11/2026 | Mục 4 (cột "Phản hồi hệ thống" ở tất cả luồng xử lý) | Thu Hồng (BA) | Bỏ nhãn `FE:`/`BE:`, chỉ viết hệ thống phản hồi gì — không tách theo tầng front-end/back-end. |

## Tài liệu liên quan

| Tên tài liệu | Nguồn/Link |
| :---- | :---- |
| Mã nguồn tham chiếu | Project `AppEasyposTool` (WPF, .NET Framework 4.7.2), thư mục gốc = bản "Tool in v3", nhánh `vtuan/feat/tool-in-v3`. Thư mục `EasyPosTool/` là bản cũ (legacy), không mô tả trong tài liệu này. |
| Tool In ver 3 (SRS nghiệp vụ mở rộng — xem trước hoá đơn, mở rộng chức năng in qua tool in) | https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=64530098 |
| Cấu hình máy in (Tool in) (SRS tổng quan luồng cấu hình máy in Web/Mobile/Tool in) | https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698027 |

> Lưu ý phạm vi: hai tài liệu Confluence trên mô tả nghiệp vụ cấu hình in ở góc nhìn Web/POS/BE. Tài liệu này mô tả **ứng dụng desktop EasyPosConnect** (tool in) — màn hình, luồng xử lý, giao thức kết nối, lưu trữ cục bộ — theo đúng những gì source code hiện có đang làm; không trùng lặp phạm vi với hai tài liệu trên.

## 1. Tổng Quan

### 1.1 Mục đích

Chức năng **EasyPos Connect (Tool In)** được xây dựng nhằm tiếp nhận lệnh in do Web/POS EasyPos gửi xuống qua kết nối thời gian thực (WebSocket) và tự động thực thi in ấn trên máy in vật lý tại cửa hàng, giúp **nhân viên cửa hàng** có thể in đúng chứng từ (hóa đơn, phiếu chế biến, phiếu huỷ món, tem nhãn, phiếu xuất nhập kho, đơn thuốc...) ra đúng máy in, đúng mẫu, đúng số bản mà không cần thao tác in thủ công trên từng thiết bị, đồng thời cho phép tự cấu hình máy in theo khu vực/chức năng và theo dõi tình trạng hoạt động của hệ thống in.

### 1.2 Đối tượng sử dụng

| Role | Mô tả |
| :---- | :---- |
| Nhân viên cửa hàng | Cài đặt, đăng nhập và cấu hình máy in theo khu vực/chức năng; vận hành hàng ngày (việc in chạy tự động nền). |
| Nhân viên kỹ thuật hỗ trợ (IT nội bộ/CSKH) | Mở cửa sổ Nhật ký HTTP/Socket để chẩn đoán sự cố kết nối hoặc lệnh in khi có khiếu nại từ cửa hàng. |
| Hệ thống Web/POS EasyPos | Actor hệ thống — gửi lệnh in và nhận trạng thái hoạt động qua WebSocket (STOMP) và REST API. |

### 1.3 Phạm vi áp dụng

Áp dụng cho loại hình kinh doanh:
* Tất cả loại hình bán hàng tại quầy/bàn có nhu cầu in chứng từ qua máy in vật lý kết nối với máy tính tại cửa hàng (bán lẻ, F&B, dược, kho...).

Áp dụng cho nền tảng: **Desktop Windows** (ứng dụng chạy nền tại máy tính cửa hàng). Không áp dụng trực tiếp cho Web/Mobile — các nền tảng này chỉ là nơi phát sinh lệnh in, được gửi tới Tool In qua server.

### 1.4 Tổng quan luồng nghiệp vụ (Business process)

```mermaid
flowchart TD
    A[Khởi động EasyPos Connect] --> B{Đã có token lưu cục bộ?}
    B -- Có --> C[Vào thẳng màn hình chính ProccessArea]
    B -- Không --> D[Màn hình Đăng nhập]
    D --> E[Xác thực thành công]
    E --> C
    C --> F[Cấu hình máy in theo khu vực / chức năng]
    C --> G[Kết nối WebSocket tới Web/POS EasyPos]
    G --> H{Nhận message}
    H -- Ping kiểm tra kết nối --> I[Trả lời trạng thái ngay]
    H -- Lệnh in nhanh theo hoá đơn --> J[Lấy HTML hoá đơn, in ngay]
    H -- Lệnh in theo chức năng --> K[Lấy mẫu in theo khu vực/chức năng]
    K --> L[Kiểm tra máy in]
    L -- Lỗi --> M[Báo lỗi lên Web + Toast]
    L -- OK --> N[Chuyển HTML sang PDF, in ra máy in]
    N --> O[Báo trạng thái hoạt động lên Web]
```

## 2. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích |
| :---- | :---- | :---- | :---- |
| US-01 | Nhân viên cửa hàng | Đăng nhập và đăng xuất EasyPos Connect bằng tài khoản EasyPos của cửa hàng | Công cụ kết nối đúng dữ liệu công ty, tự nhận biết phiên đăng nhập ở lần mở sau, và có thể chủ động kết thúc phiên khi cần bàn giao máy |
| US-02 | Nhân viên cửa hàng | Cấu hình máy in theo từng khu vực chế biến/chức năng in | Phiếu in ra đúng máy, đúng mẫu, đúng số bản cho từng nghiệp vụ |
| US-03 | Nhân viên cửa hàng | Hệ thống tự động in phiếu (chế biến, hóa đơn, tem nhãn...) ngay khi có lệnh từ Web/POS | Không phải thao tác in thủ công trên từng đơn hàng |
| US-04 | Nhân viên cửa hàng | Được cảnh báo ngay khi máy in gặp sự cố (hết giấy, mất kết nối, kẹt giấy...) | Xử lý kịp thời, không bỏ sót đơn hàng cần in |
| US-05 | Nhân viên kỹ thuật hỗ trợ | Xem nhật ký chi tiết các lời gọi API và sự kiện socket | Chẩn đoán nhanh nguyên nhân khi cửa hàng báo lỗi kết nối/in ấn |
| US-06 | Nhân viên cửa hàng | Công cụ tự phát hiện và cài đặt phiên bản mới | Luôn dùng bản ổn định mới nhất mà không phải tự tải/cài lại thủ công |
| US-07 | Nhân viên cửa hàng | Công cụ chạy ngầm liên tục ở khay hệ thống | Không bị gián đoạn khả năng in khi lỡ đóng cửa sổ ứng dụng |

## 3. Danh sách các chức năng

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng | Độ ưu tiên |
| :---- | :---- | :---- | :---- | :---- | :---- |
| FR-01 | Nhân viên cửa hàng | LoginView | Đăng nhập | Xác thực tài khoản, xử lý tài khoản đa công ty, tự đăng nhập lại khi đã có token lưu sẵn | P1 |
| FR-02 | Nhân viên cửa hàng | ControlBarApp / LoginView | Đăng xuất & xử lý phiên hết hạn | Đăng xuất chủ động và xử lý tự động khi phiên đăng nhập hết hạn (HTTP 401) | P2 |
| FR-03 | Nhân viên cửa hàng | NotifyIcon / ControlBarApp | Chạy nền & khay hệ thống | Ứng dụng chạy ngầm liên tục, thao tác qua icon khay hệ thống | P2 |
| FR-04 | Nhân viên cửa hàng | ProccessArea | Thiết lập cấu hình máy in theo khu vực/chức năng | Gán máy in — mẫu in — số bản in cho từng khu vực chế biến hoặc nhóm chức năng in chung | P1 |
| FR-05 | Hệ thống (Web/POS EasyPos) | — (chạy nền) | Nhận lệnh in qua WebSocket (STOMP) | Kết nối, lắng nghe và phân loại message lệnh in/ping từ server | P1 |
| FR-06 | Hệ thống | — (chạy nền) | Thực thi lệnh in & kiểm tra máy in | Lấy mẫu in, kiểm tra trạng thái máy in, chuyển HTML sang PDF và in | P1 |
| FR-07 | Nhân viên kỹ thuật hỗ trợ | HttpLogWindow | Nhật ký HTTP & Socket | Xem chi tiết log API và sự kiện socket phục vụ chẩn đoán sự cố | P3 |
| FR-08 | Nhân viên cửa hàng / Hệ thống | VersionUpdateBar | Tự động kiểm tra & cập nhật phiên bản | Phát hiện bản mới, tải và cài đặt ngầm, tự khởi động lại ứng dụng | P2 |

| Priority | Ý nghĩa |
| :---- | :---- |
| P1 | Bắt buộc, ảnh hưởng trực tiếp đến nghiệp vụ chính |
| P2 | Quan trọng nhưng có thể triển khai sau P1 |
| P3 | Có thể thực hiện ở phase sau |

## 4. Chi tiết các chức năng

### 4.1. FR-01 – Đăng nhập

#### 4.1.1. Màn hình chức năng

LoginView (ảnh/Figma: không có — ứng dụng đang chạy production, chưa có thiết kế Figma cho màn hình này `[ASSUMPTION]`).

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Form đăng nhập | Tên đăng nhập | Textbox | Điền sẵn nếu đã từng đăng nhập trên máy | Có | Kiểu dữ liệu text; không rõ max length/ký tự cho phép trong code `[ASSUMPTION]` |
| 2 | Form đăng nhập | Mật khẩu | Textbox (password) | Điền sẵn nếu đã từng đăng nhập trên máy | Có | Kiểu dữ liệu text; không rõ max length/ký tự cho phép trong code `[ASSUMPTION]` |
| 3 | Form đăng nhập | Nút ĐĂNG NHẬP | Button | — | — | Có thể kích hoạt bằng phím Enter |
| 4 | Form đăng nhập | Chọn công ty | Dropdown | Công ty đầu tiên trong danh sách server trả về | Có (chỉ khi tài khoản thuộc nhiều công ty) | Nguồn dữ liệu: danh sách `companies` trả về từ API xác thực lần 1 |

#### 4.1.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Xác thực tài khoản EasyPos và khởi tạo phiên làm việc cho Tool In |
| Điều kiện kích hoạt | Người dùng mở ứng dụng và DB cục bộ chưa có token hợp lệ |
| Điều kiện tiên quyết | Tài khoản EasyPos đã tồn tại và được cấp quyền truy cập |
| Điều kiện sau | Hệ thống lưu phiên đăng nhập, mở kết nối WebSocket, chuyển sang màn hình chính |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Nhập Tên đăng nhập + Mật khẩu, bấm ĐĂNG NHẬP (hoặc Enter) | Gọi `POST /client/common/authenticate` |
| 2 | — | Xác thực thành công; Xoá user cũ trong DB cục bộ (`ep_user`), lưu user mới (gồm username/password, comId, token, refresh_token) (BR-toolin-002); gán token vào bộ nhớ phiên; mở kết nối WebSocket cho công ty; mở màn hình chính ProccessArea; kích hoạt kiểm tra cập nhật phiên bản (FR-08) |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 2a | Tài khoản thuộc nhiều công ty (BR-toolin-001) | Chuyển màn hình sang ô chọn công ty, mặc định chọn công ty đầu tiên; người dùng bấm ĐĂNG NHẬP lần nữa để gửi kèm `companyId` |
| — | App mở lại và DB cục bộ đã có token hợp lệ (BR-toolin-003) | Bỏ qua màn hình đăng nhập, vào thẳng ProccessArea |
| — | ApiService khởi tạo phát hiện token đã hết hạn (đọc claim `exp` của JWT) (BR-toolin-004) | Tự đăng nhập ngầm lại bằng user đã lưu trong DB cục bộ |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1a | Tên đăng nhập hoặc Mật khẩu để trống | "Tên đăng nhập / Mật khẩu không được bỏ trống" | Không gọi API, giữ nguyên màn hình |
| 2b | Server trả mã lỗi `USER_NOT_FOUND` | Thông báo tương ứng tài khoản không tồn tại | Không lưu phiên, giữ màn hình đăng nhập |
| 2c | Server trả mã lỗi `ACCOUNT_NOT_ACTIVE` hoặc `COMPANY_NOT_FOUND` | Thông báo tương ứng tài khoản/công ty không hợp lệ | Không lưu phiên, giữ màn hình đăng nhập |
| 2d | Server trả mã lỗi `PASSWORD_INVALID` | Thông báo sai mật khẩu | Không lưu phiên, giữ màn hình đăng nhập |
| 2e | Server trả mã lỗi khác | Hiển thị đúng `reason` do server trả về | Không lưu phiên, giữ màn hình đăng nhập |

#### 4.1.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-toolin-001 | Tài khoản thuộc nhiều công ty phải chọn công ty trước khi đăng nhập thành công; hệ thống mặc định chọn công ty đầu tiên trong danh sách server trả về. |
| BR-toolin-002 | Đăng nhập thành công thì ghi đè toàn bộ thông tin user cũ trong DB cục bộ (`ep_user`) bằng user mới (bao gồm username/password, comId, token, refresh_token). |
| BR-toolin-003 | Nếu DB cục bộ đã có token hợp lệ khi mở ứng dụng, hệ thống bỏ qua màn hình đăng nhập và vào thẳng màn hình chính. |
| BR-toolin-004 | Nếu token đã hết hạn (đọc claim `exp` của JWT) khi khởi tạo ApiService, hệ thống tự đăng nhập ngầm lại bằng thông tin user đã lưu, không yêu cầu người dùng nhập lại. |

### 4.2. FR-02 – Đăng xuất & xử lý phiên hết hạn

#### 4.2.1. Màn hình chức năng

ControlBarApp (thanh tiêu đề màn hình chính) — nút "Đăng xuất"; không có màn hình riêng cho xử lý phiên hết hạn (hộp thoại thông báo hệ thống).

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Thanh tiêu đề | Đăng xuất | Button | — | — | Luôn hiển thị khi đã đăng nhập |
| 2 | Hộp thoại hệ thống | Phiên đăng nhập đã hết hạn | Dialog thông báo | — | — | Tự hiện khi có HTTP 401 |

#### 4.2.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Kết thúc phiên làm việc hiện tại một cách chủ động hoặc tự động khi phiên không còn hợp lệ |
| Điều kiện kích hoạt | Người dùng bấm "Đăng xuất", hoặc bất kỳ API nào trả về HTTP 401 |
| Điều kiện tiên quyết | Đã đăng nhập thành công (FR-01) |
| Điều kiện sau | Hệ thống xoá phiên làm việc, quay về màn hình đăng nhập, báo trạng thái ngắt kết nối lên Web |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm "Đăng xuất" ở thanh tiêu đề | Đóng màn hình chính, hiện lại LoginView với username/password điền sẵn; xoá token (bộ nhớ + DB); xoá cache máy in in nhanh; Báo trạng thái `status=2` lên Web (BR-toolin-006); đóng kết nối socket |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Bất kỳ API nào trả về HTTP 401 | Hiển thị hộp thoại "Phiên đăng nhập đã hết hạn"; dọn session; quay về màn hình đăng nhập (xử lý đúng một lần dù nhiều request 401 xảy ra đồng thời — BR-toolin-005) |

**Exception flow – Luồng lỗi**

Không có luồng lỗi riêng ngoài các luồng trên.

#### 4.2.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-toolin-005 | Khi nhận HTTP 401 từ bất kỳ API nào, hệ thống chỉ xử lý luồng "phiên hết hạn" đúng một lần, dù có nhiều request 401 xảy ra đồng thời. |
| BR-toolin-006 | Đăng xuất (chủ động hoặc do phiên hết hạn — nếu có đăng xuất tường minh) phải gửi `status=2` lên Web trước khi đóng kết nối socket. |

### 4.3. FR-03 – Chạy nền & khay hệ thống

#### 4.3.1. Màn hình chức năng

NotifyIcon (icon khay hệ thống tên "EasyPos") + ControlBarApp (nút Đóng/Thu nhỏ/Phóng to trên thanh tiêu đề tự vẽ).

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Thanh tiêu đề | Đóng (X) | Button | — | — | Ẩn cửa sổ nếu đã đăng nhập; thoát app nếu chưa đăng nhập |
| 2 | Thanh tiêu đề | Thu nhỏ / Phóng to | Button | — | — | Tự vẽ, không dùng control hệ thống mặc định |
| 3 | Khay hệ thống | Menu chuột phải icon "EasyPos" | Context menu | — | — | 2 mục: Hiển thị, Thoát |

#### 4.3.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Giữ cho Tool In luôn chạy ngầm để không gián đoạn khả năng nhận và thực thi lệnh in |
| Điều kiện kích hoạt | Người dùng thao tác trên thanh tiêu đề hoặc icon khay hệ thống |
| Điều kiện tiên quyết | Ứng dụng đang chạy |
| Điều kiện sau | Ứng dụng tiếp tục chạy ngầm (trừ khi người dùng chọn Thoát) |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm nút Đóng (X) khi đã đăng nhập | Chỉ ẩn cửa sổ, hiện toast "Ứng dụng vẫn đang hoạt động"; tiến trình và kết nối socket vẫn chạy ngầm |
| 2 | Click phải icon khay "EasyPos", chọn "Hiển thị" | Mở lại cửa sổ chính đang ẩn |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Bấm nút Đóng (X) khi **chưa** đăng nhập | Thoát hẳn ứng dụng |
| 2a | Click phải icon khay, chọn "Thoát" | Gửi thông báo ngắt kết nối lên server (chờ tối đa 2 giây); Xoá user khỏi DB cục bộ (BR-toolin-008); thoát tiến trình |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| — | Mở ứng dụng lần thứ hai khi đã có 1 tiến trình đang chạy (BR-toolin-007) | Không có thông báo (tiến trình mới tự đóng âm thầm) `[ASSUMPTION — cần xác nhận với dev nếu cần thêm toast cảnh báo]` | Tiến trình mới tự tắt ngay (Mutex "EasyPos") |

#### 4.3.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-toolin-007 | Chỉ cho phép một tiến trình EasyPos Connect chạy đồng thời trên một máy tính (Mutex tên "EasyPos"). |
| BR-toolin-008 | Thao tác "Thoát" (từ icon khay hoặc lệnh thoát ứng dụng) sẽ xoá user khỏi DB cục bộ — lần mở ứng dụng sau phải đăng nhập lại từ đầu. |

### 4.4. FR-04 – Thiết lập cấu hình máy in theo khu vực/chức năng

#### 4.4.1. Màn hình chức năng

ProccessArea — màn hình chính, 2 tab: **Cấu hình in bếp** (khu vực chế biến, `isKitchen=true`) và **Cấu hình in chung** (1 đối tượng gộp, `isKitchen=false`). Không có Figma — mô tả theo đúng cấu trúc control hiện có trong code `[ASSUMPTION: chưa có thiết kế UI chính thức]`.

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Toàn màn hình | Tab Cấu hình in bếp / Cấu hình in chung | Tab | Theo `display_config` của công ty (BR-toolin-010) | — | Tab Bếp ẩn nếu công ty không bật mục KITCHEN |
| 2 | Danh sách dòng cấu hình | Badge trạng thái | Label | — | — | "X/Y khu vực đã cấu hình máy in"; cảnh báo "Chưa gán máy in", "N máy in đang hoạt động", "N máy mất kết nối" |
| 3 | Dòng cấu hình | Máy in | Dropdown | — | Có | Nguồn dữ liệu: danh sách máy in Windows hiện có, kèm badge Đã kết nối/Chưa kết nối |
| 4 | Dòng cấu hình | Mẫu in áp dụng | Checkbox nhiều lựa chọn | Không chọn | Có (≥1) | Tab Bếp: In chế biến, In hủy món, In cung ứng. Tab Chung: In tạm tính, In thanh toán, In tem nhãn, In QR thanh toán, In phiếu nhập xuất kho, In đơn thuốc |
| 5 | Dòng cấu hình | Số bản in | Numeric stepper | 1 | Có | Kiểu số nguyên, khoảng giá trị 1–20 |
| 6 | Dòng cấu hình | Thêm máy in / Sửa cấu hình | Button + Dialog | — | — | Mở hộp thoại gồm 3,4,5 ở trên |
| 7 | Dòng cấu hình | Nhân bản dòng | Button | — | — | Copy máy in + mẫu in + số bản in thành dòng mới |
| 8 | Dòng cấu hình | Xoá khỏi cấu hình | Button | — | — | Bỏ dòng khỏi danh sách |
| 9 | Dòng cấu hình | In thử | Button | — | — | In 1 bản dữ liệu mẫu mặc định ra máy in của dòng |
| 10 | Toàn màn hình (mỗi tab) | Đồng bộ máy in | Button | — | — | Quét lại máy in Windows, tải lại cấu hình từ server, kiểm tra phiên bản app |
| 11 | Toàn màn hình | Kiểm tra kết nối trang web | Button | — | — | Kiểm tra/kết nối lại WebSocket, báo `status=1` lên Web |

#### 4.4.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Cho phép cửa hàng gán máy in — mẫu in — số bản in theo từng khu vực chế biến hoặc nhóm chức năng in chung, đồng bộ cấu hình lên server |
| Điều kiện kích hoạt | Người dùng mở màn hình ProccessArea sau khi đăng nhập |
| Điều kiện tiên quyết | Đã đăng nhập thành công (FR-01) |
| Điều kiện sau | Cấu hình được lưu trên server và phản ánh đúng trên các máy chạy Tool In của công ty |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Mở màn hình ProccessArea | Tải danh sách khu vực chế biến (`GET processing-area/get-with-paging2`) và cấu hình hiển thị (`GET config/get-display_config`) để quyết định hiện tab nào (BR-toolin-010); Reset cache phiên trước, tải lại toàn bộ dữ liệu (BR-toolin-015) |
| 2 | Bấm "Thêm máy in" trên một dòng, chọn máy in + tích mẫu in + nhập số bản in (mỗi dòng đúng 1 máy in — BR-toolin-009), bấm Lưu | Gọi `PUT print-setting/update2` lưu cấu hình; Tải lại toàn bộ cấu hình từ server sau khi lưu (BR-toolin-012) |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 2a | Bấm "Sửa cấu hình" trên dòng đã có | Mở hộp thoại điền sẵn dữ liệu dòng đó; lưu theo bước 2 |
| 2b | Bấm "Nhân bản dòng" | Copy máy in + mẫu in + số bản in thành dòng mới, tự động lưu ngay (không cần mở hộp thoại) |
| 2c | Bấm "Xoá khỏi cấu hình" | Bỏ dòng, tự động lưu ngay |
| 2d | Bấm "In thử" trên một dòng | Lấy dữ liệu mẫu mặc định (`GET print-template/get-data-default2`); In 1 bản ra máy in của dòng đó (BR-toolin-024) |
| 2e | Bấm "Đồng bộ máy in" | Quét lại danh sách máy in Windows (máy đang hoạt động xếp đầu); Tải lại cấu hình từ server; đồng thời kiểm tra lại phiên bản app (FR-08) |
| 2f | Bấm "Kiểm tra kết nối trang web" | Kiểm tra WebSocket, tự kết nối lại nếu đứt; Báo `status=1` ("Tool in đang hoạt động") lên Web |
| — | Một cấu hình từ server có nhiều máy in cho cùng khu vực/chức năng (BR-toolin-013) | Tự tách hiển thị thành nhiều dòng, mỗi dòng 1 máy in |
| — | Máy in đã lưu trong cấu hình nhưng không còn trong danh sách máy in Windows (BR-toolin-014) | Giữ lại dòng cấu hình, đánh dấu trạng thái "mất kết nối" |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 2g | Hộp thoại Thêm/Sửa cấu hình: chưa chọn máy in | (chặn nút Lưu, không rõ nội dung toast cụ thể trong code) `[ASSUMPTION]` | Không cho lưu hộp thoại |
| 2h | Hộp thoại Thêm/Sửa cấu hình: chưa tích mẫu in nào | (chặn nút Lưu) `[ASSUMPTION]` | Không cho lưu hộp thoại (bắt buộc ≥1 mẫu in) |
| 2i | Bấm "Lưu cấu hình" toàn màn hình khi có dòng chưa chọn mẫu in (BR-toolin-011) | Toast ghi rõ số dòng bị bỏ qua | Không gửi các dòng đó lên server; các dòng hợp lệ khác vẫn được lưu |
| 2j | Bấm "In thử" khi dòng chưa có máy in | "Vui lòng chọn ít nhất một máy in…" | Không thực hiện in |

#### 4.4.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-toolin-009 | Mỗi dòng cấu hình gồm đúng 1 máy in, ít nhất 1 mẫu in (chức năng), và số bản in trong khoảng 1–20. |
| BR-toolin-010 | Tab "Cấu hình in bếp" chỉ hiển thị khi `display_config` của công ty bật mục KITCHEN; nếu không đọc được cấu hình, mặc định hiển thị tab này. |
| BR-toolin-011 | Khi lưu cấu hình toàn màn hình, hệ thống bỏ qua (không gửi lên server) các dòng chưa chọn mẫu in nào, và thông báo rõ số dòng bị bỏ qua. |
| BR-toolin-012 | Sau khi lưu cấu hình (dù thành công hay lỗi), hệ thống luôn tải lại dữ liệu từ server để màn hình khớp với dữ liệu thực tế đã lưu. |
| BR-toolin-013 | Một cấu hình server trả về nhiều máy in cho cùng khu vực/chức năng được tách hiển thị thành nhiều dòng, mỗi dòng đúng 1 máy in. |
| BR-toolin-014 | Máy in đã cấu hình nhưng không còn trong danh sách máy in Windows vẫn được giữ trong cấu hình và đánh dấu "mất kết nối" — không tự động xoá. |
| BR-toolin-015 | Mỗi lần mở lại màn hình ProccessArea, toàn bộ cache dữ liệu của phiên trước được reset và tải lại từ đầu. |

> Ghi chú: Màn hình còn tải sẵn "cấu hình in nhanh" (`quick-printer-config`) khi mở (phục vụ FR-06, luồng in nhanh theo hoá đơn), nhưng các thao tác gán máy in in-nhanh trên giao diện (`UpdateQuickPrinter_Click`, `GetConfigPrinter_Click`, `QuickPrintSelectionPrinterChanged`) hiện không được gắn trong XAML — xem Phụ lục C.

### 4.5. FR-05 – Nhận lệnh in qua WebSocket (STOMP)

#### 4.5.1. Màn hình chức năng

Không có màn hình riêng — chức năng chạy nền (SocketService); quan sát qua tab Socket của Nhật ký (FR-07) và chấm trạng thái kết nối.

#### 4.5.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Nhận và phân loại message (lệnh in / ping kiểm tra kết nối) gửi từ Web/POS qua WebSocket STOMP |
| Điều kiện kích hoạt | Đã đăng nhập thành công, kết nối WebSocket đã mở |
| Điều kiện tiên quyết | `comId` hợp lệ, server WebSocket (`ws://socket.easypos.vn/ws`) khả dụng |
| Điều kiện sau | Message được phân loại đúng và chuyển cho FR-06 xử lý (nếu là lệnh in) |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | — (chạy nền, không cần thao tác người dùng) | Kết nối STOMP (CONNECT), SUBSCRIBE 2 kênh `/topics/{comId}/print-tool` và `/topics/{comId}/print-tool-check-connect`; trao đổi heart-beat định kỳ (mặc định 10 giây hai chiều) |
| 2 | — | Khi nhận message trên kênh `print-tool`, ghi vào Nhật ký Socket (FR-07) rồi phân loại: ping kiểm tra kết nối / in nhanh (có `billId`) / lệnh in theo chức năng (có `type`) |
| 3 | — | Lệnh in theo chức năng được xếp vào hàng đợi xử lý tuần tự riêng, không chặn luồng nhận message, xử lý đúng thứ tự nhận (BR-toolin-018), chuyển cho FR-06 |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 2a | Message là ping kiểm tra kết nối (`isCheckConnect=true`) | Trả lời ngay, không qua hàng đợi in (BR-toolin-016). `type=-1`: chỉ trả `status=1`, không hiện toast (BR-toolin-017). Type khác: trả `status=1` kèm "Tool In đang {tên chức năng}" |
| 2b | Message là in nhanh (`billId ≠ 0`) | Gọi `GET print-template/get-html-preview/{billId}`; In HTML ra tất cả máy in cấu hình "in nhanh", 1 bản |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 3a | Mất kết nối WebSocket (ReceiveLoop kết thúc do lỗi, hoặc watchdog không nhận heart-beat sau 3 nhịp) | "Đang kết nối lại websocket" | Tự động kết nối lại ngay, kèm timer dự phòng chạy lại mỗi 1 phút; có khoá chống kết nối lại chồng lặp (BR-toolin-019); báo trạng thái lên Web sau khi kết nối lại thành công |

Bảng loại `type` (tham chiếu, dùng chung với FR-06):

| type | Ý nghĩa | type | Ý nghĩa |
| :---- | :---- | :---- | :---- |
| 0 | In tạo đơn | 6 | In hóa đơn |
| 2 | In chế biến | 7 | In xuất nhập kho |
| 3 | In hủy món | 8 | In đơn thuốc |
| 4 | In cung ứng | 9 | In QR thanh toán |
| 5 | In tem nhãn | | |

#### 4.5.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-toolin-016 | Ping kiểm tra kết nối (`isCheckConnect=true`) luôn được trả lời ngay lập tức, không xếp vào hàng đợi lệnh in. |
| BR-toolin-017 | Ping loại `type=-1` không hiển thị toast cho người dùng (ping định kỳ hệ thống); các type khác hiển thị toast trạng thái tương ứng. |
| BR-toolin-018 | Lệnh in theo chức năng (không phải ping/in nhanh) được xử lý tuần tự đúng thứ tự nhận, trên hàng đợi riêng để không chặn việc nhận message mới. |
| BR-toolin-019 | Khi mất kết nối WebSocket, hệ thống tự động kết nối lại; có cơ chế khoá để không chạy nhiều tiến trình kết nối lại cùng lúc. |

### 4.6. FR-06 – Thực thi lệnh in & kiểm tra máy in

#### 4.6.1. Màn hình chức năng

Không có màn hình riêng — chức năng chạy nền, kết quả thể hiện qua bản in vật lý và toast lỗi (nếu có).

#### 4.6.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Với mỗi lệnh in hợp lệ nhận ở FR-05, lấy đúng mẫu in, kiểm tra máy in, chuyển HTML sang PDF và in |
| Điều kiện kích hoạt | FR-05 chuyển một lệnh in theo chức năng vào hàng đợi xử lý |
| Điều kiện tiên quyết | Khu vực/chức năng tương ứng đã được cấu hình máy in (FR-04) |
| Điều kiện sau | Chứng từ được in ra máy in vật lý; trạng thái hoạt động được báo lên Web |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | — | Gọi `GET print-template/get-by-processing-area2` kèm `type`, `refId`, và các tham số liên quan (`rsInOutWareId`, `billGatewayId`, `prescriptionId`, `processingRequestId`, `processingProductId(s)`...) → trả danh sách `{printerName, reviewContent (HTML), pageSize, printCount}` |
| 2 | — | Với mỗi máy in lần đầu gặp trong lệnh in, kiểm tra trạng thái máy in (BR-toolin-022, chỉ kiểm tra 1 lần/máy in — BR-toolin-023) |
| 3 | — | Chuyển HTML sang PDF theo khổ giấy của mẫu in (BR-toolin-020), in ra máy in đúng số bản `printCount` (BR-toolin-021) |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | "Xong món" (1 `processingRequestId`) hoặc "Xong phiếu" (nhiều `processingProductId`) | Tool nối các id thành chuỗi dạng "1,2,3" khi gọi query |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1b | Danh sách mẫu in trả về rỗng | "Không tìm thấy mẫu in tại …" (nội dung tuỳ `type`: cấu hình in bếp / hóa đơn / tem nhãn / xuất nhập kho / đơn thuốc / QR) | Báo `status=-1` lên Web |
| 2a | Kiểm tra máy in phát hiện lỗi (BR-toolin-022) | Thông báo lỗi tương ứng loại sự cố máy in | Báo `status=-1` lên Web; Bỏ qua máy in đó trong lệnh in hiện tại, không chặn các máy in khác cùng lệnh |

#### 4.6.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-toolin-020 | HTML được chuyển sang PDF ở thang xám, 300 DPI, lề 0, chất lượng ảnh 100%. Khổ giấy xác định theo `pageSize` của mẫu in: K40 (40×30), K50 (50×30), K58 (57×297), K60 (60×40), K70 (70×30), K80 (71×297 — mặc định), A0–A10. |
| BR-toolin-021 | In PDF không hiển thị hộp thoại "Printing" của Windows, luôn chọn độ phân giải cao nhất mà driver máy in hỗ trợ, lề 0, lặp in đúng số bản (`printCount`) được cấu hình cho mẫu in đó. |
| BR-toolin-022 | Trước khi in, hệ thống kiểm tra máy in: không thấy máy in hoặc máy offline → báo lỗi ngay. Nếu truy vấn được WMI, phát hiện thêm: sắp hết/hết giấy, sắp hết/hết mực, mở nắp, kẹt giấy, cần bảo trì, khay đầy, lỗi giấy, dừng in. Nếu không truy vấn được WMI, vẫn cho phép in và chỉ ghi log — không chặn in. |
| BR-toolin-023 | Mỗi máy in trong một lệnh in chỉ được kiểm tra trạng thái đúng một lần (lần đầu gặp trong lệnh đó). |
| BR-toolin-024 | "In thử" luôn in 1 bản dữ liệu mẫu mặc định, không áp dụng số bản in đã cấu hình. |

### 4.7. FR-07 – Nhật ký HTTP & Socket

#### 4.7.1. Màn hình chức năng

HttpLogWindow — 2 tab: **HTTP** và **Socket**.

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Tab HTTP | Danh sách request | List (tối đa 300 dòng — BR-toolin-025) | — | — | Giờ, method, URL, status, thời gian (ms), lệnh curl (kèm Bearer), request/response body, response headers, log lỗi |
| 2 | Tab Socket | Trạng thái kết nối | Indicator | Chấm xanh/đỏ | — | Xanh = đang kết nối, đỏ = mất kết nối |
| 3 | Tab Socket | Danh sách topic đang subscribe | List | — | — | Giờ subscribe, số message, message gần nhất |
| 4 | Tab Socket | Danh sách event | List (tối đa 300 dòng — BR-toolin-025) | — | — | Body JSON được format; có mô tả loại message (vd "Ping kiểm tra kết nối", "In nhanh – billId…") |
| 5 | Tab Socket | Theo dõi event mới nhất | Toggle | Tắt `[ASSUMPTION]` | Không | Tự cuộn tới event mới nhất khi bật |
| 6 | Toàn màn hình | Copy / Copy tất cả / Xoá | Button | — | — | Áp dụng cho tab đang xem; double-click một ô văn bản cũng copy nội dung ô đó |

#### 4.7.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Xem chi tiết log API và sự kiện socket để chẩn đoán sự cố kết nối/lệnh in |
| Điều kiện kích hoạt | Nhấn phím Ctrl trái hoặc phải 3 lần liên tiếp ở bất kỳ đâu trong Windows (bỏ qua giữ phím lặp) |
| Điều kiện tiên quyết | Ứng dụng đang chạy (không yêu cầu đã đăng nhập) |
| Điều kiện sau | Cửa sổ Nhật ký hiển thị, không ảnh hưởng dữ liệu nghiệp vụ |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Nhấn Ctrl (trái hoặc phải) 3 lần liên tiếp | Mở cửa sổ Nhật ký (HttpLogWindow) |
| 2 | Double-click một dòng/ô trong danh sách | Copy nội dung ô đó, hiện toast nhỏ xác nhận đã copy |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 2a | Bấm "copy tất cả" | Copy toàn bộ log của tab đang xem |
| 2b | Bấm "xoá" | Xoá log hiện có của tab đang xem |
| 2c | Nhấn Ctrl×3 lần nữa khi cửa sổ đang mở | Đóng cửa sổ Nhật ký |

**Exception flow – Luồng lỗi**

Không có luồng lỗi riêng.

#### 4.7.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-toolin-025 | Mỗi tab (HTTP, Socket) giữ tối đa 300 dòng log gần nhất. |
| BR-toolin-026 | Lệnh curl trong log HTTP chứa token Bearer đầy đủ và body đăng nhập chứa mật khẩu dạng rõ — chỉ dùng để chẩn đoán nội bộ (rủi ro bảo mật, xem Phụ lục C). |

### 4.8. FR-08 – Tự động kiểm tra & cập nhật phiên bản

#### 4.8.1. Màn hình chức năng

VersionUpdateBar — hiển thị ở màn hình Đăng nhập, màn hình chính (ProccessArea) và cửa sổ Nhật ký.

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Thanh cập nhật | Phiên bản hiện tại | Label | "Phiên bản x.y.z.w" | — | Luôn hiển thị, lấy từ AssemblyVersion |
| 2 | Thanh cập nhật | Nút "Cập nhật {version}" | Button | Ẩn | — | Chỉ hiện khi phát hiện version khác bản đang chạy (BR-toolin-027) |

#### 4.8.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Tự phát hiện và cài đặt bản cập nhật mới mà không cần người dùng tự tải thủ công |
| Điều kiện kích hoạt | Sau khi đăng nhập thành công; lặp lại mỗi 1 giờ; hoặc khi bấm "Đồng bộ máy in" (FR-04) |
| Điều kiện tiên quyết | Máy có kết nối Internet tới server |
| Điều kiện sau | Ứng dụng chạy đúng phiên bản mới nhất (nếu người dùng xác nhận cập nhật) |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | — | Gọi `GET version-update/toolin-app`, lặp lại mỗi 1 giờ; Hiển thị "Phiên bản x.y.z.w" hiện tại; nếu khác bản server trả về thì hiện thêm nút "Cập nhật {version}" (BR-toolin-027, BR-toolin-028) |
| 2 | Bấm nút "Cập nhật {version}" | Tải bộ cài tương ứng kiến trúc Windows (x64/x86) về `%TEMP%\EasyPosTool_Update`, hiển thị % tiến độ (timeout 30 phút) |
| 3 | — | Sinh file `run_update.bat` chạy quyền admin (1 lần UAC): chờ ứng dụng hiện tại thoát → gỡ ngầm bản MSI EasyPosConnect cũ (`msiexec /x`) → cài ngầm bản mới (`/exenoui /qn`) → tự mở lại ứng dụng qua explorer; ứng dụng hiện tại tự Shutdown |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Cờ cấu hình `USE_FAKE_API` bật (BR-toolin-029) | Dùng dữ liệu JSON giả thay vì gọi BE thật, phục vụ test |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 2a | Tải bộ cài vượt quá 30 phút | Chưa xác định trong code `[ASSUMPTION — open-questions OQ-01]` | Chưa xác định trong code `[ASSUMPTION — open-questions OQ-01]` |

#### 4.8.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-toolin-027 | So sánh phiên bản dùng phép so sánh "khác" (không phải "lớn hơn") — nếu server trả về version thấp hơn bản đang chạy, hệ thống vẫn hiển thị nút cập nhật. |
| BR-toolin-028 | Link cài đặt được chọn theo kiến trúc hệ điều hành Windows đang chạy (x64 hoặc x86). |
| BR-toolin-029 | Có cờ cấu hình `USE_FAKE_API` để kiểm thử luồng cập nhật bằng dữ liệu JSON giả, không gọi BE thật. |

## 5. Luồng ảnh hưởng

Chưa có tài liệu Phân tích ảnh hưởng (`impact.md`) cho nghiệp vụ này tại thời điểm viết tài liệu. Vì Tool In là điểm trung chuyển in ấn cho toàn bộ Web/POS/Mobile đang chạy production, khuyến nghị chạy `impact-analysis` trước khi thực hiện bất kỳ thay đổi nào ở đây — đặc biệt các thay đổi liên quan tới: đổi `API_BASE_URL`, cơ chế lưu mật khẩu, logic so sánh phiên bản cập nhật (xem Phụ lục C).

---

## Phụ lục A. Danh sách API server sử dụng

Base URL: `ApiConstants.API_BASE_URL`. Header: `Authorization: Bearer <id_token>`.

| Chức năng | Method | Endpoint |
| :---- | :---- | :---- |
| Đăng nhập | POST | `/client/common/authenticate` |
| Lấy khu vực chế biến / cấu hình chung | GET | `/client/page/processing-area/get-with-paging2` (`comId`, `isKitchen`) |
| Lưu cấu hình in | PUT | `/client/common/print-setting/update2` |
| Cấu hình hiển thị (bật Bếp) | GET | `/client/page/config/get-display_config` |
| Dữ liệu in thử | GET | `/client/common/print-template/get-data-default2` |
| Dữ liệu in theo lệnh socket | GET | `/client/common/print-template/get-by-processing-area2` |
| HTML in nhanh theo hoá đơn | GET | `/client/common/print-template/get-html-preview/{billId}` |
| Lấy cấu hình in nhanh | GET | `/client/page/config/quick-printer-config` |
| Lưu cấu hình in nhanh | POST | `/client/page/config/quick-printer-config` |
| Kiểm tra phiên bản | GET | `/client/page/version-update/toolin-app` |
| (Khai báo, chưa dùng) | – | `introspect`, `refresh-token`, `print-template/get-all` |

Quy ước phản hồi: `{status, message:[{code,message}], data}`. `status=false` → hiển thị toast lỗi `message[0].message` và báo trạng thái lên Web.

## Phụ lục B. Giao thức trạng thái gửi lên Web

Gửi tới `/topics/{comId}/print-tool-check-connect`:

| status | Ý nghĩa | Khi nào |
| :---- | :---- | :---- |
| 1 | Bình thường | Tool đang hoạt động / đang in / đang kết nối lại / trả lời ping |
| -1 | Lỗi | Máy in lỗi, không có mẫu in, API lỗi, thoát ứng dụng ("Tool in ngắt kết nối…") |
| 2 | Đã đăng xuất / ngắt kết nối | Khi người dùng đăng xuất hoặc phiên hết hạn |

Mọi toast lỗi/thông tin quan trọng đều được phản chiếu thành một message trạng thái để Web theo dõi.

## Phụ lục C. Kiến trúc kỹ thuật, ghi chú & rủi ro cần xử lý trước khi phát hành

### C.1 Tổng quan kỹ thuật

| Hạng mục | Giá trị |
| :---- | :---- |
| Công nghệ UI | WPF + MaterialDesignThemes, mô hình MVVM (RelayCommand, BaseViewModel) |
| Lưu cục bộ | SQLite `C:\Users\Public\EasyPosConnect\easypos_db_v1.db` |
| Log file | log4net → `C:\Users\Public\EasyPosConnect\FileLogs\logfile.log` (xoay theo ngày, mức DEBUG) |
| Giao tiếp server | REST (`ApiConstants.API_BASE_URL`) + WebSocket STOMP `ws://socket.easypos.vn/ws` |
| Render in | DinkToPdf (wkhtmltopdf) → PdfiumViewer → PrintDocument |
| Kiểm tra máy in | `System.Printing` + WMI `Win32_Printer` |
| Cài đặt | Bộ cài MSI/EXE (Advanced Installer), tên sản phẩm `EasyPosConnect` |
| Lưu trữ cục bộ khác | Bảng `company`, `processing_area`, `processing_area_product` được tạo sẵn trong SQLite nhưng code hiện tại không đọc/ghi. |

### C.2 Rủi ro kỹ thuật cần xử lý

| # | Rủi ro | Mức độ |
| :---- | :---- | :---- |
| 1 | `API_BASE_URL` đang trỏ `http://192.168.1.54:3088/api` (địa chỉ LAN nội bộ, thay đổi chưa commit) — phải đổi về URL production trước khi phát hành (xem OQ-02) | Chặn phát hành |
| 2 | Mật khẩu người dùng lưu dạng văn bản thường trong `ep_user` (dùng để tự đăng nhập lại ngầm và điền sẵn form) — nên cân nhắc mã hoá (DPAPI) hoặc chỉ lưu refresh token (xem OQ-03) | Bảo mật |
| 3 | Thông tin đăng nhập MQTT (`EposSocket`/mật khẩu) hard-code trong `MqttService.cs` và `MainViewModel.cs` — dù không còn dùng (đã chuyển sang STOMP), vẫn nằm trong mã nguồn và lịch sử git | Bảo mật |
| 4 | Lệnh curl trong Nhật ký HTTP (FR-07) chứa token Bearer đầy đủ và body đăng nhập chứa mật khẩu (BR-toolin-026) — chỉ nên dùng nội bộ; Ctrl×3 là ai ngồi tại máy cũng mở được | Bảo mật |
| 5 | WQL ghép chuỗi: `PrinterQueryService` ghép trực tiếp tên máy in vào query (`Common` đã escape dấu `'`, `PrinterHelper` thì chưa) — `PrinterHelper` hiện chỉ được khởi tạo, không dùng để kiểm tra khi in | Kỹ thuật |
| 6 | AssemblyVersion hiện là `1.0.0.6`; so sánh cập nhật dùng "khác" chứ không phải "lớn hơn" (BR-toolin-027) — server trả version thấp hơn cũng hiện nút cập nhật | Kỹ thuật |
| 7 | `AuthenticationService` (introspect/refresh token) đang bị comment toàn bộ — chưa có cơ chế refresh token thật; token hết hạn xử lý bằng đăng nhập lại ngầm (BR-toolin-004) | Kỹ thuật |

### C.3 Mã nguồn không còn dùng (đã xác nhận qua code, không cần hành động nghiệp vụ)

- `MqttService`, `MainViewModel.InitializeMqttConnection`, `WebSocketMiddleware`: còn trong mã nguồn nhưng không được gọi (đã chuyển từ MQTT sang STOMP). Lời gọi MQTT bị comment ở `App.xaml.cs`, `LoginViewModel`.
- Thư mục `_to_delete/`, `_backup_ui_20260924/`, `*.bak`: mã/UI cũ chờ xoá (ESC/POS raster, `RawPrinterHelper`, `SavedAccount`...).
- Các handler `UpdateQuickPrinter_Click`, `GetConfigPrinter_Click`, `QuickPrintSelectionPrinterChanged` (gán máy in "in nhanh") tồn tại trong code-behind nhưng không còn gắn trong XAML hiện tại (xem ghi chú ở FR-04).
