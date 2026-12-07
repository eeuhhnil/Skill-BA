# Nghiệp vụ Bán hàng — Tạo đơn, Huỷ, Xoá, Gộp/Tách, Thay thế, Trả hàng

## Lịch sử thay đổi tài liệu

| Ngày thay đổi | Vị trí thay đổi | Người viết | Mô tả thay đổi |
| :---- | :---- | :---- | :---- |
| 03/12/2026 | Toàn bộ | BA | Tạo mới — tổng hợp từ 6 tài liệu nghiệp vụ/kỹ thuật nội bộ (`docs/ban-hang/*.html`) thành SRS chuẩn cho màn Bán hàng, trọng tâm là liệt kê đầy đủ toast/pop-up cảnh báo – thông báo – báo lỗi |
| 03/12/2026 | Mục 4.1–4.8 (Luồng xử lý, bảng UI) | BA | Soát lại theo Reviewer Gate: bổ sung trích dẫn mã BR vào luồng xử lý/bảng UI (từ 4/203 lên 173/203 BR có tham chiếu chéo); sửa 7 chỗ trích dẫn "Open questions #N" dùng sai số cục bộ thành đúng số toàn cục của `open-questions.md` |

## Tài liệu liên quan

| Tên tài liệu | Nguồn/Link |
| :---- | :---- |
| Nghiệp vụ tạo đơn hàng theo loại hình kinh doanh (CORE + 7 loại hình đặc thù + vòng đời đơn giao hàng + toast lỗi tạo đơn) | `docs/ban-hang/bill-business-flow.html` |
| Nghiệp vụ huỷ đơn hàng (6 API huỷ) | `docs/ban-hang/bill-cancel-flow.html` |
| Nghiệp vụ xoá đơn hàng | `docs/ban-hang/bill-delete-flow.html` |
| Nghiệp vụ gộp / tách đơn hàng, ghép phòng | `docs/ban-hang/bill-merge-split-flow.html` |
| Nghiệp vụ thay thế đơn hàng (đơn giao hàng thất bại) | `docs/ban-hang/bill-replace-flow.html` |
| Nghiệp vụ trả hàng, huỷ phiếu trả, đổi hàng | `docs/ban-hang/bill-return-flow.html` |

**Lưu ý về nguồn đầu vào:** 6 tài liệu trên là tài liệu nghiệp vụ/kỹ thuật nội bộ (viết cho CSKH/Test/Dev, có kèm tham chiếu code), **không phải** brief sơ bộ hay wireframe/Figma màu của màn Bán hàng. Vì vậy:
- Mục 4.x.1 (Màn hình chức năng) ở tài liệu này chỉ dựng được **khung** tên trường/nút được nhắc tới trong văn bản nguồn, chưa có ràng buộc UI đầy đủ (max length, format…) — cần bổ sung Figma/wireframe màu màn Bán hàng để hoàn thiện. **[ASSUMPTION]**
- Mục 5 (Luồng ảnh hưởng) chưa có vì chưa có tài liệu Phân tích ảnh hưởng (impact) cho nghiệp vụ Bán hàng — khuyến nghị chạy `impact-analysis` trước khi bàn giao Dev nếu cần đánh giá tác động sang các phân hệ khác (Kho, Công nợ, Hoá đơn điện tử, Báo cáo…).
- Các tham chiếu tên class/method/số dòng code Java trong tài liệu nguồn đã được lược bỏ khỏi SRS này; chỉ giữ lại điều kiện nghiệp vụ và nội dung thông báo hiển thị cho người dùng.

## 1. Tổng Quan

### 1.1 Mục đích

Tài liệu mô tả toàn bộ nghiệp vụ xử lý đơn hàng tại **màn Bán hàng** của EasyPOS, từ khi tạo đơn đến các thao tác chỉnh sửa/hoàn tác sau khi đơn đã tồn tại: huỷ đơn, xoá đơn, gộp/tách đơn, thay thế đơn (cho đơn giao hàng), và trả hàng. Mục đích là chuẩn hoá lại thành một tài liệu nghiệp vụ duy nhất cho Dev/QA, trong đó liệt kê **đầy đủ mọi toast/pop-up cảnh báo, thông báo, báo lỗi** phát sinh trong các luồng trên, phục vụ kiểm thử và đối chiếu khi có khiếu nại của người dùng.

### 1.2 Đối tượng sử dụng

| Role | Mô tả |
| :---- | :---- |
| Thu ngân / Nhân viên bán hàng | Người trực tiếp thao tác màn Bán hàng: tạo đơn, thanh toán, huỷ/xoá/gộp/tách/trả hàng |
| Quản lý cửa hàng | Phân quyền và giám sát các thao tác huỷ/xoá đơn, duyệt trả hàng |
| CSKH / Test | Dùng danh mục toast để tra cứu lý do khi người dùng phản ánh lỗi |
| Dev | Đối chiếu mã lỗi/điều kiện nghiệp vụ khi sửa hoặc bổ sung chức năng |

### 1.3 Phạm vi áp dụng

Áp dụng cho loại hình kinh doanh:
* Bán lẻ (mặc định) và các loại hình đặc thù: Xăng dầu, Lưu trú (khách sạn), Ăn uống (F&B), Nhà thuốc, Vận tải và xe, Spa và thẩm mỹ, Vàng bạc, Bán vé — chi tiết từng loại hình tại FR-02
* Đơn bán tại chỗ, mang về, và đơn giao hàng (delivery)

Áp dụng cho nền tảng: Web (màn Bán hàng). **[ASSUMPTION — tài liệu nguồn chủ yếu mô tả API `POST /client/page/bill/create` và các API quản lý đơn trên web; chưa xác nhận các khác biệt trên Mobile app, nếu có cần bổ sung riêng]**

### 1.4 Tổng quan luồng nghiệp vụ (Business process)

```mermaid
flowchart TD
    A[Thu ngân mở màn Bán hàng] --> B[Tạo đơn hàng - FR-01/FR-02]
    B --> C{Loại đơn}
    C -->|Bán tại chỗ / mang về| D[Đơn hoàn thành hoặc lưu tạm]
    C -->|Giao hàng| E[Vòng đời đơn giao hàng - FR-03]
    E -->|Giao thất bại| F[Thay thế đơn - FR-04]
    D --> G{Thao tác sau khi đơn tồn tại}
    F --> G
    G -->|Huỷ đơn| H[Huỷ đơn hàng - FR-05]
    G -->|Xoá đơn| I[Xoá đơn hàng - FR-06]
    G -->|Gộp / Tách| J[Gộp Tách đơn hàng - FR-07]
    G -->|Trả hàng| K[Trả hàng - FR-08]
```

## 2. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích |
| :---- | :---- | :---- | :---- |
| US-01 | Thu ngân | tạo đơn hàng nhanh, đúng quy tắc riêng của loại hình kinh doanh cửa hàng đang áp dụng | phục vụ khách hàng đúng và đủ, không bị chặn tạo đơn vì lý do không rõ ràng |
| US-02 | Thu ngân | khi bị chặn tạo đơn/thao tác, thấy thông báo đúng nguyên nhân thực sự | tự sửa được ngay mà không phải gọi hỏi CSKH |
| US-03 | Quản lý cửa hàng | huỷ hoặc xoá đơn đã tạo nhầm, kèm việc hệ thống tự hoàn tác tồn kho/công nợ/hoá đơn điện tử | sửa sai nhanh mà không làm lệch số liệu kho/công nợ |
| US-04 | Thu ngân | gộp nhiều đơn của cùng khách hoặc tách một đơn thành nhiều đơn nhỏ | phục vụ đúng nhu cầu thanh toán thực tế của khách (nhóm khách gộp bàn, tách hoá đơn riêng…) |
| US-05 | Thu ngân | khi đơn giao hàng thất bại, tạo đơn thay thế mà không phải nhập lại từ đầu | xử lý nhanh đơn giao lại mà không mất dữ liệu đơn gốc |
| US-06 | Thu ngân | nhận trả hàng/đổi hàng cho khách, hoặc huỷ phiếu trả nếu nhập sai | xử lý đúng nghiệp vụ trả/đổi hàng, hệ thống tự cập nhật lại tồn kho/công nợ |
| US-07 | CSKH / Test | tra cứu đúng nguyên văn toast và điều kiện phát sinh của một lỗi được người dùng phản ánh | xác định nhanh nguyên nhân, không phải hỏi lại Dev cho từng trường hợp |

## 3. Danh sách các chức năng

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng | Độ ưu tiên |
| :---- | :---- | :---- | :---- | :---- | :---- |
| FR-01 | Thu ngân | Màn Bán hàng | Tạo đơn hàng (CORE) | Luồng tạo đơn chung áp dụng cho mọi loại hình kinh doanh: nhập sản phẩm, khách hàng, thanh toán, lưu tạm/hoàn thành đơn | P1 |
| FR-02 | Thu ngân | Màn Bán hàng | Tạo đơn hàng theo loại hình kinh doanh đặc thù | Quy tắc và luồng riêng thêm vào CORE theo từng loại hình: Xăng dầu, Lưu trú, Ăn uống, Nhà thuốc, Vận tải và xe, Spa và thẩm mỹ, Vàng bạc, Bán vé | P1 |
| FR-03 | Thu ngân, Hệ thống | Màn Bán hàng, Quản lý đơn giao hàng | Vòng đời đơn giao hàng | Theo dõi trạng thái đơn giao hàng từ khi tạo tới khi giao thành công/thất bại | P2 |
| FR-04 | Thu ngân, Hệ thống | Màn Bán hàng, Quản lý đơn giao hàng | Thay thế đơn hàng | Tạo đơn thay thế cho đơn giao hàng thất bại, đồng bộ hoá đơn điện tử và vận đơn | P2 |
| FR-05 | Thu ngân, Quản lý cửa hàng | Màn Bán hàng, Danh sách đơn hàng | Huỷ đơn hàng | Huỷ đơn ở các trạng thái khác nhau (chưa hoàn thành, đã hoàn thành, hàng loạt…), hệ thống tự hoàn tác dữ liệu liên quan | P1 |
| FR-06 | Quản lý cửa hàng | Danh sách đơn hàng | Xoá đơn hàng | Xoá hẳn đơn hàng (khác với Huỷ), kèm dữ liệu liên quan bị xoá theo | P2 |
| FR-07 | Thu ngân | Màn Bán hàng, Danh sách đơn hàng | Gộp / Tách đơn hàng | Gộp nhiều đơn thành một, tách một đơn thành nhiều, huỷ gộp/huỷ tách, ghép phòng (lưu trú) | P2 |
| FR-08 | Thu ngân | Màn Bán hàng, Danh sách đơn hàng | Trả hàng | Lập phiếu trả hàng, huỷ phiếu trả, đổi hàng (huỷ & tạo lại) | P1 |

| Priority | Ý nghĩa |
| :---- | :---- |
| P1 | Bắt buộc, ảnh hưởng trực tiếp đến nghiệp vụ chính |
| P2 | Quan trọng nhưng có thể triển khai sau P1 |
| P3 | Có thể thực hiện ở phase sau |

## 4. Chi tiết các chức năng

### 4.1. FR-01 – Tạo đơn hàng (CORE — áp dụng mọi loại hình kinh doanh)

#### 4.1.1. Màn hình chức năng

Chưa có Figma/wireframe màu cho màn bán hàng — bảng dưới chỉ là khung tên trường/nút được nhắc tới trong tài liệu nguồn, không đầy đủ ràng buộc (max length, format...). [ASSUMPTION]

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Màn bán hàng | Màn hình tạo đơn | Nguồn gọi là "màn bán hàng" / "màn thanh toán"; API phía sau là tạo đơn hàng (`POST .../bill/create`). |
| 2 | Nút hành động | Nút "Thanh toán" | Tạo đơn ở trạng thái hoàn thành. Gọi tắt trong code là `confirm-checkout` (màn xác nhận thanh toán). |
| 3 | Nút hành động | Nút "Lưu đơn" | Tạo/sửa đơn ở trạng thái "lưu tạm" (chưa hoàn thành). [ASSUMPTION — suy ra từ trường `status` 0/1 và khái niệm "đơn lưu tạm" trong nguồn, nguồn không mô tả trực tiếp tên nút] |
| 4 | Khối dữ liệu | Khối chọn khách hàng | Tên khách hàng, tên người mua, mã số thuế người mua, địa chỉ người mua. |
| 5 | Khối dữ liệu | Khối chọn bàn/phòng | Áp dụng khi bán tại chỗ (không phải lưu trú) hoặc khi là lưu trú (khách sạn/karaoke/bida/homestay dùng chung). |
| 6 | Khối dữ liệu | Danh sách sản phẩm (dòng hàng) | Mỗi dòng gồm: id sản phẩm, tên, mã, đơn giá, đơn vị tính, kho, số lượng, tính chất (feature), lô/số lô (nếu quản lý lô), thông tin xe (số khung, số máy, loại tài sản, xuất xứ, tình trạng — cho hàng đặc trưng có thông tin xe). |
| 7 | Khối dữ liệu | Sản phẩm bán kèm (topping) | Gắn theo dòng sản phẩm chính. |
| 8 | Khối dữ liệu | Hàng tặng kèm (voucher products) | Gắn theo dòng sản phẩm chính. |
| 9 | Khối dữ liệu | Combo | Khai các sản phẩm thành phần của combo. |
| 10 | Khối dữ liệu | Liệu trình (treatment products) | Các buổi trong gói liệu trình. |
| 11 | Khối dữ liệu | Nguyên vật liệu (materials) | Chỉ có ý nghĩa khi cửa hàng bật cấu hình nguyên vật liệu (NVL) (BR-ban-hang-01-039). |
| 12 | Khối dữ liệu | Khối voucher | Danh sách voucher áp dụng cho đơn (id, mã). |
| 13 | Khối dữ liệu | Khối bảng giá | Chọn bảng giá áp dụng cho đơn (`priceListId`). |
| 14 | Khối dữ liệu | Khối thanh toán (payment) | Số tiền, phương thức thanh toán, nguồn tiền, số tiền trả bằng thẻ, số tiền trả bằng điểm, tên phương thức thanh toán mới (nếu tạo mới nguồn tiền). |
| 15 | Nút hành động | Gộp đơn | Chọn danh sách các đơn lưu tạm để gộp thành một đơn (`mergeBillIds`). |
| 16 | Thông báo | Toast lỗi | Hiển thị dạng thông báo nổi (toast), tiêu đề cố định là "Thông báo"; một số mã lỗi khác (ngoài phạm vi tạo đơn, ví dụ hết hạn đăng nhập) hiện bằng hộp thoại thay vì toast. |

#### 4.1.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Cho phép người bán hàng tạo đơn hàng mới hoặc lưu tạm đơn hàng, áp dụng đồng nhất cho mọi loại hình kinh doanh (CORE) — là nền tảng để các loại hình riêng (nhà hàng, khách sạn, xăng dầu, nhà thuốc...) cộng thêm nghiệp vụ đặc thù của ngành. |
| Điều kiện kích hoạt | Người dùng đã đăng nhập; công ty đã có cấu hình tạo đơn; người dùng đang ở màn bán hàng, đã thêm ít nhất một dòng sản phẩm vào đơn, và bấm nút "Thanh toán" (tạo/hoàn thành đơn) hoặc "Lưu đơn" (lưu tạm). |

**Main flow – Luồng chính** (happy path tạo đơn — tuần tự tối thiểu, không lặp lại toàn bộ validate)

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Chọn/nhập sản phẩm, khách hàng, bàn/phòng (nếu có), áp voucher/bảng giá (nếu có), chọn phương thức thanh toán, rồi bấm "Thanh toán" hoặc "Lưu đơn". | Hệ thống nhận request tạo đơn. |
| 2 | — | Hệ thống kiểm tra ràng buộc cơ bản của từng trường dữ liệu (bắt buộc, định dạng, giới hạn độ dài, số chữ số thập phân). Sai trường nào thì chặn ngay, không vào xử lý nghiệp vụ. |
| 3 | — | Hệ thống chặn tạo đơn trùng: nếu đã có một request khác đang xử lý cùng khoá chống trùng (chỉ áp dụng khi tạo mới và có gửi khoá), request này bị từ chối ngay (BR-ban-hang-01-001). |
| 4 | — | Hệ thống nạp cấu hình tạo đơn của công ty (loại hình kinh doanh, cấu hình hiển thị bàn/bếp, cấu hình vận chuyển, cấu hình thuế và hoá đơn). Không có cấu hình thì dừng, không cho lưu (BR-ban-hang-01-004). |
| 5 | — | Hệ thống chuẩn hoá dữ liệu đầu vào: tự sinh/xoá mã cơ quan thuế nếu cần, cộng phụ thu vào tổng tiền trước thuế nếu khớp đúng công thức tính tiền (BR-ban-hang-01-006). |
| 6 | — | Hệ thống chạy tuần tự các nhóm kiểm tra hợp lệ của đơn: thông tin đơn cơ bản, khách hàng, voucher, bàn/phòng, thẻ thành viên, mẫu số hoá đơn, mã cơ quan thuế, gộp đơn, sản phẩm/đơn vị tính/tồn kho, thuế và dòng đặc biệt. Bất kỳ kiểm tra nào thất bại thì dừng toàn bộ, không lưu gì (BR-ban-hang-01-007) (xem Exception flow). |
| 7 | — | Hệ thống dựng đơn: tính tiền, sinh lịch sử thanh toán theo từng hình thức trả (tiền mặt/điểm/thẻ), dựng danh sách dòng hàng; nếu đơn ở trạng thái hoàn thành và còn nợ thì ghi nhận công nợ cho khách hàng (BR-ban-hang-01-043). |
| 8 | — | Hệ thống lưu đơn xuống cơ sở dữ liệu trong một giao dịch duy nhất — vào trọn hoặc không vào gì (BR-ban-hang-01-046) — đồng thời ghi lại bản ghi chống trùng. |
| 9 | — | Hệ thống lưu các dữ liệu liên quan: dữ liệu phụ của đơn, bán kèm, combo, đánh dấu voucher đã dùng, gộp đơn/gộp bàn-phòng, tính lại hạng thẻ của khách hàng (nếu không phải khách lẻ) (BR-ban-hang-01-045). |
| 10 | — | Nếu đơn ở trạng thái hoàn thành và đủ điều kiện giao hàng, hệ thống bắn tác vụ hoàn thành đơn (trừ kho, sinh chứng từ, phát hành hoá đơn điện tử) chạy ngầm, không bắt người dùng phải chờ (BR-ban-hang-01-047). |
| 11 | — | Hệ thống trả kết quả thành công; màn hình hiển thị đơn vừa được tạo/lưu. |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Người dùng bấm "Lưu đơn" thay vì "Thanh toán". | Đơn được lưu ở trạng thái "lưu tạm" (chưa hoàn thành). Hệ thống không ghi công nợ, không bắn tác vụ hoàn thành đơn (không trừ kho, không phát hành hoá đơn). Đơn có thể mở lại để sửa sau. |
| A2 | Người dùng mở lại một đơn đang ở trạng thái "lưu tạm" để sửa. | Hệ thống bắt buộc đơn đang sửa phải đúng ở trạng thái "lưu tạm" (BR-ban-hang-01-008), khách hàng/bàn/sản phẩm trong đơn chưa bị xoá; bỏ qua bước chặn trùng theo khoá chống trùng (chỉ áp dụng khi tạo mới) (BR-ban-hang-01-001); sau khi lưu, giữ nguyên mã đơn cũ, không sinh mã mới (BR-ban-hang-01-009). |
| A3 | Người dùng chọn gộp nhiều đơn lưu tạm thành một đơn. | Hệ thống yêu cầu danh sách gộp có từ 2 đơn trở lên, tất cả đang ở trạng thái "lưu tạm" và chưa từng được gộp trước đó (BR-ban-hang-01-029); sau khi gộp, các đơn gốc được đánh dấu là đã gộp. |
| A4 | Người dùng bấm "Thanh toán" hai lần liên tiếp (thao tác nhanh hoặc do mạng chậm gửi lại request). | Nếu request thứ hai đến trong lúc khoá chống trùng còn hiệu lực (60 giây): hệ thống từ chối request thứ hai, chỉ đơn của lần bấm đầu được tạo. Nếu khoá đã hết hạn nhưng đơn trước đó đã tạo thành công: lớp chặn trùng thứ hai ở cơ sở dữ liệu (theo bản ghi chống trùng) sẽ chặn tiếp. |
| A5 | Sửa đơn từ ứng dụng di động (mobile). | Nếu đơn đang sửa có nhiều hơn 1 phòng/bàn, hệ thống chặn và yêu cầu thực hiện trên web — chức năng này chưa hỗ trợ trên mobile (BR-ban-hang-01-022). |

**Exception flow – Luồng lỗi**

Đọc từ trên xuống đúng thứ tự hệ thống kiểm tra. Gặp toast nào thì mọi kiểm tra phía trên nó đã qua. Hệ thống dừng ngay ở kiểm tra đầu tiên không qua — các lỗi phía sau không bao giờ được báo cùng lúc với lỗi trước đó. `{0}`, `{1}`... là chỗ hệ thống tự điền tên sản phẩm / số lô / số tồn / tên trường.

*Tầng 0 — kiểm tra trước khi vào nghiệp vụ*

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 0.1 | Request thiếu một trường bắt buộc hoặc một trường sai định dạng/miền giá trị (xem Phụ lục — Ràng buộc trường bên dưới). Nếu nhiều trường cùng sai, chỉ hiện đúng một thông báo, không cố định là trường nào. | "{câu lỗi của trường sai đầu tiên, ví dụ: 'Danh sách sản phẩm không được bỏ trống', 'Kiểu giao đơn không hợp lệ'...}" | Hệ thống chặn, không tạo đơn. Đây gần như luôn là lỗi do giao diện dựng request sai. |
| 0.2 | Một trường tiền/số lượng/đơn giá có nhiều chữ số thập phân hơn cấu hình làm tròn của cửa hàng. | "Dữ liệu gửi lên không hợp lệ ({0} - {1})" | Hệ thống chặn, không tạo đơn. Cần kiểm tra cấu hình làm tròn của cửa hàng; giao diện phải làm tròn trước khi gửi. |

*Tầng 1 — trước khi chạy chuỗi kiểm tra nghiệp vụ*

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1.1 | Không đọc được bộ cấu hình tạo đơn của công ty (BR-ban-hang-01-004). | "CONFIG_CREATE_BILL_NULL" (hiện nguyên mã lỗi, chưa có bản dịch) (BR-ban-hang-01-049) | Hệ thống chặn, không tạo đơn. Đây là lỗi dữ liệu cấu hình, cần chuyển Dev xử lý. |
| 1.2 | Đồng thời: cửa hàng dùng dịch vụ hoá đơn điện tử, đã cấu hình máy tính tiền kết nối cơ quan thuế, đơn ở trạng thái hoàn thành, nhưng công ty chưa khai mã máy tính tiền (BR-ban-hang-01-005). Đơn lưu tạm không bị chặn ở điều kiện này. | **Không có toast nào hiển thị.** Hệ thống trả kết quả thất bại (không ném lỗi), người dùng chỉ thấy nút "Thanh toán" nhả ra mà không rõ lý do. | Hệ thống chặn, không tạo đơn, nhưng không báo lỗi rõ ràng cho người dùng — cần khai mã máy tính tiền cho công ty để gỡ. *(Suy ra từ code — Test nên tái hiện để chốt hành vi thực tế.)* |
| 1.3 | Cùng một khoá chống trùng đã có request tạo đơn khác đang chạy (khoá tạm 60 giây) — thường do bấm "Thanh toán" hai lần hoặc mạng chậm gửi lại request (BR-ban-hang-01-001). | "Yêu cầu tạo đơn hàng bị trùng lặp" | Hệ thống chặn request thứ hai, không tạo đơn mới — đơn của lần bấm đầu vẫn được tạo. Không cần làm gì thêm, kiểm tra lại danh sách đơn trước khi bấm lại. |
| 1.4 | Chỉ khi hoàn thành đơn: cửa hàng đã nhập một phần (chưa đủ) thông tin kết nối hoá đơn điện tử (chưa nhập gì thì bỏ qua kiểm tra này). | "Thông tin kết nối Hóa đơn điện tử chưa đầy đủ ({0}). Vui lòng kiểm tra lại cấu hình." (riêng nhà cung cấp VTE: "...Hóa đơn điện tử VTE chưa đầy đủ...") | Hệ thống chặn, không tạo đơn. Vào Cấu hình hoá đơn điện tử nhập đủ, hoặc xoá hết nếu không dùng. |
| 1.5 | Kết nối hoá đơn điện tử đã đủ nhưng thiếu thông tin hoá đơn (mẫu số, ký hiệu...). | "Vui lòng hoàn thiện cấu hình thông tin hóa đơn ({0}) trước khi thực hiện thanh toán." | Hệ thống chặn, không tạo đơn. Nhập đủ cấu hình hoá đơn. |
| 1.6 | Đơn có sản phẩm thuộc nhóm hàng hoá đặc trưng kèm thông tin xe, và khách hàng đã chọn đang thiếu một trong các thông tin: mã số thuế, địa chỉ, số điện thoại, số CCCD, ngày sinh, tên người mua, tỉnh, phường. | "Thông tin {0} của khách hàng không được để trống" | Hệ thống chặn, không tạo đơn. Bổ sung hồ sơ khách hàng. |
| 1.7 | (Ngành xăng dầu, tạo đơn từ nhật ký bơm) Nhật ký bơm đã gắn với một đơn khác rồi. | "Nhật ký này đã được tạo đơn." | Hệ thống chặn, không tạo đơn. Tải lại danh sách nhật ký. |
| 1.8 | (Ngành xăng dầu) Nhật ký bơm đang bị một request khác giữ khoá tạm (hai máy cùng chốt một vòi bơm). | "Nhật ký đang được tạo đơn, vui lòng thử lại sau" | Hệ thống chặn, không tạo đơn. Chờ vài giây rồi thử lại. |

*Tầng 2 — kiểm tra thông tin đơn (mục ⓪ chỉ chạy khi sửa đơn đã lưu tạm)*

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 2.1 | Sửa đơn: id đơn không tồn tại trong công ty. | "Không tìm thấy đơn hàng" | Hệ thống chặn, không lưu. Tải lại màn hình. |
| 2.2 | Hai nguyên nhân cùng chung một câu: (a) đơn không còn ở trạng thái "lưu tạm" — đã hoàn thành/huỷ/gộp trên máy khác (BR-ban-hang-01-008); (b) bàn của đơn đã bị xoá. | "Đơn hàng không được phép cập nhập" | Hệ thống chặn, không lưu. Tải lại đơn; nếu bàn bị xoá thì chọn bàn khác. |
| 2.3 | Khách hàng (không phải khách lẻ) của đơn đã bị xoá hoặc ngừng hoạt động (BR-ban-hang-01-018). | "Không thể sửa đơn nếu khách hàng hoặc sản phẩm đã xóa" | Hệ thống chặn, không lưu. Đổi khách hàng. |
| 2.4 | Đơn cũ có sản phẩm đã bị xoá khỏi danh mục. | "Không thể sửa đơn hàng có sản phẩm đã xóa" | Hệ thống chặn, không lưu. Bỏ sản phẩm đó hoặc tạo đơn mới. |
| 2.5 | Thiếu khoá chống trùng hoặc khoá xác thực của request (BR-ban-hang-01-010). | "MISSING_UNIQUE_KEY" (hiện nguyên mã lỗi, chưa có bản dịch) | Hệ thống chặn, không tạo đơn. Đây là lỗi dựng request của giao diện. |
| 2.6 | Request gửi từ app Windows cũ (nhận diện qua header nền tảng = windows) (BR-ban-hang-01-011). | "REQUEST_WINDOW_NOT_ALLOW" (hiện nguyên mã lỗi, chưa có bản dịch) | Hệ thống chặn hoàn toàn, không tạo đơn. Dùng web hoặc bản ứng dụng mới. |
| 2.7 | Tạo mới đơn mà không gửi khối thanh toán (BR-ban-hang-01-012). | "Danh sách thanh toán rỗng" | Hệ thống chặn, không tạo đơn. Lỗi dựng request của giao diện. |
| 2.8 | Tổng số lượng sản phẩm trong đơn = 0 (trừ trường hợp "thay thế về 0") (BR-ban-hang-01-013). Hay gặp khi xoá hết món nhưng vẫn bấm lưu. | "Số lượng phải lớn hơn 0" | Hệ thống chặn, không tạo đơn. Thêm sản phẩm vào đơn. |
| 2.9 | Hai nguyên nhân cùng chung một câu: (a) đơn hoàn thành mà phương thức thanh toán để trống; (b) loại hình ăn uống, đơn hoàn thành, chưa chọn nguồn tiền — trừ khi ghi nợ toàn bộ (không có tiền mặt/thẻ/điểm) (BR-ban-hang-01-014). | "Phương thức thanh toán không hợp lệ hoặc để trống" | Hệ thống chặn, không tạo đơn. Chọn phương thức/nguồn tiền thanh toán. |
| 2.10 | Ngày đơn ở ngày tương lai (giờ muộn hơn hiện tại nhưng vẫn trong hôm nay thì không chặn) (BR-ban-hang-01-015). | "Thời gian không hợp lệ" | Hệ thống chặn, không tạo đơn. Hay do giờ máy thu ngân sai — chỉnh lại giờ/ngày đơn. |
| 2.11 | Có nhập mã số thuế người mua nhưng địa chỉ để trống (BR-ban-hang-01-016). | "Địa chỉ không để trống với KH/NCC có mã số thuế" | Hệ thống chặn, không tạo đơn. Nhập địa chỉ. |
| 2.12 | Dòng hàng/topping/hàng khuyến mại có tính chất hàng hoá (feature) để trống hoặc ngoài các giá trị cho phép. | "Tính chất hàng hóa không hợp lệ" | Hệ thống chặn, không tạo đơn. Lỗi dựng request của giao diện. |
| 2.13 | Trống cả tên khách hàng lẫn tên người mua (BR-ban-hang-01-017). | "Tên khách hàng không được để trống" | Hệ thống chặn, không tạo đơn. Nhập tên. |
| 2.14 | Không tìm thấy khách hàng theo id đã chọn (có thể bị xoá ở máy khác) (BR-ban-hang-01-018). | "Id khách hàng không hợp lệ" | Hệ thống chặn, không tạo đơn. Chọn lại khách hàng. |
| 2.15 | Đang chọn khách lẻ (mã mặc định) mà lại nhập mã số thuế (BR-ban-hang-01-019). | "Thông tin khách lẻ không hợp lệ" | Hệ thống chặn, không tạo đơn. Chọn hoặc tạo khách hàng có mã số thuế. |
| 2.16 | Có tiền voucher lớn hơn 0 nhưng cửa hàng chưa bật cấu hình áp dụng voucher (BR-ban-hang-01-021). | "Cấu hình hệ thống không cho phép sử dụng voucher" | Hệ thống chặn, không tạo đơn. Bật cấu hình hoặc bỏ voucher. |
| 2.17 | Sửa từ mobile một đơn đang có nhiều hơn 1 phòng/bàn (BR-ban-hang-01-022). | "Chức năng này hiện đang được phát triển trên mobile. Vui lòng thực hiện trên web." | Hệ thống chặn, không lưu. Thực hiện trên web. |
| 2.18 | Không phải lưu trú, hình thức bán tại chỗ mà chưa chọn bàn (BR-ban-hang-01-023). **Lưu ý:** câu toast dễ gây hiểu nhầm là "tên bàn đang để trống chữ", thực ra là chưa chọn bàn nào. | "Tên bàn không để trống" | Hệ thống chặn, không tạo đơn. Chọn bàn, hoặc đổi sang hình thức mang về/giao hàng. |
| 2.19 | Lưu trú: trong cùng một đơn có hai dòng cùng phòng bị chồng khung giờ nhận–trả (BR-ban-hang-01-024). | "Phòng {0} đang được sử dụng. Vui lòng chọn phòng khác." | Hệ thống chặn, không tạo đơn. Sửa giờ hoặc bỏ dòng trùng. |
| 2.20 | Lưu trú: phòng đang thuộc một đơn chưa hoàn thành khác (trong 1 tháng gần nhất) và chồng khung giờ (BR-ban-hang-01-024). | "Phòng {0} đã được sử dụng. Vui lòng chọn phòng khác." | Hệ thống chặn, không tạo đơn. Chọn phòng khác hoặc trả phòng ở đơn kia. |
| 2.21 | Khách lẻ mà trả bằng thẻ thành viên (BR-ban-hang-01-025). | "Thanh toán qua thẻ không áp dụng cho Khách hàng mặc định" | Hệ thống chặn, không tạo đơn. Chọn khách hàng có thẻ. |
| 2.22 | Khách chưa có ví thẻ nhưng đơn có tiền trả bằng thẻ (BR-ban-hang-01-025). | "Khách hàng chưa có thẻ" | Hệ thống chặn, không tạo đơn. Bỏ khoản tiền trả bằng thẻ. |
| 2.23 | Số tiền trả bằng thẻ lớn hơn số dư ví thẻ của khách (BR-ban-hang-01-025). | "Số dư trong thẻ không đủ" | Hệ thống chặn, không tạo đơn. Giảm tiền thẻ hoặc nạp thêm vào thẻ. |
| 2.24 | Khách lẻ mà trả bằng điểm (BR-ban-hang-01-026). | "Thanh toán bằng điểm không áp dụng cho Khách hàng mặc định" | Hệ thống chặn, không tạo đơn. Chọn khách hàng thành viên. |
| 2.25 | Dùng dịch vụ hoá đơn điện tử: ký hiệu hoá đơn đang dùng là của năm cũ, và khi hỏi dịch vụ hoá đơn thì không tìm thấy ký hiệu đó. | "Không tìm thấy ký hiệu hóa đơn" (lỗi hệ thống) | Hệ thống chặn, không tạo đơn. Kiểm tra kết nối hoá đơn điện tử. |
| 2.26 | Sang năm mới, ký hiệu hoá đơn cũ hết hạn và không tìm được ký hiệu năm nay để tự đổi. Hay gặp đầu tháng 1. | "Dải số đã hết hạn. Bạn vui lòng cập nhật Cấu hình hóa đơn điện tử" (lỗi hệ thống) | Hệ thống chặn, không tạo đơn. Đăng ký/chọn ký hiệu hoá đơn năm mới trong Cấu hình hoá đơn điện tử. |
| 2.27 | Hai nguyên nhân cùng chung một câu, không áp dụng với VTE/Mobifone: (a) khoá chống trùng của đơn đang được một request khác giữ; (b) mã cơ quan thuế của đơn đã dùng trong 5 phút gần đây (BR-ban-hang-01-028). | "Mã cơ quan thuế đã tồn tại" | Hệ thống chặn, không tạo đơn. Thường do gửi lại request — kiểm tra đơn đã tạo chưa. |
| 2.28 | Hai chữ số năm trong mã cơ quan thuế khác với năm hiện tại (BR-ban-hang-01-028). **Lưu ý:** câu toast bị sai chính tả ("cơ quan thế" thay vì "cơ quan thuế"). | "Mã cơ quan **thế** không tồn tại" | Hệ thống chặn, không tạo đơn. Sinh lại mã cơ quan thuế. |
| 2.29 | Gộp đơn mà chỉ chọn 1 đơn (gộp 1 đơn là vô nghĩa) (BR-ban-hang-01-029). | "Dữ liệu gửi lên không hợp lệ" | Hệ thống chặn, không tạo đơn. Chọn ít nhất 2 đơn để gộp. |
| 2.30 | Một đơn trong danh sách gộp đã bị gộp từ trước (BR-ban-hang-01-029). | "Đơn hàng {0} đã được gộp, hiện không thể thay đổi" | Hệ thống chặn, không tạo đơn. Tải lại danh sách đơn. |
| 2.31 | Đơn trong danh sách gộp không còn ở trạng thái "lưu tạm" (BR-ban-hang-01-029). | "Trạng thái đơn hàng không hợp lệ" | Hệ thống chặn, không tạo đơn. Tải lại danh sách đơn. |

*Tầng 3 — kiểm tra sản phẩm, đơn vị tính, tồn kho (bỏ qua hoàn toàn khi là "thay thế về 0"; các kiểm tra 3.3–3.8 chạy song song nên nếu nhiều lỗi cùng xảy ra, lỗi nào xử lý xong trước sẽ hiện toast đó)*

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 3.1 | Dòng hàng có thông tin xe nhưng thiếu số khung/số máy, vượt độ dài, hoặc loại tài sản/xuất xứ/tình trạng ngoài giá trị cho phép. | "Số khung không được để trống" · "Số máy không được để trống" · ... (nhóm hơn 10 câu lỗi về thông tin xe) | Hệ thống chặn, không tạo đơn. Nhập đủ thông tin xe. |
| 3.2 | Sản phẩm bán kèm (topping) không được đánh dấu đúng là topping, hoặc gắn sai món cha (BR-ban-hang-01-030). | "Danh sách sản phẩm bán kèm không hợp lệ" | Hệ thống chặn, không tạo đơn. Lỗi dựng request của giao diện. |
| 3.3 | Món có nhóm topping bắt buộc mà chưa chọn. **Lưu ý:** câu dịch bị thiếu phần điền tên sản phẩm (`{0}`) nên toast mất tên món. | "Sản phẩm  bắt buộc phải bán cùng sản phẩm bán kèm. Vui lòng kiểm tra lại" | Hệ thống chặn, không tạo đơn. Chọn topping bắt buộc. |
| 3.4 | Đơn vị tính gửi lên không khớp đơn vị đã khai cho sản phẩm (thường do đổi đơn vị ở máy khác trong lúc đơn đang mở) (BR-ban-hang-01-031). | "Danh sách đơn vị không hợp lệ" | Hệ thống chặn, không tạo đơn. Bỏ dòng, chọn lại sản phẩm. |
| 3.5 | Chỉ khi tạo mới: voucher không ở trạng thái đang chạy, chưa tới giờ bắt đầu, khách không thuộc đối tượng áp dụng, hoặc ngoài khung giờ áp dụng (BR-ban-hang-01-032). | "Voucher {0} không còn khả dụng" | Hệ thống chặn, không tạo đơn. Bỏ voucher. |
| 3.6 | Voucher đã quá thời gian kết thúc (BR-ban-hang-01-032). | "Voucher {0} đã hết hạn" | Hệ thống chặn, không tạo đơn. Bỏ voucher. |
| 3.7 | Bảng giá đã chọn bị xoá, đã tắt, hoặc ngoài khoảng ngày hiệu lực (BR-ban-hang-01-033). | "Bảng giá không tồn tại" | Hệ thống chặn, không tạo đơn. Chọn bảng giá khác. |
| 3.8 | Các kiểm tra chạy song song (topping/đơn vị/voucher/bảng giá) chạy quá 10 giây, hoặc một kiểm tra gặp lỗi bất thường. | "Lỗi hệ thống" (HTTP 500) | Hệ thống chặn, không tạo đơn. Thử lại; nếu lặp lại thì chuyển Dev kèm mã request. |
| 3.9 | Sản phẩm/kho gửi lên không tìm thấy hoặc mã không khớp (bị xoá/đổi mã ở máy khác); hoặc combo không gửi đủ danh sách thành phần. | "Danh sách sản phẩm không hợp lệ" | Hệ thống chặn, không tạo đơn. Tải lại danh mục. |
| 3.10 | Hai nguyên nhân cùng chung một câu: (a) sản phẩm quản lý theo lô mà chưa chọn lô; (b) lô đã chọn không thuộc kho đang bán (BR-ban-hang-01-034). | "Vui lòng bổ sung lô hàng cho sản phẩm {0}" | Hệ thống chặn, không tạo đơn. Chọn lô đúng kho. |
| 3.11 | Sản phẩm có theo dõi tồn và cửa hàng không cho bán âm; số lượng bán (cộng dồn mọi đơn vị quy đổi, cộng cả số lượng đang chờ xử lý ở phiếu kho) lớn hơn tồn khả dụng (BR-ban-hang-01-035). | "Sản phẩm {0} vượt quá số lượng tồn kho" | Hệ thống chặn, không tạo đơn. Giảm số lượng, nhập thêm kho, hoặc bật cấu hình cho bán âm. |
| 3.12 | Chỉ với đơn hoàn thành: tồn đang bị giữ chỗ tạm thời (60 giây) bởi các đơn hoàn thành khác đang chờ xử lý trừ kho — dù màn hình tồn kho vẫn còn số dương (BR-ban-hang-01-035). Hay gặp khi nhiều máy cùng bán một mặt hàng sắp hết. | "Sản phẩm {0} vượt quá số lượng tồn kho" | Hệ thống chặn, không tạo đơn. Đợi vài giây rồi tải lại tồn kho. |
| 3.13 | Giống 3.11 nhưng tính theo từng lô cụ thể. | "Sản phẩm [{0} - {1}]: Số lô [{2}] không đủ số lượng tồn kho" | Hệ thống chặn, không tạo đơn. Chọn lô khác hoặc giảm số lượng. |

*Tầng 4 — kiểm tra thuế và dòng đặc biệt*

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 4.1 | Đơn loại "hoá đơn bán hàng" mà thuế suất đơn lớn hơn 0 (BR-ban-hang-01-040); hoặc (dùng dịch vụ hoá đơn điện tử, không phải xăng dầu, mẫu hoá đơn đặc biệt) có dòng/topping/hàng khuyến mại thuế suất khác giá trị quy định. | "Thuế suất không hợp lệ" | Hệ thống chặn, không tạo đơn. Kiểm tra cấu hình loại hoá đơn và thuế của sản phẩm. |
| 4.2 | Cùng điều kiện mẫu hoá đơn đặc biệt ở trên mà có tiền thuế lớn hơn 0. | "Tiền thuế không hợp lệ" | Hệ thống chặn, không tạo đơn. Như trên. |
| 4.3 | Hoá đơn một thuế suất: topping hoặc hàng khuyến mại có thuế suất khác thuế suất của đơn (BR-ban-hang-01-041). | "Thuế suất sản phẩm khác thuế suất đơn hàng" | Hệ thống chặn, không tạo đơn. Sửa thuế suất của topping/hàng khuyến mại. |
| 4.4 | Dòng đặc biệt (ghi chú/chiết khấu/khuyến mại) sai tính chất hàng hoá. | "Tính chất hàng hóa không hợp lệ" | Hệ thống chặn, không tạo đơn. Lỗi dựng request của giao diện. |
| 4.5 | Không phải hoá đơn bán hàng mà có dòng ghi chú mang nội dung giảm thuế. | "Hóa đơn giá trị gia tăng không được phép có sản phẩm ghi chú" | Hệ thống chặn, không tạo đơn. Bỏ dòng ghi chú giảm thuế. |
| 4.6 | Bật giảm trừ thuế mà thiếu thuế suất giảm trừ, hoặc thiếu số tiền giảm trừ, hoặc thiếu dòng sản phẩm ghi chú giảm trừ (BR-ban-hang-01-042). | "Thuế suất giảm trừ không được để trống" · "Tiền giảm trừ không được để trống" · "Không tìm thấy sản phẩm giảm trừ" | Hệ thống chặn, không tạo đơn. Lỗi dựng request của giao diện. |
| 4.7 | Một dòng hàng có tiền thuế âm trong khi cửa hàng không dùng cơ chế "giảm trừ riêng". | "Sản phẩm {0} phải có tổng tiền thuế lớn hơn 0" | Hệ thống chặn, không tạo đơn. Kiểm tra giảm giá/thuế của dòng đó. |
| 4.8 | Có dòng chiết khấu/khuyến mại đặt tên tuỳ ý trong khi cấu hình "tên động" đang tắt. | "Cấu hình tên động giảm giá hóa đơn không hợp lệ" | Hệ thống chặn, không tạo đơn. Bật cấu hình tên động. |
| 4.9 | Đơn có tiền giảm giá lớn hơn 0 nhưng không có dòng chiết khấu tương ứng. | "Đơn hàng chưa có sản phẩm chiết khấu" | Hệ thống chặn, không tạo đơn. Lỗi dựng request của giao diện. |

*Tầng 5 — dựng dòng hàng, lưu đơn và sau khi lưu*

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 5.1 | Đơn gắn với phiếu đặt chỗ đã bị xoá. | "Phiếu đặt chỗ không tồn tại" | Hệ thống chặn, không tạo đơn. Bỏ liên kết đặt chỗ. |
| 5.2 | Một số IMEI/serial bị chọn hai lần trong cùng đơn, hoặc không thuộc sản phẩm/đã bán. | "Danh sách imei/serial không hợp lệ" · "Serial/IMEI không hợp lệ" | Hệ thống chặn, không tạo đơn. Chọn lại IMEI/serial. |
| 5.3 | Thành phần combo có số lượng lớn hơn tồn kho — tồn này là con số do giao diện gửi lên, không phải hệ thống tự tra lại (BR-ban-hang-01-037). | "Sản phẩm {0} vượt quá số lượng tồn kho" | Hệ thống chặn, không tạo đơn. Tải lại combo. |
| 5.4 | Không dựng được thông tin sản phẩm cho dòng hàng. | "Danh sách sản phẩm không hợp lệ" | Hệ thống chặn, không tạo đơn. Tải lại danh mục. |
| 5.5 | Mã phụ của sản phẩm trong danh mục dài hơn 50 ký tự. | "Mã sản phẩm 2 không được vượt quá 50 ký tự" | Hệ thống chặn, không tạo đơn. Sửa mã sản phẩm. |
| 5.6 | Không ghi được dữ liệu phụ của dòng hàng hoặc cấu hình phí dịch vụ (rất hiếm xảy ra). | "DISCOUNT_INVOICE_CONTENT_INVALID" (hiện nguyên mã lỗi) · "Thông cấu hình thuế suất đơn hàng không hợp lệ" | Hệ thống chặn, không tạo đơn. Chuyển Dev xử lý. |
| 5.7 | Lớp chặn trùng thứ hai (ở cơ sở dữ liệu, sau khi khoá tạm 60 giây đã hết hạn): khi lưu đơn mới, bản ghi chống trùng theo khoá chống trùng đã tồn tại — nghĩa là đã có đơn tạo thành công với cùng khoá này. | "Yêu cầu tạo đơn hàng bị trùng lặp" | Hệ thống chặn, không tạo đơn mới. Đơn đã được tạo rồi — kiểm tra danh sách đơn. |
| 5.8 | Đang bật xử lý bếp; sửa đơn để giảm/xoá món mà bếp đã trả món đó rồi. | "Không thể hủy món đã cung ứng" | Hệ thống chặn, không lưu. Không giảm món đã ra bếp. |
| 5.9 | Đơn tạo từ hoá đơn đầu vào của cơ quan thuế mà không tìm thấy hoá đơn gốc để gắn. | "Không tìm thấy hoá đơn" | Hệ thống chặn, không tạo đơn. Tải lại danh sách hoá đơn. |
| 5.10 | Mọi lỗi không phải lỗi nghiệp vụ, ở bất kỳ tầng nào (lỗi null, lỗi cơ sở dữ liệu, mất kết nối cache...) (BR-ban-hang-01-050). | "EXCEPTION_ERROR" (HTTP 417, không được dịch) | Hệ thống chặn, không tạo đơn. Tra log theo thời điểm/mã request, chuyển Dev. |

**Phụ lục — Ràng buộc trường của request (chi tiết tầng 0.1)**

Chạy trước mọi nghiệp vụ, ngay khi request vào hệ thống. Gặp các câu này gần như chắc chắn là lỗi giao diện dựng request sai, không phải do thao tác của thu ngân.

| Trường | Câu toast | Điều kiện |
| :---- | :---- | :---- |
| Id công ty | "Id công ty không được bỏ trống" | Để trống |
| Id khách hàng | "Id khách hàng không được để trống" | Để trống hoặc nhỏ hơn 1 |
| Ngày tạo đơn | "Ngày tạo không được để trống" | Để trống |
| Kiểu giao đơn | "Kiểu giao đơn không hợp lệ" | Để trống hoặc ngoài khoảng giá trị quy định (1–8) |
| Số lượng | "Số lượng phải lớn hơn 0" | Để trống hoặc nhỏ hơn 0 |
| Tổng tiền / thành tiền | "Tổng tiền không được để trống" · "Thành tiền phải lớn hơn hoặc bằng 0" | Để trống, hoặc vượt quá 21 số nguyên/6 số lẻ |
| Tổng tiền trước thuế | "Tổng tiền trước thuế không được bỏ trống" | Để trống |
| Thuế suất | "Thuế suất không được để trống" | Để trống |
| Trạng thái đơn | "Trạng thái đơn hàng không hợp lệ" | Để trống hoặc ngoài khoảng 0–1 |
| Diễn giải | "Diễn giải vượt quá độ dài cho phép" | Vượt quá 512 ký tự |
| Tên người mua | "Tên người mua không được vượt quá 100 ký tự" | Vượt quá 100 ký tự (giao diện cũng đã chặn trước) |
| Danh sách sản phẩm | "Danh sách sản phẩm không được bỏ trống" | Để trống |
| Thông tin từng dòng sản phẩm (id, tên, mã, đơn giá, tính chất, kho) | "Id sản phẩm không được để trống" · "Tên sản phẩm không được để trống" · "Mã sản phẩm không được để trống" · "Đơn giá không được để trống" · "Loại sản phẩm không được bỏ trống" · "Id Kho hàng trống" | Thiếu/trống một trong các trường trên |
| Số tiền thanh toán / số tiền thẻ | "Số tiền chỉ được phép tối đa 15 số nguyên và 6 số thập phân" | Vượt quá độ dài số quy định |
| Tên phương thức thanh toán mới | "Tên phương thức thanh toán không được vượt quá 50 ký tự" | Vượt quá 50 ký tự |

> Lưu ý: một nhóm kiểm tra khác (tiền âm, lệch thành tiền, thuế theo loại hoá đơn) hiện đang bị **tắt** trong hệ thống — không xuất hiện trong thực tế dù vẫn còn trong mã nguồn. Khi nghiệp vụ quyết định bật lại, cần bổ sung các dòng tương ứng vào bảng trên và vào mục 4.1.4.

#### 4.1.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-ban-hang-01-001 | Hai request cùng khoá chống trùng (uniqueKey), cùng công ty, chỉ được tạo ra một đơn; request thứ hai trong vòng 60 giây bị từ chối. Chỉ áp dụng khi tạo mới và có gửi khoá chống trùng. |
| BR-ban-hang-01-002 | Khi tạo đơn lỗi, khoá chống trùng và khoá nhật ký bơm xăng (nếu có) được giải phóng ngay để thao tác lại không phải chờ. |
| BR-ban-hang-01-003 | Khoá giữ chỗ tồn kho KHÔNG được giải phóng khi tạo đơn lỗi — tự hết hạn sau 60 giây; đây là lý do tạo đơn lỗi xong thử lại ngay đôi khi vẫn báo hết hàng. |
| BR-ban-hang-01-004 | Công ty bắt buộc phải có cấu hình tạo đơn mới được tạo đơn; thiếu cấu hình thì dừng ngay. |
| BR-ban-hang-01-005 | Đơn hoàn thành, khởi tạo từ máy tính tiền, có kết nối cơ quan thuế, mà công ty chưa khai mã máy tính tiền → hệ thống trả kết quả thất bại, không tạo đơn, và không hiển thị toast lỗi rõ ràng. |
| BR-ban-hang-01-006 | Phụ thu chỉ được cộng vào tổng tiền trước thuế khi phép tính (tiền trước thuế + phụ thu + thuế − giảm trừ) khớp đúng tổng tiền; nếu lệch thì giữ nguyên, coi như giao diện đã cộng sẵn. |
| BR-ban-hang-01-007 | Toàn bộ các kiểm tra hợp lệ của đơn chạy trong một bước chỉ đọc, chưa ghi gì xuống dữ liệu; hệ thống dừng ngay ở kiểm tra đầu tiên thất bại — không có kiểm tra nào chỉ cảnh báo rồi cho đi tiếp, và các lỗi phía sau không bao giờ được báo cùng lúc với lỗi trước đó. |
| BR-ban-hang-01-008 | Sửa đơn chỉ được phép khi đơn đang ở trạng thái "lưu tạm"; đơn đã hoàn thành không được sửa. |
| BR-ban-hang-01-009 | Sửa đơn giữ nguyên mã đơn cũ, không sinh mã mới. |
| BR-ban-hang-01-010 | Request tạo/sửa đơn bắt buộc phải có khoá chống trùng (uniqueKey) và khoá xác thực (fkey). |
| BR-ban-hang-01-011 | Request gửi từ ứng dụng Windows cũ bị chặn hoàn toàn, không được tạo đơn. |
| BR-ban-hang-01-012 | Tạo mới đơn bắt buộc phải có khối thanh toán. |
| BR-ban-hang-01-013 | Tổng số lượng sản phẩm trong đơn phải khác 0, trừ trường hợp "thay thế về 0". |
| BR-ban-hang-01-014 | Đơn ở trạng thái hoàn thành bắt buộc phải có phương thức thanh toán (và nguồn tiền, với loại hình ăn uống, trừ khi ghi nợ toàn bộ). |
| BR-ban-hang-01-015 | Ngày đơn không được ở tương lai; so sánh cả giờ lẫn ngày — giờ muộn hơn hiện tại nhưng vẫn trong hôm nay thì được chấp nhận. |
| BR-ban-hang-01-016 | Có mã số thuế người mua thì bắt buộc phải có địa chỉ. |
| BR-ban-hang-01-017 | Đơn phải có ít nhất tên khách hàng hoặc tên người mua. |
| BR-ban-hang-01-018 | Khách hàng của đơn phải tồn tại và đang hoạt động. |
| BR-ban-hang-01-019 | Khách lẻ (mã khách mặc định) không được gửi mã số thuế. |
| BR-ban-hang-01-020 | Hệ thống tự điền địa chỉ/mã số thuế từ hồ sơ khách hàng nếu đơn không gửi, không báo lỗi trong trường hợp này. |
| BR-ban-hang-01-021 | Có tiền voucher lớn hơn 0 thì cửa hàng phải bật cấu hình áp dụng voucher. |
| BR-ban-hang-01-022 | Sửa đơn từ ứng dụng di động mà đơn cũ có nhiều hơn 1 phòng/bàn thì bị chặn, chưa hỗ trợ trên mobile. |
| BR-ban-hang-01-023 | Hình thức bán tại chỗ (không phải lưu trú) bắt buộc phải chọn bàn. |
| BR-ban-hang-01-024 | Lưu trú (khách sạn/karaoke/bida/homestay): không được trùng phòng và trùng khung giờ nhận–trả, dù trong cùng đơn hay với đơn chưa hoàn thành khác. |
| BR-ban-hang-01-025 | Khách lẻ không được trả bằng thẻ thành viên; khách phải có thẻ (có số dư) mới được trả bằng thẻ; số dư thẻ phải đủ cho số tiền trả bằng thẻ. |
| BR-ban-hang-01-026 | Khách lẻ không được trả bằng điểm. |
| BR-ban-hang-01-027 | Mẫu số hoá đơn áp dụng cho đơn phải còn hiệu lực. |
| BR-ban-hang-01-028 | Mã cơ quan thuế: bỏ qua kiểm tra với nhà cung cấp VTE và Mobifone; còn lại phải không trùng với mã đã dùng trong 5 phút gần đây, và hai chữ số năm trong mã phải khớp năm hiện tại. |
| BR-ban-hang-01-029 | Gộp đơn: phải chọn từ 2 đơn trở lên; các đơn được gộp phải đang ở trạng thái "lưu tạm"; không được gộp đơn đã gộp từ trước. |
| BR-ban-hang-01-030 | Sản phẩm bán kèm (topping) phải được khai đúng là topping và phải gắn đúng với món cha trong cùng đơn. |
| BR-ban-hang-01-031 | Đơn vị tính gửi lên phải khớp đúng đơn vị đã khai cho sản phẩm (cả mã lẫn tên). |
| BR-ban-hang-01-032 | Voucher áp dụng cho đơn phải thuộc đúng công ty và đúng khách hàng, mã voucher phải khớp dữ liệu hệ thống; khi tạo mới, voucher còn phải đang chạy, chưa hết hạn, khách thuộc đối tượng áp dụng, và trong khung giờ áp dụng. |
| BR-ban-hang-01-033 | Bảng giá áp dụng cho đơn phải tồn tại, đang bật, và còn trong thời gian hiệu lực. |
| BR-ban-hang-01-034 | Sản phẩm có theo dõi lô bắt buộc phải chọn lô khi bán; lô đã chọn phải thuộc đúng kho đang bán. |
| BR-ban-hang-01-035 | Không được bán vượt tồn kho nếu sản phẩm có theo dõi tồn và cửa hàng không cho phép bán âm; số lượng cần so sánh = số lượng đơn này cộng số lượng đang chờ xử lý ở phiếu kho cộng số lượng đang được đơn khác giữ chỗ tạm (60 giây). |
| BR-ban-hang-01-036 | Đơn thay thế: tồn khả dụng được cộng thêm số lượng của đơn gốc (coi như hàng đó chưa thực sự xuất kho) khi so sánh tồn. |
| BR-ban-hang-01-037 | Combo chỉ kiểm tồn kho theo từng sản phẩm thành phần, không kiểm tồn món combo cha. |
| BR-ban-hang-01-038 | Liệu trình hiện không được đưa vào kiểm tồn kho khi tạo đơn — cần nghiệp vụ xác nhận đây có phải chủ ý hay không (xem Open questions). |
| BR-ban-hang-01-039 | Nguyên vật liệu chỉ được tách ra để kiểm tồn khi đồng thời: cửa hàng bật cấu hình nguyên vật liệu, món bán có khai định mức, và món bán có khai là "thành phẩm định mức" kèm request gửi danh sách nguyên vật liệu; khi đó chỉ kiểm nguyên vật liệu, không kiểm thành phẩm. |
| BR-ban-hang-01-040 | Hoá đơn loại "bán hàng" không được mang thuế suất lớn hơn 0. |
| BR-ban-hang-01-041 | Hoá đơn một thuế suất: topping và hàng khuyến mại phải có thuế suất giống thuế suất của đơn. |
| BR-ban-hang-01-042 | Đơn có bật giảm trừ thuế thì bắt buộc phải có thuế suất giảm trừ, số tiền giảm trừ, và ít nhất một dòng sản phẩm ghi chú giảm trừ tương ứng. |
| BR-ban-hang-01-043 | Công nợ khách hàng chỉ được ghi nhận khi đơn đã hoàn thành và còn nợ; đơn chưa hoàn thành không bao giờ sinh công nợ; công nợ chỉ cộng khi tạo mới, không cộng lại khi sửa đơn. |
| BR-ban-hang-01-044 | Đơn thay thế giữ nguyên nhân viên bán hàng của đơn gốc, thay vì gán theo người đang thao tác tạo đơn thay thế. |
| BR-ban-hang-01-045 | Khách lẻ không được tính hạng thẻ thành viên dù đơn có phát sinh thanh toán bằng thẻ. |
| BR-ban-hang-01-046 | Đơn được ghi xuống cơ sở dữ liệu đúng một lần, trong một giao dịch duy nhất — vào trọn hoặc không vào gì. |
| BR-ban-hang-01-047 | Tác vụ hoàn thành đơn (trừ kho, sinh chứng từ, phát hành hoá đơn điện tử) chỉ chạy khi đơn đã ở trạng thái hoàn thành và đủ điều kiện giao hàng; chạy nền, không bắt người dùng chờ. |
| BR-ban-hang-01-048 | Toàn hệ thống chỉ rẽ theo đúng hai nhánh xử lý lưu đơn: xăng dầu, và toàn bộ các loại hình còn lại dùng chung một nhánh xử lý. |
| BR-ban-hang-01-049 | Toast lỗi hiển thị bằng cách dịch mã lỗi sang câu tiếng Việt theo ngôn ngữ của request (mặc định tiếng Việt, lùi về tiếng Anh nếu không có); nếu mã lỗi chưa có bản dịch thì hiển thị nguyên mã lỗi thô lên màn hình. |
| BR-ban-hang-01-050 | Mọi lỗi không phải lỗi nghiệp vụ (ví dụ lỗi hệ thống, mất kết nối) đều trả về toast cố định "EXCEPTION_ERROR", không được dịch. |

#### 4.1.4. Danh mục đầy đủ Toast/Popup — FR-01

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi (chặn lưu đơn) | Request thiếu/sai định dạng một trường bắt buộc (xem STT 15–28) | "{câu lỗi của trường sai đầu tiên}" | Chặn, không vào xử lý nghiệp vụ |
| 2 | Lỗi (chặn lưu đơn) | Số chữ số thập phân vượt cấu hình làm tròn | "Dữ liệu gửi lên không hợp lệ ({0} - {1})" | Chặn, không tạo đơn |
| 3 | Lỗi (chặn lưu đơn) | Không đọc được cấu hình tạo đơn của công ty | "CONFIG_CREATE_BILL_NULL" (mã thô) | Chặn, không tạo đơn |
| 4 | Lỗi (chặn, không hiển thị toast) | Máy tính tiền kết nối CQT chưa khai mã máy, đơn hoàn thành | *(không có toast — chỉ nhả nút)* | Chặn, không tạo đơn, không báo rõ cho người dùng |
| 5 | Lỗi (chặn lưu đơn) | Trùng khoá chống trùng (bấm 2 lần / mạng chậm) | "Yêu cầu tạo đơn hàng bị trùng lặp" | Chặn request thứ hai |
| 6 | Lỗi (chặn lưu đơn) | Thiếu một phần thông tin kết nối hoá đơn điện tử | "Thông tin kết nối Hóa đơn điện tử chưa đầy đủ ({0}). Vui lòng kiểm tra lại cấu hình." | Chặn, không tạo đơn |
| 7 | Lỗi (chặn lưu đơn) | Thiếu thông tin hoá đơn (mẫu số/ký hiệu) | "Vui lòng hoàn thiện cấu hình thông tin hóa đơn ({0}) trước khi thực hiện thanh toán." | Chặn, không tạo đơn |
| 8 | Lỗi (chặn lưu đơn) | Thiếu thông tin khách hàng bắt buộc (hàng có thông tin xe) | "Thông tin {0} của khách hàng không được để trống" | Chặn, không tạo đơn |
| 9 | Lỗi (chặn lưu đơn) | Nhật ký bơm xăng đã gắn đơn khác | "Nhật ký này đã được tạo đơn." | Chặn, không tạo đơn |
| 10 | Lỗi (chặn lưu đơn) | Nhật ký bơm xăng đang bị giữ khoá | "Nhật ký đang được tạo đơn, vui lòng thử lại sau" | Chặn, không tạo đơn |
| 11 | Lỗi (chặn lưu đơn) | Sửa đơn: id không tồn tại | "Không tìm thấy đơn hàng" | Chặn, không lưu |
| 12 | Lỗi (chặn lưu đơn) | Đơn không ở trạng thái lưu tạm / bàn đã bị xoá | "Đơn hàng không được phép cập nhập" | Chặn, không lưu |
| 13 | Lỗi (chặn lưu đơn) | Khách hàng của đơn đã bị xoá/ngừng hoạt động | "Không thể sửa đơn nếu khách hàng hoặc sản phẩm đã xóa" | Chặn, không lưu |
| 14 | Lỗi (chặn lưu đơn) | Đơn cũ có sản phẩm đã bị xoá khỏi danh mục | "Không thể sửa đơn hàng có sản phẩm đã xóa" | Chặn, không lưu |
| 15 | Lỗi (chặn lưu đơn) | Thiếu khoá chống trùng/xác thực | "MISSING_UNIQUE_KEY" (mã thô) | Chặn, không tạo đơn |
| 16 | Lỗi (chặn lưu đơn) | Request từ app Windows cũ | "REQUEST_WINDOW_NOT_ALLOW" (mã thô) | Chặn hoàn toàn |
| 17 | Lỗi (chặn lưu đơn) | Tạo mới mà không gửi khối thanh toán | "Danh sách thanh toán rỗng" | Chặn, không tạo đơn |
| 18 | Lỗi (chặn lưu đơn) | Tổng số lượng sản phẩm = 0 | "Số lượng phải lớn hơn 0" | Chặn, không tạo đơn |
| 19 | Lỗi (chặn lưu đơn) | Đơn hoàn thành thiếu phương thức/nguồn tiền thanh toán | "Phương thức thanh toán không hợp lệ hoặc để trống" | Chặn, không tạo đơn |
| 20 | Lỗi (chặn lưu đơn) | Ngày đơn ở ngày tương lai | "Thời gian không hợp lệ" | Chặn, không tạo đơn |
| 21 | Lỗi (chặn lưu đơn) | Có mã số thuế người mua mà thiếu địa chỉ | "Địa chỉ không để trống với KH/NCC có mã số thuế" | Chặn, không tạo đơn |
| 22 | Lỗi (chặn lưu đơn) | Tính chất hàng hoá sai miền giá trị | "Tính chất hàng hóa không hợp lệ" | Chặn, không tạo đơn |
| 23 | Lỗi (chặn lưu đơn) | Trống cả tên khách lẫn tên người mua | "Tên khách hàng không được để trống" | Chặn, không tạo đơn |
| 24 | Lỗi (chặn lưu đơn) | Không tìm thấy khách theo id | "Id khách hàng không hợp lệ" | Chặn, không tạo đơn |
| 25 | Lỗi (chặn lưu đơn) | Khách lẻ mà nhập mã số thuế | "Thông tin khách lẻ không hợp lệ" | Chặn, không tạo đơn |
| 26 | Lỗi (chặn lưu đơn) | Có tiền voucher mà chưa bật cấu hình áp dụng | "Cấu hình hệ thống không cho phép sử dụng voucher" | Chặn, không tạo đơn |
| 27 | Lỗi (chặn lưu đơn) | Sửa từ mobile đơn có >1 phòng/bàn | "Chức năng này hiện đang được phát triển trên mobile. Vui lòng thực hiện trên web." | Chặn, không lưu |
| 28 | Lỗi (chặn lưu đơn) | Bán tại chỗ (không lưu trú) chưa chọn bàn | "Tên bàn không để trống" | Chặn, không tạo đơn |
| 29 | Lỗi (chặn lưu đơn) | Lưu trú: trùng phòng/giờ trong cùng đơn | "Phòng {0} đang được sử dụng. Vui lòng chọn phòng khác." | Chặn, không tạo đơn |
| 30 | Lỗi (chặn lưu đơn) | Lưu trú: phòng đang dùng ở đơn khác, trùng giờ | "Phòng {0} đã được sử dụng. Vui lòng chọn phòng khác." | Chặn, không tạo đơn |
| 31 | Lỗi (chặn lưu đơn) | Khách lẻ trả bằng thẻ | "Thanh toán qua thẻ không áp dụng cho Khách hàng mặc định" | Chặn, không tạo đơn |
| 32 | Lỗi (chặn lưu đơn) | Khách chưa có ví thẻ | "Khách hàng chưa có thẻ" | Chặn, không tạo đơn |
| 33 | Lỗi (chặn lưu đơn) | Số dư thẻ không đủ | "Số dư trong thẻ không đủ" | Chặn, không tạo đơn |
| 34 | Lỗi (chặn lưu đơn) | Khách lẻ trả bằng điểm | "Thanh toán bằng điểm không áp dụng cho Khách hàng mặc định" | Chặn, không tạo đơn |
| 35 | Lỗi (chặn lưu đơn) | Không tìm thấy ký hiệu hoá đơn (HTTP 500) | "Không tìm thấy ký hiệu hóa đơn" | Chặn, không tạo đơn |
| 36 | Lỗi (chặn lưu đơn) | Dải số ký hiệu cũ hết hạn, chưa có ký hiệu năm mới (HTTP 500) | "Dải số đã hết hạn. Bạn vui lòng cập nhật Cấu hình hóa đơn điện tử" | Chặn, không tạo đơn |
| 37 | Lỗi (chặn lưu đơn) | Trùng khoá chống trùng hoặc mã CQT dùng lại trong 5 phút | "Mã cơ quan thuế đã tồn tại" | Chặn, không tạo đơn |
| 38 | Lỗi (chặn lưu đơn) | Năm trong mã CQT không khớp năm hiện tại (câu toast sai chính tả) | "Mã cơ quan **thế** không tồn tại" | Chặn, không tạo đơn |
| 39 | Lỗi (chặn lưu đơn) | Gộp đơn chỉ chọn 1 đơn | "Dữ liệu gửi lên không hợp lệ" | Chặn, không tạo đơn |
| 40 | Lỗi (chặn lưu đơn) | Đơn trong danh sách gộp đã gộp trước đó | "Đơn hàng {0} đã được gộp, hiện không thể thay đổi" | Chặn, không tạo đơn |
| 41 | Lỗi (chặn lưu đơn) | Đơn trong danh sách gộp không còn ở trạng thái lưu tạm | "Trạng thái đơn hàng không hợp lệ" | Chặn, không tạo đơn |
| 42 | Lỗi (chặn lưu đơn) | Thiếu/sai thông tin xe trên dòng hàng | "Số khung không được để trống" (và nhóm câu tương tự) | Chặn, không tạo đơn |
| 43 | Lỗi (chặn lưu đơn) | Topping khai sai / sai món cha | "Danh sách sản phẩm bán kèm không hợp lệ" | Chặn, không tạo đơn |
| 44 | Lỗi (chặn lưu đơn) | Chưa chọn topping bắt buộc (câu dịch thiếu tên sản phẩm) | "Sản phẩm  bắt buộc phải bán cùng sản phẩm bán kèm. Vui lòng kiểm tra lại" | Chặn, không tạo đơn |
| 45 | Lỗi (chặn lưu đơn) | Đơn vị tính không khớp sản phẩm | "Danh sách đơn vị không hợp lệ" | Chặn, không tạo đơn |
| 46 | Lỗi (chặn lưu đơn) | Voucher không khả dụng (chưa chạy/hết giờ/sai đối tượng) | "Voucher {0} không còn khả dụng" | Chặn, không tạo đơn |
| 47 | Lỗi (chặn lưu đơn) | Voucher hết hạn | "Voucher {0} đã hết hạn" | Chặn, không tạo đơn |
| 48 | Lỗi (chặn lưu đơn) | Bảng giá không tồn tại/hết hiệu lực | "Bảng giá không tồn tại" | Chặn, không tạo đơn |
| 49 | Lỗi (chặn lưu đơn) | Kiểm tra song song quá thời gian cho phép hoặc lỗi bất thường | "Lỗi hệ thống" (HTTP 500) | Chặn, không tạo đơn |
| 50 | Lỗi (chặn lưu đơn) | Sản phẩm/kho không tìm thấy hoặc combo thiếu thành phần | "Danh sách sản phẩm không hợp lệ" | Chặn, không tạo đơn |
| 51 | Lỗi (chặn lưu đơn) | Sản phẩm theo dõi lô chưa chọn lô, hoặc lô không thuộc kho | "Vui lòng bổ sung lô hàng cho sản phẩm {0}" | Chặn, không tạo đơn |
| 52 | Lỗi (chặn lưu đơn) | Vượt tồn kho (theo đơn vị quy đổi, chưa tính giữ chỗ) | "Sản phẩm {0} vượt quá số lượng tồn kho" | Chặn, không tạo đơn |
| 53 | Lỗi (chặn lưu đơn) | Vượt tồn kho do bị giữ chỗ tạm bởi đơn khác | "Sản phẩm {0} vượt quá số lượng tồn kho" | Chặn, không tạo đơn |
| 54 | Lỗi (chặn lưu đơn) | Vượt tồn kho tính theo lô | "Sản phẩm [{0} - {1}]: Số lô [{2}] không đủ số lượng tồn kho" | Chặn, không tạo đơn |
| 55 | Lỗi (chặn lưu đơn) | Hoá đơn bán hàng mang thuế suất > 0 (hoặc mẫu đặc biệt sai thuế suất) | "Thuế suất không hợp lệ" | Chặn, không tạo đơn |
| 56 | Lỗi (chặn lưu đơn) | Mẫu hoá đơn đặc biệt có tiền thuế > 0 | "Tiền thuế không hợp lệ" | Chặn, không tạo đơn |
| 57 | Lỗi (chặn lưu đơn) | Hoá đơn một thuế suất, topping/KM lệch thuế suất đơn | "Thuế suất sản phẩm khác thuế suất đơn hàng" | Chặn, không tạo đơn |
| 58 | Lỗi (chặn lưu đơn) | Dòng đặc biệt sai tính chất hàng hoá | "Tính chất hàng hóa không hợp lệ" | Chặn, không tạo đơn |
| 59 | Lỗi (chặn lưu đơn) | Không phải HĐ bán hàng mà có dòng ghi chú giảm thuế | "Hóa đơn giá trị gia tăng không được phép có sản phẩm ghi chú" | Chặn, không tạo đơn |
| 60 | Lỗi (chặn lưu đơn) | Giảm trừ thuế thiếu thuế suất/tiền/dòng ghi chú | "Thuế suất giảm trừ không được để trống" · "Tiền giảm trừ không được để trống" · "Không tìm thấy sản phẩm giảm trừ" | Chặn, không tạo đơn |
| 61 | Lỗi (chặn lưu đơn) | Dòng hàng có tiền thuế âm, không dùng giảm trừ riêng | "Sản phẩm {0} phải có tổng tiền thuế lớn hơn 0" | Chặn, không tạo đơn |
| 62 | Lỗi (chặn lưu đơn) | Đặt tên tuỳ ý khi cấu hình tên động đang tắt | "Cấu hình tên động giảm giá hóa đơn không hợp lệ" | Chặn, không tạo đơn |
| 63 | Lỗi (chặn lưu đơn) | Có giảm giá nhưng thiếu dòng chiết khấu | "Đơn hàng chưa có sản phẩm chiết khấu" | Chặn, không tạo đơn |
| 64 | Lỗi (chặn lưu đơn) | Phiếu đặt chỗ gắn với đơn đã bị xoá | "Phiếu đặt chỗ không tồn tại" | Chặn, không tạo đơn |
| 65 | Lỗi (chặn lưu đơn) | IMEI/serial trùng hoặc không hợp lệ | "Danh sách imei/serial không hợp lệ" · "Serial/IMEI không hợp lệ" | Chặn, không tạo đơn |
| 66 | Lỗi (chặn lưu đơn) | Thành phần combo vượt tồn (theo số liệu giao diện gửi) | "Sản phẩm {0} vượt quá số lượng tồn kho" | Chặn, không tạo đơn |
| 67 | Lỗi (chặn lưu đơn) | Không dựng được thông tin sản phẩm cho dòng hàng | "Danh sách sản phẩm không hợp lệ" | Chặn, không tạo đơn |
| 68 | Lỗi (chặn lưu đơn) | Mã phụ sản phẩm quá dài | "Mã sản phẩm 2 không được vượt quá 50 ký tự" | Chặn, không tạo đơn |
| 69 | Lỗi (chặn lưu đơn) | Lỗi ghi dữ liệu phụ/cấu hình phí dịch vụ (hiếm) | "DISCOUNT_INVOICE_CONTENT_INVALID" (mã thô) · "Thông cấu hình thuế suất đơn hàng không hợp lệ" | Chặn, không tạo đơn |
| 70 | Lỗi (chặn lưu đơn) | Bản ghi chống trùng ở DB đã tồn tại (lớp chặn trùng thứ hai) | "Yêu cầu tạo đơn hàng bị trùng lặp" | Chặn, không tạo đơn mới |
| 71 | Lỗi (chặn lưu đơn) | Bếp đã trả món, sửa đơn giảm/xoá món đó | "Không thể hủy món đã cung ứng" | Chặn, không lưu |
| 72 | Lỗi (chặn lưu đơn) | Không tìm thấy hoá đơn gốc để gắn | "Không tìm thấy hoá đơn" | Chặn, không tạo đơn |
| 73 | Lỗi (chặn lưu đơn) | Lỗi không phải lỗi nghiệp vụ (bất kỳ tầng nào) | "EXCEPTION_ERROR" (HTTP 417) | Chặn, không tạo đơn; chuyển Dev tra log |
| 74 | Lỗi (chặn lưu đơn, ràng buộc trường) | Id công ty để trống | "Id công ty không được bỏ trống" | Chặn trước khi vào nghiệp vụ |
| 75 | Lỗi (chặn lưu đơn, ràng buộc trường) | Id khách hàng để trống/< 1 | "Id khách hàng không được để trống" | Chặn trước khi vào nghiệp vụ |
| 76 | Lỗi (chặn lưu đơn, ràng buộc trường) | Ngày tạo đơn để trống | "Ngày tạo không được để trống" | Chặn trước khi vào nghiệp vụ |
| 77 | Lỗi (chặn lưu đơn, ràng buộc trường) | Kiểu giao đơn để trống hoặc ngoài 1–8 | "Kiểu giao đơn không hợp lệ" | Chặn trước khi vào nghiệp vụ |
| 78 | Lỗi (chặn lưu đơn, ràng buộc trường) | Số lượng để trống/âm | "Số lượng phải lớn hơn 0" | Chặn trước khi vào nghiệp vụ |
| 79 | Lỗi (chặn lưu đơn, ràng buộc trường) | Tổng tiền/thành tiền sai định dạng | "Tổng tiền không được để trống" · "Thành tiền phải lớn hơn hoặc bằng 0" | Chặn trước khi vào nghiệp vụ |
| 80 | Lỗi (chặn lưu đơn, ràng buộc trường) | Tổng tiền trước thuế để trống | "Tổng tiền trước thuế không được bỏ trống" | Chặn trước khi vào nghiệp vụ |
| 81 | Lỗi (chặn lưu đơn, ràng buộc trường) | Thuế suất để trống | "Thuế suất không được để trống" | Chặn trước khi vào nghiệp vụ |
| 82 | Lỗi (chặn lưu đơn, ràng buộc trường) | Trạng thái đơn để trống/ngoài 0–1 | "Trạng thái đơn hàng không hợp lệ" | Chặn trước khi vào nghiệp vụ |
| 83 | Lỗi (chặn lưu đơn, ràng buộc trường) | Diễn giải quá 512 ký tự | "Diễn giải vượt quá độ dài cho phép" | Chặn trước khi vào nghiệp vụ |
| 84 | Lỗi (chặn lưu đơn, ràng buộc trường) | Tên người mua quá 100 ký tự | "Tên người mua không được vượt quá 100 ký tự" | Chặn trước khi vào nghiệp vụ |
| 85 | Lỗi (chặn lưu đơn, ràng buộc trường) | Danh sách sản phẩm để trống | "Danh sách sản phẩm không được bỏ trống" | Chặn trước khi vào nghiệp vụ |
| 86 | Lỗi (chặn lưu đơn, ràng buộc trường) | Thiếu id/tên/mã/đơn giá/loại/kho của dòng sản phẩm | "Id sản phẩm không được để trống" · "Tên sản phẩm không được để trống" · "Mã sản phẩm không được để trống" · "Đơn giá không được để trống" · "Loại sản phẩm không được bỏ trống" · "Id Kho hàng trống" | Chặn trước khi vào nghiệp vụ |
| 87 | Lỗi (chặn lưu đơn, ràng buộc trường) | Số tiền thanh toán/thẻ vượt độ dài số | "Số tiền chỉ được phép tối đa 15 số nguyên và 6 số thập phân" | Chặn trước khi vào nghiệp vụ |
| 88 | Lỗi (chặn lưu đơn, ràng buộc trường) | Tên phương thức thanh toán mới quá 50 ký tự | "Tên phương thức thanh toán không được vượt quá 50 ký tự" | Chặn trước khi vào nghiệp vụ |

### 4.2. FR-02 – Tạo đơn hàng theo loại hình kinh doanh đặc thù

#### 4.2.1. Màn hình chức năng

Màn hình bán hàng dùng chung một khung giao diện (CORE) cho mọi loại hình, nhưng tuỳ loại hình/cấu hình cửa hàng mà có thêm các khối thao tác riêng. Chưa có Figma cho FR-02, dưới đây chỉ liệt khung theo dữ liệu nghiệp vụ đã xác nhận trong nguồn, phần suy luận về cách bố trí trên màn hình được gắn [ASSUMPTION]:

- **Xăng dầu**: màn hình tạo đơn từ nhật ký bơm của trụ bơm, không phải nhập tay như các ngành khác. [ASSUMPTION] Có khối hiển thị cột bơm/số lượt/giờ bơm khi cấu hình hiện cột-lượt-giờ được bật.
- **Lưu trú** (khách sạn, karaoke, bida, homestay): [ASSUMPTION] khối chọn phòng + khung giờ nhận/trả, có gắn phiếu đặt phòng nếu đơn đi từ phiếu đặt.
- **Ăn uống**: [ASSUMPTION] khối chọn bàn (khi bán tại chỗ), khối gọi món/bán kèm (topping, combo), có thao tác gộp bàn/tách đơn.
- **Nhà thuốc**: màn hình bán hàng thường, có thêm chỗ nhập/gắn mã đơn thuốc khi bán thuốc kê đơn.
- **Vận tải và xe** (taxi, cửa hàng xe): [ASSUMPTION] khối nhập biển số, điểm đón, điểm đến (taxi) hoặc số khung, số máy (cửa hàng xe).
- **Spa và thẩm mỹ** (spa, tiệm tóc, phòng khám, phòng gym): [ASSUMPTION] khối chọn gói liệu trình nhiều buổi khi món được khai là liệu trình.
- **Vàng bạc**: màn hình tạo đơn giống CORE hoàn toàn; phần khác biệt (dòng "Tiền công") chỉ xuất hiện trên hoá đơn, không xuất hiện trên màn hình tạo đơn.
- **Bán vé / Bán lẻ-Khác**: màn hình bán hàng giống hệt CORE, không có khối riêng.

#### 4.2.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Áp dụng thêm quy tắc/luồng riêng theo loại hình kinh doanh, bên trên luồng CORE chung (FR-01) |
| Điều kiện kích hoạt | Cửa hàng được cấu hình loại hình tương ứng, hoặc dữ liệu/cấu hình cửa hàng bật đúng năng lực tương ứng (một số nhánh không phụ thuộc loại hình mà phụ thuộc cấu hình/dữ liệu gửi lên) |

**Alternative flow – Luồng rẽ nhánh theo loại hình** (không lặp lại luồng CORE — chỉ ghi phần khác/thêm so với CORE; bước được gắn theo 8 bước xương sống: B1 Chặn trùng, B2 Chuẩn hoá, B3 Kiểm tra, B4 Dựng đơn, B5 Lưu đơn, B6 Dữ liệu liên quan, B7 Sau khi lưu, B8 Bàn giao)

| Bước | Điều kiện (loại hình) | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Loại hình = Xăng dầu, đơn tạo từ log bơm | Khoá log bơm của trụ bơm trước khi thực hiện bất kỳ bước kiểm tra nào (BR-ban-hang-02-003); nếu log đã gắn vào một đơn khác, dừng ngay và không tạo đơn (xem mục 4.2.4) (BR-ban-hang-02-002) |
| 2a | Loại hình = Xăng dầu, dùng dịch vụ hoá đơn EasyInvoice | Không tự sinh mã cơ quan thuế cho đơn (khác với loại hình thường) (BR-ban-hang-02-006) |
| 4a | Loại hình = Xăng dầu, cấu hình hiện cột/lượt/giờ được bật | Ghi thêm cột bơm, số lượt, giờ bơm vào đơn để in lên hoá đơn (BR-ban-hang-02-007); khi sửa đơn: giờ và số lượt giữ nguyên theo lần bơm gốc, cột bơm luôn được ghi đè theo giá trị mới (BR-ban-hang-02-008) [ASSUMPTION — cần xác nhận đây có phải chủ ý] |
| 5a | Loại hình = Xăng dầu | Lưu đơn theo nhánh riêng: không so sánh với đơn cũ, không sinh phiếu báo bếp (BR-ban-hang-02-009) |
| 7a | Loại hình = Xăng dầu, đơn tạo từ log bơm | Sau khi lưu đơn thành công, ghi ngược mã đơn về log bơm để log và đơn khớp nhau (BR-ban-hang-02-010); nếu tạo đơn lỗi thì nhả khoá log để lần bơm sau vẫn tạo được đơn (BR-ban-hang-02-003) |
| 8a | Loại hình = Xăng dầu, dịch vụ hoá đơn cho phép phát hành theo lô | Gom và phát hành hoá đơn theo lô (theo thời gian chờ hoặc theo số lượng đủ lô, tuỳ điều kiện nào tới trước) thay vì phát hành từng hoá đơn một như loại hình thường (BR-ban-hang-02-011) |
| 2b | Loại hình = Lưu trú (khách sạn/karaoke/bida/homestay) (BR-ban-hang-02-012), thao tác từ điện thoại | Tự động đẩy giờ nhận/trả và thông tin phòng từ cấp đơn xuống dòng hàng đầu tiên (BR-ban-hang-02-013) |
| 3b | Loại hình = Lưu trú | Kiểm tra chống trùng phòng: một phòng không được trùng khung giờ thuê với dòng phòng khác trong cùng đơn (BR-ban-hang-02-015), hoặc với đơn khác đang mở (BR-ban-hang-02-016); nếu trùng thì dừng và báo trùng phòng (xem mục 4.2.4) |
| 4b | Loại hình = Lưu trú, đơn có phiếu đặt phòng | Gắn phiếu đặt phòng vào đơn; chỉ kiểm tra đè phiếu đặt khi đơn không đi từ phiếu đặt và là đơn mới |
| 6b | Loại hình = Lưu trú | Lưu phòng theo từng dòng hàng (một đơn có thể nhiều phòng) vào danh sách phòng đang sử dụng; chỉ ghi khi đơn chưa hoàn thành và phòng chưa trả (BR-ban-hang-02-021) |
| 3c | Loại hình = Ăn uống, đơn bán tại chỗ | Bắt buộc chọn bàn trước khi tạo đơn (bán mang về/giao hàng không bắt buộc) (BR-ban-hang-02-024) |
| 3d | Loại hình = Ăn uống, cấu hình dùng nguyên vật liệu được bật | Kiểm tồn kho theo nguyên vật liệu cấu thành món, thay vì theo món bán (BR-ban-hang-02-030) |
| 4c | Loại hình = Ăn uống | Món bán kèm (topping)/combo được gắn đúng vào món cha sau khi đơn đã lưu (BR-ban-hang-02-029) |
| 4d | Loại hình = Ăn uống, có sản phẩm ghi chú giảm trừ thuế | Tự động cập nhật số nghị quyết mới nhất cho sản phẩm ghi chú theo cấu hình; không đọc được cấu hình thì giữ tên cũ, không chặn việc tạo đơn (BR-ban-hang-02-031) |
| 6c | Loại hình = Ăn uống, thao tác gộp bàn hoặc tách đơn | Không báo bếp lại (tránh bếp làm món hai lần) (BR-ban-hang-02-026) |
| 7b | Loại hình = Ăn uống, cấu hình hiển thị bật báo bếp (BR-ban-hang-02-025) | Tạo mới: sinh phiếu báo bếp cho toàn đơn. Sửa đơn: chỉ báo bếp phần chênh lệch (món thêm hoặc bớt), không báo lại cả đơn (BR-ban-hang-02-027). Sản phẩm mặc định (chiết khấu, ghi chú, phụ thu, phí dịch vụ) và dòng phòng khách sạn không bao giờ báo bếp (BR-ban-hang-02-028) |
| 7c | Loại hình = Nhà thuốc (BR-ban-hang-02-032), đơn mang mã đơn thuốc (BR-ban-hang-02-033), đơn đã hoàn thành (BR-ban-hang-02-034) | Gắn đơn thuốc vào đơn hàng (đẩy sang hệ thống dược); đơn lưu tạm (chưa hoàn thành) chưa kích hoạt việc này dù đã có mã đơn thuốc |
| 3e | Loại hình = Vận tải và xe (taxi) | Có chỗ kiểm tra riêng dành cho taxi nhưng hiện không thực hiện hành động gì (BR-ban-hang-02-036) [ASSUMPTION — cần nghiệp vụ xác nhận bổ sung luật hay bỏ] |
| 4e | Loại hình = Vận tải và xe, dữ liệu dòng hàng có biển số/điểm đón/điểm đến | Ghi biển số, điểm đón, điểm đến vào dòng hàng (không phụ thuộc loại hình, chỉ phụ thuộc dữ liệu gửi lên) (BR-ban-hang-02-037); biển số ở cấp đơn cũng được lưu để in hoá đơn (BR-ban-hang-02-038) |
| 4f | Loại hình = Vận tải và xe (cửa hàng xe), dòng hàng được đánh dấu tính chất "loại hình vận chuyển" | Ghi số khung, số máy vào dòng hàng; thiếu đánh dấu này thì dữ liệu số khung/số máy bị bỏ qua không báo lỗi (BR-ban-hang-02-039) |
| 4g | Loại hình = Spa và thẩm mỹ (spa/tiệm tóc/phòng khám/phòng gym) (BR-ban-hang-02-041), dòng hàng khai là gói liệu trình | Sinh các dòng con cho từng buổi liệu trình, kèm hạn sử dụng tính từ ngày mua (BR-ban-hang-02-042); không tìm được dòng cha khớp thì bỏ qua toàn bộ dòng con của gói đó, không báo lỗi, đơn vẫn lưu thành công (BR-ban-hang-02-044); khi tạo đơn thay thế, các buổi liệu trình phải được sinh mới (không giữ ID cũ) (BR-ban-hang-02-045) |
| Ngoài 8 bước | Loại hình = Vàng bạc, cấu hình tính tiền công được bật (BR-ban-hang-02-046) | Ở khâu dựng hoá đơn (sau khi đơn hoàn thành) (BR-ban-hang-02-051): tính tiền công từng món theo công thức khai báo (BR-ban-hang-02-047), cộng dồn thành một dòng "Tiền công" riêng trên hoá đơn (không xuất hiện trên đơn hàng); chỉ thêm dòng này khi tổng tiền công khác 0 (BR-ban-hang-02-049) |
| — | Loại hình = Bán vé, Bán lẻ/Khác | Không cộng thêm luồng riêng nào — chạy đúng xương sống CORE (BR-ban-hang-02-052). Riêng Cửa hàng xe (thuộc nhóm Bán lẻ/Khác) có thể ghi số khung/số máy nếu bật cấu hình đặc biệt (xem dòng 4f) (BR-ban-hang-02-053) |

**Exception flow – Luồng lỗi riêng theo loại hình**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1a | Xăng dầu: log bơm đã gắn vào một đơn khác (đơn tạo mới từ log, không phải sửa đơn (BR-ban-hang-02-004), không phải đơn thay thế (BR-ban-hang-02-005)) | Nguồn không cung cấp nguyên văn — chỉ có mã lỗi hệ thống báo "log đã gắn đơn khác" | Dừng, không tạo đơn, nhả khoá log trên Redis |
| 3b | Lưu trú: hai dòng phòng trùng phòng và trùng khung giờ (cùng đơn hoặc với đơn khác đang mở) | Nguồn không cung cấp nguyên văn — ghi chú nội bộ "nêu rõ phòng và khung giờ" | Dừng, không lưu đơn |
| 3b | Lưu trú: thiếu giờ nhận phòng (BR-ban-hang-02-018) | Nguồn không cung cấp nguyên văn — mã lỗi hệ thống báo bắt buộc có giờ nhận phòng | Dừng tạo đơn |
| 4b | Lưu trú (chỉ ở luồng phiếu đặt phòng): giờ trả không sau giờ nhận (BR-ban-hang-02-017) | Nguồn không cung cấp nguyên văn — mã lỗi hệ thống báo giờ trả phải sau giờ nhận | Dừng đặt phòng |
| 3c | Ăn uống: đơn bán tại chỗ chưa chọn bàn | Nguồn không cung cấp nguyên văn cố định — tên gọi trong thông báo thay đổi theo cấu hình hiển thị của cửa hàng (bàn / phòng / khu vực) | Dừng tạo đơn |

#### 4.2.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-ban-hang-02-001 | Xăng dầu: nhánh xử lý riêng chỉ chạy khi loại hình cửa hàng là Xăng dầu. |
| BR-ban-hang-02-002 | Xăng dầu: một log bơm chỉ được dùng để tạo đúng một đơn hàng; nếu log đã gắn đơn khác, hệ thống báo lỗi ngay và không tạo đơn. |
| BR-ban-hang-02-003 | Xăng dầu: khi tạo đơn mới từ log bơm, hệ thống phải khoá log trước khi thực hiện bất kỳ bước kiểm tra nào; nếu tạo đơn lỗi phải nhả khoá để lần bơm sau vẫn tạo được đơn. |
| BR-ban-hang-02-004 | Xăng dầu: sửa đơn đã tồn tại (đã có mã đơn) không kiểm tra trùng log, vì log đã gắn vào chính đơn đó. |
| BR-ban-hang-02-005 | Xăng dầu: đơn thay thế không kiểm tra trùng log, vì sẽ luôn trùng với log của đơn gốc. |
| BR-ban-hang-02-006 | Xăng dầu: không tự sinh mã cơ quan thuế khi dùng dịch vụ hoá đơn EasyInvoice; loại hình khác vẫn sinh mã bình thường. |
| BR-ban-hang-02-007 | Xăng dầu: khi bật cấu hình hiện cột/lượt/giờ, đơn phải lưu thêm cột bơm, số lượt, giờ bơm để in lên hoá đơn; tắt cấu hình thì không lưu các thông tin này. |
| BR-ban-hang-02-008 | Xăng dầu: khi sửa đơn, giờ bơm và số lượt giữ nguyên theo lần bơm gốc, nhưng cột bơm luôn bị ghi đè theo giá trị mới. [ASSUMPTION — nguồn ghi cần nghiệp vụ xác nhận đây có phải chủ ý] |
| BR-ban-hang-02-009 | Xăng dầu: đơn lưu theo nhánh riêng — không so sánh với đơn cũ, không sinh phiếu báo bếp. |
| BR-ban-hang-02-010 | Xăng dầu: sau khi lưu đơn thành công, hệ thống phải ghi ngược mã đơn về log bơm để log và đơn khớp nhau. |
| BR-ban-hang-02-011 | Xăng dầu: khi dịch vụ hoá đơn cho phép phát hành theo lô, hoá đơn được gom và phát hành theo lô (theo thời gian chờ hoặc theo số lượng đủ lô, tuỳ điều kiện nào tới trước); dịch vụ không cho phép theo lô thì phát hành từng cái như loại hình thường. |
| BR-ban-hang-02-012 | Lưu trú: chỉ bốn loại hình (khách sạn, karaoke, bida, homestay) áp dụng bộ quy tắc phòng/giờ thuê/phiếu đặt. |
| BR-ban-hang-02-013 | Lưu trú: khi thao tác tạo/sửa đơn từ điện thoại, giờ nhận/trả và phòng khai ở cấp đơn phải được hệ thống tự đẩy xuống dòng hàng đầu tiên. |
| BR-ban-hang-02-014 | Lưu trú: trên mobile, một đơn đang sửa không được có quá một phòng; trên web không giới hạn. |
| BR-ban-hang-02-015 | Lưu trú: trong cùng một đơn, hai dòng phòng không được trùng phòng và trùng khung giờ. |
| BR-ban-hang-02-016 | Lưu trú: một phòng không được trùng khung giờ với đơn khác đang mở, trừ khi đơn đó chính là phiếu đặt đang được dùng cho đơn này, hoặc đang sửa chính đơn đó. |
| BR-ban-hang-02-017 | Lưu trú: giờ trả phải sau giờ nhận — hiện chỉ bắt buộc khi đặt qua phiếu đặt phòng; luồng tạo đơn trực tiếp chưa kiểm tra điều này. |
| BR-ban-hang-02-018 | Lưu trú: giờ nhận phòng là bắt buộc ở mọi đường tạo đơn/đặt phòng. |
| BR-ban-hang-02-019 | Lưu trú: luật so trùng khung giờ cắt tới phút (bỏ giây); thiếu giờ nhận coi là trùng; cả hai bên chưa trả phòng coi là trùng; một bên đã trả phòng đủ mà bên kia thiếu giờ nhận thì không coi là trùng. |
| BR-ban-hang-02-020 | Lưu trú: phòng đang trong thao tác đổi sang phòng khác được loại khỏi kiểm tra trùng để tránh tự báo trùng với chính nó. |
| BR-ban-hang-02-021 | Lưu trú: đơn lưu phòng theo từng dòng hàng (một đơn có thể nhiều phòng); phòng đã trả thì không ghi vào danh sách phòng đang sử dụng. |
| BR-ban-hang-02-022 | Lưu trú: thông báo trả về cho người dùng phải phân biệt đúng thao tác đang thực hiện: nhận phòng / đổi phòng / ghép phòng. |
| BR-ban-hang-02-023 | Ăn uống: nhánh xử lý không kiểm tra loại hình cửa hàng — năng lực bàn/bếp/gộp-tách/bán kèm được bật hoàn toàn theo cấu hình cửa hàng hoặc dữ liệu gửi lên. |
| BR-ban-hang-02-024 | Ăn uống: đơn bán tại chỗ bắt buộc chọn bàn; bán mang về/giao hàng không bắt buộc. |
| BR-ban-hang-02-025 | Ăn uống: báo bếp chỉ chạy khi cấu hình hiển thị bật mục bếp — đây là công tắc duy nhất của toàn bộ nghiệp vụ báo bếp. |
| BR-ban-hang-02-026 | Ăn uống: khi gộp bàn hoặc tách đơn, hệ thống không báo bếp lại, tránh bếp làm món hai lần. |
| BR-ban-hang-02-027 | Ăn uống: khi sửa đơn, hệ thống chỉ báo bếp phần chênh lệch (món thêm hoặc bớt), không báo lại toàn bộ đơn. |
| BR-ban-hang-02-028 | Ăn uống: sản phẩm mặc định (chiết khấu, ghi chú, phụ thu, phí dịch vụ) và dòng phòng khách sạn không bao giờ được tính vào phần báo bếp. |
| BR-ban-hang-02-029 | Ăn uống: món bán kèm (topping)/combo phải được gắn đúng vào món cha sau khi đơn đã lưu. |
| BR-ban-hang-02-030 | Ăn uống: cửa hàng bật cấu hình dùng nguyên vật liệu thì kiểm tồn kho theo nguyên vật liệu cấu thành món, không theo món bán. |
| BR-ban-hang-02-031 | Ăn uống: sản phẩm ghi chú giảm trừ thuế phải tự cập nhật số nghị quyết mới nhất theo cấu hình; không đọc được cấu hình thì giữ tên cũ, ghi log nội bộ, không chặn việc tạo đơn. |
| BR-ban-hang-02-032 | Nhà thuốc: chỉ cửa hàng loại hình Nhà thuốc mới đẩy đơn thuốc sang hệ thống dược. |
| BR-ban-hang-02-033 | Nhà thuốc: đơn phải mang mã đơn thuốc thì mới gắn đơn thuốc vào đơn hàng; không có mã thì bỏ qua, đơn vẫn tạo bình thường. |
| BR-ban-hang-02-034 | Nhà thuốc: việc gắn đơn thuốc chỉ chạy khi đơn đã ở trạng thái hoàn thành; đơn lưu tạm chưa kích hoạt việc này cho tới khi đơn được hoàn thành. |
| BR-ban-hang-02-035 | Nhà thuốc: quản lý lô và hạn sử dụng không phải nghiệp vụ riêng của loại hình nhà thuốc — áp dụng cho mọi loại hình theo khai báo theo dõi lô của từng sản phẩm. |
| BR-ban-hang-02-036 | Vận tải và xe: có một chỗ kiểm tra riêng dành cho taxi trong luồng tạo đơn nhưng hiện không thực hiện hành động gì. |
| BR-ban-hang-02-037 | Vận tải và xe: đơn taxi lưu biển số, điểm đón, điểm đến trên từng dòng hàng khi dữ liệu có gửi lên (không phụ thuộc loại hình). |
| BR-ban-hang-02-038 | Vận tải và xe: biển số ở cấp đơn (không phải dòng hàng) cũng được lưu để in lên hoá đơn. |
| BR-ban-hang-02-039 | Vận tải và xe: cửa hàng xe phải lưu số khung, số máy — chỉ khi dòng hàng được đánh dấu tính chất "loại hình vận chuyển"; thiếu đánh dấu này thì dữ liệu bị bỏ qua, không báo lỗi. |
| BR-ban-hang-02-040 | Vận tải và xe: thông tin biển số/chuyến/số khung-số máy chỉ được đưa lên hoá đơn khi là taxi hoặc là cửa hàng xe có bật cấu hình đặc biệt; chỉ đặt loại hình "cửa hàng xe" là chưa đủ. |
| BR-ban-hang-02-041 | Spa và thẩm mỹ: nghiệp vụ liệu trình không gắn với loại hình cụ thể — mọi loại hình gửi đúng dữ liệu gói liệu trình đều dùng được cơ chế này (spa, tiệm tóc, phòng khám, phòng gym). |
| BR-ban-hang-02-042 | Spa và thẩm mỹ: dòng hàng khai là gói liệu trình thì hệ thống phải sinh các dòng con cho từng buổi, kèm hạn sử dụng tính từ ngày mua. |
| BR-ban-hang-02-043 | Spa và thẩm mỹ: dòng con được nhận diện là buổi liệu trình qua một quy ước riêng do giao diện gửi lên. |
| BR-ban-hang-02-044 | Spa và thẩm mỹ: nếu không tìm được dòng cha khớp cho một gói liệu trình, hệ thống bỏ qua toàn bộ dòng con của gói đó mà không báo lỗi, đơn vẫn lưu thành công. |
| BR-ban-hang-02-045 | Spa và thẩm mỹ: khi tạo đơn thay thế có liệu trình, các buổi liệu trình phải được sinh mới (không giữ lại ID cũ) để tránh ghi đè buổi liệu trình của đơn gốc. |
| BR-ban-hang-02-046 | Vàng bạc: nhánh tính tiền công chỉ chạy khi loại hình là Vàng bạc và cửa hàng bật cấu hình tính tiền công; tắt cấu hình thì không tính dù đúng loại hình. |
| BR-ban-hang-02-047 | Vàng bạc: tiền công của từng món được tính theo công thức khai báo riêng cho món đó. |
| BR-ban-hang-02-048 | Vàng bạc: công thức tiền công hỗ trợ bốn phép toán cộng dồn (cộng, trừ, nhân, chia); mã phép toán không hợp lệ thì thành phần đó bị bỏ qua, không cộng vào tổng cũng không báo lỗi. |
| BR-ban-hang-02-049 | Vàng bạc: tổng tiền công của cả đơn được gộp thành một dòng "Tiền công" riêng trên hoá đơn (không xuất hiện trên đơn hàng); chỉ thêm dòng này khi tổng tiền công khác 0. |
| BR-ban-hang-02-050 | Vàng bạc: dòng "Tiền công" chỉ được tính lại thuế khi thuế suất của món và tiền công đều lớn hơn 0; nếu không, dòng giữ nguyên số tiền gốc. |
| BR-ban-hang-02-051 | Vàng bạc: toàn bộ nghiệp vụ tính tiền công chạy ở khâu dựng hoá đơn sau khi đơn đã hoàn thành, không nằm trong luồng tạo đơn. |
| BR-ban-hang-02-052 | Bán vé, Bán lẻ/Khác: không có luật nghiệp vụ hay luồng xử lý riêng nào ngoài CORE. |
| BR-ban-hang-02-053 | Bán lẻ/Khác: riêng loại hình Cửa hàng xe có thể ghi số khung/số máy nếu bật cấu hình đặc biệt — đây là ngoại lệ theo cấu hình, không phải theo loại hình. |

#### 4.2.4. Danh mục đầy đủ Toast/Popup — FR-02

| STT | Loại hình | Loại (Lỗi/Cảnh báo/Thông báo) | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Xăng dầu | Lỗi | Log bơm đã gắn vào một đơn khác (đơn tạo mới từ log, không phải sửa đơn, không phải đơn thay thế) | Nguồn không cung cấp nguyên văn — chỉ có mã lỗi hệ thống báo log đã gắn đơn khác | Dừng, không tạo đơn, nhả khoá log trên Redis |
| 2 | Lưu trú | Lỗi | Hai dòng phòng trùng phòng và trùng khung giờ (cùng đơn hoặc với đơn khác đang mở) | Nguồn không cung cấp nguyên văn — ghi chú nội bộ "nêu rõ phòng và khung giờ" | Dừng, không lưu đơn |
| 3 | Lưu trú | Lỗi | Thiếu giờ nhận phòng khi tạo đơn | Nguồn không cung cấp nguyên văn — mã lỗi hệ thống báo bắt buộc có giờ nhận phòng | Dừng tạo đơn |
| 4 | Lưu trú (phiếu đặt phòng) | Lỗi | Giờ trả không sau giờ nhận khi đặt phòng | Nguồn không cung cấp nguyên văn — mã lỗi hệ thống báo giờ trả phải sau giờ nhận | Dừng đặt phòng |
| 5 | Ăn uống | Lỗi | Đơn bán tại chỗ chưa chọn bàn | Nguồn không cung cấp nguyên văn cố định — tên gọi trong thông báo thay đổi theo cấu hình hiển thị của cửa hàng (bàn / phòng / khu vực) | Dừng tạo đơn |
| 6 | Vàng bạc | Thông báo (nhãn hiển thị trên hoá đơn) | Loại hình Vàng bạc, bật cấu hình tính tiền công, tổng tiền công khác 0 | "Tiền công" | Thêm một dòng riêng trên hoá đơn, không xuất hiện trên đơn hàng |
| 7 | Spa và thẩm mỹ | Không có thông báo (im lặng bỏ qua) | Không tìm được dòng cha khớp cho một gói liệu trình | Không có thông báo nào hiển thị cho người dùng | Bỏ qua toàn bộ dòng con của gói đó, đơn vẫn lưu thành công |
| 8 | Vận tải và xe | Không có thông báo (im lặng bỏ qua) | Gửi số khung/số máy nhưng dòng hàng không được đánh dấu tính chất "loại hình vận chuyển" | Không có thông báo nào hiển thị cho người dùng | Dữ liệu số khung/số máy bị bỏ qua, không ghi vào đơn |
| 9 | Ăn uống | Ghi log nội bộ (không hiển thị cho người dùng) | Không đọc được file cấu hình số nghị quyết cho sản phẩm ghi chú giảm trừ thuế | Ghi log kỹ thuật nội bộ, không phải thông báo hiển thị cho người dùng | Giữ tên cũ của sản phẩm ghi chú, không chặn việc tạo đơn |

### 4.3. FR-03 – Vòng đời đơn giao hàng

#### 4.3.1. Màn hình chức năng

[ASSUMPTION] Chưa có Figma cho FR-03. Về nghiệp vụ, đơn giao hàng được tạo từ màn hình bán hàng như đơn thường nhưng chọn thêm hình thức giao hàng / tích hợp vận chuyển; sau khi lưu, đơn ở trạng thái chờ xử lý vận chuyển cho tới khi có kết quả từ hãng vận chuyển. [ASSUMPTION] Màn hình cần hiển thị được trạng thái vận chuyển hiện tại của đơn (chưa gọi hãng / đang chờ hãng / đã có mã vận đơn / giao thành công) để người bán biết đơn đã thực sự hoàn tất hay còn đang chờ.

#### 4.3.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Xử lý vòng đời riêng của đơn giao hàng: tạo đơn xong chưa đồng nghĩa với hoàn thành đơn — đơn chỉ thực sự hoàn thành (trừ kho, xuất hoá đơn) sau khi hãng vận chuyển xác nhận nhận đơn |
| Điều kiện kích hoạt | Đơn được tạo với hình thức giao hàng / có tích hợp vận chuyển |

**Main flow – Luồng chính** (các trạng thái đơn giao hàng đi qua, tuần tự)

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Người bán tạo đơn, chọn hình thức giao hàng / tích hợp vận chuyển, chọn trạng thái muốn lưu (lưu tạm hoặc hoàn thành) | Gán sẵn trạng thái vận chuyển "chưa hoàn thành" cho đơn ngay khi vào, bất kể người bán chọn trạng thái nào (BR-ban-hang-03-001) |
| 2 | — | Nếu người bán chọn "hoàn thành": hệ thống chủ động hạ trạng thái đơn xuống "chưa hoàn thành" trước khi lưu (ghi đè lựa chọn của người bán) (BR-ban-hang-03-003) |
| 3 | — | Lưu đơn theo đúng luồng tạo đơn chung (CORE); vì trạng thái đã bị hạ, bước Bàn giao (trừ kho, xuất hoá đơn) không chạy ở lượt lưu này (BR-ban-hang-03-004) |
| 4 | — | Xin mã vận đơn từ hãng vận chuyển (nếu đơn đã có sẵn mã vận đơn thì dùng lại, không xin lại) (BR-ban-hang-03-005); hệ thống hỗ trợ tối thiểu hai hãng vận chuyển, trong đó một hãng là mặc định (BR-ban-hang-03-006) |
| 5 | — | Nếu hãng vận chuyển trả về mã vận đơn thành công: hoàn thành đơn thật sự — chạy bước Bàn giao (trừ kho, sinh chứng từ, xuất hoá đơn) (BR-ban-hang-03-007) |
| 6 | — | Nếu cửa hàng có cấu hình hoãn trừ kho tới khi giao hàng thành công: dù đơn đã ở trạng thái hoàn thành và đã thu tiền, hệ thống vẫn chưa trừ kho cho tới khi hãng vận chuyển báo giao hàng thành công (BR-ban-hang-03-009) |

**Alternative flow**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 2a | Người bán chọn lưu tạm (không chọn hoàn thành) | Đơn dừng ở trạng thái chưa hoàn thành, chưa gọi hãng vận chuyển (BR-ban-hang-03-002) |
| 4a | Đơn đã có sẵn mã vận đơn từ trước | Dùng lại mã vận đơn hiện có, không gọi hãng vận chuyển thêm lần nữa (BR-ban-hang-03-005) |
| 4b | Tạo lại vận đơn với hãng vận chuyển cụ thể (một trong hai hãng được hỗ trợ) đã từng có vận đơn cũ | Phải huỷ vận đơn cũ với hãng đó trước khi tạo vận đơn mới (BR-ban-hang-03-006) |
| 6a | Cửa hàng không cấu hình hoãn trừ kho (dùng mặc định) | Đơn trừ kho ngay khi chuyển trạng thái hoàn thành ở bước 5, không chờ hãng báo giao thành công (BR-ban-hang-03-009) |

**Exception flow** (toast/lỗi liên quan tới giao hàng)

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 4 | Hãng vận chuyển từ chối cấp mã vận đơn | Nguồn không cung cấp nguyên văn — chỉ mô tả hành vi "trả lỗi ngay" | Trả lỗi ngay cho người bán; đơn được giữ nguyên ở trạng thái chưa hoàn thành để người bán xử lý lại, không mất dữ liệu đơn, không phải nhập lại từ đầu (BR-ban-hang-03-008) |

#### 4.3.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-ban-hang-03-001 | Mọi đơn giao hàng, khi vào hệ thống, đều được gán trạng thái vận chuyển "chưa hoàn thành" ngay từ đầu, bất kể trạng thái người bán chọn. |
| BR-ban-hang-03-002 | Nếu người bán chọn "lưu tạm", đơn dừng ở trạng thái chưa hoàn thành và chưa gọi hãng vận chuyển. |
| BR-ban-hang-03-003 | Nếu người bán chọn "hoàn thành", hệ thống chủ động hạ trạng thái xuống "chưa hoàn thành" trước khi lưu, để đảm bảo chưa trừ kho và chưa xuất hoá đơn trước khi có mã vận đơn. |
| BR-ban-hang-03-004 | Đơn giao hàng vẫn phải đi qua đúng luồng tạo đơn chung; do trạng thái bị hạ, bước Bàn giao (trừ kho, xuất hoá đơn) không chạy ở lượt lưu đơn đầu tiên. |
| BR-ban-hang-03-005 | Sau khi lưu đơn ở trạng thái tạm, hệ thống phải xin mã vận đơn từ hãng vận chuyển; nếu đơn đã có sẵn mã vận đơn thì dùng lại, không xin lại. |
| BR-ban-hang-03-006 | Hệ thống hỗ trợ tối thiểu hai hãng vận chuyển, trong đó có một hãng mặc định; khi tạo lại vận đơn với hãng còn lại, phải huỷ vận đơn cũ trước khi tạo vận đơn mới. |
| BR-ban-hang-03-007 | Chỉ khi nhận được mã vận đơn thành công từ hãng vận chuyển, hệ thống mới hoàn thành đơn thật sự (trừ kho, sinh chứng từ, xuất hoá đơn). |
| BR-ban-hang-03-008 | Nếu hãng vận chuyển từ chối cấp mã vận đơn, hệ thống trả lỗi ngay và giữ nguyên đơn ở trạng thái chưa hoàn thành để người bán xử lý lại, không làm mất dữ liệu đơn đã nhập. |
| BR-ban-hang-03-009 | Cửa hàng có thể cấu hình hoãn thời điểm trừ kho của đơn giao hàng tới khi hãng vận chuyển báo giao hàng thành công, kể cả khi đơn đã ở trạng thái hoàn thành và đã thu tiền — tức là hai cửa hàng cùng bán giao hàng có thể trừ kho ở hai thời điểm khác nhau tuỳ cấu hình. |

#### 4.3.4. Danh mục đầy đủ Toast/Popup — FR-03

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | Hãng vận chuyển từ chối cấp mã vận đơn khi tạo đơn giao hàng | Nguồn không cung cấp nguyên văn — chỉ mô tả hành vi "trả lỗi ngay, đơn giữ nguyên trạng thái chưa hoàn thành" | Đơn giữ nguyên ở trạng thái chưa hoàn thành, chưa trừ kho, chưa xuất hoá đơn; người bán có thể xử lý lại |

### 4.4. FR-04 – Thay thế đơn hàng

#### 4.4.1. Màn hình chức năng

Chưa có Figma cho nghiệp vụ này — bảng dưới đây chỉ là khung thành phần suy luận từ nguồn, các dòng đánh dấu [ASSUMPTION] là suy luận, không phải tên gọi chính thức.

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Màn hình chi tiết đơn hàng | Nút "Thay thế đơn" | [ASSUMPTION] Chỉ nên hiển thị khi đơn đang ở trạng thái Đã hoàn thành (1) hoặc Thay thế (6); các trạng thái khác sẽ bị chặn ở backend (BILL_STATUS_INVALID) nếu bấm |
| 2 | Form/Popup tạo đơn thay thế | Danh sách sản phẩm, số lượng, đơn giá, chiết khấu, voucher, phụ thu (kế thừa nội dung đơn cũ, cho chỉnh sửa) | [ASSUMPTION] tên trường theo nghiệp vụ tạo đơn thông thường |
| 3 | Form/Popup tạo đơn thay thế | Khối thanh toán: phương thức thanh toán, nguồn tiền | [ASSUMPTION] |
| 4 | Form/Popup tạo đơn thay thế | Trường "Nguồn tiền khác" | [ASSUMPTION] Chỉ hiển thị với ngành xăng dầu, dùng để nhập tên nguồn tiền mới cho thanh toán đơn thay thế |
| 5 | Form/Popup tạo đơn thay thế | Khối thông tin giao hàng (đối tác, SĐT gửi/nhận, phí COD…) | [ASSUMPTION] Chỉ xử lý khi đơn cũ giao qua GoShip |
| 6 | Form/Popup tạo đơn thay thế | Công tắc/checkbox "Thay thế về 0" | [ASSUMPTION] tên hiển thị suy luận từ cờ kỹ thuật `isReplaceToZero`; cần PO/Dev xác nhận tên hiển thị thật trên giao diện |
| 7 | Form/Popup tạo đơn thay thế | Nút xác nhận (ví dụ "Xác nhận thay thế") | [ASSUMPTION] |
| 8 | Màn hình chi tiết đơn hàng | Khối/tab "Lịch sử thay thế" — danh sách các đơn mới đang ở trạng thái Thay thế (6) liên kết với đơn đang xem | [ASSUMPTION] tên hiển thị; nghiệp vụ (chỉ hiện đơn đang ở trạng thái Thay thế) lấy từ API C — nguồn nêu rõ |
| 9 | Thông báo hệ thống (chuông/inbox) | Nội dung "Thay thế đơn hàng X bằng đơn hàng Y" | Nguồn nêu rõ nội dung, gửi cho mọi người dùng trong công ty khi Chặng 3 hoàn tất |

#### 4.4.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Thay thế một đơn hàng đã hoàn thành (hoặc đã từng là đơn thay thế) bằng một đơn hàng mới có nội dung đúng. Khác với huỷ đơn, thay thế không hoàn tất trong một lần bấm: đơn cũ không bị huỷ ngay mà chỉ được đánh dấu "Bị thay thế" và hoàn kho sau khi hoá đơn của đơn thay thế đã được phát hành thành công (BR-ban-hang-04-007). Toàn bộ nghiệp vụ đi qua ba chặng: (1) phần mềm bán hàng tạo đơn mới, (2) job chạy nền hoàn thành đơn thay thế, (3) dịch vụ hoá đơn gọi ngược về để chốt kết quả. |
| Điều kiện kích hoạt | Người dùng (POS) chọn một đơn đang ở trạng thái Đã hoàn thành (1) hoặc Thay thế (6) và bấm chức năng thay thế đơn (BR-ban-hang-04-002). |

**Main flow – Luồng chính** (Chặng 1 — tạo đơn thay thế, happy path)

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Người dùng mở đơn đã hoàn thành, chọn chức năng "Thay thế đơn" | Mở form/popup tạo đơn thay thế, cho phép nhập lại nội dung đơn (sản phẩm, thanh toán, thông tin giao hàng nếu cần đổi) |
| 2 | Người dùng nhập nội dung đơn mới và xác nhận | Kiểm tra tuần tự các điều kiện bắt buộc của Chặng 1 (xem Exception flow); nếu hợp lệ thì tiếp tục xử lý trong một transaction |
| 3 | — | Hoàn ngay điểm đã quy đổi và tiền thẻ đã dùng của đơn cũ, trừ lại điểm tích luỹ, tính lại hạng thẻ của đơn cũ — thực hiện ngay ở bước này, không chờ hoá đơn thay thế (BR-ban-hang-04-008) |
| 4 | — | Tạo đơn mới theo toàn bộ luật tạo đơn, với 3 điểm nới lỏng riêng cho thay thế: sản phẩm ngừng kinh doanh vẫn dùng được; tồn kho được cộng bù theo số lượng của đơn cũ (cùng sản phẩm); hàng theo lô được gộp tồn mọi lô cùng đơn vị tính + kho trước khi kiểm (BR-ban-hang-04-005); đơn mới giữ nguyên nhân viên bán hàng của đơn cũ (BR-ban-hang-04-006); không đẩy tác vụ phát hành hoá đơn thông thường |
| 5 | — | Trả các IMEI/serial có trong đơn mới về trạng thái "chưa bán" trước khi gắn lại vào đơn mới |
| 6 | — | Ghi nguồn tiền cho dòng thu của đơn mới kèm mô tả "thu từ đơn thay thế" |
| 7 | — | Ghi dòng đối chiếu (bảng bill_return: đơn cũ → đơn mới); chuyển/sinh lại phiếu bảo hành theo đơn mới; xử lý vận đơn GoShip nếu đơn cũ giao qua GoShip (xem Alternative flow) |
| 8 | — | Nếu đơn mới ở trạng thái hoàn thành và đủ điều kiện giao hàng, đẩy job hoàn thành đơn thay thế vào hàng đợi nền (kèm phân bổ lô người dùng chọn cho đơn cũ) |
| 9 | — | Trả kết quả thành công kèm id đơn mới cho người dùng. Đơn cũ vẫn giữ nguyên trạng thái "Đã hoàn thành" — việc thay thế thật sự hoàn tất ở Chặng 3 |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | **Chặng 2 — job hoàn thành đơn thay thế** nhận được từ hàng đợi (type = thay thế); đơn mới chưa có hoá đơn và đơn cũ đã có hoá đơn (BR-ban-hang-04-011) | Hoàn thành đơn mới (tính giá vốn, trừ kho theo chuỗi hoàn thành); sinh hoá đơn mới trỏ về hoá đơn cũ (mã tham chiếu = mã hoá đơn cũ); ghi bản ghi điều chỉnh loại "thay thế"; chuyển đơn mới sang trạng thái Thay thế (6); đẩy việc phát hành hoá đơn sang hàng đợi riêng cho dịch vụ hoá đơn (BR-ban-hang-04-012); nhả giữ chỗ tồn kho sau khi hoàn tất — toàn bộ chạy trong một transaction |
| A2 | Chặng 2: đơn mới đã có hoá đơn khi job chạy | Job dừng, báo lỗi nội bộ (không hiển thị cho người dùng); đơn thay thế không được hoàn thành |
| A3 | Chặng 2: đơn cũ (tham chiếu) chưa có hoá đơn khi job chạy | Job dừng, báo lỗi nội bộ (không hiển thị cho người dùng); quy trình thay thế bị kẹt — đơn mới không lên trạng thái Thay thế, đơn cũ không bao giờ bị đánh dấu Bị thay thế (xem Open questions #14) |
| A4 | **Chặng 3 — dịch vụ hoá đơn gọi về** sau khi phát hành hoá đơn thay thế thành công; mã băm liên service hợp lệ | Nếu danh sách hoá đơn gửi về rỗng: trả thành công, không làm gì |
| A5 | Chặng 3: hoá đơn đang được một request khác xử lý (khoá theo từng hoá đơn, giữ 5 phút) (BR-ban-hang-04-015) | Từ chối cả lô hoá đơn trong request đó; nếu xử lý lỗi thì nhả khoá để dịch vụ hoá đơn gọi lại được ngay |
| A6 | Chặng 3: trong danh sách gửi về, chỉ xét hoá đơn loại thay thế; từ đó tra ra đơn mới rồi tra bảng đối chiếu ra đơn cũ | Chỉ xử lý các cặp (đơn cũ, đơn mới) tương ứng |
| A7 | Chặng 3: đơn cũ đang ở trạng thái Đã hoàn thành (1) hoặc Thay thế (6) (BR-ban-hang-04-014) | Toàn bộ các bước sau chạy trong **một transaction**: tính hạng thẻ/điểm cho đơn mới; chuyển đơn cũ sang Bị thay thế (5) và hoàn lại toàn bộ tồn kho của đơn cũ (theo lô gắn trên dòng hàng, có tách nguyên vật liệu cho hàng định lượng); nhả các IMEI/serial chỉ còn ở đơn cũ (không còn trong đơn mới) về trạng thái chưa bán; lập phiếu nhập kho loại huỷ đơn, phiếu chi "thay thế", dòng chi trả thay thế (nếu đơn đã thu tiền) và phiếu trả nợ (nếu đơn còn nợ); gửi thông báo "Thay thế đơn hàng X bằng đơn hàng Y" cho mọi người dùng công ty; tính lùi điểm/hạng thẻ đơn cũ (lần thứ hai) (BR-ban-hang-04-013) |
| A8 | Chặng 3: đơn cũ không còn ở trạng thái Đã hoàn thành/Thay thế (ví dụ đã bị huỷ trong lúc chờ) | Bỏ qua, trả về thành công — không xử lý lại cho cặp này (cơ chế chống xử lý trùng khi dịch vụ hoá đơn gọi lặp) (BR-ban-hang-04-014); lưu ý: nếu đơn cũ đã bị huỷ trong khoảng chờ thì đơn mới vẫn ở trạng thái "Thay thế" nhưng trỏ tới một đơn đã huỷ (xem Open questions #23) |
| A9 | **Vận đơn GoShip khi thay thế** — chỉ áp dụng khi đơn cũ giao qua GoShip; vận đơn cũ đang "còn ở shop", đơn thay thế có hàng và đổi thông tin giao hàng | Huỷ vận đơn cũ ở GoShip, tạo vận đơn mới gắn với đơn mới |
| A10 | Vận đơn cũ "đã hoàn về" (RETURNED), đơn thay thế có hàng và đổi thông tin giao hàng | Giữ nguyên vận đơn cũ, tạo vận đơn mới gắn với đơn mới |
| A11 | Vận đơn cũ "còn ở shop", đơn thay thế là "Thay thế về 0" | Huỷ vận đơn cũ ở GoShip, không tạo vận đơn mới |
| A12 | Vận đơn cũ "đã hoàn về", đơn thay thế là "Thay thế về 0" | Giữ nguyên vận đơn cũ, không tạo vận đơn mới |
| A13 | Thông tin giao hàng mới không đổi so với đơn cũ (so sánh có bỏ qua mã vận đơn, phí ship, tiền hoàn shop, hãng vận chuyển, cờ thu hồi) | Bỏ qua — không đụng tới vận đơn |
| A14 | **Thay thế về 0** (cờ "thay thế về 0" được bật) | Đưa toàn bộ số lượng, đơn giá, tiền hàng, chiết khấu, thuế VAT, thuế TTĐB, phụ thu, voucher của đơn và từng dòng hàng về 0; thanh toán về 0, không ghi nợ; xoá danh sách voucher và phụ thu; không lưu thông tin giao hàng của đơn mới (BR-ban-hang-04-010). Lưu ý: nguồn không xoá danh sách IMEI/serial, lô và liệu trình đi kèm dòng hàng dù số lượng đã về 0 (xem Open questions #21) |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Liệu trình của đơn cũ đã có ít nhất một buổi được sử dụng (BR-ban-hang-04-001) | (nguồn không nêu câu toast cụ thể — mã lỗi CANNOT_REPLACE_BILL_WITH_USED_TREATMENT — cần PO/Dev xác nhận) | Chặn thao tác thay thế |
| E2 | Không tìm thấy đơn cũ theo id trong công ty | (nguồn không nêu câu toast cụ thể — mã lỗi BILL_NOT_FOUND — cần PO/Dev xác nhận) | Chặn thao tác thay thế |
| E3 | Hoá đơn của lần thay thế/trả hàng gần nhất là hoá đơn nhập từ tích hợp thuế (BR-ban-hang-04-003) | (nguồn không nêu câu toast cụ thể — mã lỗi CANNOT_REPLACE_TAX_INTEGRATION — cần PO/Dev xác nhận) | Chặn thao tác thay thế |
| E4 | Hoá đơn của lần thay thế/trả hàng gần nhất đã phát hành và đang trong trạng thái chờ cơ quan thuế kiểm tra (BR-ban-hang-04-003) | (nguồn không nêu câu toast cụ thể — mã lỗi BILL_CANNOT_REPLACE — cần PO/Dev xác nhận) | Chặn thao tác thay thế |
| E5 | Đơn cũ không ở trạng thái Đã hoàn thành (1) hoặc Thay thế (6) | (nguồn không nêu câu toast cụ thể — mã lỗi BILL_STATUS_INVALID — cần PO/Dev xác nhận) | Chặn thao tác thay thế |
| E6 | Đơn cũ giao qua GoShip, thông tin giao hàng có thay đổi, nhưng vận đơn đang "đang giao" hoặc "đã giao" (BR-ban-hang-04-004) | (nguồn không nêu câu toast cụ thể — mã lỗi GOSHIP_RETURN_STATUS_INVALID — cần PO/Dev xác nhận) | Chặn thao tác thay thế |
| E7 | Vi phạm bất kỳ luật nào của chức năng tạo đơn khi tạo đơn mới (tồn kho, khách hàng, thanh toán…) | (nguồn không nêu câu toast cụ thể — dùng chung các mã lỗi của chức năng tạo đơn — cần PO/Dev xác nhận) | Chặn thao tác thay thế, không tạo đơn mới |
| E8 | Tạo vận đơn GoShip mới cho đơn thay thế thất bại (thông tin giao hàng không hợp lệ hoặc GoShip không trả về mã vận đơn) | (nguồn không nêu câu toast cụ thể — mã lỗi CREATE_DELIVERY_ORDER_FAILED hoặc lý do GoShip trả về — cần PO/Dev xác nhận) | Huỷ toàn bộ giao dịch thay thế (rollback dữ liệu) (BR-ban-hang-04-009); lưu ý vận đơn cũ có thể đã bị huỷ thật bên GoShip trước khi lỗi xảy ra, không rollback được (xem Open questions #17) |

#### 4.4.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-ban-hang-04-001 | Đơn chỉ được thay thế khi liệu trình của đơn cũ chưa có buổi nào được sử dụng; nếu chưa dùng buổi nào, liệu trình của đơn cũ bị xoá ngay khi bấm thay thế (đơn mới sẽ sinh liệu trình mới). |
| BR-ban-hang-04-002 | Chỉ đơn đang ở trạng thái Đã hoàn thành (1) hoặc Thay thế (6) mới được thay thế. |
| BR-ban-hang-04-003 | Nếu đơn đã từng được thay thế hoặc trả hàng, hoá đơn của lần gần nhất không được là hoá đơn tích hợp thuế và không được ở trạng thái "đã phát hành + đang chờ thuế kiểm tra"; lần thay thế đầu tiên của một đơn không bị kiểm tra điều kiện này. |
| BR-ban-hang-04-004 | Nếu đơn cũ giao qua GoShip và thông tin giao hàng thay đổi, vận đơn phải đang "còn ở shop" hoặc "đã hoàn về" mới được thay thế; vận đơn "đang giao" hoặc "đã giao" thì không cho thay thế. |
| BR-ban-hang-04-005 | Đơn mới được tạo theo toàn bộ luật tạo đơn thông thường, trừ 3 điểm nới lỏng riêng cho thay thế: (a) sản phẩm ngừng kinh doanh vẫn bán được; (b) tồn kho được cộng bù theo số lượng của đơn cũ (tính theo sản phẩm, không phân biệt kho/lô); (c) hàng theo lô được gộp tồn mọi lô cùng đơn vị tính + kho trước khi kiểm tồn. |
| BR-ban-hang-04-006 | Đơn mới giữ nguyên nhân viên bán hàng của đơn cũ, không tính theo người đang thao tác. |
| BR-ban-hang-04-007 | Đơn thay thế không phát hành hoá đơn theo đường thông thường; hoá đơn chỉ được phát hành qua job và hàng đợi riêng cho thay thế, để đảm bảo đơn cũ chỉ bị đánh dấu "Bị thay thế" sau khi hoá đơn thay thế đã phát hành thành công. |
| BR-ban-hang-04-008 | Điểm tích luỹ đã quy đổi và tiền thẻ đã dùng của đơn cũ được hoàn lại ngay khi tạo đơn thay thế (Chặng 1), không chờ hoá đơn thay thế phát hành. |
| BR-ban-hang-04-009 | Nếu tạo vận đơn GoShip mới cho đơn thay thế thất bại, toàn bộ giao dịch thay thế bị huỷ. |
| BR-ban-hang-04-010 | Tính năng "Thay thế về 0": mọi số lượng, đơn giá, tiền hàng, chiết khấu, thuế, phụ thu, voucher của đơn và từng dòng hàng được đưa về 0; thanh toán về 0, không ghi nợ; danh sách voucher/phụ thu bị xoá; không lưu thông tin giao hàng của đơn mới. |
| BR-ban-hang-04-011 | Job hoàn thành đơn thay thế (Chặng 2) chỉ được xử lý khi đơn mới chưa có hoá đơn và đơn cũ đã có hoá đơn; nếu không thoả, job báo lỗi và dừng lại, không hoàn thành đơn. |
| BR-ban-hang-04-012 | Khi job hoàn thành đơn thay thế chạy xong, đơn mới chuyển sang trạng thái Thay thế (6), hoá đơn mới ghi nhận trỏ về hoá đơn cũ, và việc phát hành hoá đơn được đẩy sang hàng đợi riêng cho dịch vụ hoá đơn. |
| BR-ban-hang-04-013 | Chặng 3 (dịch vụ hoá đơn gọi về): toàn bộ việc cập nhật đơn cũ — chuyển trạng thái Bị thay thế, hoàn tồn kho, nhả IMEI, lập phiếu nhập kho/phiếu chi/phiếu trả nợ, gửi thông báo, tính lùi điểm/hạng thẻ — chạy trong **một transaction** duy nhất; nếu một bước lỗi thì toàn bộ các bước trong lô xử lý đó của Chặng 3 được rollback. |
| BR-ban-hang-04-014 | Đơn cũ chỉ được chuyển sang "Bị thay thế" ở Chặng 3 khi đang ở trạng thái Đã hoàn thành (1) hoặc Thay thế (6); nếu đơn cũ đã ở trạng thái khác thì bỏ qua — đảm bảo dịch vụ hoá đơn gọi lặp lại (callback nhiều lần) không xử lý trùng cho cùng một đơn. |
| BR-ban-hang-04-015 | Mỗi hoá đơn xử lý ở Chặng 3 được khoá riêng trong một khoảng thời gian cố định để tránh xử lý song song/trùng lặp; hoá đơn đã xử lý xong thì các lần gọi lại sau được bỏ qua. |
| BR-ban-hang-04-016 | Phiếu chi "thay thế" lập ở Chặng 3 luôn bằng đúng tổng giá trị của đơn cũ, không phân biệt phần đã thanh toán bằng tiền mặt, điểm, thẻ hay phần còn nợ. |

#### 4.4.4. Danh mục đầy đủ Toast/Popup — FR-04

| STT | Chặng (1/2/3) | Loại (Lỗi/Cảnh báo/Thông báo) | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn, hoặc "(không nêu câu cụ thể)") | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | 1 | Lỗi | Liệu trình đơn cũ đã dùng ít nhất 1 buổi | (không nêu câu cụ thể — mã lỗi CANNOT_REPLACE_BILL_WITH_USED_TREATMENT) | Chặn thao tác thay thế, không xoá liệu trình |
| 2 | 1 | Lỗi | Không tìm thấy đơn cũ theo id + công ty | (không nêu câu cụ thể — mã lỗi BILL_NOT_FOUND) | Chặn thao tác thay thế |
| 3 | 1 | Lỗi | Hoá đơn lần thay thế/trả hàng gần nhất là hoá đơn tích hợp thuế | (không nêu câu cụ thể — mã lỗi CANNOT_REPLACE_TAX_INTEGRATION) | Chặn thao tác thay thế |
| 4 | 1 | Lỗi | Hoá đơn lần thay thế/trả hàng gần nhất đã phát hành và đang chờ thuế kiểm tra | (không nêu câu cụ thể — mã lỗi BILL_CANNOT_REPLACE) | Chặn thao tác thay thế |
| 5 | 1 | Lỗi | Đơn cũ không ở trạng thái Đã hoàn thành (1) hoặc Thay thế (6) | (không nêu câu cụ thể — mã lỗi BILL_STATUS_INVALID) | Chặn thao tác thay thế |
| 6 | 1 | Lỗi | Vận đơn GoShip của đơn cũ đang giao/đã giao mà thông tin giao hàng thay đổi | (không nêu câu cụ thể — mã lỗi GOSHIP_RETURN_STATUS_INVALID) | Chặn thao tác thay thế |
| 7 | 1 | Lỗi | Vi phạm luật tạo đơn (tồn kho, khách hàng, thanh toán…) khi tạo đơn mới | (không nêu câu cụ thể — dùng chung mã lỗi của chức năng tạo đơn) | Chặn thao tác thay thế, không tạo đơn mới |
| 8 | 1 | Lỗi | Tạo vận đơn GoShip mới cho đơn thay thế thất bại | (không nêu câu cụ thể — mã lỗi CREATE_DELIVERY_ORDER_FAILED hoặc lý do GoShip trả về) | Huỷ toàn bộ giao dịch thay thế (rollback); vận đơn cũ có thể đã bị huỷ thật ở GoShip trước đó |
| 9 | 1 | Thông báo | Tạo đơn thay thế thành công | (không nêu câu cụ thể — trả mã thành công kèm id đơn mới) | Trả kết quả thành công; đơn cũ vẫn ở trạng thái "Đã hoàn thành" cho tới khi Chặng 3 hoàn tất |
| 10 | 2 | Lỗi (nội bộ, không hiển thị cho người dùng) | Đơn mới đã có hoá đơn khi job chạy | (không nêu câu cụ thể — "INVOICE_EXISTS") | Job dừng, không hoàn thành đơn thay thế |
| 11 | 2 | Lỗi (nội bộ, không hiển thị cho người dùng) | Đơn cũ (tham chiếu) chưa có hoá đơn khi job chạy | (không nêu câu cụ thể — "INVOICE_OLD_EXISTS") | Job dừng; quy trình thay thế bị kẹt vĩnh viễn — xem Open questions #14 |
| 12 | 3 | Lỗi (service-to-service, không hiển thị người dùng cuối) | Mã băm liên service không khớp cửa sổ thời gian hợp lệ | (không nêu câu cụ thể — mã lỗi HASH_INCORRECT_CODE) | Từ chối toàn bộ request callback |
| 13 | 3 | Cảnh báo (service-to-service) | Hoá đơn đang được một request khác xử lý (khoá chưa nhả) | (không nêu câu cụ thể — mã lỗi BILL_COMPLETE_REPLACE_PROCESSING) | Từ chối cả lô hoá đơn trong request; nhả khoá nếu xử lý lỗi để thử lại |
| 14 | 3 | Thông báo | Chặng 3 xử lý xong, đơn cũ chuyển Bị thay thế | "Thay thế đơn hàng {mã đơn cũ} bằng đơn hàng {mã đơn mới}" | Gửi thông báo cho mọi người dùng trong công ty; tính lùi điểm/hạng thẻ đơn cũ (lần 2) |

### 4.5. FR-05 – Huỷ đơn hàng

#### 4.5.1. Màn hình chức năng

Chưa có Figma cho chức năng này — nội dung dưới đây chỉ là khung màn hình/control suy luận từ nghiệp vụ huỷ đơn (6 API), cần UX/PO xác nhận lại thiết kế thật. Các dòng suy luận được đánh dấu [ASSUMPTION].

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Màn hình | Danh sách đơn hàng (bán hàng) | Nơi người dùng chọn đơn và thao tác huỷ. [ASSUMPTION] vị trí màn hình — nguồn không có giao diện kèm theo, chỉ có API. |
| 2 | Nút | "Huỷ đơn" (trên dòng đơn / màn chi tiết đơn) | Tuỳ trạng thái đơn mà gọi API huỷ đơn chưa hoàn thành hoặc huỷ đơn đã hoàn thành. |
| 3 | Popup | Xác nhận huỷ đơn | [ASSUMPTION] hệ thống có bước xác nhận trước khi gọi API huỷ — nguồn không mô tả giao diện, chỉ suy ra từ việc API nhận tham số lý do huỷ. |
| 4 | Trường nhập | Lý do huỷ đơn | Nội dung được lưu vào đơn khi huỷ đơn đã hoàn thành. [ASSUMPTION] có bắt buộc nhập hay không — nguồn không nêu rõ. (BR-ban-hang-05-021) |
| 5 | Trường chọn | Phương thức hoàn tiền / nguồn tiền hoàn | Hiện khi đơn đã hoàn thành có phần đã thu bằng tiền; riêng cửa hàng kinh doanh xăng dầu bắt buộc chọn nguồn tiền có sẵn (không phải điểm/thẻ) hoặc nhập tên nguồn tiền "khác" mới. (BR-ban-hang-05-014) |
| 6 | Trường nhập | Phân bổ lô trả về | Hiện khi đơn có dòng hàng theo dõi lô mà chưa gắn lô sẵn — người dùng phải chỉ định trả về lô nào, tổng số lượng phải khớp đúng số lượng trên đơn. (BR-ban-hang-05-010) |
| 7 | Màn hình | Huỷ hàng loạt (theo bộ lọc hoặc theo danh sách id) | Bộ lọc gồm: trạng thái, khoảng ngày, từ khoá, khu vực/bàn, nhóm hàng, sản phẩm, trạng thái thanh toán, hoặc chọn tất cả; giới hạn tối đa 50 đơn một lần. (BR-ban-hang-05-015) |
| 8 | Nút | "Huỷ hàng loạt" | Gọi API huỷ nhiều đơn theo kết quả bộ lọc hoặc danh sách id đã chọn; một đơn lỗi không chặn các đơn khác. (BR-ban-hang-05-015) |
| 9 | (không có màn hình) | Dịch vụ hoá đơn gọi huỷ | Đây là lệnh gọi service-to-service (hệ thống hoá đơn điện tử gọi ngược về EasyPOS khi hoá đơn bị huỷ bên ngoài), không có giao diện người dùng tương ứng trong EasyPOS. |

#### 4.5.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Cho phép người dùng (nhân viên bán hàng/thu ngân) huỷ một hoặc nhiều đơn hàng đã tạo trên hệ thống bán hàng, đồng thời hệ thống tự động hoàn tác (gỡ lại) các thay đổi về tồn kho, tiền, công nợ, điểm/hạng thẻ, hoá đơn điện tử... đã ghi nhận khi bán đơn đó; đồng thời cho phép hệ thống hoá đơn điện tử gọi ngược về để đồng bộ huỷ đơn tương ứng khi hoá đơn bị huỷ ở bên ngoài. |
| Điều kiện kích hoạt | Đơn hàng tồn tại, thuộc đúng công ty đang đăng nhập (hoặc được xác thực hợp lệ bằng mã băm khi dịch vụ hoá đơn gọi), và đang ở trạng thái cho phép huỷ theo từng API tương ứng. |

Tài liệu nguồn mô tả 6 API huỷ với 3 bộ luật khác nhau (huỷ đơn chưa hoàn thành / huỷ đơn đã hoàn thành / huỷ hàng loạt), cộng thêm nhánh dịch vụ hoá đơn gọi về. Trình bày theo 3 luồng dưới đây.

**Main flow – Luồng chính** (huỷ 1 đơn đã hoàn thành qua màn hình, happy path — bộ luật kiểm tra đầy đủ nhất)

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Người dùng chọn một đơn đã hoàn thành trên danh sách đơn, bấm "Huỷ đơn" | Hiển thị popup xác nhận huỷ đơn, cho nhập lý do huỷ và chọn phương thức/nguồn tiền hoàn nếu đơn có phần đã thu bằng tiền [ASSUMPTION về giao diện cụ thể] |
| 2 | Người dùng xác nhận huỷ | Kiểm tra đơn tồn tại, đúng công ty, đang ở trạng thái Đã hoàn thành/Bị thay thế/Thay thế (BR-ban-hang-05-002), và chưa có yêu cầu huỷ nào khác cho đơn này trong 3 phút gần nhất (BR-ban-hang-05-006) |
| 3 | — | Kiểm tra tiếp: liệu trình của đơn chưa được sử dụng buổi nào (BR-ban-hang-05-008), phiếu bảo hành phát sinh từ đơn chưa được sử dụng (BR-ban-hang-05-009), hoá đơn thay thế liên quan (nếu có) không đang ở trạng thái chờ kiểm tra thuế (BR-ban-hang-05-007), hàng theo lô đã được phân bổ đủ số lượng (BR-ban-hang-05-010) |
| 4 | — | Gọi đối tác vận chuyển huỷ vận đơn nếu đơn có giao hàng, kiểm tra vận đơn đang ở trạng thái cho phép huỷ (BR-ban-hang-05-011) |
| 5 | — | Kiểm tra trạng thái hoá đơn điện tử của đơn (nhà cung cấp, trạng thái phát hành, trạng thái thuế) để xác định cách xử lý hoá đơn tương ứng (BR-ban-hang-05-012) |
| 6 | — | Thực hiện trong một giao dịch: chuyển đơn sang trạng thái Đã huỷ, công nợ đơn về không nợ, hoàn tồn kho theo lô/nguyên vật liệu (trừ dòng thuộc liệu trình), tạo phiếu chi hoàn tiền cho phần đã thu bằng tiền kèm lịch sử chi, giảm công nợ khách còn nợ kèm phiếu trả nợ, tính lại hạng thẻ/điểm, trả IMEI/serial về chưa bán, xoá phiếu bảo hành, trả lịch đặt phòng, xoá liệu trình còn sót, tạo phiếu nhập kho huỷ hàng (BR-ban-hang-05-013) |
| 7 | — | Xử lý hoá đơn điện tử theo kết quả bước 5 (xoá hoá đơn ở hệ thống bán hàng, hoặc gửi yêu cầu sang hệ thống hoá đơn điện tử) |
| 8 | — | Trả kết quả huỷ đơn thành công, cập nhật danh sách đơn hiển thị trạng thái Đã huỷ |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Đơn đang ở trạng thái chưa hoàn thành (chưa trừ kho, chưa thu tiền) được huỷ (BR-ban-hang-05-002) | Huỷ theo nhánh "đơn chưa hoàn thành": báo bếp huỷ món đang/đã chế biến (nếu bật bếp), đổi trạng thái đơn sang Đã huỷ, huỷ vận đơn nếu có, giải phóng lịch đặt phòng và IMEI/serial đã gắn (BR-ban-hang-05-005); không hoàn tồn kho, không tạo phiếu chi, không đụng công nợ/hạng thẻ/hoá đơn vì các giá trị này chưa được ghi nhận lúc đơn chưa hoàn thành (BR-ban-hang-05-004) |
| 2 | Người dùng chọn huỷ nhiều đơn cùng lúc theo bộ lọc (trạng thái, ngày, từ khoá, khu vực/bàn, nhóm hàng, sản phẩm, trạng thái thanh toán) hoặc chọn tất cả, tối đa 50 đơn (BR-ban-hang-05-015) | Khoá từng đơn trong 5 phút (BR-ban-hang-05-006), phân loại từng đơn theo trạng thái hoá đơn, huỷ các đơn hợp lệ và hoàn tác gộp (đổi trạng thái, hoàn tồn kho cho đơn đã hoàn thành theo lô sẵn có, tạo phiếu chi/giảm công nợ nếu đơn có tiền đã thu, tính lại hạng thẻ nếu khách còn thẻ thành viên) (BR-ban-hang-05-017); một đơn lỗi không chặn các đơn khác, trả về kết quả đếm số đơn thành công/thất bại (BR-ban-hang-05-015) |
| 3 | Người dùng/hệ thống gửi yêu cầu huỷ theo danh sách id các đơn | [Lỗi đã biết trong nguồn] Cơ chế khoá nội bộ khiến từng đơn trong danh sách bị hệ thống tự coi là trùng lặp với chính nó, nên trên thực tế không đơn nào được huỷ; vận đơn của từng đơn (nếu có) vẫn bị gọi huỷ bên đối tác vận chuyển; hệ thống trả kết quả rỗng, không báo lỗi rõ ràng cho người dùng — xem Open question |
| 4 | Hệ thống hoá đơn điện tử gọi ngược về để đồng bộ huỷ đơn (khách huỷ hoá đơn bên hệ thống hoá đơn trước) | Xác thực bằng mã băm (không cần đăng nhập) (BR-ban-hang-05-019), bỏ qua kiểm tra liệu trình đã sử dụng; chỉ kiểm tra một điều kiện về trạng thái thuế của hoá đơn; nếu hoá đơn đã phát hành thì đổi trạng thái hoá đơn sang Đã huỷ (không gọi lại hệ thống hoá đơn điện tử); lưu thông báo gửi cho người tạo đơn (BR-ban-hang-05-020); các phần hoàn tác còn lại giống huỷ đơn đã hoàn thành qua màn hình |
| 5 | Hoá đơn điện tử của đơn chưa phát hành (nháp) hoặc không tìm thấy trên hệ thống hoá đơn | Cho phép huỷ đơn; xoá hoá đơn ở hệ thống bán hàng (gỡ khỏi hàng đợi chờ xử lý nếu có); nếu nhà cung cấp là EasyInvoice và hoá đơn đang nháp, sau khi huỷ xong gửi yêu cầu báo hệ thống hoá đơn xoá hoá đơn chưa ký; nếu nhà cung cấp khác EasyInvoice thì chỉ xoá ở hệ thống bán hàng, người dùng tự xoá hoá đơn bên trang hoá đơn điện tử |
| 6 | Hoá đơn đã phát hành nhưng thuộc nguồn "hoá đơn bán hàng", hoặc hoá đơn đã phát hành nhưng không hợp lệ về thuế (riêng nhà cung cấp EasyInvoice) | Vẫn cho phép huỷ đơn; chỉ xoá hoá đơn ở hệ thống bán hàng (trường hợp nguồn hoá đơn bán hàng) hoặc giữ nguyên hoá đơn, không gọi hệ thống hoá đơn điện tử (trường hợp không hợp lệ về thuế) |
| 7 | Đơn thuộc cửa hàng kinh doanh xăng dầu, huỷ đơn đã hoàn thành có hoàn tiền | Yêu cầu người dùng chọn nguồn tiền hoàn có sẵn (không được là điểm hoặc thẻ) hoặc nhập tên một nguồn tiền "khác" mới trước khi thực hiện hoàn tác tiền (BR-ban-hang-05-014) |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1 | Đơn không tồn tại, hoặc không thuộc công ty đang đăng nhập (mọi API) | (nguồn không nêu câu toast cụ thể — cần PO/Dev xác nhận; mã lỗi nội bộ: BILL_NOT_EXIST) | Từ chối huỷ, không thay đổi dữ liệu |
| 2 | Huỷ đơn chưa hoàn thành: mã đơn gửi lên không khớp mã đơn lưu trên hệ thống | (nguồn không nêu câu toast cụ thể) | Hệ thống trả kết quả như "đơn không tồn tại" — **lưu ý:** trường hợp này hệ thống trả cờ thành công (status = true) dù chưa huỷ, có rủi ro màn hình hiểu nhầm là đã huỷ thành công — cần PO/Dev xác nhận |
| 3 | Huỷ đơn chưa hoàn thành: đơn đang ở trạng thái Đã hoàn thành hoặc Đã huỷ (BR-ban-hang-05-002) | (nguồn không nêu câu toast cụ thể; mã lỗi: BILL_NOT_CANCEL) | Từ chối huỷ |
| 4 | Huỷ đơn chưa hoàn thành: đơn đã được gộp vào đơn khác | (nguồn không nêu câu toast cụ thể; mã lỗi: BILL_ALREADY_MERGE) | Từ chối huỷ |
| 5 | Huỷ đơn chưa hoàn thành: cửa hàng bật bếp và có món đã trả cho khách (số lượng đã giao lớn hơn 0) | (nguồn không nêu câu toast cụ thể; mã lỗi: BILL_NOT_CANCEL) | Từ chối huỷ |
| 6 | Huỷ đơn đã hoàn thành: đơn có liệu trình (gói dịch vụ) đã được sử dụng ít nhất một buổi (BR-ban-hang-05-008) | (nguồn không nêu câu toast cụ thể; mã lỗi: CANNOT_CANCEL_BILL_WITH_USED_TREATMENT) | Từ chối huỷ cả đơn; lưu ý nếu liệu trình chưa dùng buổi nào thì toàn bộ liệu trình của đơn bị xoá ngay khi qua bước kiểm tra này, kể cả khi huỷ đơn thất bại ở bước sau |
| 7 | Dịch vụ hoá đơn gọi huỷ: thiếu mã băm xác thực hoặc mã băm không đúng (BR-ban-hang-05-019) | (nguồn không nêu câu toast cụ thể; mã lỗi: HASH_CODE_NOT_NULL / HASH_INCORRECT_CODE) | Từ chối xử lý yêu cầu |
| 8 | Huỷ đơn đã hoàn thành: đơn không ở trạng thái Đã hoàn thành/Bị thay thế/Thay thế (BR-ban-hang-05-002) | (nguồn không nêu câu toast cụ thể; mã lỗi: BILL_NOT_EXIST) | Từ chối huỷ, coi như đơn không tồn tại |
| 9 | Huỷ đơn đã hoàn thành: đơn đã có một yêu cầu huỷ khác trong vòng 3 phút gần nhất (BR-ban-hang-05-006) | (nguồn không nêu câu toast cụ thể; mã lỗi: BILL_NOT_EXIST) | Từ chối huỷ lần gọi sau; lưu ý hệ thống vẫn gọi huỷ vận đơn ở đối tác vận chuyển dù không huỷ đơn |
| 10 | Huỷ đơn đã hoàn thành: phiếu bảo hành phát sinh từ đơn đã được sử dụng (khách đã mang hàng đi bảo hành) (BR-ban-hang-05-009) | (nguồn không nêu câu toast cụ thể, chỉ có mã lỗi kèm tên sản phẩm: WARRANTY_TICKET_USED: <tên sản phẩm>) | Từ chối huỷ |
| 11 | Huỷ đơn đã hoàn thành: hoá đơn thay thế/bị thay thế liên quan đang ở trạng thái thuế "đang kiểm tra" (BR-ban-hang-05-007) | (nguồn không nêu câu toast cụ thể; mã lỗi: BILL_NOT_CANCEL) | Từ chối huỷ |
| 12 | Huỷ đơn đã hoàn thành: hàng theo dõi lô mà dòng hàng chưa gắn lô sẵn, và số lượng phân bổ trả về không bằng đúng số lượng trên đơn (BR-ban-hang-05-010) | (nguồn không nêu câu toast cụ thể; mã lỗi: ERROR_BATCH_REQUIRED_ALLOCATION) | Từ chối huỷ, yêu cầu người dùng chỉ định lại phân bổ lô |
| 13 | Đơn có vận đơn đang ở trạng thái không cho phép huỷ (đang giao, đã giao...) (BR-ban-hang-05-011) | (nguồn không nêu câu toast cụ thể; mã lỗi: DELIVERY_CANCEL_STATUS_INVALID) | Từ chối huỷ đơn |
| 14 | Hoá đơn đã phát hành và hợp lệ về thuế, nhà cung cấp hoá đơn là EasyInvoice | (nguồn không nêu câu toast cụ thể; mã lỗi: CANCEL_BILL_INVOICE_VALID_NOT_ALLOWED) | Từ chối huỷ — phải xử lý hoá đơn (huỷ/thay thế) bên hệ thống hoá đơn trước (BR-ban-hang-05-012) |
| 15 | Hoá đơn đã phát hành, trạng thái thuế khác (không phải hợp lệ/không hợp lệ), nhà cung cấp EasyInvoice | (nguồn không nêu câu toast cụ thể; mã lỗi: CANCEL_BILL_INVOICE_PUBLISHED_NOT_ALLOWED) | Từ chối huỷ |
| 16 | Hoá đơn đã phát hành (mọi trạng thái thuế), nhà cung cấp VTE/NGP | (nguồn không nêu câu toast cụ thể; mã lỗi: CANCEL_BILL_INVOICE_VALID_NOT_ALLOWED) | Từ chối huỷ |
| 17 | Gọi hệ thống EasyInvoice để kiểm tra trạng thái hoá đơn bị lỗi xác thực (401) | (nguồn không nêu câu toast cụ thể; mã lỗi: CANCEL_BILL_CHECK_INVOICE_UNAUTHORIZED) | Từ chối huỷ |
| 18 | Gọi hệ thống EasyInvoice lỗi khác hoặc thiếu cấu hình | (nguồn không nêu câu toast cụ thể; mã lỗi: CANCEL_BILL_CHECK_INVOICE_FAILED) | Từ chối huỷ |
| 19 | Dịch vụ hoá đơn gọi huỷ: hoá đơn đang ở trạng thái thuế "đang kiểm tra", hoặc "chưa có kết quả" mà đã có số hoá đơn | (nguồn không nêu câu toast cụ thể; mã lỗi: CANCEL_BILL_INVALID) | Từ chối huỷ |
| 20 | Cửa hàng xăng dầu: nguồn tiền hoàn người dùng chọn/nhập không hợp lệ (BR-ban-hang-05-014) | (nguồn không nêu câu toast cụ thể; mã lỗi: PAYMENT_SOURCE_NOT_FOUND) | Từ chối, yêu cầu chọn/nhập lại nguồn tiền hoàn |
| 21 | Huỷ hàng loạt: danh sách đơn sau khi lọc vượt quá 50 đơn (BR-ban-hang-05-015) | (nguồn không nêu câu toast cụ thể; mã lỗi: NUMBER_OF_INVOICES_EXCEEDS_THE_ALLOWED) | Từ chối toàn bộ yêu cầu huỷ hàng loạt |
| 22 | Huỷ hàng loạt: lỗi xác thực mã băm (khi dịch vụ hoá đơn gọi) hoặc lỗi khác ở bước đầu xử lý | (nguồn không nêu câu toast cụ thể; mã lỗi gộp chung: CANCEL_LIST_BILL_FAIL) | Từ chối toàn bộ yêu cầu, không phân biệt lý do cụ thể cho người dùng |
| 23 | Huỷ hàng loạt: một đơn trong danh sách đang có yêu cầu huỷ khác xử lý trong vòng 5 phút (BR-ban-hang-05-006) | (nguồn không nêu câu toast cụ thể; mã lỗi: BILL_CANCEL_PROCESSING) | Từ chối toàn bộ lô huỷ hàng loạt chứa đơn đó |
| 24 | Huỷ hàng loạt: hoá đơn của một đơn trong lô ở trạng thái thuế chưa có kết quả/đang kiểm tra/không hợp lệ (BR-ban-hang-05-018) | (nguồn không nêu câu toast cụ thể; mã lỗi: COMPLETED_ORDER_INVALID_INVOICE_STATUS) | Đơn đó bị loại khỏi kết quả huỷ, các đơn khác trong lô tiếp tục xử lý |
| 25 | Huỷ hàng loạt: hoá đơn của một đơn trong lô đang ở trạng thái nháp (BR-ban-hang-05-018) | (nguồn không nêu câu toast cụ thể; mã lỗi: INVOICE_JUST_CREATED) | Đơn đó bị loại khỏi kết quả huỷ |
| 26 | Huỷ hàng loạt: hoá đơn của một đơn trong lô đã phát hành và hợp lệ về thuế (BR-ban-hang-05-018) | (nguồn không nêu câu toast cụ thể; mã lỗi: COMPLETED_ORDER_AND_PULISHED_INVOICE) | Đơn đó bị loại khỏi kết quả huỷ |
| 27 | Huỷ đơn đã hoàn thành: giao dịch hoàn tác gặp lỗi ở bước cuối (ví dụ lỗi tạo phiếu nhập kho huỷ hàng) | (nguồn không nêu câu toast cụ thể — người dùng chỉ nhận lỗi hệ thống chung chung) | Toàn bộ thay đổi trong giao dịch bị huỷ bỏ, nhưng lỗi gốc bị nuốt nên hệ thống trả lỗi không rõ nguyên nhân; vận đơn (nếu có) đã bị huỷ bên đối tác vận chuyển trước đó và không được khôi phục lại; khoá chống bấm trùng không được nhả — xem Open question |
| 28 | Huỷ theo danh sách id (lỗi đã biết trong nguồn) | (nguồn không nêu câu toast cụ thể) | Hệ thống trả kết quả rỗng, không báo lỗi, khiến người dùng không biết đơn chưa được huỷ |

#### 4.5.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-ban-hang-05-001 | Hệ thống có 6 API huỷ đơn, chia theo 2 trục: đơn chưa hoàn thành hay đã hoàn thành, và người gọi là người dùng trên phần mềm bán hàng hay dịch vụ hoá đơn điện tử gọi về; mỗi nhóm áp dụng một bộ điều kiện kiểm tra khác nhau. |
| BR-ban-hang-05-002 | Huỷ đơn chưa hoàn thành chỉ áp dụng cho đơn ở trạng thái chưa hoàn thành; huỷ đơn đã hoàn thành (qua màn hình hoặc dịch vụ hoá đơn) chỉ áp dụng cho đơn ở trạng thái Đã hoàn thành, Bị thay thế hoặc Thay thế; huỷ hàng loạt áp dụng cho mọi trạng thái trừ đơn đã huỷ (bỏ qua, không báo lỗi). |
| BR-ban-hang-05-003 | [Lưu ý rủi ro] Hiện tại cả 6 API huỷ đơn đều đang tắt kiểm tra phân quyền: bất kỳ người dùng đã đăng nhập nào cũng gọi được các API huỷ đơn chưa/đã hoàn thành và huỷ hàng loạt trên màn hình; hai API dành cho dịch vụ hoá đơn không yêu cầu đăng nhập, chỉ cần xác thực đúng mã băm — cần PO/Dev xác nhận đây có phải tình trạng tạm thời. |
| BR-ban-hang-05-004 | Huỷ đơn chưa hoàn thành không hoàn tồn kho, không tạo phiếu chi, không đụng công nợ, hạng thẻ hay hoá đơn, vì các giá trị này chưa được ghi nhận khi đơn chưa hoàn thành. |
| BR-ban-hang-05-005 | Huỷ đơn chưa hoàn thành thực hiện: báo bếp huỷ các món đang/đã chế biến (nếu cửa hàng bật bếp), đổi trạng thái đơn sang Đã huỷ, huỷ vận đơn nếu có, giải phóng lịch đặt phòng/lịch lưu trú và số IMEI/serial đã gắn vào đơn. |
| BR-ban-hang-05-006 | Mỗi đơn chỉ được chấp nhận một yêu cầu huỷ trong vòng 3 phút (huỷ đơn đã hoàn thành qua màn hình hoặc dịch vụ hoá đơn) hoặc 5 phút (huỷ hàng loạt); yêu cầu huỷ lặp lại trong khoảng thời gian đó bị từ chối. |
| BR-ban-hang-05-007 | Huỷ đơn đã hoàn thành qua màn hình phải thoả đủ các điều kiện: đơn chưa có liệu trình đã sử dụng, xác định đúng người gọi, đơn tồn tại và đúng trạng thái cho phép, không trùng yêu cầu huỷ gần đây, phiếu bảo hành phát sinh từ đơn chưa được sử dụng, hoá đơn thay thế liên quan không đang chờ kiểm tra thuế, hàng theo lô được phân bổ đủ số lượng, vận đơn (nếu có) còn ở trạng thái cho phép huỷ. |
| BR-ban-hang-05-008 | Đơn có liệu trình (gói dịch vụ) đã được sử dụng ít nhất một buổi không được huỷ cả đơn; nếu chưa dùng buổi nào, toàn bộ liệu trình của đơn bị xoá ngay khi qua bước kiểm tra này. |
| BR-ban-hang-05-009 | Đơn có phiếu bảo hành đã được khách sử dụng (đã mang hàng đi bảo hành) thì không được huỷ. |
| BR-ban-hang-05-010 | Sản phẩm có theo dõi lô mà dòng hàng trong đơn chưa gắn sẵn lô thì người dùng phải chỉ định phân bổ trả về lô nào; tổng số lượng phân bổ phải bằng đúng số lượng trên đơn theo từng cặp đơn vị tính và kho. |
| BR-ban-hang-05-011 | Đơn có giao hàng qua đối tác vận chuyển phải được gọi huỷ vận đơn trước khi huỷ đơn; nếu vận đơn đang ở trạng thái không cho phép huỷ (đang giao, đã giao...) thì việc huỷ đơn cũng bị chặn. |
| BR-ban-hang-05-012 | Hoá đơn điện tử đã phát hành và hợp lệ về thuế là ranh giới cứng: muốn huỷ đơn thì phải xử lý hoá đơn (huỷ hoặc thay thế) bên hệ thống hoá đơn điện tử trước; kết quả xử lý hoá đơn còn phụ thuộc nhà cung cấp hoá đơn (EasyInvoice hay VTE/NGP) và trạng thái phát hành/trạng thái thuế của hoá đơn. |
| BR-ban-hang-05-013 | Khi huỷ đơn đã hoàn thành thành công, hệ thống hoàn tác trong một giao dịch duy nhất: đổi trạng thái đơn sang Đã huỷ, công nợ đơn về không nợ, hoàn tồn kho theo lô/nguyên vật liệu (trừ dòng thuộc liệu trình), tạo phiếu chi hoàn tiền phần đã thu bằng tiền kèm lịch sử chi, giảm công nợ khách còn nợ kèm phiếu trả nợ, tính lại hạng thẻ/điểm, trả IMEI/serial về chưa bán, xoá phiếu bảo hành, trả lịch đặt phòng, xoá liệu trình còn sót, tạo phiếu nhập kho huỷ hàng. |
| BR-ban-hang-05-014 | Riêng cửa hàng kinh doanh xăng dầu, khi hoàn tiền phải chọn nguồn tiền hoàn có sẵn (không được là điểm hoặc thẻ) hoặc nhập tên một nguồn tiền "khác" mới; nguồn không hợp lệ bị từ chối. |
| BR-ban-hang-05-015 | Huỷ hàng loạt chọn đơn theo bộ lọc (trạng thái, ngày, từ khoá, khu vực/bàn, nhóm hàng, sản phẩm, trạng thái thanh toán, chọn tất cả) hoặc theo danh sách id, giới hạn tối đa 50 đơn mỗi lần; một đơn lỗi không chặn các đơn còn lại, kết quả trả về số lượng đơn thành công/thất bại. |
| BR-ban-hang-05-016 | Huỷ hàng loạt là bộ luật riêng, nhẹ hơn huỷ đơn lẻ: không kiểm tra liệu trình đã sử dụng, phiếu bảo hành đã sử dụng, phân bổ lô, hoá đơn thay thế đang kiểm tra thuế, vận đơn; không hoàn tác IMEI/serial, lịch đặt phòng, phiếu bảo hành, liệu trình, nguyên vật liệu. |
| BR-ban-hang-05-017 | Huỷ hàng loạt chỉ hoàn tồn kho cho đơn đã hoàn thành (đơn chưa hoàn thành chưa trừ kho nên không hoàn); chỉ tính lại hạng thẻ nếu khách hàng còn đang có thẻ thành viên và tên khách trên đơn khớp với tên khách hiện tại. |
| BR-ban-hang-05-018 | Huỷ hàng loạt từ chối xử lý các đơn có hoá đơn đang ở trạng thái nháp, hoặc trạng thái thuế chưa có kết quả/đang kiểm tra/không hợp lệ, hoặc đã phát hành và hợp lệ về thuế — các đơn này bị loại khỏi kết quả huỷ của lô. |
| BR-ban-hang-05-019 | API dành cho dịch vụ hoá đơn (huỷ hàng loạt và huỷ một đơn) phải xác thực bằng mã băm hợp lệ theo cửa sổ thời gian 10 phút hiện tại hoặc 10 phút liền trước, không yêu cầu đăng nhập người dùng. |
| BR-ban-hang-05-020 | Khi dịch vụ hoá đơn gọi huỷ một đơn, hệ thống lưu một thông báo gửi cho người tạo đơn, nội dung nguyên văn: "Hệ thống đã huỷ đơn hàng {mã đơn} thành công {thông tin bổ sung}". |
| BR-ban-hang-05-021 | [ASSUMPTION] Lý do huỷ đơn do người dùng nhập (nếu có) được lưu lại trên đơn khi huỷ đơn đã hoàn thành qua màn hình — nguồn không nêu rõ trường này có bắt buộc nhập hay không. |

#### 4.5.4. Danh mục đầy đủ Toast/Popup — FR-05

| STT | Loại (Lỗi/Cảnh báo/Thông báo/Xác nhận) | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn, hoặc ghi "(không nêu câu cụ thể)") | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | Đơn không tồn tại / không thuộc công ty đang đăng nhập (mọi API huỷ đơn lẻ) | (không nêu câu cụ thể — mã lỗi: BILL_NOT_EXIST) | Không huỷ, không thay đổi dữ liệu |
| 2 | Lỗi | Huỷ đơn chưa hoàn thành: mã đơn gửi lên không khớp mã đơn lưu trên hệ thống | (không nêu câu cụ thể) | Trả kết quả như đơn không tồn tại; [lưu ý] trả cờ thành công dù chưa huỷ — cần xác nhận |
| 3 | Lỗi | Huỷ đơn chưa hoàn thành: đơn đã hoàn thành hoặc đã huỷ | (không nêu câu cụ thể — mã lỗi: BILL_NOT_CANCEL) | Từ chối huỷ |
| 4 | Lỗi | Huỷ đơn chưa hoàn thành: đơn đã bị gộp vào đơn khác | (không nêu câu cụ thể — mã lỗi: BILL_ALREADY_MERGE) | Từ chối huỷ |
| 5 | Lỗi | Huỷ đơn chưa hoàn thành: có món đã trả cho khách (bật bếp) | (không nêu câu cụ thể — mã lỗi: BILL_NOT_CANCEL) | Từ chối huỷ |
| 6 | Lỗi | Huỷ đơn đã hoàn thành: liệu trình của đơn đã được sử dụng | (không nêu câu cụ thể — mã lỗi: CANNOT_CANCEL_BILL_WITH_USED_TREATMENT) | Từ chối huỷ cả đơn; nếu chưa dùng buổi nào thì liệu trình vẫn bị xoá ngay |
| 7 | Lỗi | Dịch vụ hoá đơn gọi huỷ: thiếu/sai mã băm xác thực | (không nêu câu cụ thể — mã lỗi: HASH_CODE_NOT_NULL / HASH_INCORRECT_CODE) | Từ chối xử lý |
| 8 | Lỗi | Huỷ đơn đã hoàn thành: đơn không ở trạng thái cho phép (khác Đã hoàn thành/Bị thay thế/Thay thế) | (không nêu câu cụ thể — mã lỗi: BILL_NOT_EXIST) | Từ chối, coi như đơn không tồn tại |
| 9 | Cảnh báo | Huỷ đơn đã hoàn thành: đã có yêu cầu huỷ khác trong 3 phút gần nhất | (không nêu câu cụ thể — mã lỗi: BILL_NOT_EXIST) | Từ chối lần gọi sau; vận đơn vẫn bị gọi huỷ |
| 10 | Lỗi | Huỷ đơn đã hoàn thành: phiếu bảo hành phát sinh từ đơn đã được sử dụng | (không nêu câu cụ thể — mã lỗi kèm tên sản phẩm: WARRANTY_TICKET_USED: <tên sản phẩm>) | Từ chối huỷ |
| 11 | Lỗi | Huỷ đơn đã hoàn thành: hoá đơn thay thế/bị thay thế liên quan đang chờ kiểm tra thuế | (không nêu câu cụ thể — mã lỗi: BILL_NOT_CANCEL) | Từ chối huỷ |
| 12 | Lỗi | Huỷ đơn đã hoàn thành: hàng theo lô chưa phân bổ đủ số lượng | (không nêu câu cụ thể — mã lỗi: ERROR_BATCH_REQUIRED_ALLOCATION) | Từ chối huỷ, yêu cầu chỉ định lại phân bổ lô |
| 13 | Lỗi | Vận đơn đang ở trạng thái không cho phép huỷ | (không nêu câu cụ thể — mã lỗi: DELIVERY_CANCEL_STATUS_INVALID) | Từ chối huỷ đơn |
| 14 | Lỗi | Hoá đơn đã phát hành và hợp lệ về thuế (nhà cung cấp EasyInvoice) | (không nêu câu cụ thể — mã lỗi: CANCEL_BILL_INVOICE_VALID_NOT_ALLOWED) | Từ chối huỷ |
| 15 | Lỗi | Hoá đơn đã phát hành, trạng thái thuế khác (nhà cung cấp EasyInvoice) | (không nêu câu cụ thể — mã lỗi: CANCEL_BILL_INVOICE_PUBLISHED_NOT_ALLOWED) | Từ chối huỷ |
| 16 | Lỗi | Hoá đơn đã phát hành (mọi trạng thái thuế), nhà cung cấp VTE/NGP | (không nêu câu cụ thể — mã lỗi: CANCEL_BILL_INVOICE_VALID_NOT_ALLOWED) | Từ chối huỷ |
| 17 | Lỗi | Gọi EasyInvoice kiểm tra hoá đơn bị lỗi xác thực (401) | (không nêu câu cụ thể — mã lỗi: CANCEL_BILL_CHECK_INVOICE_UNAUTHORIZED) | Từ chối huỷ |
| 18 | Lỗi | Gọi EasyInvoice lỗi khác/thiếu cấu hình | (không nêu câu cụ thể — mã lỗi: CANCEL_BILL_CHECK_INVOICE_FAILED) | Từ chối huỷ |
| 19 | Lỗi | Dịch vụ hoá đơn gọi huỷ: hoá đơn đang kiểm tra thuế hoặc chưa có kết quả mà đã có số hoá đơn | (không nêu câu cụ thể — mã lỗi: CANCEL_BILL_INVALID) | Từ chối huỷ |
| 20 | Lỗi | Cửa hàng xăng dầu: nguồn tiền hoàn không hợp lệ | (không nêu câu cụ thể — mã lỗi: PAYMENT_SOURCE_NOT_FOUND) | Từ chối, yêu cầu chọn/nhập lại nguồn tiền |
| 21 | Lỗi | Huỷ hàng loạt: danh sách đơn sau khi lọc vượt quá 50 đơn | (không nêu câu cụ thể — mã lỗi: NUMBER_OF_INVOICES_EXCEEDS_THE_ALLOWED) | Từ chối toàn bộ yêu cầu |
| 22 | Lỗi | Huỷ hàng loạt: lỗi xác thực hoặc lỗi khác ở bước đầu xử lý | (không nêu câu cụ thể — mã lỗi gộp chung: CANCEL_LIST_BILL_FAIL) | Từ chối toàn bộ yêu cầu, không phân biệt lý do cụ thể |
| 23 | Cảnh báo | Huỷ hàng loạt: một đơn trong danh sách đang có yêu cầu huỷ khác xử lý trong 5 phút | (không nêu câu cụ thể — mã lỗi: BILL_CANCEL_PROCESSING) | Từ chối toàn bộ lô chứa đơn đó |
| 24 | Lỗi | Huỷ hàng loạt: hoá đơn của đơn ở trạng thái thuế chưa có kết quả/đang kiểm tra/không hợp lệ | (không nêu câu cụ thể — mã lỗi: COMPLETED_ORDER_INVALID_INVOICE_STATUS) | Đơn bị loại khỏi kết quả huỷ, các đơn khác tiếp tục xử lý |
| 25 | Lỗi | Huỷ hàng loạt: hoá đơn của đơn đang ở trạng thái nháp | (không nêu câu cụ thể — mã lỗi: INVOICE_JUST_CREATED) | Đơn bị loại khỏi kết quả huỷ |
| 26 | Lỗi | Huỷ hàng loạt: hoá đơn của đơn đã phát hành và hợp lệ về thuế | (không nêu câu cụ thể — mã lỗi: COMPLETED_ORDER_AND_PULISHED_INVOICE) | Đơn bị loại khỏi kết quả huỷ |
| 27 | Lỗi | Huỷ đơn đã hoàn thành: giao dịch hoàn tác gặp lỗi ở bước cuối | (không nêu câu cụ thể — người dùng chỉ nhận lỗi hệ thống chung chung) | Mọi thay đổi trong giao dịch bị huỷ bỏ, nhưng vận đơn (nếu có) đã bị huỷ bên đối tác trước đó không được khôi phục; khoá chống bấm trùng không được nhả |
| 28 | Cảnh báo (lỗi hệ thống đã biết) | Huỷ theo danh sách id: cơ chế khoá khiến không đơn nào thực sự được huỷ | (không nêu câu cụ thể — hệ thống trả kết quả rỗng, không báo lỗi) | Không huỷ đơn nào; vận đơn (nếu có) của từng đơn vẫn bị gọi huỷ |
| 29 | Thông báo | Huỷ đơn thành công (mọi API) | (không nêu câu cụ thể hiển thị trên màn hình — chỉ có mã kết quả thành công nội bộ) | Cập nhật trạng thái đơn và toàn bộ hoàn tác tương ứng |
| 30 | Thông báo (gửi nội bộ cho người tạo đơn) | Dịch vụ hoá đơn gọi huỷ một đơn thành công | "Hệ thống đã huỷ đơn hàng {mã đơn} thành công {thông tin bổ sung}" | Lưu thông báo cho người tạo đơn (không hiển thị toast cho người đang thao tác vì không có người dùng đăng nhập ở nhánh này) |
| 31 | Xác nhận [ASSUMPTION] | Trước khi gọi API huỷ đơn | (nguồn không mô tả câu chữ popup xác nhận cụ thể — chỉ suy ra từ việc có trường lý do huỷ được lưu lại) | Cần UX/PO xác nhận thiết kế popup thật |

### 4.6. FR-06 – Xoá đơn hàng

#### 4.6.1. Màn hình chức năng

[ASSUMPTION] Nguồn là tài liệu rà soát mã nguồn (không phải tài liệu đặc tả UI, chưa có Figma), nên không mô tả cụ thể giao diện màn hình. Các thành phần dưới đây được suy luận từ hành vi API/nghiệp vụ; cần PO/Dev/UX xác nhận lại khi thiết kế màn hình thật.

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Màn hình danh sách đơn hàng | Bộ lọc trạng thái "Đã huỷ" | [ASSUMPTION] Người dùng cần lọc ra các đơn ở trạng thái "Đã huỷ" trước khi thực hiện xoá, vì chỉ đơn Đã huỷ mới được xoá |
| 2 | Màn hình danh sách đơn hàng | Ô chọn (checkbox) từng đơn | Chọn các đơn cần xoá theo id — chế độ "chọn từng đơn" |
| 3 | Màn hình danh sách đơn hàng | Tuỳ chọn "Chọn tất cả" | Khi bật: xoá mọi đơn Đã huỷ khớp bộ lọc hiện tại, trừ các đơn người dùng đã bỏ chọn (loại trừ) |
| 4 | Màn hình danh sách đơn hàng | Bộ lọc: Khoảng ngày | Lọc theo ngày đơn, dùng chung cho cả 2 chế độ chọn |
| 5 | Màn hình danh sách đơn hàng | Bộ lọc: Từ khoá | Chỉ so khớp với **tên khách hàng** đã chuẩn hoá, **không** so khớp với mã đơn — người dùng gõ mã đơn để tìm rồi "chọn tất cả" có thể xoá nhầm danh sách khác với màn hình đang xem (BR-ban-hang-06-004) |
| 6 | Màn hình danh sách đơn hàng | Bộ lọc: Khu vực / Nhóm hàng | Chỉ áp dụng khi dùng chế độ "chọn tất cả" — nguồn ghi nhận cả 2 bộ lọc này có dấu hiệu đang sai/lỗi kỹ thuật (xem BR-ban-hang-06-010, 06-011 và Open questions số 40, 41) |
| 7 | Màn hình danh sách đơn hàng | Nút "Xoá" | Thực hiện xoá các đơn đã chọn — xoá cứng, không giới hạn số lượng đơn (BR-ban-hang-06-012), không khôi phục được |
| 8 | Popup/hộp thoại xác nhận xoá | [ASSUMPTION] | Nguồn không mô tả; vì đây là thao tác xoá cứng không thể khôi phục, cần xác nhận với PO/UX có popup cảnh báo xác nhận trước khi xoá hay không |
| 9 | Khu vực hiển thị kết quả | Toast/thông báo kết quả xoá | Hiển thị theo mã kết quả (xoá được ít nhất 1 đơn hay không); danh sách đơn bị bỏ qua kèm lý do (nếu có) |

#### 4.6.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Dọn sạch vĩnh viễn (xoá cứng) các đơn hàng đang ở trạng thái **"Đã huỷ"** cùng toàn bộ chứng từ đi kèm khỏi cơ sở dữ liệu. Đây là bước **sau** Huỷ đơn, không phải cách làm khác của cùng một việc — Huỷ đơn là xoá mềm (đổi trạng thái, giữ lại đối chiếu, thực hiện gỡ tồn kho/tiền/công nợ/hạng thẻ); Xoá đơn chỉ xoá bản ghi, **không tính lại gì** vì việc gỡ đã được thực hiện ở bước huỷ. Chi tiết xem BR-ban-hang-06-001. |
| Điều kiện kích hoạt | Người dùng có quyền **Bill.DELETE** (BR-ban-hang-06-002) truy cập màn hình danh sách đơn, lọc/chọn một hoặc nhiều đơn đang ở trạng thái "Đã huỷ" và bấm chức năng Xoá. |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Vào màn hình danh sách đơn hàng, lọc theo trạng thái "Đã huỷ" | Hiển thị danh sách đơn đã huỷ của công ty, theo bộ lọc (BR-ban-hang-06-005) |
| 2 | Chọn các đơn cần xoá (tick chọn từng đơn, hoặc bật "Chọn tất cả") | Ghi nhận danh sách id đơn được chọn (hoặc danh sách id bị loại trừ nếu chọn tất cả) (BR-ban-hang-06-003) |
| 3 | Bấm nút "Xoá" | Kiểm tra quyền Bill.DELETE của người dùng |
| 4 | — | Nếu có quyền: truy vấn lại các đơn khớp điều kiện (đúng công ty, trạng thái Đã huỷ, khớp bộ lọc) để xử lý theo lô |
| 5 | — | Duyệt từng đơn trong lô: kiểm tra đơn đang ở trạng thái Đã huỷ, kiểm tra đơn còn hoá đơn điện tử ràng buộc hay không |
| 6 | — | Với mỗi đơn đạt điều kiện: xoá lịch sử bảo hành của đơn; sau khi duyệt xong toàn bộ lô, gửi sự kiện xoá tham chiếu IMEI/serial gắn với các đơn và phiếu kho liên quan |
| 7 | — | Thực hiện xoá cứng trong một transaction: đơn hàng, dòng hàng, lịch sử thanh toán, hoá đơn (nếu thuộc nguồn hoá đơn bán hàng), phiếu thu/phiếu chi liên quan, chứng từ công nợ và phiếu trả nợ của đơn, phiếu nhập/xuất kho của đơn, thông báo, lượt dùng voucher, lượt dùng thẻ thành viên, bảng đối chiếu trả/thay thế, cấu hình đơn, dữ liệu yêu cầu bếp, tham chiếu IMEI (Mongo) |
| 8 | — | Sau khi transaction commit thành công: báo dịch vụ hoá đơn thuế để xoá tham chiếu tới các đơn vừa xoá (BR-ban-hang-06-013) |
| 9 | — | Trả kết quả: số đơn xoá thành công, danh sách đơn bị bỏ qua kèm lý do (nếu có), hiển thị toast kết quả |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Người dùng chọn chế độ "Chọn tất cả" | Xoá mọi đơn Đã huỷ của công ty khớp bộ lọc (ngày/từ khoá/khu vực/nhóm hàng nếu có), trừ các đơn người dùng đã loại trừ (bỏ chọn) |
| A2 | Đơn có hoá đơn thuộc nguồn "hoá đơn bán hàng" | Cho xoá đơn; hoá đơn liên quan được xoá luôn cùng đơn ở bước xoá cứng |
| A3 | Đơn có hoá đơn ở trạng thái nháp/chưa gửi, người dùng thuộc nhà cung cấp EI (hoặc token không ghi nhà cung cấp) | Hệ thống gọi dịch vụ hoá đơn để hỏi hoá đơn còn tồn tại bên dịch vụ không, trước khi quyết định cho/không cho xoá đơn |
| A4 | Dịch vụ hoá đơn trả lời hoá đơn **không còn tồn tại** | Hệ thống xoá hoá đơn nháp đó tại POS; tuy nhiên đơn hàng **không** được xoá ở lần xử lý này (BR-ban-hang-06-008; xem Exception flow bước 8 và Open questions số 39) |
| A5 | Đơn thuộc chuỗi nhà thuốc | Thực hiện thêm bước kiểm tra: phiếu nhập/xuất kho của các đơn trong lô đã đồng bộ lên hệ thống dược quốc gia hay chưa, trước khi hoàn tất xoá phiếu kho |
| A6 | Đơn có log bơm xăng gắn vào (cửa hàng xăng dầu) | Sau khi xoá đơn, log bơm được **gỡ liên kết** (không xoá log) để có thể gắn log đó vào một đơn mới |
| A7 | Phiếu thu "trả nợ" (khách trả nợ cho nhiều đơn cùng lúc) có liên quan tới đơn bị xoá | Trừ bớt phần tiền tương ứng với đơn đang xoá trên phiếu thu đó; nếu hết tiền thì xoá hẳn phiếu thu |
| A8 | Dữ liệu bị xoá kèm theo đơn | Xem chi tiết đầy đủ tại BR-ban-hang-06-009 |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Người dùng không có quyền Bill.DELETE | "(nguồn không nêu câu toast cụ thể — cần PO/Dev xác nhận; API trả HTTP 403)" | Chặn toàn bộ lô — **không đơn nào** bị xoá |
| E2 | Nhà thuốc: phiếu nhập/xuất kho của **bất kỳ đơn nào** trong lô đã đồng bộ lên hệ thống dược quốc gia | "(nguồn không nêu câu toast cụ thể — mã lỗi RS_INOUT_WARD_PHARMA_SYNCED_CANNOT_DELETE, cần PO/Dev xác nhận)" | Chặn toàn bộ lô — không đơn nào bị xoá (các lệnh xoá trước đó được rollback nhờ transaction); **không chỉ ra đơn nào** gây chặn, người dùng phải tự loại trừ dần từng đơn (BR-ban-hang-06-006) |
| E3 | Đơn được gửi lên không ở trạng thái "Đã huỷ" | "(nguồn không nêu câu toast cụ thể — mã BILL_STATUS_INVALID, cần PO/Dev xác nhận)" | Bỏ qua riêng đơn này, các đơn khác trong lô vẫn xử lý bình thường — [LƯU Ý] trên thực tế trường hợp này gần như không xảy ra vì bước chọn đơn đã lọc sẵn trạng thái Đã huỷ |
| E4 | Đơn còn hoá đơn điện tử đã phát hành, hoặc hoá đơn ở trạng thái "Đã huỷ"/trạng thái khác | "(nguồn không nêu câu toast cụ thể — mã BILL_NOT_REMOVE, cần PO/Dev xác nhận)" | Bỏ qua đơn này, ghi lý do vào danh sách đơn lỗi của kết quả trả về |
| E5 | Đơn có hoá đơn nháp/chưa gửi, nhưng người dùng thuộc nhà cung cấp VTE/NGP | "(nguồn không nêu câu toast cụ thể — mã BILL_NOT_REMOVE, cần PO/Dev xác nhận)" | Bỏ qua đơn này — hệ thống **không hỏi** dịch vụ hoá đơn, mặc định coi hoá đơn còn tồn tại |
| E6 | Đơn có hoá đơn nháp/chưa gửi, gọi dịch vụ hoá đơn kiểm tra bị lỗi (exception) | "(nguồn không nêu câu toast cụ thể — mã BILL_NOT_REMOVE, cần PO/Dev xác nhận)" | Bỏ qua đơn này — [LƯU Ý] log hệ thống ghi nhầm là "đã xoá thành công" dù thực tế đơn không bị xoá |
| E7 | Đơn có hoá đơn nháp/chưa gửi, dịch vụ hoá đơn xác nhận hoá đơn **còn tồn tại** | "(nguồn không nêu câu toast cụ thể — mã BILL_NOT_REMOVE, cần PO/Dev xác nhận)" | Bỏ qua đơn này |
| E8 | Đơn có hoá đơn nháp/chưa gửi, dịch vụ hoá đơn xác nhận hoá đơn **không còn tồn tại** | "(không có thông báo lý do — nguồn ghi nhận đây là điểm bất thường cần xác nhận, xem Open questions số 39)" | Hệ thống tự xoá hoá đơn đó tại POS, nhưng **đơn hàng không bị xoá** trong lần xử lý này và **không xuất hiện** trong danh sách lỗi — người dùng cần bấm Xoá lần thứ hai để xoá được đơn (BR-ban-hang-06-008) |
| E9 | Toàn bộ lô không có đơn nào đủ điều kiện xoá | "(nguồn không nêu câu toast cụ thể — mã BILL_COMPLETED_REMOVE_FAIL)" | Trả kết quả không xoá được đơn nào; tuy nhiên trường `status` của API vẫn luôn trả về `true` (không phản ánh đúng việc thất bại) |

#### 4.6.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-ban-hang-06-001 | **Xoá đơn khác Huỷ đơn ở bản chất, không phải ở mức độ**: Xoá đơn chỉ áp dụng cho đơn đang ở trạng thái "Đã huỷ" và là bước **sau** Huỷ đơn. Huỷ đơn là xoá mềm — đổi trạng thái sang "Đã huỷ", đơn vẫn hiển thị trong danh sách, đồng thời hệ thống thực hiện gỡ ngược tồn kho, tiền, công nợ, hạng thẻ/điểm. Xoá đơn là xoá cứng — xoá bản ghi khỏi cơ sở dữ liệu, **không thể khôi phục**, và **không tính toán lại bất kỳ số liệu nào** (tồn kho, tiền, công nợ, hạng thẻ...) vì việc gỡ đã được thực hiện ở bước Huỷ. Nếu bước Huỷ có sai sót, sai sót đó sẽ bị "đóng băng vĩnh viễn" khi đơn bị xoá vì chứng từ đối chiếu cũng bị xoá theo. |
| BR-ban-hang-06-002 | Chỉ người dùng được cấp quyền **Bill.DELETE** mới được thực hiện xoá đơn — đây là nghiệp vụ duy nhất trong nhóm Huỷ/Xoá đơn có bật kiểm tra phân quyền (6 API Huỷ đơn đều không kiểm tra quyền). |
| BR-ban-hang-06-003 | Có 2 chế độ chọn đơn để xoá: (1) **Chọn từng đơn** — xoá đúng các id được gửi lên; (2) **Chọn tất cả** — xoá mọi đơn Đã huỷ khớp bộ lọc của đúng công ty, **trừ** các id được gửi kèm (loại trừ). |
| BR-ban-hang-06-004 | Bộ lọc dùng chung cho cả 2 chế độ chọn đơn gồm: khoảng ngày (theo ngày đơn) và từ khoá — từ khoá **chỉ** so khớp với tên khách hàng đã chuẩn hoá, **không** so khớp với mã đơn hàng. |
| BR-ban-hang-06-005 | Hệ thống chỉ cho phép chọn và xoá các đơn **thuộc đúng công ty** của người dùng và đang ở trạng thái **"Đã huỷ"**; đơn ở trạng thái khác không bao giờ được đưa vào danh sách để xoá. |
| BR-ban-hang-06-006 | **Riêng chuỗi nhà thuốc**: nếu bất kỳ phiếu nhập/xuất kho nào của các đơn trong lô đã được đồng bộ lên hệ thống dược quốc gia, hệ thống **từ chối xoá toàn bộ lô** (không đơn nào bị xoá), không phân biệt đơn nào gây ra việc chặn. |
| BR-ban-hang-06-007 | Hoá đơn điện tử là điều kiện chặn xoá theo **từng đơn**: đơn có hoá đơn thuộc nguồn "hoá đơn bán hàng" → được xoá (xoá luôn hoá đơn); đơn có hoá đơn đã phát hành hoặc hoá đơn ở trạng thái khác (đã huỷ...) → **không** được xoá; đơn có hoá đơn nháp/chưa gửi → hệ thống hỏi dịch vụ hoá đơn (chỉ khi người dùng thuộc nhà cung cấp EI hoặc không ghi nhà cung cấp) xem hoá đơn còn tồn tại bên dịch vụ hay không, nếu còn tồn tại (hoặc gọi dịch vụ bị lỗi, hoặc thuộc nhà cung cấp VTE/NGP) thì **không** cho xoá đơn. |
| BR-ban-hang-06-008 | Khi hoá đơn nháp/chưa gửi được dịch vụ hoá đơn xác nhận **không còn tồn tại**, hệ thống xoá hoá đơn đó tại POS nhưng **không** xoá đơn hàng trong cùng lần xử lý, và đơn này **không** xuất hiện trong danh sách lỗi của kết quả trả về. Người dùng cần thực hiện thao tác Xoá lần thứ hai thì đơn (lúc này không còn hoá đơn) mới được xoá. |
| BR-ban-hang-06-009 | **Dữ liệu bị xoá kèm theo đơn** (xoá cứng trong 1 transaction, không khôi phục được): bản ghi đơn hàng, dòng hàng (bill_product), lịch sử thanh toán (gồm cả dòng chi hoàn tiền sinh ra lúc huỷ); hoá đơn (nếu thuộc nguồn hoá đơn bán hàng), phiếu thu lúc bán, phiếu chi lúc huỷ; chứng từ công nợ và phiếu trả nợ của đơn (phiếu thu trả nợ liên quan bị trừ bớt phần của đơn này, hết tiền thì xoá hẳn); phiếu nhập/xuất kho của đơn (cả phiếu xuất lúc bán và phiếu nhập lúc huỷ); thông báo liên quan tới đơn; lượt dùng voucher của đơn; lượt dùng thẻ thành viên của đơn; dòng đối chiếu trả/thay thế (chỉ xoá theo cột đơn gốc); cấu hình đơn; toàn bộ dữ liệu yêu cầu bếp của đơn; lịch sử bảo hành của đơn; tham chiếu IMEI/serial (lưu ở Mongo) gắn với đơn và với phiếu kho của đơn. Riêng **log bơm xăng** gắn với đơn thì được **gỡ liên kết** (không xoá log) để dùng lại cho đơn mới. |
| BR-ban-hang-06-010 | Xoá đơn **không tính lại và không thay đổi**: số tồn kho, số dư công nợ khách, hạng thẻ/điểm thành viên, trạng thái IMEI/serial (giữ nguyên trạng thái đã có từ lúc huỷ), lịch sử vận chuyển, sổ nhật ký tồn kho (các dòng nhật ký xuất/nhập sẽ trỏ tới phiếu kho đã bị xoá), liệu trình. |
| BR-ban-hang-06-011 | Kết quả xử lý theo nguyên tắc "xoá được tới đâu hay tới đó": các đơn không đạt điều kiện bị **bỏ qua riêng từng đơn** (kèm lý do), các đơn còn lại trong lô vẫn được xoá bình thường — trừ 2 trường hợp **chặn toàn bộ lô**: thiếu quyền Bill.DELETE, và nhà thuốc có phiếu kho đã đồng bộ dược. |
| BR-ban-hang-06-012 | Không giới hạn số lượng đơn được xoá trong một lần gửi (khác với Huỷ hàng loạt giới hạn tối đa 50 đơn). |
| BR-ban-hang-06-013 | Sau khi transaction xoá được commit thành công, hệ thống báo cho dịch vụ hoá đơn thuế để xoá tham chiếu tới các đơn vừa bị xoá; việc này nằm **ngoài** transaction chính nên nếu gọi lỗi, dữ liệu phía dịch vụ hoá đơn thuế có thể còn sót tham chiếu dù đơn đã xoá ở POS. |

#### 4.6.4. Danh mục đầy đủ Toast/Popup — FR-06

| STT | Loại (Lỗi/Cảnh báo/Thông báo/Xác nhận) | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn, hoặc "(không nêu câu cụ thể)") | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Thông báo | Xoá được ít nhất 1 đơn trong lô | "(không nêu câu cụ thể — mã BILL_COMPLETED_REMOVE_SUCCESS)" | Trả danh sách đơn xoá thành công; kèm danh sách đơn bị bỏ qua và lý do (nếu có) |
| 2 | Thông báo | Không có đơn nào trong lô đủ điều kiện xoá | "(không nêu câu cụ thể — mã BILL_COMPLETED_REMOVE_FAIL)" | `status` trả về vẫn luôn là `true`, hệ thống phân biệt kết quả qua nội dung message chứ không qua status |
| 3 | Lỗi | Người dùng không có quyền Bill.DELETE | "(không nêu câu cụ thể — HTTP 403)" | Chặn toàn bộ lô, không đơn nào bị xoá |
| 4 | Lỗi | Nhà thuốc: phiếu nhập/xuất kho của đơn trong lô đã đồng bộ lên hệ thống dược quốc gia | "(không nêu câu cụ thể — mã RS_INOUT_WARD_PHARMA_SYNCED_CANNOT_DELETE)" | Chặn toàn bộ lô, không chỉ ra đơn nào gây lỗi |
| 5 | Cảnh báo (lý do bỏ qua đơn) | Đơn gửi lên không ở trạng thái "Đã huỷ" | "(không nêu câu cụ thể — mã BILL_STATUS_INVALID)" | Bỏ qua riêng đơn này, ghi lý do kèm trong danh sách lỗi của kết quả |
| 6 | Cảnh báo (lý do bỏ qua đơn) | Đơn còn hoá đơn điện tử ràng buộc (đã phát hành/đã huỷ/nháp còn tồn tại theo dịch vụ/nháp thuộc VTE-NGP/gọi dịch vụ hoá đơn lỗi) | "(không nêu câu cụ thể — mã BILL_NOT_REMOVE)" | Bỏ qua riêng đơn này, ghi lý do kèm trong danh sách lỗi của kết quả |
| 7 | Cảnh báo (ca đặc biệt — không có thông báo lý do) | Đơn có hoá đơn nháp được dịch vụ hoá đơn xác nhận không còn tồn tại | "(không có — nguồn ghi nhận đây là điểm bất thường, không có câu/lý do hiển thị cho người dùng)" | Hoá đơn bị xoá tại POS nhưng đơn không bị xoá và không xuất hiện trong danh sách lỗi; cần bấm Xoá lần hai |
| 8 | Xác nhận (popup trước khi xoá) | [ASSUMPTION] — thao tác xoá cứng, không thể khôi phục | "(nguồn không mô tả — cần PO/UX xác nhận có popup xác nhận hay không)" | [ASSUMPTION] Nếu có, chỉ sau khi xác nhận mới gửi yêu cầu xoá |

### 4.7. FR-07 – Gộp / Tách đơn hàng

#### 4.7.1. Màn hình chức năng

Nguồn là tài liệu rà soát mã nguồn (API, code backend), **chưa có Figma/wireframe** cho nghiệp vụ này. Các màn hình/thành phần dưới đây được suy luận từ hành vi API và thao tác nghiệp vụ mô tả trong nguồn — toàn bộ đánh dấu `[ASSUMPTION]` trừ khi nêu rõ là dữ liệu hệ thống (mã trạng thái, mã lỗi) lấy trực tiếp từ nguồn.

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Màn danh sách đơn đang mở (bàn/phòng) | Danh sách đơn | `[ASSUMPTION]` nơi người dùng chọn các đơn để gộp/tách; nguồn không mô tả giao diện, chỉ mô tả API nhận `mergeBillIds`, `splitDatas` |
| 2 | Nút thao tác trên đơn | "Gộp đơn" | `[ASSUMPTION]` kích hoạt luồng chọn ≥ 2 đơn rồi gửi `POST /client/page/bill/create` kèm `mergeBillIds` |
| 3 | Nút thao tác trên đơn | "Tách đơn" | `[ASSUMPTION]` kích hoạt màn chia món cho các đơn con, gửi `POST /client/page/bill/split` |
| 4 | Nút thao tác trên đơn đã gộp | "Huỷ gộp" | `[ASSUMPTION]` gửi `POST /client/page/bill/cancel-merge-split` với `isCancelMerge = true` |
| 5 | Nút thao tác trên đơn đã tách | "Huỷ tách" | `[ASSUMPTION]` gửi `POST /client/page/bill/cancel-merge-split` với `isCancelMerge = false` |
| 6 | Nút thao tác riêng cho nghiệp vụ lưu trú | "Ghép phòng" | `[ASSUMPTION]` chỉ hiện ở màn lưu trú (khách sạn/homestay…), gửi `POST /client/page/bill/merge`; khác hẳn nút "Gộp đơn" dù cùng gốc tên "merge" |
| 7 | Popup xác nhận trước khi gộp/tách/huỷ | Popup xác nhận thao tác | `[ASSUMPTION]` nguồn không mô tả UI popup; chỉ chắc chắn là các API trên không có xác nhận hai bước ở tầng backend — xác nhận (nếu có) nằm hoàn toàn ở FE |
| 8 | Popup chọn phòng/lịch đặt đích khi ghép phòng | Popup chọn đơn đích + cờ "huỷ đơn nguồn" | `[ASSUMPTION]` suy từ cấu trúc request `targetBill`, `cancelSource`, `billCode` |
| 9 | Toast/thông báo lỗi, cảnh báo | Toast hệ thống | Nguồn chỉ nêu **mã lỗi** (ví dụ `BAD_REQUEST`, `BILL_ALREADY_MERGE`…), không nêu câu chữ hiển thị cho người dùng — xem 4.7.4 |

#### 4.7.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Cho phép gộp nhiều đơn đang phục vụ thành một đơn, tách một đơn thành nhiều đơn con, hoàn tác hai thao tác trên, và ghép phòng lưu trú (chuyển phòng + tiền cọc giữa hai đơn lưu trú) |
| Phạm vi áp dụng | Chỉ áp dụng cho đơn đang ở trạng thái **Chưa hoàn thành (0)** — bàn đang phục vụ, phòng đang ở. Ghép phòng chỉ áp dụng loại hình lưu trú |
| Điều kiện kích hoạt | Người dùng chọn ≥ 2 đơn đang mở và bấm "Gộp đơn"; hoặc chọn 1 đơn đang mở và bấm "Tách đơn"; hoặc chọn 1 đơn Đã gộp/Đã tách và bấm "Huỷ gộp"/"Huỷ tách"; hoặc ở màn lưu trú bấm "Ghép phòng" giữa đơn nguồn và đơn đích |
| Cơ chế nền | Gộp/Tách không di chuyển dữ liệu dòng hàng trong CSDL — FE tự dựng đơn mới (đủ món) và gửi qua API tạo đơn; backend chỉ **đổi trạng thái đơn cũ** và **ghi một dòng nối** vào bảng trung gian `merge_split` để phục vụ huỷ gộp/huỷ tách sau này (BR-ban-hang-07-001). Ghép phòng là cơ chế khác hẳn — không dùng trạng thái Đã gộp, không ghi `merge_split`, không thể hoàn tác |

**Main flow – Luồng chính** (happy path Gộp đơn — thao tác phổ biến nhất)

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Người dùng chọn ≥ 2 đơn đang mở (cùng khu vực/bàn) và bấm "Gộp đơn" | `[ASSUMPTION]` Hiển thị màn dựng đơn gộp (gộp món của các đơn, cho chọn bàn cần gộp) |
| 2 | Người dùng xác nhận gộp | Gửi `POST /client/page/bill/create` kèm `mergeBillIds` (danh sách id đơn cần gộp) và `mergeAreaUnitIds` (danh sách bàn cần gộp); chạy toàn bộ xương sống tạo đơn (kiểm tồn kho, giá, khuyến mãi, khách hàng, bàn…) (BR-ban-hang-07-003) |
| 3 | — | Kiểm tra Cửa 1: `mergeBillIds` phải có từ 2 phần tử trở lên (BR-ban-hang-07-004) |
| 4 | — | Kiểm tra Cửa 2: mọi đơn trong `mergeBillIds` phải đang ở trạng thái Chưa hoàn thành (0) (BR-ban-hang-07-005) |
| 5 | — | Kiểm tra Cửa 3: không đơn nào trong danh sách từng là kết quả của một lần gộp trước (BR-ban-hang-07-006) |
| 6 | — | Lưu đơn mới thành công → mọi đơn cũ trong `mergeBillIds` chuyển trạng thái **Đã gộp (7)**; đơn mới giữ đúng trạng thái gửi lên; mỗi đơn cũ sinh một dòng nối `(đơn mới, đơn cũ, MERGE)` trong bảng `merge_split` (BR-ban-hang-07-007) |
| 7 | — | Nếu không phải loại hình lưu trú: ghi các bàn trong `mergeAreaUnitIds` vào đơn mới (bảng `bill_area_unit`) (BR-ban-hang-07-008) |
| 8 | — | Đơn mới **không** gửi món xuống bếp — món đã được báo bếp từ các đơn cũ; phiếu bếp cũ vẫn gắn với đơn cũ (đã gộp) (BR-ban-hang-07-009) |
| 9 | — | Trả kết quả thành công; `[ASSUMPTION]` danh sách đơn đang mở ẩn các đơn cũ (đã chuyển Đã gộp), hiển thị đơn mới |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | **Tách đơn**: người dùng chọn 1 đơn đang mở, bấm "Tách đơn", chia món thành ≥ 2 nhóm cho các đơn con | Gửi `POST /client/page/bill/split` với id đơn gốc + `splitDatas` (mỗi phần tử là một request tạo đơn đầy đủ cho một đơn con) (BR-ban-hang-07-010). Mỗi đơn con chạy qua đầy đủ xương sống tạo đơn và bị **ép cứng** trạng thái Chưa hoàn thành (0). Sau khi tạo xong mọi đơn con: mỗi đơn con sinh một dòng nối `(đơn con, đơn gốc, SPLIT)`; đơn gốc chuyển trạng thái **Đã tách (8)** — không bán tiếp, không thanh toán được (BR-ban-hang-07-012). Đơn con **không** gửi món xuống bếp; dòng hàng do FE tự chia, backend **không đối chiếu** tổng món đơn con với đơn gốc (BR-ban-hang-07-011) |
| A2 | **Huỷ gộp**: người dùng chọn 1 đơn Đã gộp, bấm "Huỷ gộp" | Gửi `POST /client/page/bill/cancel-merge-split` với `isCancelMerge = true`, `billId` = id đơn gộp (BR-ban-hang-07-013). Hệ thống tìm các dòng nối `MERGE` theo `billId`: mọi đơn cũ (lấy từ `ref_id` các dòng MERGE) trở về **Chưa hoàn thành (0)**, xoá các dòng nối MERGE, đơn gộp chuyển **Đã huỷ (2)** — không đi qua luồng huỷ đơn thông thường. Hệ thống **chỉ đổi trạng thái**, không trả lại/không hoàn: món thêm vào đơn gộp sau khi gộp (mất), tiền đã thu trên đơn gộp (không hoàn), phiếu bếp, bàn đã gắn vào đơn gộp, IMEI, lịch đặt (BR-ban-hang-07-014) |
| A3 | **Huỷ tách**: người dùng chọn 1 đơn Đã tách, bấm "Huỷ tách" | Gửi cùng API `cancel-merge-split` với `isCancelMerge = false`, `billId` = id đơn gốc (BR-ban-hang-07-015). Hệ thống tìm các dòng nối `SPLIT` theo `ref_id`: mọi đơn con chuyển **Đã huỷ (2)** bằng update trực tiếp (không qua luồng huỷ đơn — không báo bếp, không trả IMEI, không huỷ vận đơn), xoá các dòng nối SPLIT, đơn gốc trở về **Chưa hoàn thành (0)** với đúng món ban đầu; món thêm vào đơn con sau khi tách bị mất, tiền đã thu trên đơn con không được hoàn (BR-ban-hang-07-016) |
| A4 | **Ghép phòng** (chỉ nghiệp vụ lưu trú): người dùng chọn đơn nguồn và đơn đích, chọn có huỷ đơn nguồn hay không, bấm "Ghép phòng" | Gửi `POST /client/page/bill/merge` với `targetBill` (bắt buộc), `sourceBill` (không bắt buộc), `cancelSource` (bắt buộc) (BR-ban-hang-07-018). Nếu `cancelSource = true`: đơn nguồn bị huỷ bằng chính API huỷ đơn chưa hoàn thành (chịu đủ luật của luồng huỷ đơn) (BR-ban-hang-07-019); nếu `false`: đơn nguồn được cập nhật và lưu lại. Lịch đặt: nếu đơn đích chưa có lịch đặt và đơn nguồn bị huỷ → đơn đích nhận lịch đặt của đơn nguồn (BR-ban-hang-07-022); các dòng lịch đặt nguồn có phòng nằm trong đơn đích được chuyển sang lịch đặt đích (BR-ban-hang-07-023). Tiền cọc: nếu đơn nguồn bị huỷ và hai đơn khác lịch đặt → toàn bộ tiền cọc lịch đặt nguồn cộng vào lịch đặt đích, lịch đặt nguồn về 0; nếu ghép một phần (giữ đơn nguồn) → tiền cọc giữ nguyên ở đơn nguồn (BR-ban-hang-07-024). Lưu đơn nguồn (nếu giữ) trước, đơn đích sau; bắn socket cập nhật màn hình các máy khác. **Khác với Gộp đơn**: không dùng trạng thái Đã gộp, không ghi `merge_split`, không có thao tác hoàn tác (BR-ban-hang-07-017) |
| A5 | **Việc hệ thống làm — tổng hợp bếp/bàn/tiền khi gộp/tách** (áp dụng chung cho mọi thao tác ở trên, Test cần chú ý) | Dòng hàng: Gộp — FE gửi lại đủ món cho đơn mới, đơn cũ giữ nguyên món; Tách — FE chia món cho đơn con, đơn gốc giữ nguyên món; Huỷ gộp — đơn cũ sống lại với món cũ, món thêm vào đơn gộp sau khi gộp bị mất; Huỷ tách — đơn gốc sống lại với món gốc, món thêm vào đơn con sau khi tách bị mất. Phiếu bếp: Gộp/Tách — không gửi bếp, phiếu cũ vẫn gắn đơn cũ/đơn gốc; Huỷ gộp/Huỷ tách — không xử lý phiếu bếp. Bàn: Gộp — ghi bàn gộp vào đơn mới (trừ lưu trú); Tách — theo dữ liệu FE của từng đơn con; Huỷ gộp — không gỡ bàn khỏi đơn gộp; Huỷ tách — không xử lý. Tiền đã thu: cả 4 thao tác đều **không chuyển / không hoàn**. Tồn kho: không ảnh hưởng ở cả 4 thao tác vì mọi đơn liên quan đều Chưa hoàn thành (chưa trừ kho) (BR-ban-hang-07-025). Tiền cọc lưu trú: chỉ Ghép phòng mới chuyển cọc (xem A4) |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Gộp: `mergeBillIds` chỉ có 1 phần tử | (nguồn không nêu câu toast cụ thể — cần PO/Dev xác nhận; mã lỗi `BAD_REQUEST`) | Chặn, không tạo đơn gộp |
| E2 | Gộp: một đơn trong danh sách đã ở trạng thái Đã gộp trước đó | (nguồn không nêu câu toast cụ thể; mã lỗi `BILL_ALREADY_MERGE`, kèm mã đơn vi phạm) | Chặn |
| E3 | Gộp: một đơn trong danh sách ở trạng thái khác Chưa hoàn thành (đã hoàn thành/huỷ/đã tách…) | (nguồn không nêu câu toast cụ thể; mã lỗi `BILL_STATUS_IN_VALID`) | Chặn |
| E4 | Gộp: một đơn trong danh sách từng là kết quả của một lần gộp trước (đã có dòng MERGE với vai trò đơn mới) | (nguồn không nêu câu toast cụ thể; mã lỗi `BILL_ALREADY_MERGE`, kèm danh sách mã các đơn vi phạm) | Chặn — phải huỷ gộp đơn đó trước khi gộp tiếp |
| E5 | Gộp: id đơn không tồn tại hoặc thuộc công ty khác nằm trong `mergeBillIds` | (không có thông báo — lọt qua kiểm tra, nguồn xác nhận đây là lỗ hổng) | Không báo lỗi; đơn đó không đổi trạng thái nhưng **vẫn** sinh dòng nối `merge_split` — dữ liệu nối bị bẩn |
| E6 | Tách: `splitDatas` rỗng hoặc chỉ có 1 phần tử | (nguồn không nêu câu toast cụ thể; mã lỗi `BAD_REQUEST`) | Chặn |
| E7 | Tách: người dùng không có quyền `Bill.SPLIT` | (nguồn không nêu câu toast cụ thể — chặn ở tầng phân quyền) | Chặn truy cập API |
| E8 | Tách: đơn gốc không tồn tại hoặc không thuộc công ty | (nguồn không nêu câu toast cụ thể; mã lỗi `BILL_NOT_FOUND`) | Chặn |
| E9 | Tách: đơn gốc không ở trạng thái Chưa hoàn thành | (nguồn không nêu câu toast cụ thể; mã lỗi `BILL_STATUS_INVALID`) | Chặn |
| E10 | Tách: một đơn con lỗi khi tạo qua xương sống tạo đơn (tồn kho/giá/khuyến mãi…) | theo mã lỗi tương ứng của tài liệu Tạo đơn hàng | Toàn bộ lần tách thất bại; kết quả `baseSaveBill` của từng đơn con **không được kiểm tra** — rủi ro đơn con tạo trước đó không bị rollback (cần Dev xác nhận) |
| E11 | Huỷ gộp: người dùng không có cả hai quyền `Bill.SPLIT` và `Bill.MERGE` | (nguồn không nêu câu toast cụ thể — chặn ở tầng phân quyền) | Chặn |
| E12 | Huỷ gộp: `isCancelMerge` để trống (null) | (nguồn không nêu câu toast cụ thể; hệ thống trả `status = false` nhưng message vẫn là `SUCCESS`) | Không thực hiện hành động nào — dễ khiến FE hiểu nhầm là thành công |
| E13 | Huỷ gộp: đơn gộp không tồn tại hoặc không thuộc công ty | (nguồn không nêu câu toast cụ thể; mã lỗi `BILL_NOT_FOUND`) | Chặn |
| E14 | Huỷ gộp: đơn gộp không ở trạng thái Chưa hoàn thành (đã thanh toán/đã huỷ/đã bị tách tiếp) | (nguồn không nêu câu toast cụ thể; mã lỗi `BILL_STATUS_INVALID`) | Chặn |
| E15 | Huỷ gộp: đơn không có dòng nối `MERGE` nào (chưa từng là kết quả gộp) | (nguồn không nêu câu toast cụ thể; trả thành công `SUCCESS_UPDATE`) | Trả thành công nhưng **không thực hiện gì** — không đổi trạng thái đơn nào |
| E16 | Huỷ tách: đơn gốc không tồn tại hoặc không thuộc công ty | (nguồn không nêu câu toast cụ thể; mã lỗi `BILL_NOT_FOUND`) | Chặn |
| E17 | Huỷ tách: đơn gốc không ở đúng trạng thái Đã tách (8) | (nguồn không nêu câu toast cụ thể; mã lỗi `BILL_STATUS_INVALID`) | Chặn |
| E18 | Huỷ tách: ít nhất một đơn con không còn ở Chưa hoàn thành (đã thanh toán/huỷ/gộp tiếp/tách tiếp) | (nguồn không nêu câu toast cụ thể; mã lỗi `BILL_CANNOT_CANCEL_SPLIT`, kèm mã đơn con vi phạm) | Chặn toàn bộ thao tác huỷ tách |
| E19 | Huỷ tách: không có đơn con nào được ghi nối (dữ liệu `merge_split` rỗng) | (nguồn không nêu câu toast cụ thể; trả thành công) | Trả thành công nhưng đơn gốc **vẫn ở Đã tách** — kẹt vĩnh viễn, không mở lại được |
| E20 | Ghép phòng: thiếu `targetBill` (đơn đích) | thông báo tương ứng ràng buộc `@NotNull` — mã lỗi `BILL_TARGET_NOT_NULL` | Chặn |
| E21 | Ghép phòng: thiếu `cancelSource` (cờ huỷ đơn nguồn) | thông báo tương ứng ràng buộc `@NotNull` — mã lỗi `BILL_SOURCE_STATUS_NOT_NULL` | Chặn |
| E22 | Ghép phòng: thiếu `sourceBill` | không có thông báo nghiệp vụ — lỗi hệ thống 500 (NullPointerException) | Chặn, nhưng không có thông báo rõ ràng cho người dùng — cần Dev xử lý |
| E23 | Ghép phòng: `cancelSource = true` nhưng huỷ đơn nguồn thất bại theo luật huỷ đơn chưa hoàn thành | lý do cụ thể của luồng huỷ đơn, hoặc mã lỗi `BILL_SOURCE_UPDATE_FAIL` | Chặn toàn bộ ghép phòng |
| E24 | Ghép phòng: `cancelSource = true` nhưng mã đơn nguồn (`billCode`) gửi sai/không khớp | (không có cảnh báo — API huỷ đơn trả `status = true` dù mã không khớp, xem nguồn mục "Điểm cần xác nhận" #01) | **Rủi ro nghiêm trọng**: đơn nguồn KHÔNG bị huỷ nhưng ghép phòng vẫn tiếp tục chạy; phòng có thể nằm ở cả hai đơn, tiền cọc vẫn bị chuyển |
| E25 | Ghép phòng: lịch đặt (reservation) của đơn nguồn không tồn tại hoặc không thuộc công ty (BR-ban-hang-07-020) | (nguồn không nêu câu toast cụ thể; mã lỗi `RESERVATION_NOT_EXISTS_CODE`) | Chặn |
| E26 | Ghép phòng: lưu đơn nguồn (khi giữ lại) thất bại qua xương sống tạo đơn (BR-ban-hang-07-021) | lý do cụ thể của xương sống tạo đơn, hoặc mã lỗi `BILL_SOURCE_UPDATE_FAIL` | Chặn |
| E27 | Ghép phòng: lưu đơn đích thất bại qua xương sống tạo đơn | lý do cụ thể của xương sống tạo đơn, hoặc mã lỗi `BILL_TARGET_UPDATE_FAIL` | Chặn |

#### 4.7.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-ban-hang-07-001 | Gộp đơn và Tách đơn chỉ áp dụng cho đơn đang ở trạng thái **Chưa hoàn thành (0)**. Gộp/Tách **không di chuyển dữ liệu** trong CSDL — FE tự dựng đơn mới đầy đủ và gửi qua API tạo đơn; backend chỉ đổi trạng thái đơn cũ và ghi một dòng nối vào bảng trung gian `merge_split` (loại `MERGE` hoặc `SPLIT`) để phục vụ hoàn tác sau này |
| BR-ban-hang-07-002 | Sơ đồ vòng đời trạng thái: Gộp — mọi đơn bị gộp phải đang `0` Chưa hoàn thành → chuyển `7` Đã gộp; đơn mới giữ nguyên trạng thái gửi lên. Tách — đơn gốc phải đang `0` → chuyển `8` Đã tách; mỗi đơn con bị ép cứng về `0`. Huỷ gộp — đơn gộp phải đang `0` → chuyển `2` Đã huỷ; các đơn bị gộp trở về `0`. Huỷ tách — đơn gốc phải đang `8` và mọi đơn con phải đang `0` → đơn gốc trở về `0`; mọi đơn con chuyển `2` Đã huỷ. Bốn thao tác chỉ chạm tới 4 trạng thái: `0` Chưa hoàn thành, `2` Đã huỷ, `7` Đã gộp, `8` Đã tách |
| BR-ban-hang-07-003 | Gộp đơn không có API riêng — đi qua API tạo đơn (`POST /client/page/bill/create`) kèm `mergeBillIds` (đơn cần gộp) và `mergeAreaUnitIds` (bàn cần gộp); đơn gộp phải chạy đủ toàn bộ xương sống tạo đơn (tồn kho, giá, khuyến mãi, khách hàng, bàn…) trước khi phần gộp được xử lý |
| BR-ban-hang-07-004 | Gộp đơn bắt buộc từ **2 đơn trở lên**; danh sách chỉ có 1 đơn bị từ chối |
| BR-ban-hang-07-005 | Mọi đơn bị gộp phải đang ở trạng thái Chưa hoàn thành; đơn đã ở trạng thái Đã gộp hoặc trạng thái khác đều bị chặn |
| BR-ban-hang-07-006 | Một đơn đã từng là **kết quả** của một lần gộp (có dòng `MERGE` với vai trò đơn mới trong `merge_split`) thì **không được gộp tiếp** với đơn khác — phải huỷ gộp đơn đó trước. Dòng nối chỉ bị xoá khi huỷ gộp |
| BR-ban-hang-07-007 | Sau khi gộp: mọi đơn cũ trong `mergeBillIds` chuyển **Đã gộp (7)**; mỗi đơn cũ sinh một dòng nối `(đơn mới, đơn cũ, MERGE)` |
| BR-ban-hang-07-008 | Bàn trong `mergeAreaUnitIds` chỉ được ghi vào đơn mới đối với loại hình **không phải lưu trú** (khách sạn, karaoke, bida, homestay không áp dụng bước này — dùng Ghép phòng riêng) |
| BR-ban-hang-07-009 | Đơn sinh ra từ gộp **không gửi món xuống bếp** — món đã được báo bếp từ các đơn cũ; phiếu bếp cũ vẫn gắn với đơn cũ (đã gộp), không chuyển sang đơn mới |
| BR-ban-hang-07-010 | Tách đơn: FE gửi id đơn gốc và `splitDatas` — mỗi phần tử là một request tạo đơn đầy đủ cho một đơn con; bắt buộc **ít nhất 2 đơn con**; đơn gốc phải thuộc công ty và đang Chưa hoàn thành |
| BR-ban-hang-07-011 | Mỗi đơn con khi tách chạy qua đầy đủ xương sống tạo đơn và bị **ép cứng** trạng thái Chưa hoàn thành; một đơn con lỗi thì toàn bộ lần tách thất bại. Hệ thống **không đối chiếu** tổng món các đơn con với món đơn gốc, và không kiểm tra kết quả trả về của việc tạo từng đơn con |
| BR-ban-hang-07-012 | Sau khi tách: mỗi đơn con sinh một dòng nối `(đơn con, đơn gốc, SPLIT)`; đơn gốc chuyển **Đã tách (8)** — không bán tiếp, không thanh toán được; đơn con không gửi món xuống bếp |
| BR-ban-hang-07-013 | Huỷ gộp gọi bằng id đơn gộp (đơn mới); yêu cầu quyền `Bill.SPLIT` hoặc `Bill.MERGE`; đơn gộp phải thuộc công ty, đang Chưa hoàn thành, và phải có dòng nối MERGE (không có dòng nối → trả thành công nhưng không làm gì) |
| BR-ban-hang-07-014 | Khi huỷ gộp: mọi đơn cũ trở về Chưa hoàn thành, dòng nối bị xoá, đơn gộp chuyển Đã huỷ — **không đi qua luồng huỷ đơn thông thường**. Hệ thống chỉ đổi trạng thái, **không hoàn**: món thêm vào đơn gộp sau khi gộp, tiền đã thu trên đơn gộp, phiếu bếp, bàn đã gắn, IMEI, lịch đặt |
| BR-ban-hang-07-015 | Huỷ tách gọi bằng id đơn gốc (đơn đã tách); đơn gốc phải đúng trạng thái Đã tách; mọi đơn con phải vẫn Chưa hoàn thành — chỉ cần một đơn con đã thanh toán/huỷ/gộp tiếp/tách tiếp thì chặn toàn bộ, kèm mã đơn con vi phạm |
| BR-ban-hang-07-016 | Khi huỷ tách: mọi đơn con chuyển Đã huỷ bằng update trực tiếp (**không qua luồng huỷ đơn** — không báo bếp, không trả IMEI, không huỷ vận đơn); đơn gốc trở về Chưa hoàn thành với đúng món ban đầu; món thêm vào đơn con sau khi tách bị mất, tiền đã thu không được hoàn |
| BR-ban-hang-07-017 | Ghép phòng (`POST /client/page/bill/merge`) là **cơ chế riêng biệt**, chỉ áp dụng nghiệp vụ lưu trú: không dùng trạng thái Đã gộp, không ghi `merge_split`, và **không thể hoàn tác** — khác hẳn Gộp đơn (BR-003 đến BR-009) dù cùng mang tên "merge" |
| BR-ban-hang-07-018 | Ghép phòng bắt buộc có đơn đích (`targetBill`) và cờ `cancelSource`; đơn nguồn (`sourceBill`) không bắt buộc |
| BR-ban-hang-07-019 | Khi `cancelSource = true`: đơn nguồn bị huỷ bằng chính API huỷ đơn chưa hoàn thành, chịu đủ luật của luồng huỷ đơn (không được đã hoàn thành/huỷ/gộp trước đó, mã đơn phải khớp, chưa trả món cho khách) |
| BR-ban-hang-07-020 | Lịch đặt của đơn nguồn, nếu có, phải tồn tại và thuộc đúng công ty |
| BR-ban-hang-07-021 | Đơn nguồn (nếu giữ lại) và đơn đích đều phải lưu được qua xương sống tạo đơn (đủ luật lưu trú, ví dụ không trùng giờ phòng) |
| BR-ban-hang-07-022 | Chọn lịch đặt đích: nếu đơn đích chưa có lịch đặt và đơn nguồn bị huỷ → đơn đích nhận lịch đặt của đơn nguồn; ngược lại dùng lịch đặt sẵn có của đơn đích (không có thì bỏ qua) |
| BR-ban-hang-07-023 | Chuyển chi tiết lịch đặt: chỉ các dòng lịch đặt của đơn nguồn có phòng nằm trong danh sách phòng của đơn đích mới được chuyển sang lịch đặt đích |
| BR-ban-hang-07-024 | Chuyển tiền cọc: nếu đơn nguồn bị huỷ và hai đơn khác lịch đặt → toàn bộ tiền cọc lịch đặt nguồn cộng vào lịch đặt đích, lịch đặt nguồn về 0; nếu ghép một phần (giữ đơn nguồn) → tiền cọc giữ nguyên ở đơn nguồn |
| BR-ban-hang-07-025 | Cả 4 thao tác Gộp/Tách/Huỷ gộp/Huỷ tách đều **không ảnh hưởng tồn kho** vì mọi đơn liên quan đang ở trạng thái Chưa hoàn thành (chưa trừ kho) |
| BR-ban-hang-07-026 | Thao tác Gộp đơn thật sự (qua API tạo đơn) **không bị kiểm tra quyền riêng** — quyền `Bill.MERGE` (0714) chỉ được dùng ở API huỷ gộp/huỷ tách; API Ghép phòng **không kiểm tra quyền nào** `[cần PO/Dev xác nhận đây có phải thiết kế chủ đích hay thiếu sót]` |

#### 4.7.4. Danh mục đầy đủ Toast/Popup — FR-07

| STT | Thao tác (Gộp/Tách/Huỷ gộp/Huỷ tách/Ghép phòng) | Loại (Lỗi/Cảnh báo/Thông báo/Xác nhận) | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn, hoặc "(không nêu câu cụ thể)") | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Gộp | Lỗi | `mergeBillIds` chỉ có 1 phần tử | (không nêu câu cụ thể — mã lỗi `BAD_REQUEST`) | Chặn, không tạo đơn gộp |
| 2 | Gộp | Lỗi | Một đơn trong danh sách đã ở trạng thái Đã gộp | (không nêu câu cụ thể — mã lỗi `BILL_ALREADY_MERGE`, kèm mã đơn) | Chặn |
| 3 | Gộp | Lỗi | Một đơn trong danh sách ở trạng thái khác Chưa hoàn thành | (không nêu câu cụ thể — mã lỗi `BILL_STATUS_IN_VALID`) | Chặn |
| 4 | Gộp | Lỗi | Một đơn trong danh sách từng là kết quả của một lần gộp trước | (không nêu câu cụ thể — mã lỗi `BILL_ALREADY_MERGE`, kèm danh sách mã đơn vi phạm) | Chặn, yêu cầu huỷ gộp đơn đó trước |
| 5 | Gộp | Cảnh báo (lỗ hổng, không có toast) | Id đơn không tồn tại/thuộc công ty khác trong `mergeBillIds` | (không có thông báo nào — lọt qua kiểm tra) | Không đổi trạng thái đơn đó nhưng vẫn ghi dòng nối `merge_split` — dữ liệu bị bẩn |
| 6 | Gộp | Thông báo | Gộp hợp lệ | (không nêu câu cụ thể — trả `SUCCESS_UPDATE`) | Đơn mới lưu thành công, đơn cũ chuyển Đã gộp |
| 7 | Tách | Lỗi | `splitDatas` rỗng hoặc chỉ có 1 phần tử | (không nêu câu cụ thể — mã lỗi `BAD_REQUEST`) | Chặn |
| 8 | Tách | Lỗi | Người dùng không có quyền `Bill.SPLIT` | (không nêu câu cụ thể) | Chặn truy cập API |
| 9 | Tách | Lỗi | Đơn gốc không tồn tại/không thuộc công ty | (không nêu câu cụ thể — mã lỗi `BILL_NOT_FOUND`) | Chặn |
| 10 | Tách | Lỗi | Đơn gốc không ở trạng thái Chưa hoàn thành | (không nêu câu cụ thể — mã lỗi `BILL_STATUS_INVALID`) | Chặn |
| 11 | Tách | Lỗi | Một đơn con lỗi khi tạo qua xương sống tạo đơn | theo mã lỗi tương ứng của tài liệu Tạo đơn hàng | Toàn bộ lần tách thất bại (kết quả từng đơn con không được kiểm tra — rủi ro rollback, cần xác nhận) |
| 12 | Tách | Thông báo | Tách hợp lệ | (không nêu câu cụ thể — `SUCCESS_UPDATE`) | Đơn gốc chuyển Đã tách, các đơn con tạo ở trạng thái Chưa hoàn thành |
| 13 | Huỷ gộp | Lỗi | Người dùng không có cả `Bill.SPLIT` lẫn `Bill.MERGE` | (không nêu câu cụ thể) | Chặn |
| 14 | Huỷ gộp | Cảnh báo | `isCancelMerge` để trống | (không nêu câu cụ thể — trả `status = false` nhưng message `SUCCESS`) | Không thực hiện gì — dễ gây hiểu nhầm là thành công |
| 15 | Huỷ gộp | Lỗi | Đơn gộp không tồn tại/không thuộc công ty | (không nêu câu cụ thể — mã lỗi `BILL_NOT_FOUND`) | Chặn |
| 16 | Huỷ gộp | Lỗi | Đơn gộp không ở trạng thái Chưa hoàn thành | (không nêu câu cụ thể — mã lỗi `BILL_STATUS_INVALID`) | Chặn |
| 17 | Huỷ gộp | Thông báo (giả thành công) | Đơn không có dòng nối MERGE nào | (không nêu câu cụ thể — trả `SUCCESS_UPDATE`) | Trả thành công nhưng không thực hiện gì |
| 18 | Huỷ gộp | Thông báo | Huỷ gộp hợp lệ | (không nêu câu cụ thể) | Đơn cũ về Chưa hoàn thành, đơn gộp chuyển Đã huỷ — không hoàn tiền/món/bàn/phiếu bếp |
| 19 | Huỷ tách | Lỗi | Đơn gốc không tồn tại/không thuộc công ty | (không nêu câu cụ thể — mã lỗi `BILL_NOT_FOUND`) | Chặn |
| 20 | Huỷ tách | Lỗi | Đơn gốc không ở đúng trạng thái Đã tách | (không nêu câu cụ thể — mã lỗi `BILL_STATUS_INVALID`) | Chặn |
| 21 | Huỷ tách | Lỗi | Ít nhất 1 đơn con không còn Chưa hoàn thành | (không nêu câu cụ thể — mã lỗi `BILL_CANNOT_CANCEL_SPLIT`, kèm mã đơn con vi phạm) | Chặn toàn bộ |
| 22 | Huỷ tách | Thông báo (giả thành công) | Không có đơn con nào được ghi nối | (không nêu câu cụ thể — trả thành công) | Đơn gốc vẫn ở Đã tách — kẹt vĩnh viễn |
| 23 | Huỷ tách | Thông báo | Huỷ tách hợp lệ | (không nêu câu cụ thể) | Đơn con chuyển Đã huỷ, đơn gốc mở lại Chưa hoàn thành với món ban đầu |
| 24 | Ghép phòng | Lỗi | Thiếu `targetBill` | thông báo theo ràng buộc `@NotNull` — mã lỗi `BILL_TARGET_NOT_NULL` | Chặn |
| 25 | Ghép phòng | Lỗi | Thiếu `cancelSource` | thông báo theo ràng buộc `@NotNull` — mã lỗi `BILL_SOURCE_STATUS_NOT_NULL` | Chặn |
| 26 | Ghép phòng | Lỗi hệ thống | Thiếu `sourceBill` | (không có thông báo nghiệp vụ — lỗi 500 NullPointerException) | Chặn nhưng không rõ nguyên nhân cho người dùng |
| 27 | Ghép phòng | Lỗi | Huỷ đơn nguồn thất bại theo luật huỷ đơn chưa hoàn thành | lý do cụ thể của luồng huỷ đơn, hoặc mã lỗi `BILL_SOURCE_UPDATE_FAIL` | Chặn toàn bộ |
| 28 | Ghép phòng | Cảnh báo (lỗ hổng, không có toast) | Mã đơn nguồn (`billCode`) gửi sai khi huỷ nguồn | (không có cảnh báo — API huỷ đơn trả `status = true` dù mã không khớp) | **Rủi ro nghiêm trọng**: đơn nguồn không bị huỷ nhưng ghép phòng vẫn tiếp tục, tiền cọc vẫn bị chuyển |
| 29 | Ghép phòng | Lỗi | Lịch đặt đơn nguồn không tồn tại/không thuộc công ty | (không nêu câu cụ thể — mã lỗi `RESERVATION_NOT_EXISTS_CODE`) | Chặn |
| 30 | Ghép phòng | Lỗi | Lưu đơn nguồn thất bại qua xương sống tạo đơn | lý do cụ thể của xương sống, hoặc mã lỗi `BILL_SOURCE_UPDATE_FAIL` | Chặn |
| 31 | Ghép phòng | Lỗi | Lưu đơn đích thất bại qua xương sống tạo đơn | lý do cụ thể của xương sống, hoặc mã lỗi `BILL_TARGET_UPDATE_FAIL` | Chặn |
| 32 | Ghép phòng | Thông báo | Ghép phòng hợp lệ | (không nêu câu cụ thể) | Đơn nguồn (nếu giữ) + đơn đích lưu lại, lịch đặt/tiền cọc chuyển theo quy tắc, bắn socket cập nhật các máy khác |

### 4.8. FR-08 – Trả hàng

#### 4.8.1. Màn hình chức năng

Chưa có Figma — chỉ là khung, các thành phần dưới đây suy luận từ logic API (trả hàng là popup/màn thao tác trên một đơn đã hoàn thành, không có mô tả UI chi tiết trong nguồn), gắn `[ASSUMPTION]`.

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Màn danh sách đơn hàng / chi tiết đơn | Nút "Trả hàng" trên đơn đã hoàn thành | `[ASSUMPTION]` suy luận từ API `PUT .../complete/return-by-id` thao tác theo `billId` |
| 2 | Popup trả hàng | Danh sách dòng hàng đã bán kèm ô nhập số lượng trả từng dòng | `[ASSUMPTION]` |
| 3 | Popup trả hàng | Ô chọn kho/lô nhập lại (hiện khi sản phẩm/combo có theo dõi lô) | Bắt buộc theo "Cửa ② — Hàng theo lô phải chọn lô" (BR-ban-hang-08-004) |
| 4 | Popup trả hàng | Ô chọn IMEI/serial cần trả | `[ASSUMPTION]` theo "Việc 5 — IMEI/serial và bảo hành" |
| 5 | Popup trả hàng | Ô nhập lý do trả hàng | Theo "Việc 1 — Sinh đơn trả hàng": lý do trả do người dùng nhập |
| 6 | Popup trả hàng | Chọn phương thức thanh toán hoàn tiền + nguồn tiền | Theo "Cửa ⑧" và "Việc 3 — Hoàn tiền" |
| 7 | Popup trả hàng | Ô nhập số tiền hoàn | Theo "Việc 3": số tiền phiếu chi lấy thẳng từ số người dùng nhập (BR-ban-hang-08-010) |
| 8 | Popup trả hàng | Nút xác nhận "Trả hàng" | `[ASSUMPTION]` |
| 9 | Màn chi tiết đơn / tab phiếu trả | Danh sách phiếu trả đã lập của đơn | Tương ứng API tra cứu `GET .../get-all-returns/{id}` |
| 10 | Danh sách phiếu trả | Nút "Huỷ phiếu trả" trên từng phiếu đang ở trạng thái Trả hàng | Theo API `PUT .../return/cancel-by-id` |
| 11 | Popup xác nhận huỷ phiếu trả | Nút xác nhận / Huỷ bỏ | `[ASSUMPTION]` |
| 12 | Màn đổi hàng | Khu vực chọn lại sản phẩm/số lượng cho đơn mới so với đơn cũ | Theo API `PUT .../cancel-and-create` |
| 13 | Màn đổi hàng | Nút xác nhận "Đổi hàng" | `[ASSUMPTION]` |

#### 4.8.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Cho phép trả lại một phần hoặc toàn bộ hàng của đơn đã hoàn thành mà không sửa đơn gốc: hệ thống sinh một đơn trả hàng mới (trạng thái "4 · Trả hàng") nối với đơn gốc qua bảng `bill_return`, nhập kho lại hàng trả, lập phiếu chi hoàn tiền và một hoá đơn điều chỉnh. Đơn gốc vẫn giữ trạng thái Đã hoàn thành sau khi trả, nên có thể trả nhiều lần (BR-ban-hang-08-001). |
| Điều kiện kích hoạt | Đơn gốc tồn tại, thuộc công ty người dùng, đang ở trạng thái Đã hoàn thành (1) hoặc Bị trả (3); người dùng thao tác "Trả hàng" trên đơn đó (BR-ban-hang-08-005). |

**Main flow – Luồng chính** (happy path Trả hàng)

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Mở đơn đã hoàn thành (hoặc đã bị trả), chọn "Trả hàng" | Hiển thị danh sách dòng hàng của đơn gốc để chọn trả |
| 2 | Chọn dòng hàng và nhập số lượng trả; chọn lô nếu sản phẩm/combo có theo dõi lô; chọn IMEI/serial nếu có | Kiểm tra toàn bộ điều kiện bắt buộc (8 cửa chặn, xem 4.8.4) |
| 3 | Nhập lý do trả hàng; chọn khách hàng (mặc định/kiểm theo khách đơn gốc) (BR-ban-hang-08-008); chọn phương thức thanh toán hoàn tiền và nhập số tiền hoàn | Ghi nhận thông tin hoàn tiền theo đúng số liệu người dùng nhập |
| 4 | Xác nhận trả hàng | Nếu đơn gốc giao qua GoShip: kiểm tra vận đơn cho phép trả rồi huỷ vận đơn (bước này chạy trước khi kiểm các điều kiện còn lại — xem Exception flow) (BR-ban-hang-08-006) |
| 5 | — | Trong một transaction: sinh đơn trả mới (trạng thái 4, giữ nhân viên bán của đơn gốc, trạng thái thanh toán "không nợ"), ghi dòng `bill_return` nối đơn gốc → đơn trả (BR-ban-hang-08-001); nhập kho hàng trả (kể cả combo/NVL/topping); lập phiếu chi hoàn tiền + lịch sử chi "trả hàng"; tính lại hạng thẻ/điểm khách; chuyển IMEI/serial trả về "chưa bán" và xử lý bảo hành; lập hoá đơn điều chỉnh (MODIFY); lập phiếu nhập kho trả hàng (BR-ban-hang-08-010) |
| 6 | — | Gửi queue phát hành hoá đơn điều chỉnh (tuỳ nhà cung cấp hoá đơn điện tử) và hiển thị kết quả trả hàng thành công |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Người dùng chọn "Huỷ phiếu trả" trên một phiếu đang ở trạng thái Trả hàng | Kiểm tra khoá chống bấm trùng 3 phút (dùng chung với huỷ đơn), trạng thái phiếu, trạng thái phát hành hoá đơn điều chỉnh, và (cửa hàng nhà thuốc) trạng thái đồng bộ dược của phiếu nhập kho (BR-ban-hang-08-012) |
| A2 | Các điều kiện ở A1 đều hợp lệ | Chuyển phiếu trả sang "Đã huỷ"; xuất kho lại hàng đã nhập (theo kho/lô của dòng, combo lấy kho của dòng cha, dòng liệu trình không trừ); xoá phiếu nhập kho, phiếu chi, liên kết `bill_return`, `adjust_inv`; xoá (hoặc gửi queue xoá nếu là hoá đơn nháp của EI/NGP) hoá đơn điều chỉnh chưa gửi/nháp. Hệ thống **KHÔNG** khôi phục: dòng lịch sử chi "trả hàng", hạng thẻ/điểm đã tính lùi, trạng thái "đã bán" của IMEI, và bảo hành đã bị xoá/chuyển khi trả hàng (BR-ban-hang-08-013) |
| A3 | Người dùng chọn "Đổi hàng", nhập lại sản phẩm/số lượng cho đơn mới thay cho đơn cũ | So sánh đơn cũ với đơn mới theo (sản phẩm + đơn vị tính); phần số lượng bị giảm được tính là "trả" — nếu hàng đó thuộc gói liệu trình đã dùng thì bị chặn; nếu chưa dùng thì xoá liệu trình của hàng đó ngay (ngoài transaction) (BR-ban-hang-08-014) |
| A4 | Đơn cũ giao qua GoShip | Kiểm tra vận đơn cho phép trả; nếu đơn mới cũng cần giao hàng, đơn mới được tạo ở trạng thái "chưa hoàn thành" trước, sau đó lập và kích hoạt vận đơn mới (BR-ban-hang-08-015) |
| A5 | Mọi điều kiện ở A3–A4 hợp lệ | Huỷ toàn bộ đơn cũ qua đúng luồng huỷ đơn đã hoàn thành (hoàn tác kho, phiếu chi, bảo hành, lô, vận đơn, hoá đơn — xem tài liệu Huỷ đơn); tạo đơn mới qua luồng tạo đơn chuẩn; ghi `bill_return` nối đơn cũ → đơn mới (BR-ban-hang-08-014). Nếu cửa hàng có mã máy tính tiền và đơn mới ở trạng thái hoàn thành, chạy hoàn thành đơn bất đồng bộ (phát hành hoá đơn) |
| A6 | Sau khi trả hàng thành công — rà soát các mảng tồn kho/công nợ/hoá đơn | Hệ thống **CÓ** cập nhật: tồn kho (nhập lại), phiếu chi, lịch sử chi, hạng thẻ/điểm, IMEI/serial, bảo hành, hoá đơn điều chỉnh, phiếu nhập kho. Hệ thống **KHÔNG** cập nhật: công nợ khách (đơn mua nợ, trả hết vẫn sinh phiếu chi tiền mặt, nợ cũ giữ nguyên), liệu trình của hàng đã trả qua API Trả hàng (vẫn dùng được), và trạng thái đơn gốc (giữ nguyên Đã hoàn thành) (BR-ban-hang-08-011) |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Trả hàng: sản phẩm trả là gói liệu trình khách đã dùng ít nhất 1 buổi (BR-ban-hang-08-003) | (nguồn không nêu câu toast cụ thể — cần PO/Dev xác nhận; mã lỗi `CANNOT_RETURN_BILL_WITH_USED_TREATMENT`) | Chặn, không tạo phiếu trả |
| E2 | Trả hàng: dòng hàng/thành phần combo có theo dõi lô nhưng không gửi lô (BR-ban-hang-08-004) | (nguồn không nêu câu toast cụ thể; mã lỗi `ERROR_PRODUCT_BATCH_REQUIRED` / `ERROR_COMBO_PRODUCT_BATCH_REQUIRED`) | Chặn |
| E3 | Trả hàng: đơn gốc không tồn tại / không đúng công ty / không ở trạng thái Đã hoàn thành hoặc Bị trả (BR-ban-hang-08-005) | (nguồn không nêu câu toast cụ thể; mã lỗi `BILL_NOT_EXIST`) | Chặn |
| E4 | Trả hàng: voucher trên dòng trả không thuộc công ty (BR-ban-hang-08-005) | (nguồn không nêu câu toast cụ thể; mã lỗi `VOUCHER_COMPANY_NOT_FOUND`) | Chặn |
| E5 | Trả hàng: vận đơn GoShip của đơn gốc không ở trạng thái cho phép trả (BR-ban-hang-08-006) | (nguồn không nêu câu toast cụ thể — lỗi trả thẳng từ GoShip) | Chặn. **Lưu ý thứ tự xử lý**: bước huỷ vận đơn GoShip chạy **trước** các điều kiện E6–E9; nếu một trong các điều kiện đó thất bại thì yêu cầu trả hàng bị từ chối nhưng vận đơn GoShip **đã bị huỷ** rồi (không khôi phục lại) |
| E6 | Trả hàng: đơn gốc là đơn từ tích hợp thuế (`TAX_INTEGRATION`) (BR-ban-hang-08-007) | (nguồn không nêu câu toast cụ thể; mã lỗi `CANNOT_ADJUST_TAX_INTEGRATION`) | Chặn |
| E7 | Trả hàng: khách hàng trên phiếu trả khác khách hàng của đơn gốc (BR-ban-hang-08-008) | (nguồn không nêu câu toast cụ thể; mã lỗi `CUSTOMER_NOT_MATCH_ORIGINAL_BILL`) | Chặn |
| E8 | Trả hàng: sản phẩm/đơn vị tính trên dòng trả không hợp lệ | (nguồn không nêu câu toast cụ thể; mã lỗi `PRODUCT_INVALID`) | Chặn |
| E9 | Trả hàng: số lượng trả vượt quá (đã bán − đã trả) theo "Luật số lượng được trả" (BR-ban-hang-08-002) | (nguồn không nêu câu toast cụ thể, kèm tên sản phẩm; mã lỗi `RETURN_BILL_QUANTITY_INVALID`) | Chặn. **Luật số lượng được trả — lỗ hổng cần xác nhận**: từ lần trả thứ 2 trở đi, dòng hàng nào **chưa từng được trả** ở các lần trước sẽ không có trong bảng theo dõi "đã trả" → hệ thống **bỏ qua kiểm tra này** cho dòng đó → có thể trả vượt quá số đã bán mà không bị chặn (ví dụ: đơn bán A×2, B×2; lần 1 trả A×1; lần 2 trả B×10 — không bị chặn) (BR-ban-hang-08-002) |
| E10 | Trả hàng: đơn gốc không có bản ghi hoá đơn (BR-ban-hang-08-009) | (nguồn không nêu câu toast cụ thể; mã lỗi `INVOICE_NOT_FOUND`) | Lỗi phát sinh **trong** transaction (sau khi đã ghi đơn trả và nhập kho) → rollback toàn bộ, trả lỗi hệ thống (HTTP 500) |
| E11 | Trả hàng: phương thức thanh toán trên phiếu trả rỗng hoặc không hợp lệ (BR-ban-hang-08-009) | (nguồn không nêu câu toast cụ thể; mã lỗi `PAYMENT_METHOD_IS_VALID`) | Lỗi trong transaction → rollback, trả lỗi hệ thống (HTTP 500) |
| E12 | Trả hàng: đơn gốc không có bất kỳ dòng lịch sử thanh toán nào | (nguồn không nêu câu toast cụ thể — lỗi hệ thống `IndexOutOfBounds`) | Lỗi hệ thống, trả về HTTP 500 — cần Dev xác nhận xử lý |
| E13 | Huỷ phiếu trả: bấm huỷ lặp lại trong vòng 3 phút (khoá `cancel-bill-{id}` dùng chung với huỷ đơn) (BR-ban-hang-08-012) | (nguồn không nêu câu toast cụ thể — không có thông báo lỗi nào được trả về) | Trả về HTTP 200 kèm body rỗng, không xử lý lại yêu cầu; khoá không tự xoá khi lần huỷ trước đó thất bại, nên sửa dữ liệu rồi bấm lại trong 3 phút vẫn nhận body rỗng |
| E14 | Huỷ phiếu trả: phiếu trả không tồn tại / không đúng công ty / không ở trạng thái Trả hàng (BR-ban-hang-08-012) | (nguồn không nêu câu toast cụ thể; mã lỗi `BILL_NOT_FOUND`) | Chặn |
| E15 | Huỷ phiếu trả: hoá đơn điều chỉnh của phiếu trả đã ở trạng thái phát hành (BR-ban-hang-08-012) | (nguồn không nêu câu toast cụ thể; mã lỗi `INVOICE_STATUS_INVALID`) | Chặn, không huỷ được phiếu trả |
| E16 | Huỷ phiếu trả (riêng cửa hàng nhà thuốc): phiếu nhập kho trả hàng đã đồng bộ lên hệ thống dược (BR-ban-hang-08-012) | (nguồn không nêu câu toast cụ thể; mã lỗi `RS_INOUT_WARD_PHARMA_SYNCED_CANNOT_DELETE`) | Chặn |
| E17 | Đổi hàng: hàng bị giảm số lượng (so đơn cũ với đơn mới) thuộc gói liệu trình đã dùng (BR-ban-hang-08-014) | (nguồn không nêu câu toast cụ thể; mã lỗi `CANNOT_RETURN_BILL_WITH_USED_TREATMENT`) | Chặn |
| E18 | Đổi hàng: vận đơn GoShip của đơn cũ không ở trạng thái cho phép trả (BR-ban-hang-08-015) | (nguồn không nêu câu toast cụ thể — lỗi trả thẳng từ GoShip) | Chặn |
| E19 | Đổi hàng: lập/kích hoạt vận đơn mới cho đơn mới thất bại (BR-ban-hang-08-015) | (nguồn không nêu câu toast cụ thể; mã lỗi `CREATE_DELIVERY_ORDER_FAILED`) | Chặn toàn bộ yêu cầu đổi hàng |
| E20 | Đổi hàng: huỷ đơn cũ không thành công (sai trạng thái hoặc đang bị khoá chống bấm trùng) | (nguồn không nêu câu toast cụ thể — không có cảnh báo nào được hiển thị cho người dùng) | **[Lỗi hệ thống nghiêm trọng — cần Dev xác nhận]** Hàm huỷ đơn cũ trả về kết quả thất bại nhưng không ném lỗi; hệ thống đổi hàng **không đọc kết quả này** và vẫn tiếp tục tạo đơn mới → hai đơn cùng tồn tại và cùng hiệu lực, kho có thể bị trừ hai lần |

#### 4.8.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-ban-hang-08-001 | Trả hàng không sửa đơn gốc: hệ thống luôn sinh một đơn trả hàng mới (trạng thái "4 · Trả hàng") nối với đơn gốc qua bảng `bill_return`; đơn gốc giữ nguyên trạng thái Đã hoàn thành sau khi trả, nên có thể trả nhiều lần cho cùng một đơn |
| BR-ban-hang-08-002 | **Luật số lượng được trả**: Số lượng được trả của một dòng hàng = số lượng đã bán trên dòng đó trừ tổng số lượng đã trả ở các phiếu trả còn hiệu lực (trạng thái Trả hàng). Mỗi dòng được nhận diện theo bộ (đơn vị tính + dòng cha + vị trí); phiếu trả đã bị huỷ không tính vào "đã trả". Lần trả đầu tiên, mọi dòng của đơn gốc có "đã trả = 0" |
| BR-ban-hang-08-003 | Chỉ được trả hàng thuộc gói liệu trình khi gói đó **chưa được sử dụng buổi nào**; trả hàng (API Trả hàng) chỉ kiểm tra điều kiện này, không tự xoá liệu trình của hàng được trả |
| BR-ban-hang-08-004 | Mỗi dòng hàng trả (kể cả thành phần combo) thuộc sản phẩm có theo dõi lô bắt buộc phải chọn lô nhập lại |
| BR-ban-hang-08-005 | Đơn gốc phải thuộc đúng công ty người dùng và đang ở trạng thái Đã hoàn thành hoặc Bị trả; voucher gắn trên dòng trả phải thuộc công ty |
| BR-ban-hang-08-006 | Nếu đơn gốc giao hàng qua GoShip, vận đơn phải ở trạng thái cho phép trả; khi đủ điều kiện, hệ thống tự động huỷ vận đơn GoShip như một phần của quy trình trả hàng |
| BR-ban-hang-08-007 | Không trả hàng được cho đơn gốc phát sinh từ tích hợp thuế |
| BR-ban-hang-08-008 | Khách hàng trên phiếu trả bắt buộc phải trùng với khách hàng của đơn gốc |
| BR-ban-hang-08-009 | Đơn gốc bắt buộc đã có bản ghi hoá đơn và có phương thức thanh toán hợp lệ mới lập được phiếu trả và hoá đơn điều chỉnh tương ứng |
| BR-ban-hang-08-010 | Mỗi lần trả hàng thành công, hệ thống tự động thực hiện trong cùng một giao dịch: nhập kho lại hàng trả, lập phiếu chi hoàn tiền và lịch sử chi "trả hàng", tính lại hạng thẻ/điểm khách, chuyển IMEI/serial trả về "chưa bán", xử lý bảo hành (xoá của IMEI trả, chuyển theo tỷ lệ cho hàng còn lại), lập hoá đơn điều chỉnh và phiếu nhập kho trả hàng. Số tiền hoàn tiền (phiếu chi, lịch sử chi, hạng thẻ) lấy theo đúng số liệu người dùng nhập trên yêu cầu trả hàng, hệ thống không tự đối chiếu với tổng tiền các dòng hàng trả |
| BR-ban-hang-08-011 | Trả hàng không làm thay đổi: công nợ khách hàng, liệu trình (trừ các trường hợp xoá riêng ở đổi hàng), và trạng thái của đơn gốc |
| BR-ban-hang-08-012 | Chỉ huỷ được phiếu trả khi: phiếu đang ở trạng thái Trả hàng, hoá đơn điều chỉnh của phiếu chưa được phát hành, và (riêng cửa hàng nhà thuốc) phiếu nhập kho trả hàng chưa đồng bộ lên hệ thống dược. Việc huỷ phiếu trả dùng chung khoá chống bấm trùng 3 phút với huỷ đơn |
| BR-ban-hang-08-013 | Huỷ phiếu trả thực hiện: chuyển phiếu sang "Đã huỷ", xuất kho lại hàng đã nhập, xoá phiếu nhập kho/phiếu chi/liên kết `bill_return`/`adjust_inv`, xoá (hoặc gửi yêu cầu xoá) hoá đơn điều chỉnh chưa phát hành. Huỷ phiếu trả **không** khôi phục lại dòng lịch sử chi "trả hàng", hạng thẻ/điểm đã tính lùi, trạng thái "đã bán" của IMEI, và bảo hành đã bị xử lý khi trả hàng |
| BR-ban-hang-08-014 | Đổi hàng (huỷ & tạo lại) = huỷ toàn bộ đơn cũ theo đúng luồng huỷ đơn đã hoàn thành + tạo đơn mới theo luồng tạo đơn chuẩn + nối hai đơn qua `bill_return`. Phần số lượng hàng bị giảm giữa đơn cũ và đơn mới (so theo sản phẩm + đơn vị tính) được coi là "hàng trả": nếu hàng đó có liệu trình đã dùng thì bị chặn đổi hàng; nếu chưa dùng thì liệu trình bị xoá ngay |
| BR-ban-hang-08-015 | Đổi hàng khi đơn cũ giao qua GoShip: vận đơn đơn cũ phải ở trạng thái cho phép trả; nếu đơn mới cũng cần giao hàng thì phải lập và kích hoạt vận đơn mới thành công, nếu lập vận đơn thất bại thì toàn bộ yêu cầu đổi hàng bị từ chối |

#### 4.8.4. Danh mục đầy đủ Toast/Popup — FR-08

| STT | Thao tác (Trả hàng/Huỷ phiếu trả/Đổi hàng) | Loại (Lỗi/Cảnh báo/Thông báo) | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn, hoặc "(không nêu câu cụ thể)") | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Trả hàng | Lỗi | Hàng trả thuộc gói liệu trình đã dùng ≥1 buổi | (không nêu câu cụ thể — mã lỗi `CANNOT_RETURN_BILL_WITH_USED_TREATMENT`) | Chặn, không tạo phiếu trả |
| 2 | Trả hàng | Lỗi | Dòng hàng có theo dõi lô không chọn lô | (không nêu câu cụ thể — mã lỗi `ERROR_PRODUCT_BATCH_REQUIRED`) | Chặn |
| 3 | Trả hàng | Lỗi | Thành phần combo có theo dõi lô không chọn lô | (không nêu câu cụ thể — mã lỗi `ERROR_COMBO_PRODUCT_BATCH_REQUIRED`) | Chặn |
| 4 | Trả hàng | Lỗi | Đơn gốc không tồn tại/sai công ty/sai trạng thái | (không nêu câu cụ thể — mã lỗi `BILL_NOT_EXIST`) | Chặn |
| 5 | Trả hàng | Lỗi | Voucher trên dòng trả không thuộc công ty | (không nêu câu cụ thể — mã lỗi `VOUCHER_COMPANY_NOT_FOUND`) | Chặn |
| 6 | Trả hàng | Lỗi | Vận đơn GoShip không cho phép trả | (không nêu câu cụ thể — lỗi trả thẳng từ GoShip) | Chặn |
| 7 | Trả hàng | Cảnh báo (rủi ro quy trình) | Request trả hàng bị từ chối ở các cửa ⑤–⑧ sau khi vận đơn GoShip đã bị huỷ ở bước ④ | (không nêu câu cụ thể — cần PO/Dev xác nhận cách xử lý) | Vận đơn GoShip đã huỷ không được khôi phục lại dù yêu cầu trả hàng bị từ chối |
| 8 | Trả hàng | Lỗi | Đơn gốc là đơn từ tích hợp thuế | (không nêu câu cụ thể — mã lỗi `CANNOT_ADJUST_TAX_INTEGRATION`) | Chặn |
| 9 | Trả hàng | Lỗi | Khách hàng trên phiếu trả khác khách hàng đơn gốc | (không nêu câu cụ thể — mã lỗi `CUSTOMER_NOT_MATCH_ORIGINAL_BILL`) | Chặn |
| 10 | Trả hàng | Lỗi | Sản phẩm/đơn vị tính không hợp lệ | (không nêu câu cụ thể — mã lỗi `PRODUCT_INVALID`) | Chặn |
| 11 | Trả hàng | Lỗi | Số lượng trả vượt (đã bán − đã trả) — Luật số lượng được trả | (không nêu câu cụ thể, kèm tên sản phẩm — mã lỗi `RETURN_BILL_QUANTITY_INVALID`) | Chặn; lưu ý lỗ hổng: dòng chưa từng trả ở lần trước có thể không bị kiểm (xem Exception flow E9) |
| 12 | Trả hàng | Lỗi | Đơn gốc không có hoá đơn | (không nêu câu cụ thể — mã lỗi `INVOICE_NOT_FOUND`) | Rollback transaction, lỗi hệ thống (HTTP 500) |
| 13 | Trả hàng | Lỗi | Phương thức thanh toán rỗng/không hợp lệ | (không nêu câu cụ thể — mã lỗi `PAYMENT_METHOD_IS_VALID`) | Rollback transaction, lỗi hệ thống (HTTP 500) |
| 14 | Trả hàng | Lỗi hệ thống | Đơn gốc không có dòng lịch sử thanh toán nào | (không nêu câu cụ thể — lỗi `IndexOutOfBounds`) | Lỗi hệ thống, HTTP 500 |
| 15 | Huỷ phiếu trả | Thông báo (hành vi đặc biệt) | Bấm huỷ lặp lại trong vòng 3 phút (khoá chống bấm trùng) | (không nêu câu cụ thể — không có thông báo lỗi) | Trả về HTTP 200, body rỗng; không xử lý lại yêu cầu |
| 16 | Huỷ phiếu trả | Lỗi | Phiếu trả không tồn tại/sai công ty/không ở trạng thái Trả hàng | (không nêu câu cụ thể — mã lỗi `BILL_NOT_FOUND`) | Chặn |
| 17 | Huỷ phiếu trả | Lỗi | Hoá đơn điều chỉnh của phiếu trả đã phát hành | (không nêu câu cụ thể — mã lỗi `INVOICE_STATUS_INVALID`) | Chặn, không huỷ được phiếu |
| 18 | Huỷ phiếu trả | Lỗi (riêng nhà thuốc) | Phiếu nhập kho trả hàng đã đồng bộ hệ thống dược | (không nêu câu cụ thể — mã lỗi `RS_INOUT_WARD_PHARMA_SYNCED_CANNOT_DELETE`) | Chặn |
| 19 | Đổi hàng | Lỗi | Hàng bị giảm số lượng có liệu trình đã sử dụng | (không nêu câu cụ thể — mã lỗi `CANNOT_RETURN_BILL_WITH_USED_TREATMENT`) | Chặn |
| 20 | Đổi hàng | Lỗi | Vận đơn GoShip của đơn cũ không cho phép trả | (không nêu câu cụ thể — lỗi trả thẳng từ GoShip) | Chặn |
| 21 | Đổi hàng | Lỗi | Lập/kích hoạt vận đơn mới cho đơn mới thất bại | (không nêu câu cụ thể — mã lỗi `CREATE_DELIVERY_ORDER_FAILED`) | Chặn toàn bộ yêu cầu đổi hàng |
| 22 | Đổi hàng | Cảnh báo (lỗi hệ thống tiềm ẩn) | Huỷ đơn cũ thất bại (sai trạng thái/đang khoá chống bấm trùng) nhưng hệ thống không đọc kết quả | (không nêu câu cụ thể — không có cảnh báo hiển thị cho người dùng — cần PO/Dev xác nhận xử lý) | Hệ thống vẫn tạo đơn mới dù huỷ đơn cũ thất bại → hai đơn cùng hiệu lực, kho bị trừ hai lần |

## 5. Luồng ảnh hưởng

Chưa có tài liệu Phân tích ảnh hưởng (impact) cho nghiệp vụ Bán hàng tại thời điểm viết tài liệu này. Theo quan sát sơ bộ từ 6 tài liệu nguồn, các phân hệ có khả năng bị ảnh hưởng bởi FR-01 → FR-08 gồm: **Kho** (tồn kho, lô/IMEI-serial), **Công nợ khách hàng/thẻ thành viên/điểm**, **Hoá đơn điện tử**, **Bếp (KDS)**, **Vận đơn giao hàng (GoShip và các ĐVVC khác)**, **Báo cáo doanh thu**. Đề nghị chạy riêng `impact-analysis` để có ma trận tác động đầy đủ trước khi bàn giao Dev triển khai diện rộng.
