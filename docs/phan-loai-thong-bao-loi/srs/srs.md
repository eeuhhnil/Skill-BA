---
title: Phân loại và hiển thị thông báo hệ thống (Lỗi / Cảnh báo / Thông báo) — SRS
type: srs
feature: phan-loai-thong-bao-loi
status: draft
version: 1
created: 2026-12-01
updated: 2026-12-01
inputs: [sheet, chat]
confluence_page_id:
---

# Phân loại và hiển thị thông báo hệ thống (Lỗi / Cảnh báo / Thông báo) — TMĐT, Sản phẩm, Kho

## Lịch sử thay đổi tài liệu

| Ngày thay đổi | Vị trí thay đổi | Người viết | Mô tả thay đổi |
| :---- | :---- | :---- | :---- |
| 01/12/2026 | Toàn bộ | BA | Tạo mới, dựa trên kết quả phân loại 451 mã thông báo của 3 tab TMĐT/Sản phẩm/Kho |
| 01/12/2026 | Mục 2 (US-05), Mục 3 (FR-05), Mục 4.2.1/4.3.1/4.4.1 (vị trí & cách xuất hiện), Mục 4.5 (mới) | BA | Bổ sung mô tả chi tiết giao diện (vị trí, cách xuất hiện, xếp chồng) cho từng loại; bổ sung FR-05 yêu cầu Dev rà soát và chuẩn hoá cấu trúc response giữa 3 domain |
| 03/12/2026 | Mục 3 (FR-02/03), Mục 4.2 (toàn bộ), Mục 4.3.1–4.3.3 | BA | **Đổi hướng hiển thị Lỗi/Cảnh báo**: PO cung cấp component thật (widget chatbot PosBot) đã dựng sẵn mẫu thẻ thông báo góc màn hình kèm "Hỏi trợ lý AI" — đổi từ popup chặn giữa màn hình (overlay) sang thẻ thông báo góc trên-phải, không chặn thao tác, đóng bất cứ lúc nào. Áp dụng cho Lỗi và 3 nhóm Cảnh báo không-inline. BR-008 và BR-015 đổi nội dung theo hành vi mới. |
| 03/12/2026 | BR-003, BR-010, BR-011 | BA | **Làm rõ tiêu chí phân nhóm Cảnh báo "Bị chặn do nghiệp vụ" vs "Cần hành động"**: theo góp ý PO, ví dụ "không xoá được vì đã có chứng từ" thực ra nên xếp "Cần hành động" (nút "Ẩn sản phẩm") chứ không phải "Bị chặn do nghiệp vụ" (Hỏi AI), vì đã có hướng xử lý thay thế cụ thể. Thêm tiêu chí: có hành động thay thế rõ ràng → "Cần hành động"; không có → "Bị chặn do nghiệp vụ". Cần rà lại các mã đã gắn nhóm "Bị chặn do nghiệp vụ" trong sheet gốc theo tiêu chí này (open-questions.md #12). |
| 03/12/2026 | BR-012, mục 4.1.1 (trường "Hỏi AI"), mục 4.3.1 | BA | **Đóng open-question #1**: PO xác nhận cột "Cần xử lý" ở tab TMĐT gốc đúng là căn cứ bật "Hỏi trợ lý AI". Sửa BR-012 — nhóm Cảnh báo "Không có quyền/dữ liệu không còn/cần xác nhận/đã lưu có lưu ý" giờ CÓ CTA Hỏi AI nếu mã được đánh dấu ở cột đó (trước đây mặc định không có CTA). |

## Tài liệu liên quan

| Tên tài liệu | Nguồn/Link |
| :---- | :---- |
| Bảng phân loại 451 mã thông báo (tab "Phân loại hiển thị") | https://docs.google.com/spreadsheets/d/1WON_xw0OuocERDdeW_IwAZ-PFgdi9pCa/edit?gid=355075099#gid=355075099 |
| Tham khảo đối chiếu — Chương IX "Chất lượng trải nghiệm người dùng & chuẩn xử lý lỗi" (khung nguyên tắc Toast/Popup và nội dung thông báo, chưa được Product/Design/CTO chốt chính thức) | docs/ke-hoach-2027/ke-hoach-tich-hop-2027.md (Chương IX, mục 9.4–9.5) |
| Component thật — widget chatbot PosBot (nguồn cho mẫu thẻ thông báo Lỗi/Cảnh báo kèm "Hỏi trợ lý AI", mục 4.2–4.3) | docs/phan-loai-thong-bao-loi/ux/imports/chatbot-widget-posbot.html |
| DESIGN.md / EXPERIENCE.md — đặc tả UI/hành vi chi tiết hơn mục 4, kèm mock HTML | docs/phan-loai-thong-bao-loi/ux/ |

## 1. Tổng Quan

### 1.1 Mục đích

Chức năng **Phân loại và hiển thị thông báo hệ thống** được xây dựng nhằm phân biệt rõ 3 mức độ thông báo — **Lỗi**, **Cảnh báo**, **Thông báo** — tại các phân hệ TMĐT, Sản phẩm và Kho, thay cho cách hiển thị chung một kiểu như hiện tại (mọi message đều gắn sẵn nút "Hỏi AI" bất kể mức độ nghiêm trọng). Mục đích là giúp **người dùng cuối** nhận biết đúng thông báo nào cần xử lý ngay, thông báo nào tự sửa được, thông báo nào chỉ là thông tin trạng thái không cần quan tâm, đồng thời giúp **nút "Hỏi AI"** chỉ xuất hiện ở nơi thực sự cần hỗ trợ.

### 1.2 Đối tượng sử dụng

| Role | Mô tả |
| :---- | :---- |
| Người dùng cuối | Nhân viên bán hàng/chủ cửa hàng thao tác trên phân hệ TMĐT, Sản phẩm, Kho; là người trực tiếp nhìn và xử lý thông báo |
| BA/Dev | Người duy trì bảng cấu hình phân loại mã thông báo (Loại, Nhóm xử lý, Hỏi AI) khi có mã mới hoặc thay đổi phân loại mã cũ |

### 1.3 Phạm vi áp dụng

Áp dụng cho loại hình kinh doanh:
* Tất cả loại hình đang dùng phân hệ TMĐT, Sản phẩm, Kho của EasyPOS

Áp dụng cho nền tảng: Web **[ASSUMPTION — cần PO xác nhận có áp dụng đồng thời cho App bán hàng/App kho hay không; hội thoại gốc không nêu rõ]**

### 1.4 Tổng quan luồng nghiệp vụ (Business process)

```mermaid
flowchart TD
    A[Người dùng thao tác trên TMĐT / Sản phẩm / Kho] --> B[Hệ thống xử lý thao tác]
    B --> C{Phát sinh mã thông báo}
    C --> D[Tra Loại và Nhóm xử lý theo bảng cấu hình]
    D -->|Lỗi| E[Hiển thị theo chuẩn Lỗi - FR-02]
    D -->|Cảnh báo| F[Hiển thị theo chuẩn Cảnh báo - FR-03]
    D -->|Thông báo| G[Hiển thị theo chuẩn Thông báo - FR-04]
    E --> H[Người dùng xử lý theo hướng dẫn tương ứng]
    F --> H
    G --> H
```

## 2. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích |
| :---- | :---- | :---- | :---- |
| US-01 | Người dùng cuối | phân biệt được thông báo nào là lỗi thật cần xử lý ngay, cảnh báo tự sửa được, hay chỉ là thông tin trạng thái | biết đúng mức độ cần quan tâm, không bị làm phiền bởi thông báo không quan trọng |
| US-02 | Người dùng cuối | chỉ thấy nút "Hỏi AI" ở những thông báo thực sự cần hỗ trợ xử lý | không bị rối khi gặp cảnh báo đơn giản hoặc thông báo trạng thái |
| US-03 | Người dùng cuối | với cảnh báo cần thao tác (liên kết lại, đăng nhập lại, vào cấu hình), có sẵn nút dẫn thẳng tới đúng chỗ cần làm | xử lý nhanh mà không phải tự mò nơi cần sửa |
| US-04 | BA/Dev | mỗi mã thông báo trong hệ thống được gắn sẵn Loại và Nhóm xử lý theo một bảng cấu hình chung | áp đúng kiểu hiển thị cho mã mới mà không phải tự đoán theo từng màn hình |
| US-05 | Dev | cấu trúc response thông báo của 3 domain TMĐT, Sản phẩm, Kho dùng chung 1 chuẩn | không phải viết logic xử lý hiển thị riêng cho từng domain ở tầng FE |

{Mỗi dòng đọc được thành câu: Là **[Vai trò]**, tôi muốn **[Mong muốn]**, để **[Mục đích]**.}

## 3. Danh sách các chức năng

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng | Độ ưu tiên |
| :---- | :---- | :---- | :---- | :---- | :---- |
| FR-01 | BA/Dev, Hệ thống | Cấu hình nội bộ (không có UI người dùng cuối) | Cấu hình Loại và Nhóm xử lý theo mã thông báo | Lưu trữ và tra cứu Loại (Lỗi/Cảnh báo/Thông báo), Nhóm xử lý, có "Hỏi AI" hay không cho từng mã thông báo ở 3 phân hệ TMĐT, Sản phẩm, Kho | P1 |
| FR-02 | Người dùng cuối | Toàn bộ màn hình TMĐT / Sản phẩm / Kho | Hiển thị thông báo loại Lỗi | Hiển thị thẻ thông báo góc trên-phải màn hình (viền trái đỏ), không chặn thao tác, đóng bất cứ lúc nào, luôn kèm nút "Hỏi trợ lý AI" | P1 |
| FR-03 | Người dùng cuối | Toàn bộ màn hình TMĐT / Sản phẩm / Kho | Hiển thị thông báo loại Cảnh báo | Hiển thị theo 4 nhóm xử lý (nhập liệu / bị chặn nghiệp vụ / cần hành động / khác) — nhóm nhập liệu hiện inline tại trường, 3 nhóm còn lại dùng cùng khung thẻ thông báo góc màn hình như Lỗi (viền trái vàng), "Hỏi trợ lý AI" hoặc nút hành động tuỳ nhóm | P1 |
| FR-04 | Người dùng cuối | Toàn bộ màn hình TMĐT / Sản phẩm / Kho | Hiển thị thông báo loại Thông báo | Hiển thị toast xanh, tự tắt, không có nút "Hỏi AI" | P1 |
| FR-05 | Dev | Không có UI — tầng API giữa Backend và Frontend | Chuẩn hoá cấu trúc response thông báo giữa các domain | Rà soát cấu trúc response hiện tại của từng domain, đưa ra 1 cấu trúc response chung (Loại, Nhóm xử lý, Hỏi AI, Message hiển thị, Hành động gắn kèm) để FE dùng chung một cách xử lý hiển thị cho cả 3 domain | P1 |

| Priority | Ý nghĩa |
| :---- | :---- |
| P1 | Bắt buộc, ảnh hưởng trực tiếp đến nghiệp vụ chính |
| P2 | Quan trọng nhưng có thể triển khai sau P1 |
| P3 | Có thể thực hiện ở phase sau |

## 4. Chi tiết các chức năng

### 4.1. FR-01 – Cấu hình Loại và Nhóm xử lý theo mã thông báo

#### 4.1.1. Màn hình chức năng

Không có giao diện dành cho người dùng cuối. **[ASSUMPTION — chưa có yêu cầu màn hình quản trị trên UI; áp dụng bằng cách import/migrate dữ liệu trực tiếp từ tab "Phân loại hiển thị" của sheet gốc vào bảng cấu hình của hệ thống. Nếu cần màn hình quản trị để BA/Dev tự sửa Loại sau này, cần bổ sung yêu cầu riêng.]**

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Cấu hình mã thông báo | Mã thông báo | Text | — | Có | Duy nhất trong phạm vi 1 Module; khớp đúng mã lỗi hệ thống trả về |
| 2 | Cấu hình mã thông báo | Module | Dropdown | — | Có | Nguồn dữ liệu: TMĐT / Sản phẩm / Kho |
| 3 | Cấu hình mã thông báo | Loại | Dropdown | — | Có | Nguồn dữ liệu: Lỗi / Cảnh báo / Thông báo (BR-phan-loai-thong-bao-loi-001) |
| 4 | Cấu hình mã thông báo | Nhóm xử lý | Dropdown | — | Có | Nguồn dữ liệu: 1 trong các nhóm con của Loại tương ứng (BR-phan-loai-thong-bao-loi-002, BR-phan-loai-thong-bao-loi-003, BR-phan-loai-thong-bao-loi-004) |
| 5 | Cấu hình mã thông báo | Hỏi AI | Dropdown (Có/Không) | Theo Loại | Có | Giá trị suy ra mặc định theo Loại, có thể override theo Nhóm xử lý (BR-phan-loai-thong-bao-loi-007 đến 012); với mã thuộc TMĐT, khởi tạo trực tiếp từ cột "Cần xử lý" trong sheet gốc (PO xác nhận đây là căn cứ chính thức) |
| 6 | Cấu hình mã thông báo | Cách hiển thị | Dropdown | — | Có | Thẻ thông báo góc màn hình / Toast giữa-đáy / Inline tại trường nhập liệu |
| 7 | Cấu hình mã thông báo | Message hiển thị | Text (nhiều dòng) | Theo sheet gốc | Có | Với mã đã đánh dấu "Cần viết lại message" ở sheet gốc, dùng bản viết lại thay vì message kỹ thuật gốc (open question — xem mục dưới) |

Đây là bảng cấu hình nội bộ (backend), không phải form nhập liệu cho người dùng cuối — không áp dụng ràng buộc max length/ký tự cho phép theo chuẩn form UI; kiểu dữ liệu cụ thể của từng cột do Dev quyết định khi thiết kế schema lưu trữ.

#### 4.1.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Khởi tạo và duy trì bảng cấu hình Loại/Nhóm xử lý cho toàn bộ mã thông báo của 3 phân hệ, làm nguồn tra cứu cho FR-02/03/04 |
| Điều kiện kích hoạt | Khởi tạo lần đầu từ bảng phân loại đã có (451 mã); hoặc khi phát sinh mã thông báo mới/thay đổi phân loại mã cũ |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | BA/Dev import bảng cấu hình ban đầu từ tab "Phân loại hiển thị" (BR-phan-loai-thong-bao-loi-005) | Hệ thống lưu cấu hình cho toàn bộ mã của 3 phân hệ |
| 2 | BA/Dev bổ sung cấu hình cho mã thông báo mới phát sinh, xác định Loại theo BR-phan-loai-thong-bao-loi-001 đến 004 | Hệ thống lưu cấu hình mã mới |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 2a | Mã thuộc nhóm "nội bộ/kỹ thuật" (BR-phan-loai-thong-bao-loi-006) | Hệ thống lưu kèm một message hiển thị chung thay cho message kỹ thuật gốc |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 2b | Một mã thông báo phát sinh ở runtime nhưng chưa có trong bảng cấu hình | "Đã có lỗi xảy ra, vui lòng thử lại" | Hệ thống áp Loại mặc định = Lỗi, Nhóm xử lý = "nội bộ/kỹ thuật", vẫn kèm nút "Hỏi AI"; ghi log mã thông báo để BA/Dev bổ sung cấu hình sau **[ASSUMPTION — cần xác nhận hành vi fallback này có đúng mong muốn không]** |

#### 4.1.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-phan-loai-thong-bao-loi-001 | Mỗi mã thông báo chỉ thuộc đúng 1 Loại trong 3 loại: Lỗi, Cảnh báo, Thông báo. |
| BR-phan-loai-thong-bao-loi-002 | Loại **Lỗi**: thao tác thất bại do hệ thống hoặc bên thứ ba, người dùng không tự xử lý được. Gồm 3 nhóm xử lý con: (a) Lỗi hệ thống, (b) Lỗi từ sàn TMĐT hoặc nhà cung cấp hoá đơn điện tử, (c) Lỗi nội bộ/kỹ thuật. |
| BR-phan-loai-thong-bao-loi-003 | Loại **Cảnh báo**: thao tác bị chặn hoặc có rủi ro, nhưng người dùng tự xử lý được. Gồm 4 nhóm xử lý con: (a) Lỗi nhập liệu, (b) Bị chặn do nghiệp vụ và **cách xử lý cần nhiều bước/thao tác phức tạp, không gói gọn được thành một hành động bấm-là-xong** (ví dụ không huỷ được đơn hàng vì đơn vị vận chuyển đã xác nhận lấy hàng — cần tìm hiểu thêm mới biết nên làm gì), (c) Cần người dùng thực hiện hành động — bao gồm cả trường hợp bị chặn nhưng **cách xử lý chỉ là một thao tác đơn giản** (liên kết lại, đăng nhập lại, vào cấu hình, hoặc một hành động nghiệp vụ thay thế như "ẩn sản phẩm" thay vì xoá khi sản phẩm đã có chứng từ), (d) Không có quyền / dữ liệu không còn tồn tại / cần xác nhận trước khi thực hiện / đã lưu nhưng có lưu ý. |
| BR-phan-loai-thong-bao-loi-004 | Loại **Thông báo**: chỉ báo kết quả hoặc trạng thái, không cần xử lý gì. Gồm 1 nhóm: đang xử lý/thử lại sau, tính năng chưa hỗ trợ, hoặc không có dữ liệu. |
| BR-phan-loai-thong-bao-loi-005 | Bảng cấu hình khởi tạo ban đầu dùng đúng kết quả phân loại 451 mã đã có trong tab "Phân loại hiển thị" (119 Lỗi, 314 Cảnh báo, 18 Thông báo). |
| BR-phan-loai-thong-bao-loi-006 | Mã thuộc nhóm "Lỗi nội bộ/kỹ thuật" không hiển thị nguyên văn message kỹ thuật (tên trường, câu tiếng Anh) cho người dùng cuối; thay bằng một message hiển thị chung kèm mã thông báo để tra cứu khi cần hỗ trợ. |

### 4.2. FR-02 – Hiển thị thông báo loại Lỗi

#### 4.2.1. Màn hình chức năng

Đã có component thật — widget chatbot PosBot của EasyPOS (`docs/phan-loai-thong-bao-loi/ux/imports/chatbot-widget-posbot.html`, kịch bản demo "Lỗi POS") dựng sẵn đúng mẫu thẻ thông báo Lỗi kèm "Hỏi trợ lý AI". SRS này dùng đúng mẫu đó thay vì popup chặn màn hình như bản nháp trước.

**Vị trí & cách xuất hiện:** Thẻ thông báo xuất hiện ở **góc trên-phải màn hình**, nền trắng, viền trái 4px màu đỏ. **Không có lớp phủ (overlay)** — người dùng vẫn thao tác được bình thường với phần còn lại của màn hình trong khi thẻ đang hiển thị. Thẻ không tự biến mất theo thời gian; người dùng đóng bất cứ lúc nào bằng nút "X" ở góc, không bắt buộc phải xử lý xong (BR-phan-loai-thong-bao-loi-008). Nếu phát sinh nhiều thẻ Lỗi/Cảnh báo cùng lúc, xếp chồng tối đa 3 cái ở cùng góc, cũ nhất tự ẩn khi vượt quá (BR-phan-loai-thong-bao-loi-015).

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Thẻ thông báo Lỗi | Nút đóng (X) | Icon button | — | Có | Góc trên-phải thẻ, đóng bất cứ lúc nào |
| 2 | Thẻ thông báo Lỗi | Icon | Icon tĩnh | Icon lỗi, màu đỏ, không bọc khung tròn | Có | Đặt đầu dòng tiêu đề |
| 3 | Thẻ thông báo Lỗi | Tiêu đề | Text 1 dòng | Tên lỗi ngắn gọn bằng ngôn ngữ người dùng | Có | Không phải mã lỗi kỹ thuật |
| 4 | Thẻ thông báo Lỗi | Mô tả | Text | Message hiển thị đã cấu hình ở FR-01 | Không | Với nhóm "nội bộ/kỹ thuật", hiển thị message chung kèm mã thông báo (BR-phan-loai-thong-bao-loi-006); có thể bỏ trống nếu tiêu đề đã đủ rõ |
| 5 | Thẻ thông báo Lỗi | Đường kẻ phân cách | Divider nét đứt | — | Có | Ngăn phần tiêu đề/mô tả với nút hành động |
| 6 | Thẻ thông báo Lỗi | Nút "Hỏi trợ lý AI" | Button | — | Có | Luôn hiển thị (BR-phan-loai-thong-bao-loi-007), icon sparkles, nền xanh dương |

Các thành phần trên là phần tử hiển thị (output), không phải trường nhập liệu — không áp dụng ràng buộc max length/format.

#### 4.2.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Báo cho người dùng biết thao tác thất bại ở mức không tự xử lý được, và cung cấp lối hỏi AI để được hỗ trợ, mà không chặn các thao tác khác của người dùng |
| Điều kiện kích hoạt | Hệ thống phát sinh một mã thông báo có Loại = Lỗi trong khi xử lý thao tác của người dùng tại TMĐT/Sản phẩm/Kho |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Người dùng thực hiện một thao tác (ví dụ: đồng bộ đơn hàng, xuất hoá đơn điện tử, cập nhật tồn kho) | Hệ thống xử lý thao tác, phát sinh mã thông báo có Loại = Lỗi |
| 2 | — | Hiển thị thẻ thông báo Lỗi ở góc trên-phải màn hình, không chặn thao tác khác, kèm nút "Hỏi trợ lý AI" |
| 3 | Người dùng bấm "Hỏi trợ lý AI" | Mở widget chatbot PosBot, kèm sẵn ngữ cảnh mã thông báo và nội dung lỗi |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 3a | Người dùng bấm "X" đóng thẻ, hoặc tiếp tục thao tác khác mà không đóng thẻ | Ẩn thẻ (nếu bấm X) hoặc giữ nguyên thẻ hiển thị trong lúc người dùng làm việc khác; không tự động thực hiện lại thao tác vừa thất bại |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 3b | Mở widget chatbot PosBot thất bại (mất kết nối, dịch vụ AI không phản hồi) | "Không thể kết nối trợ lý AI, vui lòng thử lại sau" | Giữ nguyên thẻ thông báo Lỗi gốc, không mất nội dung message ban đầu **[ASSUMPTION]** |

#### 4.2.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-phan-loai-thong-bao-loi-007 | Thẻ thông báo Lỗi luôn hiển thị nút "Hỏi trợ lý AI", không có ngoại lệ cho bất kỳ nhóm xử lý nào thuộc Loại Lỗi. |
| BR-phan-loai-thong-bao-loi-008 | Thẻ thông báo Lỗi và thẻ thông báo Cảnh báo (trừ nhóm nhập liệu — inline) không có overlay, không chặn thao tác của người dùng trên phần còn lại của màn hình; người dùng đóng bất cứ lúc nào bằng nút "X", không bắt buộc phải xử lý xong. |
| BR-phan-loai-thong-bao-loi-015 | Thẻ thông báo Lỗi/Cảnh báo xuất hiện ở góc trên-phải màn hình. Nếu phát sinh nhiều thẻ cùng lúc, xếp chồng tối đa 3 cái hiển thị đồng thời tại cùng góc; thẻ cũ nhất tự ẩn khi vượt quá số lượng này **[ASSUMPTION — con số 3 và thứ tự xếp chồng cần Design xác nhận]**. |

### 4.3. FR-03 – Hiển thị thông báo loại Cảnh báo

#### 4.3.1. Màn hình chức năng

Chưa có Figma. **[ASSUMPTION — cách hiển thị theo từng nhóm dưới đây dựa theo quyết định PO đã chốt trong hội thoại; chi tiết UI cần Design xác nhận.]**

**Vị trí & cách xuất hiện:** Dùng chung khung thẻ thông báo với Loại Lỗi (4.2.1) — cùng component thật trong widget PosBot, chỉ đổi tông màu và nội dung CTA theo nhóm:
- Nhóm "Lỗi nhập liệu": hiển thị inline, ngay dưới/cạnh trường nhập liệu bị sai, không che phần còn lại của màn hình; tự ẩn khi người dùng sửa lại giá trị hợp lệ. Không dùng khung thẻ góc màn hình.
- 3 nhóm còn lại ("Bị chặn do nghiệp vụ", "Cần hành động", "Không có quyền/dữ liệu không còn/cần xác nhận/đã lưu có lưu ý"): thẻ thông báo góc trên-phải màn hình, viền trái 4px màu vàng, không overlay, không chặn thao tác, đóng bất cứ lúc nào bằng nút "X" (BR-phan-loai-thong-bao-loi-008 áp dụng chung). Phần CTA (đường kẻ đứt + nút) đổi theo nhóm — xem bảng dưới. Xếp chồng tối đa 3 cùng góc với thẻ Lỗi (BR-phan-loai-thong-bao-loi-015).

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Cảnh báo inline (nhóm Lỗi nhập liệu) | Thông báo tại trường | Text, màu vàng | — | Có | Hiển thị ngay dưới/cạnh trường nhập liệu liên quan |
| 2 | Thẻ thông báo Cảnh báo (3 nhóm còn lại) | Nút đóng (X) | Icon button | — | Có | Giống hệt Thẻ thông báo Lỗi |
| 3 | Thẻ thông báo Cảnh báo | Icon | Icon tĩnh | Icon cảnh báo, màu vàng, không bọc khung tròn | Có | — |
| 4 | Thẻ thông báo Cảnh báo | Tiêu đề + Mô tả | Text | Message hiển thị đã cấu hình ở FR-01 | Có (tiêu đề) | Giống cấu trúc Thẻ thông báo Lỗi |
| 5 | Thẻ thông báo Cảnh báo | Nút hành động | Button | — | Không | Chỉ hiển thị với nhóm "Cần hành động" (BR-phan-loai-thong-bao-loi-011); nhãn = tên hành động cụ thể, dẫn thẳng tới màn hình liên kết lại/đăng nhập lại/cấu hình |
| 6 | Thẻ thông báo Cảnh báo | Nút "Hỏi trợ lý AI" | Button | — | Không | Chỉ hiển thị với nhóm "Bị chặn do nghiệp vụ" (BR-phan-loai-thong-bao-loi-010) |
| 7 | Thẻ thông báo Cảnh báo | Đường kẻ phân cách + CTA | — | — | Không | Nhóm "Không có quyền/dữ liệu không còn/cần xác nhận/đã lưu có lưu ý" có CTA "Hỏi trợ lý AI" nếu mã được đánh dấu ở cột "Cần xử lý" (tab TMĐT gốc), không có hàng CTA nếu không đánh dấu (BR-phan-loai-thong-bao-loi-012) |

Các thành phần trên là phần tử hiển thị (output), không phải trường nhập liệu — không áp dụng ràng buộc max length/format.

#### 4.3.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Báo cho người dùng biết thao tác bị chặn hoặc có rủi ro, kèm hướng xử lý phù hợp theo từng nhóm |
| Điều kiện kích hoạt | Hệ thống phát sinh một mã thông báo có Loại = Cảnh báo trong khi xử lý thao tác của người dùng tại TMĐT/Sản phẩm/Kho |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Người dùng nhập liệu hoặc thực hiện một thao tác | Hệ thống kiểm tra, phát sinh mã thông báo có Loại = Cảnh báo |
| 2 | — | Hiển thị theo đúng Nhóm xử lý của mã (2a đến 2d) |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 2a | Nhóm "Lỗi nhập liệu" | Hiển thị inline tại trường liên quan (BR-phan-loai-thong-bao-loi-009), không có "Hỏi AI" |
| 2b | Nhóm "Bị chặn do nghiệp vụ" | Hiển thị thẻ thông báo vàng kèm "Hỏi trợ lý AI" (BR-phan-loai-thong-bao-loi-010), không chặn thao tác |
| 2c | Nhóm "Cần hành động" | Hiển thị thẻ thông báo vàng kèm nút dẫn thẳng tới hành động cần làm (BR-phan-loai-thong-bao-loi-011); người dùng bấm nút này được điều hướng tới đúng màn hình (liên kết lại / đăng nhập lại / cấu hình) |
| 2d | Nhóm "Không có quyền / dữ liệu không còn tồn tại / cần xác nhận / đã lưu có lưu ý" | Hiển thị thẻ thông báo vàng; có "Hỏi trợ lý AI" nếu mã được đánh dấu ở cột "Cần xử lý" (BR-phan-loai-thong-bao-loi-012) |

#### 4.3.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-phan-loai-thong-bao-loi-009 | Cảnh báo nhóm "Lỗi nhập liệu" hiển thị inline tại trường nhập liệu liên quan, không có nút "Hỏi AI". |
| BR-phan-loai-thong-bao-loi-010 | Cảnh báo nhóm "Bị chặn do nghiệp vụ" — **chỉ áp dụng khi cách xử lý cần nhiều bước/thao tác phức tạp** (không gói gọn được thành một hành động bấm-là-xong, người dùng cần được hướng dẫn thêm mới biết làm sao) — hiển thị thẻ thông báo vàng (cùng khung với Thẻ thông báo Lỗi) kèm nút "Hỏi trợ lý AI". Nếu cách xử lý chỉ là một thao tác đơn giản, xếp sang nhóm "Cần hành động" (BR-011) thay vì dùng Hỏi AI. |
| BR-phan-loai-thong-bao-loi-011 | Cảnh báo nhóm "Cần hành động" — áp dụng khi cách xử lý chỉ là **một thao tác đơn giản, bấm là xong** (liên kết lại, đăng nhập lại, vào cấu hình, hoặc một hành động nghiệp vụ thay thế như "ẩn sản phẩm" thay cho "xoá sản phẩm") — hiển thị thẻ thông báo vàng kèm nút hành động đó, không có nút "Hỏi AI". |
| BR-phan-loai-thong-bao-loi-012 | Cảnh báo nhóm "Không có quyền/dữ liệu không còn tồn tại/cần xác nhận/đã lưu có lưu ý" hiển thị thẻ thông báo vàng. Có nút "Hỏi trợ lý AI" nếu mã được đánh dấu ở cột "Cần xử lý" của tab TMĐT gốc (PO xác nhận cột này là căn cứ bật Hỏi AI, 03/12/2026); không đánh dấu thì không có CTA. Với mã thuộc Sản phẩm/Kho (không có cột "Cần xử lý" tương ứng), áp dụng cùng tiêu chí "nhiều bước/phức tạp" ở BR-010 khi BA/Dev rà lại. |

### 4.4. FR-04 – Hiển thị thông báo loại Thông báo

#### 4.4.1. Màn hình chức năng

Chưa có Figma. **[ASSUMPTION]**

**Vị trí & cách xuất hiện:** Áp dụng cho các mã thuộc Loại Thông báo (BR-phan-loai-thong-bao-loi-004), khởi tạo ban đầu gồm đúng 18 mã đã phân loại (BR-phan-loai-thong-bao-loi-013). Toast xuất hiện ở góc màn hình (không che nội dung đang thao tác), tự động biến mất sau một khoảng thời gian cố định, người dùng không cần bấm đóng. Nếu phát sinh nhiều Toast cùng lúc, xếp chồng tối đa 3 cái hiển thị đồng thời tại cùng vị trí, cái cũ nhất tự ẩn khi vượt quá số lượng này (BR-phan-loai-thong-bao-loi-016).

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Toast Thông báo | Icon | Icon tĩnh | Icon thông báo (màu xanh) | Có | — |
| 2 | Toast Thông báo | Nội dung message | Text | Message hiển thị đã cấu hình ở FR-01 | Có | — |

Các thành phần trên là phần tử hiển thị (output), không phải trường nhập liệu — không áp dụng ràng buộc max length/format.

#### 4.4.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Báo cho người dùng biết một trạng thái/kết quả, không yêu cầu hành động gì thêm |
| Điều kiện kích hoạt | Hệ thống phát sinh một mã thông báo có Loại = Thông báo trong khi xử lý thao tác của người dùng tại TMĐT/Sản phẩm/Kho |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Người dùng thực hiện một thao tác (ví dụ: yêu cầu đồng bộ sản phẩm, tra cứu dữ liệu) | Hệ thống phát sinh mã thông báo có Loại = Thông báo |
| 2 | — | Hiển thị Toast xanh với nội dung message, không có nút "Hỏi AI" |
| 3 | — | Toast tự động biến mất sau một khoảng thời gian cố định (BR-phan-loai-thong-bao-loi-014), người dùng không cần bấm đóng |

#### 4.4.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-phan-loai-thong-bao-loi-013 | Bảng cấu hình khởi tạo của Loại Thông báo lấy đúng 18 mã đã phân loại trong tab "Phân loại hiển thị" (tham chiếu BR-phan-loai-thong-bao-loi-005). |
| BR-phan-loai-thong-bao-loi-014 | Toast Thông báo tự động biến mất sau khoảng thời gian cố định **[ASSUMPTION — gợi ý 3-5 giây theo thông lệ UX chung, cần Design xác nhận con số chính thức]**; không có nút "Hỏi AI" trong mọi trường hợp. |
| BR-phan-loai-thong-bao-loi-016 | Nếu phát sinh nhiều Toast Thông báo cùng lúc, xếp chồng tối đa 3 cái hiển thị đồng thời tại cùng vị trí trên màn hình; cái cũ nhất tự ẩn khi vượt quá số lượng này **[ASSUMPTION — con số 3 cần Design xác nhận]**. |

### 4.5. FR-05 – Chuẩn hoá cấu trúc response thông báo giữa các domain

#### 4.5.1. Cấu trúc dữ liệu

Không có giao diện người dùng — đây là yêu cầu kỹ thuật ở tầng API giữa Backend và Frontend. Hiện tại BA chưa có quyền truy cập trực tiếp vào source code của 3 domain để liệt kê cấu trúc response thực tế đang dùng; nội dung dưới đây mô tả **kết quả cần đạt được**, phần khảo sát hiện trạng cụ thể của từng domain do Dev thực hiện (xem open-questions.md #10).

| STT | Thành phần | Tên trường | Kiểu dữ liệu | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Response thông báo (chuẩn chung) | Mã thông báo | String | Có | Khớp đúng mã đã khai báo trong bảng cấu hình ở FR-01 |
| 2 | Response thông báo (chuẩn chung) | Loại | Enum (Lỗi/Cảnh báo/Thông báo) | Có | Tra theo bảng cấu hình FR-01, không để domain tự quyết định |
| 3 | Response thông báo (chuẩn chung) | Nhóm xử lý | String | Có | Tra theo bảng cấu hình FR-01 |
| 4 | Response thông báo (chuẩn chung) | Hỏi AI | Boolean | Có | Tra theo bảng cấu hình FR-01 |
| 5 | Response thông báo (chuẩn chung) | Message hiển thị | String | Có | Nội dung đã viết lại thân thiện với người dùng (không phải message kỹ thuật gốc, trừ khi domain đã trả đúng chuẩn) |
| 6 | Response thông báo (chuẩn chung) | Hành động gắn kèm | Object (tuỳ chọn) | Không | Chỉ có khi Nhóm xử lý = "Cần hành động" (BR-phan-loai-thong-bao-loi-011) |

#### 4.5.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Đảm bảo FE chỉ cần đọc 1 cấu trúc response duy nhất để quyết định hiển thị theo FR-02/03/04, không phải viết logic riêng cho từng domain |
| Điều kiện kích hoạt | Giai đoạn thiết kế kỹ thuật, trước khi triển khai FR-02/03/04 |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Dev khảo sát cấu trúc response lỗi/cảnh báo/thông báo hiện tại của từng domain (TMĐT, Sản phẩm, Kho) | Dev tổng hợp thành bảng so sánh field giữa 3 domain |
| 2 | Dev đối chiếu bảng so sánh với cấu hình phân loại ở FR-01 | Dev chốt cấu trúc response chung theo BR-phan-loai-thong-bao-loi-017 |
| 3 | Dev áp dụng cấu trúc chung cho API của cả 3 domain | Toàn bộ response thông báo của 3 domain trả đúng 1 cấu trúc; FE đọc field "Loại" để hiển thị theo FR-02/03/04 |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 3a | Domain không thể đổi được response gốc (ràng buộc hệ thống cũ/bên thứ 3) | Dev dựng một tầng mapping trung gian (BE hoặc BFF) quy đổi response gốc về đúng cấu trúc chung trước khi trả cho FE (BR-phan-loai-thong-bao-loi-018) |

#### 4.5.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-phan-loai-thong-bao-loi-017 | Cấu trúc response chung cho thông báo của cả 3 domain tối thiểu gồm: Mã thông báo, Loại, Nhóm xử lý, Hỏi AI, Message hiển thị, Hành động gắn kèm (nếu có) — đúng field đã định nghĩa ở bảng cấu hình FR-01. |
| BR-phan-loai-thong-bao-loi-018 | Domain không thể đổi được response gốc phải có một tầng mapping trung gian quy đổi về đúng cấu trúc chung ở BR-phan-loai-thong-bao-loi-017 trước khi trả cho FE; FE không tự parse theo cấu trúc riêng của từng domain. |

## 5. Luồng ảnh hưởng

Chưa có tài liệu Phân tích ảnh hưởng chính thức cho tính năng này. Theo mô tả hiện trạng, toàn bộ 3 phân hệ TMĐT, Sản phẩm, Kho đang dùng chung một component hiển thị thông báo — việc tách thành 3 kiểu hiển thị (FR-02/03/04) và việc chuẩn hoá response (FR-05) nhiều khả năng chạm tới mọi màn hình và mọi API hiện đang gọi component/response chung này, nhưng chưa xác nhận được danh sách cụ thể. Gợi ý chạy skill `impact-analysis` trước khi triển khai để xác định đầy đủ các màn hình/API bị ảnh hưởng.
