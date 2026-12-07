---
title: Màn Đơn hàng — Toast & Pop-up cảnh báo, thông báo, báo lỗi — SRS
type: srs
feature: don-hang-toast-popup
status: draft
version: 1
created: 2026-12-07
updated: 2026-12-07
inputs: [bill-business-flow.html (mục 19 — Toast & pop-up màn Đơn hàng)]
confluence_page_id:
---

# Màn Đơn hàng — Toast & Pop-up cảnh báo, thông báo, báo lỗi

## Lịch sử thay đổi tài liệu

| Ngày thay đổi | Vị trí thay đổi | Người viết | Mô tả thay đổi |
| :---- | :---- | :---- | :---- |
| 07/12/2026 | Toàn bộ | BA | Tạo mới — chuyển mục 19 "Toast & pop-up màn Đơn hàng" của tài liệu `bill-business-flow.html` (rà code ngày 04/12/2026) sang định dạng SRS. Chỉ gồm toast/pop-up của màn Đơn hàng, không lặp lại nghiệp vụ tạo đơn. |

## Tài liệu liên quan

| Tên tài liệu | Nguồn/Link |
| :---- | :---- |
| Luồng nghiệp vụ đơn hàng — mục 19 "Toast & pop-up màn Đơn hàng" (nguồn chính của tài liệu này) | `C:\Tools\md_file\flow_bill\bill-business-flow.html` |
| Luồng nghiệp vụ đơn hàng — mục 18 "Toast lỗi API tạo đơn" (lỗi phát sinh khi lưu đơn ở màn Bán hàng / pop-up thanh toán) | `C:\Tools\md_file\flow_bill\bill-business-flow.html` |
| SRS Nghiệp vụ Bán hàng (Tạo đơn, Huỷ, Xoá, Gộp/Tách, Thay thế, Trả hàng) | `srs.md` |

**Lưu ý về nguồn đầu vào:** tài liệu nguồn được rà trực tiếp từ code (FE `easypos-frontend` màn `/bill`, BE `easyposbackend`, `easyposbase`, `easyposbank`, `easypos-report`), không phải từ Figma/wireframe. Vì vậy:
- Câu hiển thị lấy nguyên văn từ file dịch tiếng Việt của FE và BE, kể cả lỗi chính tả/câu chưa dịch đang có trên sản phẩm — **không** phải câu đề xuất.
- Các tham chiếu tên class/method/số dòng code đã được lược bỏ khỏi SRS này; chỉ giữ điều kiện nghiệp vụ, mã lỗi và câu hiển thị. Cần tra code thì xem lại tài liệu nguồn.
- Lỗi phát sinh khi lưu đơn ở màn Bán hàng (sửa, sao chép, thay thế, gộp) và lỗi trong pop-up thanh toán dùng chung → xem SRS Bán hàng / mục 18 tài liệu nguồn, không lặp lại ở đây.

## 1. Tổng Quan

### 1.1 Mục đích

Tài liệu liệt kê **đầy đủ mọi toast và pop-up cảnh báo, thông báo, báo lỗi** xuất hiện trên **màn Đơn hàng** của EasyPOS (danh sách đơn, menu thao tác từng dòng, thanh công cụ, và các pop-up con: chi tiết đơn, tách đơn, thanh toán nhiều đơn, QR hàng loạt, xuất Excel). Mỗi thông báo ghi rõ: câu hiển thị nguyên văn, khi nào/vì sao xuất hiện, hệ thống làm gì kèm theo, và người dùng cần làm gì để gỡ. Mục đích phục vụ Test kiểm thử, CSKH tra cứu khi khách phản ánh, và Dev/PO ưu tiên sửa các thông báo đang hiển thị sai.

### 1.2 Đối tượng sử dụng

| Role | Mô tả |
| :---- | :---- |
| Thu ngân / Nhân viên bán hàng | Người thao tác trên màn Đơn hàng: huỷ, xoá, gộp, tách, trả hàng, thanh toán, xuất Excel |
| Quản lý cửa hàng | Phân quyền các thao tác Xoá / Tách / Gộp / Huỷ gộp-tách; xử lý hoá đơn điện tử, thông báo sai sót 04/SS |
| CSKH / Test | Tra cứu nguyên nhân khi khách báo "không thấy gì", "báo thành công mà đơn vẫn còn", "bị văng ra đăng nhập"… |
| Dev / PO | Đối chiếu mã lỗi, xác định các thông báo hiển thị sai cần sửa (mục 6) |

### 1.3 Phạm vi áp dụng

* Màn **Đơn hàng** (route `/bill`) trên Web, mọi loại hình kinh doanh.
* Gồm các thao tác: Chọn tất cả, Gộp đơn, Tách đơn, Huỷ gộp/Huỷ tách, Huỷ một đơn, Huỷ nhiều đơn, Thông báo sai sót 04/SS, Xoá đơn, Trả hàng, Thanh toán một đơn, Thanh toán ghi nợ nhiều đơn, Trả nợ, Thanh toán nhiều đơn chưa hoàn thành, Thanh toán kết xuất QR hàng loạt, Xuất Excel, Xem trước hoá đơn, Nhập Excel, Gói dịch vụ, Chi tiết đơn / Sửa / Sao chép / Thay thế.
* **Ngoài phạm vi:** lỗi khi lưu đơn ở màn Bán hàng và trong pop-up thanh toán dùng chung (đã có ở SRS Bán hàng); Mobile app **[ASSUMPTION — nguồn chỉ rà Web]**.

### 1.4 Tổng quan cơ chế hiển thị thông báo

Câu người dùng thấy trên màn Đơn hàng đến từ 3 nguồn, có thể xuất hiện cùng lúc:

```
Câu người dùng thấy  =  FE tự kiểm tra (toast vàng/đỏ, pop-up)
                     +  BE từ chối (toast đỏ tiêu đề "Thông báo", do lớp chặn chung hiển thị)
                     +  Kết quả (toast xanh / pop-up kết quả)
```

```mermaid
flowchart TD
    A[Người dùng bấm thao tác trên màn Đơn hàng] --> B{Bật quản lý ca và chưa vào ca?}
    B -->|Có| B1[Pop-up Thông tin vào ca]
    B -->|Không| C{FE tự kiểm tra}
    C -->|Không qua| C1[Toast vàng/đỏ của FE - dừng]
    C -->|Qua| D[Pop-up xác nhận - nếu có]
    D --> E[Gọi API]
    E -->|HTTP 401 thiếu quyền| E1[Bị đăng xuất về màn đăng nhập]
    E -->|Lỗi, request GET| E2[Không hiện gì]
    E -->|Lỗi, request POST/PUT| E3[Toast đỏ của BE + có thể thêm toast đỏ của FE]
    E -->|HTTP 200 nhưng status false| E4[Toast đỏ của BE + toast xanh thành công cùng lúc]
    E -->|Thành công| F[Toast xanh / pop-up kết quả]
```

Màu toast: **đỏ** = lỗi, **vàng** = cảnh báo, **xanh** = thành công, **xanh dương** = đang xử lý.

## 2. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích |
| :---- | :---- | :---- | :---- |
| US-01 | Thu ngân | khi thao tác trên đơn bị chặn, thấy đúng một thông báo nêu đúng nguyên nhân | tự xử lý được mà không phải gọi CSKH |
| US-02 | Thu ngân | thông báo "thành công" chỉ hiện khi thao tác thật sự thành công | không bị hiểu nhầm là đã huỷ/xoá/thanh toán xong |
| US-03 | Thu ngân | thiếu quyền thì được báo "không có quyền" thay vì bị đăng xuất | không mất phiên làm việc đang dở |
| US-04 | CSKH / Test | tra được câu thông báo khách đọc lên ứng với điều kiện nào, cách gỡ thế nào | trả lời khách nhanh, tái hiện lỗi đúng |
| US-05 | Dev / PO | có danh sách thông báo đang hiển thị sai/im lặng/hiện 2 lần | ưu tiên sửa |

## 3. Danh sách các chức năng

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng | Độ ưu tiên |
| :---- | :---- | :---- | :---- | :---- | :---- |
| FR-00 | Hệ thống | Mọi thao tác màn Đơn hàng | Quy tắc hiển thị thông báo chung | Cách lớp chặn chung hiển thị lỗi BE, các trường hợp 2 toast / không toast / bị đăng xuất / pop-up vào ca | P1 |
| FR-01 | Thu ngân | Thanh công cụ | Chọn tất cả, Gộp đơn | Kiểm tra trước khi chuyển sang màn Bán hàng ở chế độ gộp; lỗi khi lưu gộp | P2 |
| FR-02 | Thu ngân | Menu dòng → pop-up Tách đơn | Tách đơn | Chia một đơn chưa hoàn thành thành nhiều đơn con | P2 |
| FR-03 | Thu ngân | Menu dòng | Huỷ gộp đơn / Huỷ tách đơn | Khôi phục các đơn trước khi gộp/tách | P2 |
| FR-04 | Thu ngân, Quản lý | Menu dòng | Huỷ một đơn | Huỷ đơn chưa hoàn thành, đơn hoàn thành/thay thế, phiếu trả hàng | P1 |
| FR-05 | Thu ngân, Quản lý | Thanh công cụ | Huỷ nhiều đơn và Thông báo sai sót 04/SS | Huỷ hàng loạt tab Đang xử lý / Hoàn thành; lập 04/SS cho đơn có hoá đơn hợp lệ | P1 |
| FR-06 | Quản lý | Menu dòng / Thanh công cụ (tab Đã huỷ) | Xoá đơn | Xoá một hoặc nhiều đơn đã huỷ | P2 |
| FR-07 | Thu ngân | Menu dòng | Trả hàng | Kiểm tra trước khi mở màn trả hàng; lỗi khi lưu phiếu trả | P1 |
| FR-08 | Thu ngân | Menu dòng → pop-up thanh toán | Thanh toán một đơn | Hoàn thành đơn chưa hoàn thành | P1 |
| FR-09 | Thu ngân | Thanh công cụ / pop-up thanh toán | Thanh toán ghi nợ nhiều đơn, Trả nợ một đơn | Thu nợ các đơn còn dư nợ | P1 |
| FR-10 | Thu ngân | Thanh công cụ (tab Chưa hoàn thành) | Thanh toán nhiều đơn chưa hoàn thành | Hoàn thành hàng loạt, xử lý nền | P2 |
| FR-11 | Thu ngân | Menu Excel | Thanh toán kết xuất QR hàng loạt | Tạo QR ngân hàng và PDF cho nhiều đơn | P3 |
| FR-12 | Thu ngân | Thanh công cụ / menu dòng | Xuất Excel, Xem trước hoá đơn, Nhập Excel, Gói dịch vụ | Các thao tác phụ trợ trên màn Đơn hàng | P2 |
| FR-13 | Thu ngân | Pop-up chi tiết đơn / menu dòng | Chi tiết đơn, Sửa / Sao chép / Thay thế | Xem chi tiết, giao hàng, chuyển sang màn Bán hàng | P2 |

| Priority | Ý nghĩa |
| :---- | :---- |
| P1 | Bắt buộc, ảnh hưởng trực tiếp đến nghiệp vụ chính |
| P2 | Quan trọng nhưng có thể triển khai sau P1 |
| P3 | Có thể thực hiện ở phase sau |

## 4. Chi tiết các chức năng

Quy ước chung cho các bảng bên dưới:
- **Thông báo hiển thị** là câu nguyên văn người dùng thấy. Câu đặt trong ngoặc kép có dấu cách đầu (ví dụ `" Không thể hủy…"`) là đúng như file dịch đang có.
- `{0}`, `{mã}`, `{tên}`… là chỗ hệ thống tự điền. Nếu ghi "hiện nguyên chữ {0}" nghĩa là hệ thống **không** điền, người dùng thấy đúng ký tự `{0}`.
- Mọi thao tác ghi dữ liệu còn có thể gặp các thông báo chung ở FR-00 (mất mạng, quá nhiều yêu cầu, hết phiên, thiếu quyền) — không lặp lại trong từng FR.

### 4.0. FR-00 – Quy tắc hiển thị thông báo chung

#### 4.0.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Toast | Toast lỗi của BE | Tiêu đề cố định "Thông báo", màu đỏ; nội dung là câu đã dịch của BE, nếu BE không có câu thì hiện mã lỗi thô. |
| 2 | Toast | Toast của FE | Vàng (cảnh báo), đỏ (lỗi), xanh (thành công) — do từng chức năng tự hiển thị. |
| 3 | Pop-up | Đăng nhập lại | Hiện khi hết phiên / hết hạn gói / công ty bị xoá. |
| 4 | Pop-up | Thông tin vào ca | Nút Hủy bỏ / Xác nhận. Hiện khi cửa hàng bật quản lý ca mà người dùng chưa vào ca. |

#### 4.0.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Quy định cách mọi thao tác trên màn Đơn hàng hiển thị lỗi/kết quả, để giải thích các hiện tượng "2 toast", "không thấy gì", "báo xanh mà thất bại", "bị đăng xuất". |
| Điều kiện kích hoạt | Người dùng bấm bất kỳ thao tác nào trên màn Đơn hàng có gọi API. |

**Exception flow – Luồng lỗi chung**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| R1 | Request ghi dữ liệu (POST/PUT) lỗi HTTP 4xx/5xx (BR-don-hang-00-001) | Toast đỏ "Thông báo" + câu lỗi của BE (hoặc mã thô nếu BE không có câu) | Không thực hiện thao tác. Nếu chức năng cũng tự báo lỗi → người dùng thấy **2 toast đỏ**. |
| R2 | Request đọc dữ liệu (GET) lỗi (BR-don-hang-00-002) | **Không hiện gì** (trừ lỗi tài khoản EasyInvoice — xem FR-04 bước 4.4) | Các bước "đọc trước khi làm" (lấy chi tiết đơn, trạng thái hoá đơn, kiểm tra ca…) lỗi thì bấm nút không có phản hồi. |
| R3 | BE trả HTTP 200 nhưng cờ kết quả là thất bại (BR-don-hang-00-003) | Toast đỏ của BE **và** toast xanh "… thành công" của chức năng | Hay gặp ở: huỷ gộp/tách, huỷ nhiều đơn, xoá đơn, tách đơn, xác nhận giao hàng. |
| R4 | Chức năng tự báo lỗi sau khi lớp chặn chung đã báo (BR-don-hang-00-004) | Toast thứ hai là câu chung chung ("… thất bại", "Có lỗi xảy ra…"), hoặc toast rỗng, hoặc "undefined" | Câu đúng nguyên nhân luôn là **toast thứ nhất**. |
| R5 | Mã lỗi BE chưa có bản dịch (BR-don-hang-00-005) | Mã tiếng Anh viết hoa, ví dụ `BILL_CANCEL_PROCESSING` | Không phải lỗi mạng — là thiếu bản dịch. |
| R5b | Lỗi hệ thống không lường trước (HTTP 417) | "Lỗi hệ thống" | Không thực hiện thao tác; nguyên nhân thật chỉ có trong log. |
| R6 | Tài khoản không có quyền chức năng (HTTP 401) (BR-don-hang-00-006) | **Không có câu nào** — bị đăng xuất, về màn đăng nhập | Gặp khi thiếu quyền Xoá đơn / Tách đơn / Gộp đơn / Huỷ gộp-tách. |
| R7 | Hết phiên / hết hạn gói / công ty bị xoá / công ty không tồn tại (BR-don-hang-00-007) | Pop-up đăng nhập lại (thay cho toast) | Hay gặp khi đổi chi nhánh ở tab khác rồi thao tác ở tab cũ. |
| R8 | Mất mạng khi ghi dữ liệu | "Mất kết nối internet, vui lòng kiểm tra lại đường truyền và thử lại sau." | Không thực hiện thao tác. |
| R8b | Gửi quá nhiều yêu cầu (HTTP 429) | "Bạn đang thực hiện quá nhiều yêu cầu trong thời gian ngắn. Vui lòng thử lại sau." | Không thực hiện thao tác. |
| R9 | Bật quản lý ca và người dùng chưa vào ca (BR-don-hang-00-008) | Pop-up "Thông tin vào ca" · Hủy bỏ / Xác nhận | Đóng pop-up = thao tác không làm gì. API kiểm tra ca lỗi cũng không báo gì. |

#### 4.0.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-don-hang-00-001 | Lỗi của mọi request ghi dữ liệu (không phải GET) được lớp chặn chung tự hiển thị thành toast đỏ tiêu đề "Thông báo"; nội dung là câu của BE, nếu rỗng thì hiện mã lỗi thô. |
| BR-don-hang-00-002 | Lỗi của request GET không hiển thị toast, ngoại lệ duy nhất là mã `CANCEL_BILL_CHECK_INVOICE_UNAUTHORIZED` (tài khoản kết nối hoá đơn không hợp lệ) — hiện toast đỏ có link "Tại đây", 10 giây. |
| BR-don-hang-00-003 | BE trả HTTP 200 kèm cờ thất bại thì lớp chặn chung vẫn hiện toast đỏ, đồng thời xử lý "thành công" của chức năng vẫn chạy. |
| BR-don-hang-00-004 | Lớp chặn chung chuyển tiếp lỗi cho chức năng dưới dạng `{code, message}`; chức năng nào đọc sai trường sẽ nhận giá trị rỗng, dẫn tới toast thứ hai chung chung / rỗng / "undefined". |
| BR-don-hang-00-005 | BE dịch mọi câu (lỗi lẫn thành công) theo ngôn ngữ request; mã chưa có bản dịch hiện nguyên mã; lỗi hệ thống hiện "Lỗi hệ thống". |
| BR-don-hang-00-006 | BE trả HTTP 401 khi thiếu quyền chức năng; FE coi mọi HTTP 401 là hết phiên và đăng xuất. **[Rủi ro]** Thanh công cụ không ẩn nút Gộp / Huỷ nhiều / Xoá nhiều / Thanh toán nhiều theo quyền (đọc sai nguồn quyền), nên người thiếu quyền vẫn bấm được và bị đăng xuất. |
| BR-don-hang-00-007 | Các mã liên quan phiên/tài khoản (hết hạn token, hết hạn gói, công ty bị xoá, công ty không tồn tại) mở pop-up đăng nhập lại thay vì toast. |
| BR-don-hang-00-008 | Hầu hết thao tác trên dòng đơn đều kiểm tra ca trước: cửa hàng bật quản lý ca mà người dùng chưa vào ca thì phải vào ca mới được thao tác. |

#### 4.0.4. Danh mục đầy đủ Toast/Popup — FR-00

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | Request ghi dữ liệu bị BE từ chối | Toast đỏ "Thông báo" + câu của BE / mã thô | Không thực hiện thao tác |
| 2 | Lỗi (im lặng) | Request GET lỗi | *(không hiện gì)* | Không thực hiện thao tác |
| 3 | Lỗi + Thông báo (sai) | BE trả 200 kèm cờ thất bại | Toast đỏ của BE + toast xanh của chức năng | Chức năng vẫn chạy bước "thành công" (đóng pop-up, tải lại…) |
| 4 | Lỗi | Lỗi hệ thống | "Lỗi hệ thống" | Không thực hiện thao tác |
| 5 | Lỗi (không câu) | Thiếu quyền chức năng | *(bị đăng xuất)* | Về màn đăng nhập |
| 6 | Pop-up | Hết phiên / hết gói / công ty bị xoá | Pop-up đăng nhập lại | Chờ đăng nhập lại |
| 7 | Lỗi | Mất mạng | "Mất kết nối internet, vui lòng kiểm tra lại đường truyền và thử lại sau." | Không thực hiện thao tác |
| 8 | Lỗi | Quá nhiều yêu cầu | "Bạn đang thực hiện quá nhiều yêu cầu trong thời gian ngắn. Vui lòng thử lại sau." | Không thực hiện thao tác |
| 9 | Xác nhận | Bật quản lý ca, chưa vào ca | Pop-up "Thông tin vào ca" · Hủy bỏ / Xác nhận | Huỷ bỏ thì thao tác dừng, không báo gì |

### 4.1. FR-01 – Chọn tất cả, Gộp đơn

#### 4.1.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Checkbox | Chọn tất cả trang | Ở đầu bảng danh sách đơn. |
| 2 | Nút | "Gộp đơn" (thanh công cụ) | Gộp các đơn đã chọn; việc gộp thật diễn ra ở màn Bán hàng. |
| 3 | Pop-up | Cảnh báo gộp đơn hàng | Nút Hủy bỏ / Đồng ý. |

#### 4.1.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Gộp nhiều đơn chưa hoàn thành thành một đơn. |
| Điều kiện kích hoạt | Đã chọn ít nhất 1 đơn trên danh sách, bấm "Gộp đơn". Không chọn đơn nào thì bấm không có phản hồi. |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Chọn các đơn, bấm "Gộp đơn" | Kiểm tra số lượng đơn và đơn vị vận chuyển (bước 1.2, 1.3). |
| 2 | — | Hiện pop-up "Cảnh báo gộp đơn hàng" (1.4). |
| 3 | Bấm Đồng ý | Chuyển sang màn Bán hàng ở chế độ gộp. |
| 4 | Lưu đơn gộp ở màn Bán hàng | BE gộp đơn; lỗi xem bước 1.5–1.11. |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống / Cách gỡ |
| :---- | :---- | :---- | :---- |
| 1.1 | Tích "chọn tất cả trang" khi danh sách đang rỗng | Toast vàng: "Danh sách đơn hàng trống" | Đổi bộ lọc. |
| 1.2 | Chọn quá 50 đơn để gộp (BR-don-hang-01-001). **Lưu ý:** câu bị dùng lại từ chức năng huỷ nhiều đơn, sai ngữ cảnh. | Toast đỏ: "Không được huỷ quá 50 đơn hàng đã hoàn thành!" | Chặn. Chọn ≤ 50 đơn. |
| 1.3 | Có ít nhất một đơn được chọn **trên trang hiện tại** đã gắn đơn vị vận chuyển (BR-don-hang-01-002) | Toast vàng: "Đơn hàng đã chọn đơn vị vận chuyển, không thể gộp/tách đơn" | Chặn. Bỏ chọn đơn có vận chuyển. Đơn chọn ở trang khác không được kiểm tra. |
| 1.5 | Request thiếu đơn đích / cờ huỷ đơn nguồn (lỗi giao diện) | "Đơn đích không được để trống" · "Trạng thái đơn nguồn không được để trống" | Chặn. Báo Dev. |
| 1.6 | Đơn nguồn đã hoàn thành / đã huỷ; hoặc dùng màn bếp và đơn nguồn có món bếp đã trả ra | "Đơn hàng không được hủy" | Chặn. Tải lại; xử lý món trên màn bếp. |
| 1.7 | Đơn nguồn đã ở trạng thái gộp. **Lưu ý:** BE không điền tham số. | "Đơn hàng {0} đã được gộp, hiện không thể thay đổi" (hiện nguyên chữ {0}) | Chặn. Tải lại danh sách. |
| 1.8 | Phiếu đặt chỗ của đơn nguồn đã bị xoá | "Phiếu đặt chỗ không tồn tại" | Chặn. Tải lại. |
| 1.9 | Lưu đơn đích / đơn nguồn thất bại. "Hủy đơn nguồn thất bại" cũng hiện khi chỉ là lưu đơn nguồn lỗi | "Cập nhật đơn đích thất bại" · "Hủy đơn nguồn thất bại" | Chặn. Thử lại; xem log. |
| 1.10 | Đơn đích / đơn nguồn vi phạm luật tạo đơn (được lưu lại bằng chuỗi kiểm tra của tạo đơn) | Câu lỗi của chức năng tạo đơn | Chặn. Tra SRS Bán hàng / mục 18. |
| 1.11 | Đơn nguồn có vận đơn và huỷ vận đơn ở hãng thất bại | Lý do của đối tác vận chuyển (mã thô) · "Dữ liệu gửi lên không hợp lệ" | Chặn. Huỷ vận đơn với đối tác. |

#### 4.1.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-don-hang-01-001 | Mỗi lần gộp tối đa 50 đơn. |
| BR-don-hang-01-002 | Đơn đã gắn đơn vị vận chuyển không được gộp/tách. FE chỉ kiểm tra các đơn đang hiển thị ở trang hiện tại. |
| BR-don-hang-01-003 | Gộp đơn đồng thời huỷ toàn bộ giảm giá, phụ thu và chương trình khuyến mại của các đơn gộp — người dùng phải xác nhận trước. |
| BR-don-hang-01-004 | Đơn nguồn phải đang chưa hoàn thành, chưa từng gộp, không có món bếp đã trả ra; nếu có vận đơn thì vận đơn phải huỷ được. |

#### 4.1.4. Danh mục đầy đủ Toast/Popup — FR-01

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1.1 | Cảnh báo | Chọn tất cả khi danh sách rỗng | "Danh sách đơn hàng trống" | Không chọn gì |
| 1.2 | Lỗi (câu sai ngữ cảnh) | Gộp > 50 đơn | "Không được huỷ quá 50 đơn hàng đã hoàn thành!" | Chặn |
| 1.3 | Cảnh báo | Có đơn đã gắn vận chuyển | "Đơn hàng đã chọn đơn vị vận chuyển, không thể gộp/tách đơn" | Chặn |
| 1.4 | Xác nhận | Qua các kiểm tra trên | Pop-up "Cảnh báo gộp đơn hàng" — "Gộp đơn hàng đồng thời sẽ hủy tất cả giảm giá, phụ thu đơn hàng và các chương trình khuyến mại" · Hủy bỏ / Đồng ý | Đồng ý → sang màn Bán hàng chế độ gộp |
| 1.5 | Lỗi | Thiếu trường request | "Đơn đích không được để trống" · "Trạng thái đơn nguồn không được để trống" | Chặn |
| 1.6 | Lỗi | Đơn nguồn không còn chưa hoàn thành / có món bếp đã trả | "Đơn hàng không được hủy" | Chặn |
| 1.7 | Lỗi (thiếu tham số) | Đơn nguồn đã gộp | "Đơn hàng {0} đã được gộp, hiện không thể thay đổi" | Chặn |
| 1.8 | Lỗi | Phiếu đặt chỗ đã xoá | "Phiếu đặt chỗ không tồn tại" | Chặn |
| 1.9 | Lỗi | Lưu đơn đích / nguồn lỗi | "Cập nhật đơn đích thất bại" · "Hủy đơn nguồn thất bại" | Chặn |
| 1.10 | Lỗi | Vi phạm luật tạo đơn | Câu lỗi của tạo đơn | Chặn |
| 1.11 | Lỗi (mã thô) | Huỷ vận đơn của đơn nguồn lỗi | Lý do của hãng · "Dữ liệu gửi lên không hợp lệ" | Chặn |

### 4.2. FR-02 – Tách đơn

#### 4.2.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Menu dòng | "Tách đơn" | Chỉ với đơn chưa hoàn thành. |
| 2 | Pop-up | Cảnh báo tách đơn | Chỉ có nút Đồng ý; nút Hủy bị ẩn, đóng bằng dấu X. |
| 3 | Pop-up | Tách đơn hàng | Danh sách đơn con, nút "+" thêm đơn con, tăng/giảm số lượng, nút "Tách đơn". |
| 4 | Pop-up con | Chọn IMEI/Serial · Thêm khách hàng | Mở khi tăng/giảm sản phẩm quản lý IMEI · bấm thêm khách. |

#### 4.2.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Chia một đơn chưa hoàn thành thành từ 2 đơn con trở lên. |
| Điều kiện kích hoạt | Đơn chưa hoàn thành, chưa gắn đơn vị vận chuyển; người dùng có quyền Tách đơn. |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Menu dòng → "Tách đơn" | Kiểm tra vận chuyển (2.1); hiện pop-up cảnh báo (2.2). |
| 2 | Bấm Đồng ý | Mở pop-up Tách đơn hàng. |
| 3 | Thêm đơn con, chia số lượng | Kiểm tra số lượng (2.3, 2.4). |
| 4 | Bấm "Tách đơn" | Kiểm tra số đơn con, số lượng đã chia hết, đơn con không rỗng (2.5–2.7); gọi API tách. |
| 5 | — | Toast "Tách đơn hàng thành công" (2.8), đóng pop-up, tải lại danh sách. |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống / Cách gỡ |
| :---- | :---- | :---- | :---- |
| 2.1 | Đơn đã gắn đơn vị vận chuyển | Toast vàng: "Đơn hàng đã chọn đơn vị vận chuyển, không thể gộp/tách đơn" | Chặn, không tách được. |
| 2.3 | Bấm "+" thêm đơn con khi toàn bộ số lượng đã chia hết | Toast vàng: "Không còn sản phẩm để tách" | Không thêm đơn con. |
| 2.4 | Tăng số lượng một sản phẩm quá số lượng ở đơn gốc | Toast vàng: "Số lượng vượt quá số lượng cho phép" | Không tăng. |
| 2.5 | Bấm Tách đơn khi có < 2 đơn con | Toast vàng: "Vui lòng chọn ít nhất 2 đơn hàng để tách" | Chặn. Thêm đơn con. |
| 2.6 | Còn sản phẩm chưa chia hết (BR-don-hang-02-002). **Lỗi đã biết:** ở lần kiểm tra thứ hai cảnh báo hiện (có thể nhiều lần) nhưng **vẫn gửi API tách**. | Toast vàng: "Vui lòng tách hết số lượng sản phẩm ở đơn gốc" | Lần kiểm tra đầu: chặn. Lần sau: vẫn tách. Chia hết số lượng trước khi bấm. |
| 2.7 | Có đơn con không có dòng sản phẩm | Toast vàng: "Đơn hàng không hợp lệ" | Chặn. Xoá đơn con rỗng. |
| 2.10 | Không có quyền Tách đơn | *(bị đăng xuất, về màn đăng nhập)* | Cấp quyền Tách đơn. |
| 2.11 | Request thiếu trường (lỗi giao diện); một trường thiếu câu dịch nên ra câu mặc định tiếng Anh | "Id đơn hàng không được để trống" · "Id công ty không được bỏ trống" · câu tiếng Anh mặc định | Chặn. Báo Dev. |
| 2.12 | Ít hơn 2 đơn sau khi tách | "Dữ liệu gửi lên không hợp lệ" | Chặn. Tách ra ≥ 2 đơn. |
| 2.13 | Đơn gốc không còn / không còn chưa hoàn thành (vừa thanh toán, huỷ, gộp, tách ở máy khác) | "Không tìm thấy đơn hàng" · "Trạng thái đơn hàng không hợp lệ" | Chặn. Tải lại danh sách. |
| 2.14 | Từng đơn con vi phạm luật tạo đơn (tồn kho, lô, IMEI…) | Câu lỗi của chức năng tạo đơn | Chặn. Tra SRS Bán hàng / mục 18. |

Khi API tách lỗi (2.10–2.14), nút "Tách đơn" bị khoá cho đến khi đóng pop-up.

#### 4.2.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-don-hang-02-001 | Đơn đã gắn vận chuyển không được tách. Tách đơn huỷ toàn bộ giảm giá, phụ thu và khuyến mại — phải xác nhận trước. |
| BR-don-hang-02-002 | Phải có ≥ 2 đơn con, mỗi đơn con có ít nhất một dòng, và tổng số lượng đã chia phải bằng đúng số lượng đơn gốc. |
| BR-don-hang-02-003 | Đơn gốc phải còn ở trạng thái chưa hoàn thành; mỗi đơn con được lưu bằng chuỗi kiểm tra của tạo đơn. |
| BR-don-hang-02-004 | **[Lỗi đã biết]** Toast thành công hiện khi API trả HTTP 200 mà không kiểm tra cờ kết quả — có thể đi cùng toast đỏ (FR-00 R3). |

#### 4.2.4. Danh mục đầy đủ Toast/Popup — FR-02

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 2.1 | Cảnh báo | Đơn gắn vận chuyển | "Đơn hàng đã chọn đơn vị vận chuyển, không thể gộp/tách đơn" | Chặn |
| 2.2 | Xác nhận | Qua kiểm tra vận chuyển | Pop-up "Cảnh báo tách đơn" — "Tách đơn hàng đồng thời sẽ hủy tất cả giảm giá, phụ thu và các chương trình khuyến mại" · Đồng ý | Mở pop-up Tách đơn hàng |
| 2.3 | Cảnh báo | Thêm đơn con khi đã chia hết | "Không còn sản phẩm để tách" | Không thêm |
| 2.4 | Cảnh báo | Tăng quá số lượng gốc | "Số lượng vượt quá số lượng cho phép" | Không tăng |
| 2.5 | Cảnh báo | < 2 đơn con | "Vui lòng chọn ít nhất 2 đơn hàng để tách" | Chặn |
| 2.6 | Cảnh báo (lỗi đã biết) | Chưa chia hết số lượng | "Vui lòng tách hết số lượng sản phẩm ở đơn gốc" | Lần 1 chặn; lần 2 vẫn gửi API |
| 2.7 | Cảnh báo | Đơn con rỗng | "Đơn hàng không hợp lệ" | Chặn |
| 2.8 | Thông báo | API trả 200 | "Tách đơn hàng thành công" | Đóng pop-up (kể cả khi BE báo thất bại) |
| 2.9 | Pop-up | Sản phẩm IMEI / thêm khách | Pop-up chọn IMEI/Serial · Pop-up thêm khách hàng | — |
| 2.10 | Lỗi (không câu) | Thiếu quyền Tách đơn | *(bị đăng xuất)* | Về màn đăng nhập |
| 2.11 | Lỗi | Thiếu trường request | "Id đơn hàng không được để trống" · "Id công ty không được bỏ trống" · câu tiếng Anh mặc định | Chặn, khoá nút Tách đơn |
| 2.12 | Lỗi | < 2 đơn sau tách | "Dữ liệu gửi lên không hợp lệ" | Chặn, khoá nút |
| 2.13 | Lỗi | Đơn gốc mất / đổi trạng thái | "Không tìm thấy đơn hàng" · "Trạng thái đơn hàng không hợp lệ" | Chặn, khoá nút |
| 2.14 | Lỗi | Vi phạm luật tạo đơn | Câu lỗi của tạo đơn | Chặn, khoá nút |

### 4.3. FR-03 – Huỷ gộp đơn / Huỷ tách đơn

#### 4.3.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Menu dòng | "Hủy gộp đơn" / "Hủy tách đơn" | Với đơn sau gộp / đơn gốc đã tách. |
| 2 | Pop-up | Hủy gộp đơn hàng / Hủy tách đơn hàng | Nút Hủy bỏ / Đồng ý. |

#### 4.3.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Huỷ đơn sau gộp/tách và khôi phục các đơn trước đó. |
| Điều kiện kích hoạt | Đơn còn thông tin liên kết gộp/tách; người dùng có quyền Gộp đơn / Tách đơn. |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Menu dòng → Hủy gộp / Hủy tách | Lấy chi tiết đơn, kiểm tra thông tin liên kết (3.1). |
| 2 | — | Hiện pop-up xác nhận (3.2). |
| 3 | Bấm Đồng ý | Gọi API; toast "Hủy gộp đơn thành công" / "Hủy tách đơn thành công" (3.3). |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống / Cách gỡ |
| :---- | :---- | :---- | :---- |
| 3.1 | Chi tiết đơn không còn thông tin liên kết gộp/tách | Toast đỏ: "Đơn hàng sau gộp đã bị xóa không thể hủy gộp đơn" · "Đơn hàng sau tách đã bị xóa không thể hủy tách đơn" | Chặn, không huỷ được. |
| 3.2b | Thông tin liên kết không đúng định dạng (không có cặp ngoặc "(…)") — **lỗi đã biết** | *(không hiện gì — pop-up không mở)* | Báo Dev. |
| 3.4 | Không có quyền Tách đơn hoặc Gộp đơn | *(bị đăng xuất)* | Cấp quyền. |
| 3.5 | Đơn không thuộc công ty đang đăng nhập — kể cả đơn của chi nhánh khác đang xem | "Không tìm thấy đơn hàng" | Chặn. Chuyển đúng chi nhánh. |
| 3.6 | Huỷ gộp: đơn sau gộp không còn chưa hoàn thành. Huỷ tách: đơn gốc không ở trạng thái "đã tách" | "Trạng thái đơn hàng không hợp lệ" | Chặn. Huỷ đơn thay vì huỷ gộp. |
| 3.7 | Huỷ tách: một đơn con đã đổi trạng thái. **Lưu ý:** câu nói "đã hoàn thành" nhưng đơn con đã huỷ cũng bị chặn | "Đơn hàng {mã đơn con} đã hoàn thành không được phép hủy tách đơn" | Chặn. Xử lý đơn con trước. |

#### 4.3.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-don-hang-03-001 | Chỉ huỷ gộp được khi đơn sau gộp còn chưa hoàn thành; chỉ huỷ tách được khi đơn gốc ở trạng thái "đã tách" và mọi đơn con chưa đổi trạng thái. |
| BR-don-hang-03-002 | Đơn phải thuộc đúng công ty trong phiên đăng nhập (không áp dụng chéo chi nhánh). |
| BR-don-hang-03-003 | **[Lỗi đã biết]** Toast thành công là câu viết cứng ở FE, bỏ qua câu của BE, vẫn hiện khi BE báo thất bại (FR-00 R3). |

#### 4.3.4. Danh mục đầy đủ Toast/Popup — FR-03

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 3.1 | Lỗi | Mất thông tin liên kết | "Đơn hàng sau gộp đã bị xóa không thể hủy gộp đơn" · "Đơn hàng sau tách đã bị xóa không thể hủy tách đơn" | Chặn |
| 3.2 | Xác nhận | Có thông tin liên kết | Pop-up "Hủy gộp đơn hàng" — "Hủy gộp đơn sẽ hủy đơn hàng {mã} đồng thời khôi phục lại các đơn hàng (…)" / Pop-up "Hủy tách đơn hàng" — "Hủy tách đơn hàng sẽ hủy đơn hàng (…) đồng thời khôi phục lại đơn hàng {mã}" · Hủy bỏ / Đồng ý | Đồng ý → gọi API |
| 3.3 | Thông báo | API trả 200 | "Hủy gộp đơn thành công" · "Hủy tách đơn thành công" | Tải lại (kể cả khi BE báo thất bại) |
| 3.4 | Lỗi (không câu) | Thiếu quyền | *(bị đăng xuất)* | Về màn đăng nhập |
| 3.5 | Lỗi | Đơn khác công ty | "Không tìm thấy đơn hàng" | Chặn |
| 3.6 | Lỗi | Sai trạng thái | "Trạng thái đơn hàng không hợp lệ" | Chặn |
| 3.7 | Lỗi | Đơn con đã đổi trạng thái | "Đơn hàng {mã đơn con} đã hoàn thành không được phép hủy tách đơn" | Chặn |

### 4.4. FR-04 – Huỷ một đơn

#### 4.4.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Menu dòng | "Hủy" | Rẽ nhánh theo trạng thái đơn. |
| 2 | Pop-up | Hủy đơn hàng | Nút Hủy bỏ / Hủy đơn hàng. |
| 3 | Pop-up | Thanh toán ở chế độ huỷ | Chọn cách hoàn tiền, phân bổ lô trả về. Dùng chung với màn Bán hàng. |
| 4 | Pop-up | Thông báo xác nhận huỷ | Nút Hủy bỏ / Xác nhận. |

#### 4.4.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Huỷ một đơn từ danh sách đơn. |
| Điều kiện kích hoạt | Đơn chưa huỷ; người dùng đã vào ca (nếu bật quản lý ca). |

FE rẽ theo trạng thái đơn:
- **Nhánh A** — đơn chưa hoàn thành hoặc phiếu trả hàng: xác nhận rồi huỷ ngay.
- **Nhánh B** — đơn hoàn thành / đơn thay thế: FE hỏi lại trạng thái hoá đơn (ép đồng bộ với EasyInvoice) trước khi cho huỷ.

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Nhánh A: bấm "Hủy" | Pop-up "Hủy đơn hàng" (4.1). |
| A2 | Bấm "Hủy đơn hàng" | Gọi API huỷ; toast thành công (4.2). Đơn chưa hoàn thành còn gửi thông báo huỷ xuống bếp/máy in. |
| B1 | Nhánh B: bấm "Hủy" | Lấy trạng thái hoá đơn. Lỗi → không hiện gì (4.3). |
| B2 | — | Theo trạng thái hoá đơn: chặn (4.5, 4.6), hoặc xác nhận (4.7), hoặc mở pop-up thanh toán chế độ huỷ (4.8). |
| B3 | Chọn cách hoàn tiền | Pop-up "Thông báo" xác nhận (4.9). |
| B4 | Bấm Xác nhận | Gọi API huỷ; toast "Huỷ đơn hàng thành công." (4.10). |

**Exception flow – Luồng lỗi (phía FE)**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống / Cách gỡ |
| :---- | :---- | :---- | :---- |
| 4.3 | Nhánh B, lấy trạng thái hoá đơn lỗi (EasyInvoice gián đoạn, chưa cấu hình tài khoản EI, timeout, đơn không thuộc công ty). Request GET nên không toast, chức năng nuốt lỗi (BR-don-hang-04-001) | *(không hiện gì)* | Không huỷ. F12 xem phản hồi; thường là câu ở bước 4.21. |
| 4.4 | EasyInvoice trả 401 khi kiểm tra hoá đơn (tài khoản EI sai / đổi mật khẩu) — ngoại lệ duy nhất của R2 | Toast đỏ có link, 10 giây: "Thông tin tài khoản kết nối hóa đơn không hợp lệ. Vui lòng cập nhật để tiếp tục hủy đơn hàng. Tại đây" | Không huỷ. Bấm "Tại đây" cập nhật tài khoản EI. |
| 4.5 | Hoá đơn đã phát hành và (không dùng EI, hoặc CQT đã đánh dấu hợp lệ) | Toast đỏ: "Đơn hàng có hóa đơn hợp lệ, không được phép hủy đơn hàng" | Chặn. Lập thông báo sai sót 04/SS / xử lý hoá đơn trước. |
| 4.6 | Dùng EI, hoá đơn đã phát hành, CQT chưa trả kết quả (đang kiểm tra / chưa có) | Toast đỏ: "Đơn hàng có hóa đơn đã phát hành, không thể hủy đơn hàng" | Chặn. Chờ kết quả CQT. |

**Exception flow – Lỗi BE: huỷ đơn chưa hoàn thành**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống / Cách gỡ |
| :---- | :---- | :---- | :---- |
| 4.11 | Đơn đã hoàn thành / đã huỷ (danh sách cũ, tab khác) — hoặc dùng màn bếp và có món bếp đã trả ra | "Đơn hàng không được hủy" | Chặn. Tải lại; món đã ra thì phải thanh toán. |
| 4.12 | Đơn đã gộp vào đơn khác | "Đơn hàng {0} đã được gộp, hiện không thể thay đổi" (hiện nguyên chữ {0}) | Chặn. Huỷ gộp hoặc huỷ đơn đích. |
| 4.13 | Đơn có vận đơn, huỷ vận đơn ở hãng thất bại (đã lấy hàng, mất kết nối hãng, Transhub lỗi) | "Đơn vị vận chuyển đã lấy hàng, không thể hủy vận đơn" · "Không tìm thấy thông tin đơn vị vận chuyển" · "Đã ngắt kết nối trước đó" · "Hủy vận đơn thất bại" · lý do của hãng (mã thô) | Chặn. Xử lý với hãng / kết nối lại. |
| 4.14 | Đơn không thuộc công ty hoặc mã đơn không khớp. **Lỗi đã biết:** BE trả cờ thành công | Toast **xanh**: "Đơn hàng không tồn tại" | Không huỷ. Tải lại danh sách. |

**Exception flow – Lỗi BE: huỷ đơn đã hoàn thành** (theo thứ tự kiểm tra)

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống / Cách gỡ |
| :---- | :---- | :---- | :---- |
| 4.15 | Chưa chọn cách hoàn tiền / tên nguồn tiền mới > 50 ký tự | "Thông tin thanh toán không được bỏ trống" · " Tên phương thức thanh toán không được vượt quá 50 ký tự" | Chặn. Chọn lại. |
| 4.16 | Liệu trình bán trong đơn đã dùng buổi. **Rủi ro:** bước này xoá liệu trình trước mọi kiểm tra sau — huỷ lỗi ở bước sau vẫn đã xoá liệu trình (BR-don-hang-04-003) | " Không thể hủy hóa đơn vì liệu trình đã được sử dụng" | Chặn. Trả hàng phần chưa dùng. |
| 4.17 | (a) Đơn không ở trạng thái hoàn thành / thay thế; (b) đã có một lần huỷ đơn này trong 3 phút — kể cả lần đó lỗi (BR-don-hang-04-002) | Toast đỏ + toast xanh: "Đơn hàng không tồn tại" | Chặn. Tải lại; nếu vừa huỷ lỗi thì chờ 3 phút. |
| 4.18 | Phiếu bảo hành của đơn đã được sử dụng. Câu dịch có sẵn nhưng không hiện vì mã bị nối thêm tên sản phẩm | `WARRANTY_TICKET_USED: <tên sản phẩm>` (mã thô) | Chặn, không huỷ được. |
| 4.19 | Đơn thay thế, hoặc đơn bị thay thế có hoá đơn thay thế đã phát hành và CQT đang kiểm tra | "Đơn hàng không được hủy" | Chặn. Chờ kết quả CQT. |
| 4.20 | Sản phẩm quản lý lô bán chưa chọn lô, lúc huỷ chưa phân bổ đủ | "Sản phẩm có quản lý lô nhưng chưa chọn batch, cần phân bổ đủ số lượng" | Chặn. Phân bổ đủ lô trong pop-up huỷ. |
| 4.21 | Kiểm tra hoá đơn với EI thất bại (mạng, EI trả lỗi, chưa cấu hình tài khoản EI). **Lưu ý:** câu nói "hoá đơn nháp chưa xoá được" dù thực chất là không kiểm tra được | "Hủy đơn hàng thất bại. Hóa đơn nháp của đơn hàng chưa xóa được do hệ thống hóa đơn tạm thời gián đoạn. Vui lòng thử lại sau ít phút." | Chặn. Thử lại; lặp lại thì kiểm tra cấu hình EI. |
| 4.22 | Như 4.5 / 4.6 nhưng BE chặn (trạng thái đổi giữa lúc FE kiểm tra và lúc huỷ) | "Đơn hàng có hóa đơn hợp lệ, không được phép hủy đơn hàng" · "Đơn hàng có hóa đơn đã phát hành, không được phép hủy đơn hàng" | Chặn. Như 4.5 / 4.6. |
| 4.23 | EI trả 401 | "Thông tin tài khoản kết nối hóa đơn không hợp lệ… Tại đây" | Chặn. Cập nhật tài khoản EI. |
| 4.24 | Huỷ vận đơn ở hãng lỗi (như 4.13). **Rủi ro:** bước này chạy trước kiểm tra hoá đơn — huỷ bị chặn ở 4.21–4.22 thì vận đơn đã bị huỷ ở hãng | Như 4.13 | Chặn. Tạo lại vận đơn nếu cần. |
| 4.25 | Lỗi bất kỳ lúc lưu (kho, công nợ, IMEI, hạng thẻ…) | "Lỗi hệ thống" | Huỷ toàn bộ giao dịch; khoá 3 phút vẫn giữ. Chờ 3 phút thử lại; tra log. |

**Exception flow – Lỗi BE: huỷ phiếu trả hàng**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống / Cách gỡ |
| :---- | :---- | :---- | :---- |
| 4.26 | Đã có lần huỷ phiếu này trong 3 phút (kể cả lần lỗi) | *(không hiện gì — BE trả 200, nội dung rỗng)* | Không huỷ. Chờ 3 phút. |
| 4.27 | Phiếu không thuộc công ty hoặc đã huỷ | "Không tìm thấy đơn hàng" | Chặn. Tải lại. |
| 4.28 | Hoá đơn điều chỉnh/thay thế của phiếu trả đã phát hành | "Trạng thái hóa đơn không hợp lệ" | Chặn. Xử lý trên EasyInvoice. |
| 4.29 | Nhà thuốc: phiếu nhập/xuất của phiếu trả đã đồng bộ CSDL Dược Quốc gia | "Phiếu đã được đồng bộ lên Cơ sở dữ liệu Dược Quốc gia thành công nên không thể thực hiện xóa." | Chặn, không huỷ được. |

#### 4.4.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-don-hang-04-001 | Huỷ đơn hoàn thành/thay thế phải kiểm tra trạng thái hoá đơn với EasyInvoice trước. **[Lỗi đã biết]** Kiểm tra lỗi thì người dùng không nhận được thông báo nào. |
| BR-don-hang-04-002 | Mỗi đơn hoàn thành / phiếu trả hàng chỉ nhận một yêu cầu huỷ trong 3 phút. **[Lỗi đã biết]** Khoá được đặt trước khi kiểm tra và không nhả khi lỗi, nên huỷ lại ngay sau một lần lỗi sẽ báo "Đơn hàng không tồn tại" (đơn) hoặc không báo gì (phiếu trả). |
| BR-don-hang-04-003 | **[Rủi ro]** Liệu trình chưa dùng của đơn bị xoá ngay ở bước kiểm tra đầu; vận đơn bị huỷ ở hãng trước bước kiểm tra hoá đơn — nếu huỷ đơn thất bại sau đó, liệu trình và vận đơn không được khôi phục. |
| BR-don-hang-04-004 | Hoá đơn đã phát hành và hợp lệ thì không huỷ được đơn — phải lập 04/SS hoặc xử lý hoá đơn trước. Hoá đơn bị CQT từ chối thì vẫn huỷ được đơn, hoá đơn được giữ nguyên. |
| BR-don-hang-04-005 | Huỷ đơn chưa hoàn thành bị chặn khi đơn đã hoàn thành/huỷ, đã gộp, hoặc có món bếp đã trả cho khách. |

#### 4.4.4. Danh mục đầy đủ Toast/Popup — FR-04

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 4.1 | Xác nhận | Nhánh A | Pop-up "Hủy đơn hàng" — "Bạn có chắc chắn muốn hủy đơn hàng này không?" · Hủy bỏ / Hủy đơn hàng | Gọi API huỷ |
| 4.2 | Thông báo | Nhánh A thành công | "Huỷ đơn hàng thành công." (phiếu trả) · "Cập nhật thành công!" (đơn chưa hoàn thành) | Tải lại; báo bếp/máy in |
| 4.3 | Lỗi (im lặng) | Lấy trạng thái hoá đơn lỗi | *(không hiện gì)* | Không huỷ |
| 4.4 | Lỗi | EI trả 401 | "Thông tin tài khoản kết nối hóa đơn không hợp lệ. Vui lòng cập nhật để tiếp tục hủy đơn hàng. Tại đây" (10 giây) | Không huỷ |
| 4.5 | Lỗi | Hoá đơn hợp lệ | "Đơn hàng có hóa đơn hợp lệ, không được phép hủy đơn hàng" | Chặn |
| 4.6 | Lỗi | Hoá đơn chờ CQT | "Đơn hàng có hóa đơn đã phát hành, không thể hủy đơn hàng" | Chặn |
| 4.7 | Xác nhận | Hoá đơn bị CQT từ chối | Pop-up "Hủy đơn hàng" — "Bạn có chắc chắn muốn hủy đơn hàng này không?" (không nói hoá đơn được giữ nguyên) | Gọi API huỷ |
| 4.8 | Pop-up | Hoá đơn chưa phát hành / đơn từ "hoá đơn bán hàng" | Pop-up thanh toán chế độ huỷ (chọn cách hoàn tiền) | Lỗi trong pop-up: SRS Bán hàng |
| 4.9 | Xác nhận | Sau khi chọn hoàn tiền | Pop-up "Thông báo" — "Bạn có chắc chắn muốn huỷ đơn hàng này?" (+ "(Hệ thống sẽ tự động hủy đơn hàng, giữ nguyên hóa đơn hiện tại)" khi CQT từ chối) · Hủy bỏ / Xác nhận | Gọi API huỷ |
| 4.10 | Thông báo | Huỷ đơn hoàn thành thành công | "Huỷ đơn hàng thành công." | Tải lại |
| 4.11 | Lỗi | Đơn hết chưa hoàn thành / món bếp đã trả | "Đơn hàng không được hủy" | Chặn |
| 4.12 | Lỗi (thiếu tham số) | Đơn đã gộp | "Đơn hàng {0} đã được gộp, hiện không thể thay đổi" | Chặn |
| 4.13 | Lỗi | Huỷ vận đơn lỗi | "Đơn vị vận chuyển đã lấy hàng, không thể hủy vận đơn" · "Không tìm thấy thông tin đơn vị vận chuyển" · "Đã ngắt kết nối trước đó" · "Hủy vận đơn thất bại" · lý do hãng | Chặn |
| 4.14 | Thông báo (sai màu) | Đơn không tồn tại | Toast xanh "Đơn hàng không tồn tại" | Không huỷ |
| 4.15 | Lỗi | Thiếu/sai thông tin hoàn tiền | "Thông tin thanh toán không được bỏ trống" · " Tên phương thức thanh toán không được vượt quá 50 ký tự" | Chặn |
| 4.16 | Lỗi | Liệu trình đã dùng | " Không thể hủy hóa đơn vì liệu trình đã được sử dụng" | Chặn |
| 4.17 | Lỗi + Thông báo | Sai trạng thái / huỷ lại trong 3 phút | Toast đỏ + toast xanh "Đơn hàng không tồn tại" | Chặn |
| 4.18 | Lỗi (mã thô) | Phiếu bảo hành đã dùng | `WARRANTY_TICKET_USED: <tên sản phẩm>` | Chặn |
| 4.19 | Lỗi | Hoá đơn thay thế đang chờ CQT | "Đơn hàng không được hủy" | Chặn |
| 4.20 | Lỗi | Chưa phân bổ đủ lô | "Sản phẩm có quản lý lô nhưng chưa chọn batch, cần phân bổ đủ số lượng" | Chặn |
| 4.21 | Lỗi (câu sai nguyên nhân) | Kiểm tra hoá đơn với EI lỗi | "Hủy đơn hàng thất bại. Hóa đơn nháp của đơn hàng chưa xóa được do hệ thống hóa đơn tạm thời gián đoạn. Vui lòng thử lại sau ít phút." | Chặn |
| 4.22 | Lỗi | Hoá đơn hợp lệ / đã phát hành (BE chặn) | "Đơn hàng có hóa đơn hợp lệ, không được phép hủy đơn hàng" · "Đơn hàng có hóa đơn đã phát hành, không được phép hủy đơn hàng" | Chặn |
| 4.23 | Lỗi | EI trả 401 (BE) | "Thông tin tài khoản kết nối hóa đơn không hợp lệ… Tại đây" | Chặn |
| 4.24 | Lỗi | Huỷ vận đơn lỗi (đơn hoàn thành) | Như 4.13 | Chặn; vận đơn có thể đã huỷ ở hãng |
| 4.25 | Lỗi | Lỗi khi lưu | "Lỗi hệ thống" | Rollback; khoá 3 phút vẫn giữ |
| 4.26 | Lỗi (im lặng) | Huỷ lại phiếu trả trong 3 phút | *(không hiện gì)* | Không huỷ |
| 4.27 | Lỗi | Phiếu trả không thuộc công ty / đã huỷ | "Không tìm thấy đơn hàng" | Chặn |
| 4.28 | Lỗi | Hoá đơn của phiếu trả đã phát hành | "Trạng thái hóa đơn không hợp lệ" | Chặn |
| 4.29 | Lỗi | Đã đồng bộ Dược QG | "Phiếu đã được đồng bộ lên Cơ sở dữ liệu Dược Quốc gia thành công nên không thể thực hiện xóa." | Chặn |

### 4.5. FR-05 – Huỷ nhiều đơn và Thông báo sai sót 04/SS

#### 4.5.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Nút | "Hủy" trên thanh công cụ | Ở tab Đang xử lý và tab Hoàn thành. |
| 2 | Pop-up | Thông báo xác nhận huỷ | < 5 đơn: câu hỏi; ≥ 5 đơn: phải nhập đúng số đơn. Nút Thoát / Hủy bỏ (nút đỏ "Hủy bỏ" là nút **xác nhận**). |
| 3 | Pop-up | Chi tiết huỷ đơn | Số dữ liệu được xử lý / thành công / không thành công; bảng "Mã đơn hàng \| Nguyên nhân"; nút Thoát / Tạo thông báo. |
| 4 | Pop-up | Thông báo sai sót dữ liệu (04/SS) | Tỉnh/thành theo ĐKKD, Ngày tạo lập, Lý do; nút Hủy bỏ / Lưu. |

#### 4.5.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Huỷ nhiều đơn cùng lúc; với đơn có hoá đơn hợp lệ thì lập thông báo sai sót 04/SS để huỷ sau khi CQT chấp nhận. |
| Điều kiện kích hoạt | Đã chọn đơn ở tab Đang xử lý hoặc Hoàn thành. |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Chọn đơn, bấm "Hủy" | Kiểm tra ≤ 50 đơn (5.1); hiện pop-up xác nhận (5.2). |
| 2 | Xác nhận | Tab Đang xử lý: toast kết quả (5.4/5.5). Tab Hoàn thành: pop-up "Chi tiết huỷ đơn" (5.6). |
| 3 | Bấm "Tạo thông báo" (nếu có) | Mở form 04/SS (5.7). |
| 4 | Nhập đủ, bấm "Lưu" | Gửi 04/SS; toast "Gửi thông báo sai sót thành công" (5.16). |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống / Cách gỡ |
| :---- | :---- | :---- | :---- |
| 5.1 | Chọn > 50 đơn (ở tab Đang xử lý câu vẫn ghi "đã hoàn thành") | Toast đỏ: "Không được huỷ quá 50 đơn hàng đã hoàn thành!" | Chặn. Chọn ≤ 50. |
| 5.3 | Mở màn từ URL / tải lại trang có `?status=…` mà chưa bấm tab — **lỗi đã biết** | *(không hiện gì sau khi xác nhận)* | Không gọi API. Bấm lại tab rồi thao tác. |
| 5.4 | Tab Đang xử lý, API trả 200 — **kể cả khi BE báo "Huỷ danh sách đơn hàng thất bại"** (BE nuốt lỗi, vẫn trả thành công) | Toast xanh: "Hủy các đơn hàng đang xử lý thành công" | Tải lại kiểm tra đơn còn hay không. |
| 5.5 | Tab Đang xử lý, API lỗi HTTP | Toast đỏ của BE + toast đỏ "Hủy các đơn hàng đang xử lý không thành công" | Đọc toast thứ nhất. |
| 5.8 | Thiếu trường trong form 04/SS | Toast đỏ: "Tỉnh/thành không để trống" · "Nội dung lý do không để trống" (hiếm: "Thời gian không để trống", "Tỉnh/thành không hợp lệ") | Chặn. Nhập đủ. |

**Nguyên nhân trong bảng kết quả 5.6 và lỗi BE (huỷ nhiều / gửi 04/SS)**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống / Cách gỡ |
| :---- | :---- | :---- | :---- |
| 5.9 | Hoá đơn đã phát hành, CQT chưa có kết quả / đang kiểm tra / từ chối | "Đơn hàng đã hoàn thành nhưng hóa đơn phát hành không có trạng thái hợp lệ" | Đơn bị loại. Chờ CQT hoặc xử lý trên EI. |
| 5.10 | Hoá đơn còn nháp | "Hóa đơn mới tạo lập chưa hỗ trợ hủy nhiều" | Đơn bị loại. Huỷ từng đơn. |
| 5.11 | Hoá đơn hợp lệ | "Đơn hàng đã hoàn thành có hóa đơn phát hành hợp lệ, cần làm thông báo sai sót" | Đơn bị loại. Bấm "Tạo thông báo" (04/SS). |
| 5.12 | Một trong các đơn đang có request huỷ khác chạy (khoá 5 phút) | `BILL_CANCEL_PROCESSING` (mã thô) | Chặn cả lô. Chờ rồi thử lại. |
| 5.13 | Hoá đơn ký bằng USB token | "Với trường hợp hóa đơn ký được ký bằng token, Quý khách vui lòng lên trang hóa đơn để tạo thông báo sai sót" | Chặn. Lập 04/SS trên trang EasyInvoice. |
| 5.14 | Đơn không thuộc công ty / có đơn không có hoá đơn / không hoá đơn nào hợp lệ. **Lỗi đã biết:** FE gửi danh sách đang chọn chứ không phải danh sách đơn cần 04/SS — khi dùng "chọn tất cả", danh sách này là các đơn **bị loại trừ**, nên 04/SS có thể gửi nhầm đơn hoặc báo các lỗi này | "Danh sách đơn hàng không hợp lệ" · "Không tìm thấy hóa đon" · "Trạng thái hóa đơn không hợp lệ" | Chặn. Chọn tay từng đơn, không dùng "chọn tất cả". |
| 5.15 | Công ty thiếu cấu hình phương thức hoá đơn / loại hình / dịch vụ, hoặc cấu hình sai kiểu | "Không tìm thấy thông tin cấu hình" · "Loại hình kinh doanh không tồn tại" · "Dịch vụ này không tồn tại" · "Lỗi hệ thống" | Chặn. Hỗ trợ sửa cấu hình. |

#### 4.5.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-don-hang-05-001 | Huỷ nhiều tối đa 50 đơn một lần; ≥ 5 đơn phải nhập đúng số đơn để xác nhận. |
| BR-don-hang-05-002 | Tab Hoàn thành: đơn có hoá đơn nháp, hoá đơn chờ/không hợp lệ về thuế, hoặc hoá đơn hợp lệ bị loại khỏi lô và ghi nguyên nhân; đơn khác vẫn xử lý. Đơn đã huỷ từ trước vẫn được tính "thành công". |
| BR-don-hang-05-003 | Nút "Tạo thông báo" chỉ hiện khi có đơn cần 04/SS và hoá đơn không ký bằng token. Đơn sẽ được huỷ sau khi CQT chấp nhận 04/SS. |
| BR-don-hang-05-004 | "Gửi thông báo sai sót thành công" chỉ có nghĩa đã đưa vào hàng đợi; kết quả gửi CQT không báo ở màn này. Hoá đơn không hợp lệ bị bỏ qua im lặng nếu có ít nhất một hoá đơn hợp lệ. |
| BR-don-hang-05-005 | **[Lỗi đã biết]** Tab Đang xử lý: BE nuốt lỗi và trả thành công nên FE hiện toast xanh kể cả khi huỷ thất bại. |

#### 4.5.4. Danh mục đầy đủ Toast/Popup — FR-05

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 5.1 | Lỗi | > 50 đơn | "Không được huỷ quá 50 đơn hàng đã hoàn thành!" | Chặn |
| 5.2 | Xác nhận | Bấm Hủy | Pop-up "Thông báo" — < 5 đơn: "Bạn có chắc chắn muốn huỷ các đơn hàng này không ?"; ≥ 5 đơn: "Bạn đã chọn N Đơn hàng vui lòng nhập N để hủy" + ô nhập · Thoát / Hủy bỏ | Nút "Hủy bỏ" = xác nhận (dễ hiểu nhầm). Số N có thể sai nếu danh sách kho tải về sau danh sách đơn |
| 5.3 | Lỗi (im lặng) | Mở từ URL chưa bấm tab | *(không hiện gì)* | Không gọi API |
| 5.4 | Thông báo (có thể sai) | Tab Đang xử lý, API 200 | "Hủy các đơn hàng đang xử lý thành công" | Tải lại |
| 5.5 | Lỗi (2 toast) | Tab Đang xử lý, API lỗi | Toast BE + "Hủy các đơn hàng đang xử lý không thành công" | Không huỷ |
| 5.6 | Pop-up kết quả | Tab Hoàn thành xong | "Chi tiết huỷ đơn" — Dữ liệu được xử lý / thành công / không thành công; bảng "Mã đơn hàng \| Nguyên nhân" · Thoát / Tạo thông báo | — |
| 5.7 | Pop-up form | Bấm Tạo thông báo | "Thông báo sai sót dữ liệu" — Tỉnh/thành theo ĐKKD, Ngày tạo lập, Lý do; "Lưu ý: Đơn hàng sẽ được huỷ sau khi được cơ quan thuế chấp nhận" · Hủy bỏ / Lưu | Nút gửi ghi "Lưu" (dự định "Gửi"); mất dấu * bắt buộc; đóng bằng Hủy bỏ thì không tải lại, đơn vẫn được chọn |
| 5.8 | Lỗi | Thiếu trường 04/SS | "Tỉnh/thành không để trống" · "Nội dung lý do không để trống" · "Thời gian không để trống" · "Tỉnh/thành không hợp lệ" | Chặn |
| 5.9 | Lỗi (trong bảng) | Hoá đơn chờ/không hợp lệ | "Đơn hàng đã hoàn thành nhưng hóa đơn phát hành không có trạng thái hợp lệ" | Loại đơn |
| 5.10 | Lỗi (trong bảng) | Hoá đơn nháp | "Hóa đơn mới tạo lập chưa hỗ trợ hủy nhiều" | Loại đơn |
| 5.11 | Lỗi (trong bảng) | Hoá đơn hợp lệ | "Đơn hàng đã hoàn thành có hóa đơn phát hành hợp lệ, cần làm thông báo sai sót" | Loại đơn, cho Tạo thông báo |
| 5.12 | Lỗi (mã thô) | Đơn đang được huỷ ở request khác | `BILL_CANCEL_PROCESSING` | Chặn cả lô |
| 5.13 | Lỗi | Hoá đơn ký token | "Với trường hợp hóa đơn ký được ký bằng token, Quý khách vui lòng lên trang hóa đơn để tạo thông báo sai sót" | Chặn |
| 5.14 | Lỗi | Danh sách 04/SS không hợp lệ | "Danh sách đơn hàng không hợp lệ" · "Không tìm thấy hóa đon" · "Trạng thái hóa đơn không hợp lệ" | Chặn |
| 5.15 | Lỗi | Thiếu cấu hình | "Không tìm thấy thông tin cấu hình" · "Loại hình kinh doanh không tồn tại" · "Dịch vụ này không tồn tại" · "Lỗi hệ thống" | Chặn |
| 5.16 | Thông báo | Gửi 04/SS | "Gửi thông báo sai sót thành công" | Đưa vào hàng đợi |

### 4.6. FR-06 – Xoá đơn

#### 4.6.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Menu dòng | "Xóa" | Chỉ với đơn đã huỷ. |
| 2 | Nút | "Xóa" trên thanh công cụ | Chỉ ở tab Đã huỷ. Không giới hạn 50 đơn. |
| 3 | Pop-up | Xóa đơn hàng / Thông báo xoá nhiều | Một đơn: Hủy bỏ / Xóa đơn hàng. Nhiều đơn: Thoát / Xóa. |
| 4 | Pop-up | Kết quả xử lý | Số chứng từ được xử lý / thành công / không thành công; bảng lỗi cột "Ghi chú đơn hàng" (thực ra là nguyên nhân). |

#### 4.6.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Xoá hẳn đơn đã huỷ khỏi danh sách. |
| Điều kiện kích hoạt | Đơn ở trạng thái đã huỷ; người dùng có quyền Xoá đơn hàng. |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm Xóa (một đơn) / Xóa (nhiều đơn) | Pop-up xác nhận (6.1 / 6.4). |
| 2 | Xác nhận | Một đơn: toast kết quả (6.2, 6.3). Nhiều đơn: pop-up "Kết quả xử lý" (6.5). |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống / Cách gỡ |
| :---- | :---- | :---- | :---- |
| 6.2 | Đơn có hoá đơn đã phát hành, hoặc hoá đơn nháp còn trên EI, hoặc không dùng EI, hoặc gọi EI lỗi. **Lưu ý:** câu "đã có số hoá đơn" không đúng với 3 trường hợp sau | Toast đỏ: "Đơn hàng đã có số hoá đơn, không thể xoá" | Chặn. Huỷ/xoá hoá đơn trước. |
| 6.3a | Không xoá được mà BE không ghi dòng lỗi (BE luôn trả thành công) — **lỗi đã biết** | Toast **xanh**: "Xoá đơn hàng thất bại" | Không xoá. Tải lại kiểm tra. |
| 6.3b | Đơn có hoá đơn nháp đã mất trên EI: BE xoá hoá đơn nhưng không xoá đơn, không ghi lý do — **lỗi đã biết** | Toast đỏ: "undefined" | Không xoá đơn. Tải lại, xoá lại. |
| 6.6 | Xoá nhiều lỗi HTTP | Toast đỏ của BE + toast đỏ rỗng | Không xoá. Đọc toast thứ nhất. |
| 6.7 | Không có quyền Xoá đơn hàng | *(bị đăng xuất)* | Cấp quyền Xoá đơn hàng. |
| 6.8 | Nhà thuốc: một đơn trong lô đã đồng bộ CSDL Dược QG | "Phiếu đã được đồng bộ lên Cơ sở dữ liệu Dược Quốc gia thành công nên không thể thực hiện xóa." | Huỷ cả lô, không đơn nào bị xoá. Bỏ đơn đó khỏi lựa chọn. |

#### 4.6.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-don-hang-06-001 | Chỉ xoá được đơn đã huỷ và không còn hoá đơn (đã phát hành hoặc nháp còn trên EI). |
| BR-don-hang-06-002 | Xoá nhiều chạy trong một giao dịch theo lô: một đơn nhà thuốc đã đồng bộ Dược QG làm cả lô không được xoá. |
| BR-don-hang-06-003 | **[Lỗi đã biết]** BE luôn trả cờ thành công cho xoá một đơn; FE hiện câu thất bại bằng toast xanh, hoặc toast "undefined" khi BE không ghi lý do. |

#### 4.6.4. Danh mục đầy đủ Toast/Popup — FR-06

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 6.1 | Xác nhận | Xoá một đơn | Pop-up "Xóa đơn hàng" — "Bạn có chắc chắn muốn xóa đơn hàng này không?" · Hủy bỏ / Xóa đơn hàng | Gọi API xoá |
| 6.2 | Lỗi | Đơn còn hoá đơn / gọi EI lỗi | "Đơn hàng đã có số hoá đơn, không thể xoá" | Chặn |
| 6.3 | Thông báo / Lỗi | Kết quả xoá một đơn | "Xoá đơn hàng thành công" · "Xoá đơn hàng thất bại" (toast **xanh**) · toast đỏ "undefined" | Tải lại |
| 6.4 | Xác nhận (key chưa dịch) | Xoá ≥ 5 đơn | Pop-up "Thông báo" — "Bạn đã chọn N global.info.order vui lòng nhập N để xoá" · Thoát / Xóa | Gọi API xoá nhiều |
| 6.5 | Pop-up kết quả | Xoá nhiều xong | "Kết quả xử lý" — Số chứng từ được xử lý / thành công / không thành công; cột "Ghi chú đơn hàng" | — |
| 6.6 | Lỗi (2 toast) | Xoá nhiều lỗi HTTP | Toast BE + toast đỏ rỗng | Không xoá |
| 6.7 | Lỗi (không câu) | Thiếu quyền Xoá | *(bị đăng xuất)* | Về màn đăng nhập |
| 6.8 | Lỗi | Đã đồng bộ Dược QG | "Phiếu đã được đồng bộ lên Cơ sở dữ liệu Dược Quốc gia thành công nên không thể thực hiện xóa." | Rollback cả lô |

### 4.7. FR-07 – Trả hàng

#### 4.7.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Menu dòng | "Trả hàng" | Với đơn hoàn thành. |
| 2 | Pop-up | Trả đơn hàng | Cảnh báo theo trạng thái hoá đơn trước khi mở màn trả hàng. |
| 3 | Màn hình | Màn trả hàng | Chọn sản phẩm/số lượng trả, lô, cách hoàn tiền; lưu phiếu trả. |

#### 4.7.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Lập phiếu trả hàng cho đơn đã hoàn thành. |
| Điều kiện kích hoạt | Đơn hoàn thành, không còn nợ, còn số lượng chưa trả. |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm "Trả hàng" | Kiểm tra dư nợ (7.1), số lượng còn trả (7.2); lấy chi tiết đơn và trạng thái hoá đơn. |
| 2 | — | Theo trạng thái hoá đơn: pop-up cảnh báo (7.3–7.5) hoặc mở thẳng màn trả hàng. |
| 3 | Chọn hàng trả, lưu | BE lưu phiếu trả; lỗi xem 7.7–7.14. |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống / Cách gỡ |
| :---- | :---- | :---- | :---- |
| 7.1 | Đơn còn nợ | Toast vàng: "Đơn hàng của bạn còn dư nợ, vui lòng thanh toán trước khi trả hàng!" | Chặn. Thu nợ trước. |
| 7.2 | Không còn số lượng để trả | Toast vàng: "Đơn hàng đã trả hàng tất cả" | Chặn. |
| 7.6 | Lấy chi tiết đơn / trạng thái hoá đơn lỗi (GET), hoặc trạng thái hoá đơn ngoài các trường hợp 7.3–7.5 | *(không hiện gì)* | Không mở màn trả hàng. F12 xem phản hồi. |
| 7.7 | Các lần trả trước + lần này > số lượng đã bán | "Số lượng trả của sản phẩm {tên} vượt quá số lượng ở đơn hàng" | Chặn. Giảm số lượng; xem các phiếu trả trước. |
| 7.8 | Đổi khách khi trả / khách đã xoá hoặc ngừng hoạt động | "Khách hàng không trùng với khách hàng của hóa đơn gốc" · "Không tìm thấy thông tin khách hàng" | Chặn. Giữ khách gốc / kích hoạt lại khách. |
| 7.9 | Dòng quản lý lô chưa chọn lô | "Vui lòng chọn lô cho sản phẩm có quản lý lô" · "… sản phẩm thành phần trong combo" | Chặn. Chọn lô. |
| 7.10 | Liệu trình đã dùng buổi | " Không thể trả hóa đơn vì liệu trình đã được sử dụng" | Chặn. Bỏ dòng đó. |
| 7.11 | Vận đơn GoShip đang giao / đã giao. **Rủi ro:** vận đơn bị huỷ trước các kiểm tra sau — trả lỗi ở bước sau vẫn mất vận đơn | "Chỉ trả hàng khi trạng thái là Đơn mới, Chờ lấy hàng, Lấy hàng hoặc Đã chuyển hoàn" · "Hủy vận đơn thất bại" | Chặn. Chờ hàng hoàn về. |
| 7.12 | Đơn nhập từ hoá đơn CQT | "Không thể điều chỉnh hóa đơn được lấy từ cơ quan thuế" | Chặn, không hỗ trợ trả. |
| 7.13 | Đơn không còn hoàn thành / trả một phần · thiếu cấu hình hoá đơn, loại hình · voucher đã xoá · tải dữ liệu quá 30 giây | "Đơn hàng không tồn tại" · "Thông tin cấu hình không hợp lệ" · "Thông tin voucher tại công ty không tồn tại" · "Lỗi hệ thống" | Chặn. Tải lại; hỗ trợ sửa cấu hình. |
| 7.14 | Chưa chọn cách hoàn tiền · đơn gốc không có dòng hoá đơn · đơn vị tính của sản phẩm đã bị xoá | "Phương thức thanh toán không hợp lệ hoặc để trống" · "Không tìm thấy hóa đon" · "Sản phẩm X không hợp lệ" (mã thô) | Chặn. Chọn cách hoàn tiền / khôi phục ĐVT. |

#### 4.7.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-don-hang-07-001 | Đơn còn nợ phải thu nợ trước khi trả hàng; tổng số lượng trả qua các lần không vượt số lượng đã bán. |
| BR-don-hang-07-002 | Đơn chưa có hoá đơn / hoá đơn nháp: trả hàng sẽ huỷ đơn — phải xác nhận. Hoá đơn đã phát hành/điều chỉnh mà CQT chưa có kết quả hoặc từ chối: trả hàng sinh đơn mới — phải xác nhận. |
| BR-don-hang-07-003 | Khách trên phiếu trả phải trùng khách đơn gốc và còn hoạt động; dòng quản lý lô phải chọn lô; liệu trình đã dùng không được trả; đơn lấy từ hoá đơn CQT không được trả. |

#### 4.7.4. Danh mục đầy đủ Toast/Popup — FR-07

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 7.1 | Cảnh báo | Đơn còn nợ | "Đơn hàng của bạn còn dư nợ, vui lòng thanh toán trước khi trả hàng!" | Chặn |
| 7.2 | Cảnh báo | Đã trả hết | "Đơn hàng đã trả hàng tất cả" | Chặn |
| 7.3 | Xác nhận | Chưa có hoá đơn, hoặc hoá đơn trạng thái 0 chưa đẩy lên EI | Pop-up "Trả đơn hàng" — "Đơn hàng này chưa được đẩy lên hóa đơn. Nếu bạn trả hàng thì đơn hàng này bị hủy đi. Bạn có muốn tiếp tục không?" | Mở màn trả hàng |
| 7.4 | Xác nhận | Hoá đơn nháp đã có trên EI | Pop-up "Trả đơn hàng" — "Đơn hàng đã tồn tại hóa đơn mới tạo lập trên hệ thống HĐĐT EasyInvoice. Nếu bạn trả hàng thì đơn hàng này bị hủy đi…" | Mở màn trả hàng |
| 7.5 | Xác nhận (lỗi chính tả) | Hoá đơn đã phát hành / điều chỉnh, CQT chưa có kết quả hoặc từ chối | Pop-up "Trả đơn hàng" — "Đơn hàng này có trạng thái thái hóa đơn là không hợp lệ. Trả đơn hàng thì sinh ra đơn hàng mới! Bạn có muốn tiếp tục?" | Mở màn trả hàng |
| 7.6 | Lỗi (im lặng) | Lấy dữ liệu lỗi / trạng thái hoá đơn khác | *(không hiện gì)* | Không mở màn |
| 7.7 | Lỗi | Trả quá số lượng | "Số lượng trả của sản phẩm {tên} vượt quá số lượng ở đơn hàng" | Chặn |
| 7.8 | Lỗi | Sai / mất khách | "Khách hàng không trùng với khách hàng của hóa đơn gốc" · "Không tìm thấy thông tin khách hàng" | Chặn |
| 7.9 | Lỗi | Chưa chọn lô | "Vui lòng chọn lô cho sản phẩm có quản lý lô" · "… sản phẩm thành phần trong combo" | Chặn |
| 7.10 | Lỗi | Liệu trình đã dùng | " Không thể trả hóa đơn vì liệu trình đã được sử dụng" | Chặn |
| 7.11 | Lỗi | Vận đơn GoShip đang/đã giao | "Chỉ trả hàng khi trạng thái là Đơn mới, Chờ lấy hàng, Lấy hàng hoặc Đã chuyển hoàn" · "Hủy vận đơn thất bại" | Chặn; vận đơn có thể đã bị huỷ |
| 7.12 | Lỗi | Đơn từ hoá đơn CQT | "Không thể điều chỉnh hóa đơn được lấy từ cơ quan thuế" | Chặn |
| 7.13 | Lỗi | Đơn / cấu hình / voucher không hợp lệ | "Đơn hàng không tồn tại" · "Thông tin cấu hình không hợp lệ" · "Thông tin voucher tại công ty không tồn tại" · "Lỗi hệ thống" | Chặn |
| 7.14 | Lỗi | Thiếu hoàn tiền / hoá đơn / ĐVT | "Phương thức thanh toán không hợp lệ hoặc để trống" · "Không tìm thấy hóa đon" · "Sản phẩm X không hợp lệ" | Chặn |

### 4.8. FR-08 – Thanh toán một đơn

#### 4.8.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Menu dòng | "Thanh toán" | Với đơn chưa hoàn thành. |
| 2 | Pop-up | Thanh toán | Dùng chung với màn Bán hàng. |
| 3 | Pop-up | In hoá đơn | Mở sau khi thanh toán thành công. |

#### 4.8.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Hoàn thành một đơn chưa hoàn thành từ danh sách. |
| Điều kiện kích hoạt | Đơn chưa hoàn thành; cấu hình hoá đơn hợp lệ. |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm "Thanh toán" | Kiểm tra mã CQT (8.1); mở pop-up thanh toán. |
| 2 | Thanh toán | BE hoàn thành đơn (bộ kiểm tra riêng, không dùng lại chuỗi kiểm tra tạo đơn). |
| 3 | — | Toast "Thanh toán đơn hàng thành công", mở pop-up in hoá đơn (8.2). |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống / Cách gỡ |
| :---- | :---- | :---- | :---- |
| 8.1 | Dịch vụ EI, ký hiệu mẫu là máy tính tiền (ký tự thứ 5 = M), chưa có tiền tố mã CQT, đã cấu hình URL hoá đơn | Toast đỏ: "Cần mã CQT cấp để thanh toán" | Chặn. Khai mã máy tính tiền / tiền tố CQT. |
| 8.3 | Thiếu / sai trường thanh toán | "Phương thức thanh toán không hợp lệ hoặc để trống" · "Thời điểm thanh toán không được bỏ trống" · "Số tiền chỉ được phép tối đa 15 số nguyên và 6 số thập phân" · " Tên phương thức thanh toán không được vượt quá 50 ký tự" | Chặn. Chọn đủ phương thức, thời điểm. |
| 8.4 | Đơn không thuộc cửa hàng / mã đơn đã đổi / đơn đã thanh toán hoặc huỷ (hai người cùng thao tác). "Không tìm thấy id" thực ra là lệch mã đơn | "Không tìm thấy đơn hàng" · "Không tìm thấy id đơn hàng" · "Trạng thái đơn hàng không hợp lệ" | Chặn. Tải lại danh sách. |
| 8.5 | Cấu hình HĐĐT nhập dở | "Thông tin kết nối Hóa đơn điện tử (VTE) chưa đầy đủ ({các ô})" · "Vui lòng hoàn thiện cấu hình thông tin hóa đơn ({các ô}) trước khi thực hiện thanh toán." | Chặn. Hoàn thiện cấu hình. |
| 8.6 | Ăn uống: chưa chọn nguồn tiền và không ghi nợ toàn bộ (cùng câu với 8.3 nhưng khác nguyên nhân) | "Phương thức thanh toán không hợp lệ hoặc để trống" | Chặn. Chọn nguồn tiền. |
| 8.7 | Khách lẻ mà dùng tiền thẻ thành viên | "Thanh toán qua thẻ không áp dụng cho Khách hàng mặc định" | Chặn. Chọn khách thành viên. |
| 8.8 | Sau khi lưu tạm, ĐVT bị đổi/xoá · sản phẩm hoặc khách đã xoá / ngừng hoạt động | "Sản phẩm {0} đã cập nhật đơn vị tính. Vui lòng Chỉnh sửa hoặc Huỷ đơn hàng." · "Không thể hoàn thành đơn nếu khách hàng hoặc sản phẩm đã xóa" | Chặn. Sửa đơn. |
| 8.9 | Cấu hình lô của sản phẩm đổi sau khi lưu tạm | "Sản phẩm "{0}" yêu cầu chọn lô hàng nhưng bạn chưa chọn lô." · "Sản phẩm "{0}" không áp dụng quản lý theo lô nhưng bạn đã chọn lô." | Chặn. Sửa đơn chọn / bỏ lô. |
| 8.10 | Không cho bán âm và tồn không đủ (X đã trừ phần đang giữ cho đơn khác) | "Sản phẩm {Tên - ĐVT (tồn: X)} vượt quá số lượng tồn kho" | Chặn. Nhập hàng / giảm số lượng. |
| 8.11 | IMEI trên đơn đã xoá / đã bán ở đơn khác | "IMEI/Serial [..] không tồn tại trong hệ thống" · "Mã serial/imei {0} đã bán không thể bán lại" | Chặn. Sửa đơn chọn IMEI khác. |
| 8.12 | Đơn đã có hoá đơn điện tử | "Hóa đơn đã tồn tại" | Chặn. Không thanh toán lại. |
| 8.13 | Đơn có đối tác vận chuyển mà chưa có mã vận đơn: hãng từ chối tạo vận đơn / vận đơn cũ đã qua bước lấy hàng | "Đơn đã được lưu nhưng gửi vận chuyển thất bại. Vui lòng vào sửa đơn, kiểm tra lại thông tin vận chuyển và thanh toán lại" · "Không tạo được đơn vận chuyển" · "Chỉ sửa được đơn khi trạng thái là Đơn mới, Chờ lấy hàng hoặc Lấy hàng" | Chặn. Sửa thông tin vận chuyển, thanh toán lại. |

#### 4.8.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-don-hang-08-001 | Ký hiệu máy tính tiền (ký tự thứ 5 = M) bắt buộc có tiền tố mã CQT trước khi thanh toán. |
| BR-don-hang-08-002 | Thanh toán đơn lưu tạm dùng bộ kiểm tra riêng: trạng thái đơn, cấu hình HĐĐT, phương thức thanh toán, ĐVT/sản phẩm/khách còn hoạt động, lô, tồn kho, IMEI, hoá đơn chưa tồn tại, vận đơn. |
| BR-don-hang-08-003 | **[Lỗi đã biết]** Toast thành công luôn hiện (điều kiện chặn so sánh sai kiểu); khi pop-up đóng với mã 1/2 thì không toast và không tải lại. |
| BR-don-hang-08-004 | **[Lỗi đã biết — dành cho Dev]** Nhánh thanh toán không có vận chuyển bỏ qua phần thu nợ cũ gửi kèm; nợ cũ không được thu mà không có lỗi nào. |

#### 4.8.4. Danh mục đầy đủ Toast/Popup — FR-08

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 8.1 | Lỗi | Thiếu tiền tố mã CQT | "Cần mã CQT cấp để thanh toán" | Chặn |
| 8.2 | Thông báo + Pop-up | Thanh toán xong | "Thanh toán đơn hàng thành công" → pop-up in hoá đơn | Tải lại |
| 8.3 | Lỗi | Sai trường thanh toán | "Phương thức thanh toán không hợp lệ hoặc để trống" · "Thời điểm thanh toán không được bỏ trống" · "Số tiền chỉ được phép tối đa 15 số nguyên và 6 số thập phân" · " Tên phương thức thanh toán không được vượt quá 50 ký tự" | Chặn |
| 8.4 | Lỗi | Đơn mất / đổi trạng thái | "Không tìm thấy đơn hàng" · "Không tìm thấy id đơn hàng" · "Trạng thái đơn hàng không hợp lệ" | Chặn |
| 8.5 | Lỗi | Cấu hình HĐĐT dở | "Thông tin kết nối Hóa đơn điện tử (VTE) chưa đầy đủ ({các ô})" · "Vui lòng hoàn thiện cấu hình thông tin hóa đơn ({các ô}) trước khi thực hiện thanh toán." | Chặn |
| 8.6 | Lỗi | Ăn uống chưa chọn nguồn tiền | "Phương thức thanh toán không hợp lệ hoặc để trống" | Chặn |
| 8.7 | Lỗi | Khách lẻ dùng thẻ | "Thanh toán qua thẻ không áp dụng cho Khách hàng mặc định" | Chặn |
| 8.8 | Lỗi | ĐVT / SP / khách thay đổi | "Sản phẩm {0} đã cập nhật đơn vị tính. Vui lòng Chỉnh sửa hoặc Huỷ đơn hàng." · "Không thể hoàn thành đơn nếu khách hàng hoặc sản phẩm đã xóa" | Chặn |
| 8.9 | Lỗi | Cấu hình lô đổi | "Sản phẩm "{0}" yêu cầu chọn lô hàng nhưng bạn chưa chọn lô." · "Sản phẩm "{0}" không áp dụng quản lý theo lô nhưng bạn đã chọn lô." | Chặn |
| 8.10 | Lỗi | Hết tồn | "Sản phẩm {Tên - ĐVT (tồn: X)} vượt quá số lượng tồn kho" | Chặn |
| 8.11 | Lỗi | IMEI không hợp lệ | "IMEI/Serial [..] không tồn tại trong hệ thống" · "Mã serial/imei {0} đã bán không thể bán lại" | Chặn |
| 8.12 | Lỗi | Đã có hoá đơn | "Hóa đơn đã tồn tại" | Chặn |
| 8.13 | Lỗi | Gửi vận chuyển lỗi | "Đơn đã được lưu nhưng gửi vận chuyển thất bại. Vui lòng vào sửa đơn, kiểm tra lại thông tin vận chuyển và thanh toán lại" · "Không tạo được đơn vận chuyển" · "Chỉ sửa được đơn khi trạng thái là Đơn mới, Chờ lấy hàng hoặc Lấy hàng" | Chặn |

### 4.9. FR-09 – Thanh toán ghi nợ nhiều đơn, Trả nợ một đơn

#### 4.9.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Nút | Thanh toán ghi nợ (thanh công cụ) | Thu nợ nhiều đơn còn dư nợ. |
| 2 | Pop-up | Xác nhận thanh toán | Bảng Số đơn / Tổng tiền / Còn nợ; nút Hủy / Thanh toán. Nút Thanh toán **không** khoá khi đang gửi. |
| 3 | Pop-up | Thanh toán (đơn còn nợ) | Trả nợ một đơn. |

#### 4.9.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Thu nợ cho một hoặc nhiều đơn hoàn thành còn dư nợ. |
| Điều kiện kích hoạt | Có đơn còn nợ (chưa gộp, chưa huỷ) được chọn trên trang hiện tại. |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Chọn đơn, bấm Thanh toán ghi nợ | Kiểm tra có đơn còn nợ (9.1); pop-up xác nhận (9.2). |
| 2 | Bấm Thanh toán | Kiểm tra tổng nợ > 0 (9.3); gọi API; toast thành công (9.4). |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống / Cách gỡ |
| :---- | :---- | :---- | :---- |
| 9.1 | Không có đơn được chọn trên trang hiện tại còn nợ (chưa gộp, chưa huỷ) | Toast đỏ: "Vui lòng chọn ít nhất một đơn hàng ghi nợ" | Chặn. Chọn đơn còn nợ. |
| 9.2b | Bấm "Thanh toán" 2 lần liên tiếp — **lỗi đã biết** | *(không có thông báo)* | Gọi API 2 lần. |
| 9.3 | Tổng nợ ≤ 0 | Toast vàng: "Không có công nợ cần thanh toán" | Chặn. |
| 9.4b | Có đơn trả nợ thất bại — BE luôn trả thành công, đơn lỗi đưa vào danh sách thất bại không lý do, FE không đọc — **lỗi đã biết** | Toast xanh: "Thanh toán thành công {N} đơn hàng ghi nợ!" (N = số dòng đã chọn) | Tải lại kiểm tra dư nợ từng đơn. |
| 9.5 | BE trả 200 kèm cờ thất bại | Toast đỏ của BE + toast "[object Object]" | Đọc toast thứ nhất. |
| 9.6 | API lỗi HTTP: thiếu danh sách, số tiền âm / rỗng | Toast đỏ của BE ("Danh sách đơn ghi nợ không được để trống" · "Số tiền khách thanh toán nợ không hợp lệ / không được để trống") + "Có lỗi xảy ra khi thanh toán nhiều đơn hàng" | Đọc toast thứ nhất. |
| 9.7 | Trả nợ một đơn: tiền mặt/CK và tiền thẻ đều bằng 0. **Lưu ý:** câu nói "hình thức" nhưng lỗi là số tiền = 0 | "Hình thức thanh toán không hợp lệ" | Chặn. Nhập số tiền > 0. |
| 9.8 | Trả nợ một đơn: đơn chưa hoàn thành · vừa trả xong ở máy khác · nhập quá dư nợ | "Trạng thái đơn hàng không hợp lệ" · "Đơn hàng không nợ" · "Số tiền trả lớn hơn số tiền nợ" | Chặn. Tải lại; nhập ≤ dư nợ. |

#### 4.9.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-don-hang-09-001 | Chỉ đơn còn nợ, chưa gộp, chưa huỷ, được chọn trên trang hiện tại mới đưa vào thanh toán ghi nợ. |
| BR-don-hang-09-002 | Số tiền trả nợ phải > 0 và ≤ dư nợ; đơn phải ở trạng thái hoàn thành và còn nợ. |
| BR-don-hang-09-003 | **[Lỗi đã biết]** Toast "Thanh toán thành công N đơn" đếm số dòng đã chọn, không phải số đơn trả nợ thành công. |

#### 4.9.4. Danh mục đầy đủ Toast/Popup — FR-09

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 9.1 | Lỗi | Không có đơn còn nợ | "Vui lòng chọn ít nhất một đơn hàng ghi nợ" | Chặn |
| 9.2 | Xác nhận | Có đơn hợp lệ | Pop-up "Xác nhận thanh toán" — Số đơn / Tổng tiền / Còn nợ · Hủy / Thanh toán | Gọi API |
| 9.3 | Cảnh báo | Tổng nợ ≤ 0 | "Không có công nợ cần thanh toán" | Chặn |
| 9.4 | Thông báo (có thể sai) | API trả thành công | "Thanh toán thành công {N} đơn hàng ghi nợ!" | Tải lại |
| 9.5 | Lỗi (2 toast) | 200 + cờ thất bại | Toast BE + "[object Object]" | — |
| 9.6 | Lỗi (2 toast) | Lỗi HTTP | Toast BE + "Có lỗi xảy ra khi thanh toán nhiều đơn hàng" | — |
| 9.7 | Lỗi (câu sai nguyên nhân) | Số tiền = 0 | "Hình thức thanh toán không hợp lệ" | Chặn |
| 9.8 | Lỗi | Sai trạng thái / hết nợ / quá dư nợ | "Trạng thái đơn hàng không hợp lệ" · "Đơn hàng không nợ" · "Số tiền trả lớn hơn số tiền nợ" | Chặn |

### 4.10. FR-10 – Thanh toán nhiều đơn chưa hoàn thành

#### 4.10.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Nút | Thanh toán (tab Chưa hoàn thành) | Không chọn đơn nào thì bấm không có phản hồi. |
| 2 | Pop-up | Thanh toán các đơn chưa hoàn thành | Chọn nguồn tiền; nút Hủy / Thanh toán (N đơn). |
| 3 | Pop-up góc phải | Đang xử lý đơn | Tự đóng sau 10 giây; có đường dẫn tới Đơn hàng → Đang xử lý. |
| 4 | Màn hình | Đơn hàng → Đang xử lý (tiến trình) | Nơi ghi lỗi của từng đơn khi xử lý nền. |

#### 4.10.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Hoàn thành hàng loạt đơn chưa hoàn thành, xử lý nền. |
| Điều kiện kích hoạt | Chọn 1–50 đơn ở tab Chưa hoàn thành. |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Chọn đơn, bấm Thanh toán | Kiểm tra ≤ 50 (10.1); mở pop-up chọn nguồn tiền (10.2). |
| 2 | Chọn nguồn tiền, bấm Thanh toán | Kiểm tra nhập đủ (10.3–10.6); gọi API. |
| 3 | — | BE nhận việc → pop-up "Đang xử lý đơn" (10.7). Lỗi từng đơn ghi vào màn tiến trình (10.11). |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống / Cách gỡ |
| :---- | :---- | :---- | :---- |
| 10.1 | Chọn > 50 đơn | Toast đỏ: "Không được thanh toán quá 50 đơn hàng cùng lúc!" | Chặn. Chọn ≤ 50. |
| 10.3 | Mất thông tin công ty trong phiên (câu kỹ thuật) | Toast đỏ: "Thiếu thông tin công ty (comId)" | Chặn. Tải lại trang. |
| 10.4 | Danh sách đơn rỗng | Toast vàng: "Vui lòng chọn ít nhất một đơn hàng" | Chặn. |
| 10.5 | Chưa chọn nguồn tiền / nguồn tiền không còn — hoặc ở tab "Tiền mặt + CK" mà cửa hàng chưa có nguồn tiền loại đó đang hoạt động (lỗi cấu hình nhưng câu bảo "chọn") | Toast vàng: "Vui lòng chọn phương thức thanh toán (nguồn tiền)" | Chặn. Chọn, hoặc tạo nguồn tiền. |
| 10.6 | Nguồn tiền loại "Khác" chưa nhập phương thức trên hoá đơn · Xăng dầu: chưa chọn / chọn "Khác" mà chưa nhập tên | Toast vàng: "Vui lòng nhập phương thức thanh toán hóa đơn" · "Vui lòng chọn hình thức thanh toán" · "Vui lòng nhập hình thức thanh toán khác" | Chặn. Nhập đủ. |
| 10.8 | BE từ chối ngay | Toast đỏ của BE + "[object Object]" · hoặc Toast đỏ của BE + "Có lỗi xảy ra khi thanh toán" | Đọc toast thứ nhất. |
| 10.9 | "Chọn tất cả" theo bộ lọc nhưng không còn đơn chưa hoàn thành nào khớp | "Đơn hàng không tồn tại" | Chặn. Đổi bộ lọc. |
| 10.10 | Cấu hình HĐĐT nhập dở (như 8.5) | Như 8.5 | Chặn. |
| 10.11 | Từng đơn lỗi khi xử lý nền (ghi ở màn tiến trình, không thành toast) | Các lỗi như 8.4, 8.8, 8.10, 8.12; "Mã cơ quan thế không tồn tại" (ký hiệu máy tính tiền mà công ty chưa có mã máy); "Tài khoản không tồn tại"; câu tiếng Anh "Bill not found: billId=…", "Original request data is missing in MongoDB", nội dung lỗi kỹ thuật | Đơn đó không hoàn thành. Xử lý từng đơn rồi thanh toán lại. |

#### 4.10.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-don-hang-10-001 | Tối đa 50 đơn mỗi lần; phải chọn nguồn tiền hợp lệ (xăng dầu: bắt buộc chọn hình thức, "Khác" phải nhập tên). |
| BR-don-hang-10-002 | BE nhận việc rồi xử lý nền; pop-up "Đang xử lý đơn" **không** có nghĩa thanh toán thành công. Lỗi từng đơn ghi ở màn tiến trình. |

#### 4.10.4. Danh mục đầy đủ Toast/Popup — FR-10

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 10.1 | Lỗi | > 50 đơn | "Không được thanh toán quá 50 đơn hàng cùng lúc!" | Chặn |
| 10.2 | Pop-up | Bấm Thanh toán | "Thanh toán các đơn chưa hoàn thành" — chọn nguồn tiền · Hủy / Thanh toán (N đơn) | — |
| 10.3 | Lỗi (câu kỹ thuật) | Mất thông tin công ty | "Thiếu thông tin công ty (comId)" | Chặn |
| 10.4 | Cảnh báo | Danh sách rỗng | "Vui lòng chọn ít nhất một đơn hàng" | Chặn |
| 10.5 | Cảnh báo | Chưa chọn / thiếu nguồn tiền | "Vui lòng chọn phương thức thanh toán (nguồn tiền)" | Chặn |
| 10.6 | Cảnh báo | Thiếu phương thức / hình thức | "Vui lòng nhập phương thức thanh toán hóa đơn" · "Vui lòng chọn hình thức thanh toán" · "Vui lòng nhập hình thức thanh toán khác" | Chặn |
| 10.7 | Pop-up thông báo | BE nhận việc | "Đang xử lý đơn" — "Hệ thống đang xử lý đơn hàng của bạn. Vui lòng chờ trong giây lát." + đường dẫn Đơn hàng → Đang xử lý (tự đóng 10 giây) | Xử lý nền |
| 10.8 | Lỗi (2 toast) | BE từ chối ngay | Toast BE + "[object Object]" · Toast BE + "Có lỗi xảy ra khi thanh toán" | — |
| 10.9 | Lỗi | Bộ lọc không còn đơn | "Đơn hàng không tồn tại" | Chặn |
| 10.10 | Lỗi | Cấu hình HĐĐT dở | Như 8.5 | Chặn |
| 10.11 | Lỗi (màn tiến trình) | Lỗi từng đơn | Như mô tả ở Exception flow 10.11 | Đơn lỗi không hoàn thành |

### 4.11. FR-11 – Thanh toán kết xuất QR hàng loạt

#### 4.11.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Menu Excel | Thanh toán kết xuất QR | Chỉ hiện khi có tích hợp cổng thanh toán. |
| 2 | Pop-up | Xác nhận thanh toán BANK hàng loạt | Ngân hàng nhận thanh toán · N đơn hàng · Tổng tiền; nút Đóng / Tạo QR BANK. |

#### 4.11.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Tạo QR ngân hàng cho nhiều đơn và kết xuất PDF để in. |
| Điều kiện kích hoạt | Có đơn chưa thanh toán, chưa gộp được chọn; đã liên kết ngân hàng. |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Chọn đơn, bấm Thanh toán kết xuất QR | Kiểm tra có đơn hợp lệ (11.1); mở pop-up (11.2). |
| 2 | Bấm Tạo QR BANK | Kiểm tra ≤ 100 đơn (11.3); tạo QR; kết xuất PDF; mở tab in (11.6). |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống / Cách gỡ |
| :---- | :---- | :---- | :---- |
| 11.1 | Không có đơn chưa thanh toán, chưa gộp được chọn trên trang hiện tại | Toast đỏ: "Vui lòng chọn ít nhất một đơn hàng chưa thanh toán" | Chặn. |
| 11.2b | Chưa cấu hình ngân hàng | *(danh sách ngân hàng rỗng, nút Tạo QR mờ, không giải thích)* | Liên kết ngân hàng. |
| 11.3 | > 100 đơn (chỉ FE chặn) | Toast đỏ: "Chỉ cho phép thanh toán tối đa 100 đơn/lần!" | Chặn. Chia nhỏ. |
| 11.4 | Chưa liên kết cổng BIDV | "Vui lòng liên kết tài khoản BIDV trước khi thực hiện tác vụ" | Chặn. Liên kết BIDV. |
| 11.5 | Chỉ cần một đơn lỗi là cả lô hỏng: đơn không tồn tại, số tiền = 0, số tiền > số còn phải trả, BIDV trả lỗi (câu kỹ thuật kèm id đơn) | "Có lỗi trong batch: Lỗi tạo QR cho billId=X: …" + "Có lỗi xảy ra" | Không tạo QR. Tìm đơn theo id, bỏ khỏi lô. |
| 11.7 | Trình duyệt chặn tab mới (tab mở sau 2 lần gọi API nên dễ bị chặn) | Toast đỏ: "Vui lòng cho phép trình duyệt mở tab in" | Cho phép pop-up cho trang. |
| 11.8 | Lấy mẫu in lỗi (QR đã tạo, chỉ không có PDF) · mẫu in rỗng · tạo QR lỗi HTTP | Toast đỏ: "Lỗi khi lấy HTML preview" · "Không có nội dung PDF để tạo" · "Có lỗi xảy ra khi tạo QR" (+ toast BE) | Thử lại; QR đã tạo vẫn dùng được. |

#### 4.11.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-don-hang-11-001 | Tối đa 100 đơn mỗi lần (chỉ FE chặn); phải liên kết cổng ngân hàng trước. |
| BR-don-hang-11-002 | Lô QR xử lý theo kiểu tất cả hoặc không: một đơn lỗi làm cả lô thất bại. |

#### 4.11.4. Danh mục đầy đủ Toast/Popup — FR-11

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 11.1 | Lỗi | Không có đơn hợp lệ | "Vui lòng chọn ít nhất một đơn hàng chưa thanh toán" | Chặn |
| 11.2 | Xác nhận | Có đơn hợp lệ | Pop-up "Xác nhận thanh toán BANK hàng loạt" — Ngân hàng nhận thanh toán · N đơn hàng · Tổng tiền · Đóng / Tạo QR BANK | — |
| 11.3 | Lỗi | > 100 đơn | "Chỉ cho phép thanh toán tối đa 100 đơn/lần!" | Chặn |
| 11.4 | Lỗi | Chưa liên kết BIDV | "Vui lòng liên kết tài khoản BIDV trước khi thực hiện tác vụ" | Chặn |
| 11.5 | Lỗi (câu kỹ thuật) | Một đơn trong lô lỗi | "Có lỗi trong batch: Lỗi tạo QR cho billId=X: …" + "Có lỗi xảy ra" | Huỷ cả lô |
| 11.6 | Thông báo | Thành công | "Tạo QR {ngân hàng} thành công" → "Đang kết xuất PDF, vui lòng chờ" → "Tạo PDF các QR thành công" | Mở tab in |
| 11.7 | Lỗi | Trình duyệt chặn tab | "Vui lòng cho phép trình duyệt mở tab in" | Không mở tab |
| 11.8 | Lỗi | Lỗi mẫu in / tạo QR | "Lỗi khi lấy HTML preview" · "Không có nội dung PDF để tạo" · "Có lỗi xảy ra khi tạo QR" | — |

### 4.12. FR-12 – Xuất Excel, Xem trước hoá đơn, Nhập Excel, Gói dịch vụ

#### 4.12.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Nút | Xuất Excel | ≤ 500 dòng tải về ngay; > 500 dòng xuất nền (ngưỡng cấu hình được). |
| 2 | Menu dòng | Xem trước hoá đơn | Mở PDF ở tab mới. |
| 3 | Nút | Nhập Excel | Pop-up nhập Excel, pop-up chọn kho (nút "Tiếp tục"), theo loại hình. |
| 4 | Link | Dải cảnh báo sắp hết số hoá đơn | Mở pop-up Thông tin gói dịch vụ. |

#### 4.12.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Các thao tác phụ trợ trên màn Đơn hàng. |
| Điều kiện kích hoạt | Người dùng bấm nút tương ứng. |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống / Cách gỡ |
| :---- | :---- | :---- | :---- |
| 12.1 | Danh sách rỗng | Toast vàng: "Không có dữ liệu để xuất file!" | Chặn. Đổi bộ lọc. |
| 12.3 | Mọi lỗi HTTP khi xuất — kể cả " Có tiến trình khác đang được xử lý." (khoá theo công ty 30 giây, người khác cùng công ty xuất cũng bị chặn), "Xuất file thất bại", "Lỗi hệ thống" — **lỗi đã biết** | *(không hiện gì — nút trở lại bình thường)* | Không có file. Chờ 30 giây, thử lại. |
| 12.4 | Chỉ hiện khi mất mạng (đi cùng toast mất kết nối) — câu sai nguyên nhân | Toast đỏ: "Đang có tiến trình xuất file. Vui lòng thử lại sau!" | Kiểm tra mạng. |
| 12.5 | Xem trước hoá đơn: trình duyệt chặn tab mới | Toast vàng: "Popup bị chặn. File đã được tải xuống." | Tải file PDF. Cho phép pop-up. |
| 12.6 | Xem trước hoá đơn: file trả về rỗng | Toast đỏ: "Dữ liệu PDF không hợp lệ" | — |
| 12.7 | Mọi lỗi xem trước: chưa có URL hoá đơn, không tìm thấy đơn, công ty chưa có mẫu hoá đơn, tạo XML lỗi, EasyInvoice lỗi/timeout (lý do thật bị mất). Nếu BE trả lỗi dạng JSON với HTTP 200 → mở tab PDF hỏng, không báo gì | Toast đỏ: "Bạn không thể xem trước hóa đơn" | Kiểm tra cấu hình hoá đơn, kết nối EI. |
| 12.8b | Nhập Excel khi chưa có loại hình kinh doanh | *(không hiện gì)* | — |
| 12.10 | Tải danh sách / tổng tiền lỗi (service nuốt lỗi) | *(không hiện gì — bảng giữ dữ liệu cũ)* | F5. |

#### 4.12.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-don-hang-12-001 | Xuất Excel > 500 dòng chạy nền, tải file ở Tài khoản → Lịch sử đồng bộ hoặc phần thông báo. Mỗi công ty chỉ một tiến trình xuất trong 30 giây. |
| BR-don-hang-12-002 | **[Lỗi đã biết]** Lỗi xuất Excel không hiển thị thông báo nào (file trả về dạng nhị phân nên lỗi không đọc được). |

#### 4.12.4. Danh mục đầy đủ Toast/Popup — FR-12

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 12.1 | Cảnh báo | Danh sách rỗng | "Không có dữ liệu để xuất file!" | Chặn |
| 12.2 | Pop-up thông báo | > 500 dòng | "Xuất File" — "Hệ thống đang xử lý xuất file, bạn vui lòng chờ trong giây lát. Sau khi xử lý xong bạn có thể tải file bằng cách vào: tài khoản → lịch sử đồng bộ (Xem tại đây) hoặc tại phần thông báo." | Xuất nền |
| 12.3 | Lỗi (im lặng) | Lỗi HTTP khi xuất | *(không hiện gì)* | Không có file |
| 12.4 | Lỗi (câu sai nguyên nhân) | Mất mạng | "Đang có tiến trình xuất file. Vui lòng thử lại sau!" | — |
| 12.5 | Cảnh báo | Tab mới bị chặn | "Popup bị chặn. File đã được tải xuống." | Tải PDF |
| 12.6 | Lỗi | PDF rỗng | "Dữ liệu PDF không hợp lệ" | — |
| 12.7 | Lỗi | Lỗi xem trước | "Bạn không thể xem trước hóa đơn" | — |
| 12.8 | Pop-up | Nhập Excel | Pop-up nhập Excel · pop-up chọn kho (nút "Tiếp tục") | — |
| 12.9 | Pop-up thông tin | Bấm link dải cảnh báo | "Thông tin gói dịch vụ" — Gói đang dùng / Ngày bắt đầu / kết thúc / Số ngày còn lại; "Vui lòng liên hệ 19003369 để được hỗ trợ" | — |
| 12.10 | Lỗi (im lặng) | Tải danh sách lỗi | *(không hiện gì)* | Giữ dữ liệu cũ |

### 4.13. FR-13 – Chi tiết đơn, Sửa / Sao chép / Thay thế

#### 4.13.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Pop-up | Chi tiết đơn | Lịch sử giao hàng, nút đồng bộ, nút xác nhận giao hàng. |
| 2 | Menu dòng | Sửa / Sao chép / Thay thế / In lại | Sửa/Sao chép/Thay thế chuyển sang màn Bán hàng; In lại mở pop-up in. |

#### 4.13.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Xem chi tiết đơn, xử lý giao hàng, chuyển đơn sang màn Bán hàng để sửa/sao chép/thay thế. |
| Điều kiện kích hoạt | Người dùng mở chi tiết đơn hoặc bấm thao tác menu dòng. |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống / Cách gỡ |
| :---- | :---- | :---- | :---- |
| 13.1 | Đơn có giao hàng: lấy lịch sử giao hàng lỗi (request POST nên lỗi sẽ toast dù người dùng chưa làm gì) | Toast đỏ "Thông báo" ngay khi mở chi tiết đơn | Kiểm tra kết nối hãng vận chuyển. |
| 13.4 | API xác nhận giao hàng lỗi | Toast đỏ của BE + "Xác nhận giao hàng thất bại" | Đọc toast thứ nhất. |
| 13.5 | Bật quản lý ca mà chưa vào ca (R9) | Pop-up "Thông tin vào ca" · Hủy bỏ / Xác nhận | Vào ca. |
| 13.6 | Thay thế đơn còn nợ | Toast vàng: "Đơn hàng của bạn còn dư nợ, vui lòng thanh toán trước khi thay thế!" | Chặn. Thu nợ trước. |
| 13.7 | Lỗi khi lưu ở màn Bán hàng (sửa / sao chép / thay thế) | Câu lỗi của chức năng tạo đơn / thay thế đơn | Xem SRS Bán hàng. |

#### 4.13.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-don-hang-13-001 | Đơn còn nợ phải thu nợ trước khi thay thế. |
| BR-don-hang-13-002 | Xác nhận giao hàng chỉ áp dụng cho đơn có vận đơn đang tạo / đang giao. |
| BR-don-hang-13-003 | **[Lỗi đã biết]** Toast "Đồng bộ lịch sử giao hàng thành công" hiện khi API trả 200 mà không kiểm tra cờ kết quả (có thể kèm toast đỏ). |

#### 4.13.4. Danh mục đầy đủ Toast/Popup — FR-13

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 13.1 | Lỗi | Lấy lịch sử giao hàng lỗi | Toast đỏ "Thông báo" + câu của BE | — |
| 13.2 | Thông báo | Bấm đồng bộ, API 200 | "Đồng bộ lịch sử giao hàng thành công" | Tải lại lịch sử |
| 13.3 | Xác nhận + Thông báo | Đơn có vận đơn đang tạo / đang giao | Pop-up "Xác nhận giao hàng" — "Bạn có chắc chắn muốn xác nhận đơn hàng đã giao thành công không?" · Hủy bỏ / Đồng ý → "Xác nhận giao hàng thành công" | Cập nhật trạng thái giao |
| 13.4 | Lỗi (2 toast) | Xác nhận giao lỗi | Toast BE + "Xác nhận giao hàng thất bại" | — |
| 13.5 | Xác nhận | Chưa vào ca | Pop-up "Thông tin vào ca" · Hủy bỏ / Xác nhận | — |
| 13.6 | Cảnh báo | Thay thế đơn còn nợ | "Đơn hàng của bạn còn dư nợ, vui lòng thanh toán trước khi thay thế!" | Chặn |
| 13.7 | Chuyển màn / Pop-up | Sửa / Sao chép / Thay thế / In lại | Chuyển sang màn Bán hàng · pop-up in | — |

**Câu có trong code nhưng người dùng không bao giờ thấy — không dùng để tra cứu:** bộ câu trả hàng / thanh toán / tách / huỷ gộp-tách / huỷ đơn trong pop-up chi tiết đơn (pop-up chỉ đóng lại và trả thao tác về danh sách — câu thật nằm ở các FR trên); bản 04/SS cho một đơn; câu xuất Excel "…không vượt quá 2500"; API kiểm tra huỷ đơn mà FE khai báo nhưng BE không có.

## 5. Luồng ảnh hưởng

Tài liệu chỉ mô tả lớp hiển thị thông báo, không thay đổi nghiệp vụ. Khi sửa các lỗi ở mục 6, phạm vi ảnh hưởng chủ yếu là:
- **Lớp chặn chung hiển thị lỗi (FE):** sửa R2/R3/R4/R6 ảnh hưởng mọi màn dùng chung, không riêng màn Đơn hàng — cần kiểm thử hồi quy rộng.
- **API huỷ / xoá / trả nợ (BE):** đổi cờ kết quả (trả thất bại thay vì thành công) ảnh hưởng Mobile app và các client khác đang đọc cờ này. **[ASSUMPTION — cần Dev xác nhận danh sách client]**
- **File dịch (FE/BE):** sửa câu sai chính tả / sai ngữ cảnh / bổ sung bản dịch còn thiếu.

## 6. Danh sách thông báo đang hiển thị sai, hiện 2 lần hoặc im lặng (đề xuất sửa)

| STT | Vấn đề | Ảnh hưởng người dùng | Tham chiếu |
| :---- | :---- | :---- | :---- |
| 1 | Bấm "Hủy" đơn hoàn thành không thấy gì khi kiểm tra trạng thái hoá đơn với EasyInvoice lỗi (mạng, EI chậm, chưa cấu hình tài khoản EI) | Tưởng nút hỏng, gọi CSKH | FR-04 bước 4.3 |
| 2 | Toast xanh báo thành công cho thao tác thất bại: huỷ nhiều đơn đang xử lý lỗi; huỷ đơn chưa hoàn thành với đơn không tồn tại ("Đơn hàng không tồn tại" màu xanh); xoá đơn không xoá được ("Xoá đơn hàng thất bại" màu xanh) | Hiểu nhầm đã huỷ/xoá xong | 5.4, 4.14, 6.3 |
| 3 | Thiếu quyền Xoá đơn / Tách đơn / Huỷ gộp-tách → bị đăng xuất; nút Gộp / Huỷ nhiều / Xoá nhiều / Thanh toán nhiều không ẩn theo quyền | Mất phiên làm việc, không biết lý do | FR-00 R6; 2.10, 3.4, 6.7 |
| 4 | Huỷ lại trong 3 phút sau một lần huỷ lỗi → "Đơn hàng không tồn tại" (đơn hoàn thành) hoặc không có gì (phiếu trả hàng) | Không huỷ lại được ngay | 4.17, 4.26 |
| 5 | Hai toast đỏ (câu của BE + câu chung chung): huỷ nhiều đơn đang xử lý, xoá nhiều (toast thứ hai rỗng), xác nhận giao hàng, thanh toán ghi nợ nhiều đơn, thanh toán nhiều đơn chưa hoàn thành, tạo QR hàng loạt | Rối, không biết câu nào đúng | 5.5, 6.6, 9.6, 10.8, 11.8, 13.4 |
| 6 | Toast "[object Object]" khi BE trả 200 kèm cờ thất bại ở thanh toán ghi nợ nhiều đơn và thanh toán nhiều đơn chưa hoàn thành | Không đọc được | 9.5, 10.8 |
| 7 | Câu sai ngữ cảnh: gộp > 50 đơn hoặc huỷ > 50 đơn đang xử lý đều hiện "Không được huỷ quá 50 đơn hàng đã hoàn thành!"; xoá nhiều ≥ 5 đơn hiện "global.info.order" (chưa dịch); nút xác nhận huỷ nhiều ghi "Hủy bỏ" cạnh "Thoát" | Hiểu sai, bấm nhầm | 1.2, 5.1, 5.2, 6.4 |
| 8 | Mã thô / câu kỹ thuật: `BILL_CANCEL_PROCESSING`, `WARRANTY_TICKET_USED: <tên SP>`, lý do tự do của GoShip/Transhub; "Đơn hàng {0} đã được gộp…" (không điền {0}); "Thiếu thông tin công ty (comId)"; "Lỗi khi lấy HTML preview"; "Có lỗi trong batch: Lỗi tạo QR cho billId=…" | Không hiểu | 5.12, 4.18, 4.13, 1.7, 4.12, 10.3, 11.8, 11.5 |
| 9 | Xuất Excel lỗi không báo gì, kể cả khi đang có tiến trình xuất khác (khoá theo công ty 30 giây) | Bấm không ra file | 12.3 |
| 10 | Tách đơn chưa tách hết số lượng vẫn gửi đi (cảnh báo hiện nhưng không chặn); API tách lỗi thì nút Tách đơn bị khoá đến khi đóng pop-up | Tách sai số lượng | 2.6 |

Rủi ro dữ liệu đi kèm (không phải lỗi hiển thị nhưng người dùng sẽ gặp): vận đơn bị huỷ ở hãng và liệu trình bị xoá **trước** khi kiểm tra xong điều kiện huỷ/trả (4.16, 4.24, 7.11); thông báo sai sót 04/SS dùng sai danh sách đơn khi chọn "chọn tất cả" (5.14).

## Phụ lục — Tra nhanh khi khách báo lỗi

| Khách nói | Xem bước |
| :---- | :---- |
| "Bấm Hủy đơn hoàn thành không thấy gì" | 4.3 (kiểm tra hoá đơn với EI lỗi) · 4.26 nếu là phiếu trả hàng vừa huỷ lỗi |
| "Hủy lại thì báo đơn hàng không tồn tại" | 4.17 — chờ 3 phút sau lần huỷ lỗi |
| "Báo thành công mà đơn vẫn còn" | 5.4 (huỷ nhiều) · 6.3 (xoá) · 9.4 (trả nợ nhiều) · 3.3 (huỷ gộp/tách) |
| "Đang thao tác thì bị văng ra đăng nhập" | FR-00 R6 — thiếu quyền Xoá / Tách / Gộp (2.10, 3.4, 6.7) · R7 đổi chi nhánh ở tab khác |
| "Hiện 2 thông báo đỏ" | FR-00 R1 + R4; 5.5, 6.6, 9.6, 10.8, 11.8, 13.4 — câu đúng là toast thứ nhất |
| "Hiện [object Object] / undefined / ô thông báo trống" | 9.5, 10.8 · 6.3 · 6.6 |
| "Hiện chữ tiếng Anh viết hoa" | 5.12, 4.18, lý do hãng vận chuyển (4.13) — thiếu bản dịch |
| "Không hủy được đơn có hoá đơn" | 4.5, 4.6, 4.21, 4.22; huỷ nhiều: 5.9–5.11 |
| "Xuất Excel bấm không ra file" | 12.3 — chờ 30 giây (có thể người khác trong công ty đang xuất) |
| "Không xem được hoá đơn" | 12.7 |
| "Tạo QR hàng loạt báo lỗi billId…" | 11.5 |
| "Thanh toán nhiều đơn báo đang xử lý rồi không thấy gì" | 10.7, 10.11 — xem màn tiến trình |
