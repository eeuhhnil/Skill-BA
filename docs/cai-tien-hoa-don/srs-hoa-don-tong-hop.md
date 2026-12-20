
# Nghiệp vụ nhóm màn Hoá đơn — SRS tổng hợp

## Lịch sử thay đổi tài liệu

| Ngày thay đổi | Vị trí thay đổi | Người viết | Mô tả thay đổi |
| :---- | :---- | :---- | :---- |
| 18/12/2026 | Toàn bộ | BA | Tạo mới — gộp 5 SRS sinh từ đọc code nhánh `deploy-realese` (FE commit `b3a06d6434`, BE commit `3496bfeb89`), trọng tâm là liệt kê đầy đủ toast/pop-up cảnh báo – thông báo – báo lỗi |
| 18/12/2026 | Phần A (A.4.1, A.6), A.0 ghi chú nguồn | BA | Fetch lại FE `origin/deploy-realese` (`b3a06d6434` → `799140916c`, 27 commit, 31 file). Chỉ 1 thay đổi chạm màn Hoá đơn: PR #5233 [EPB-28698] — màn Danh sách hoá đơn hiện pop-up cảnh báo cấu hình hoá đơn từ dữ liệu đệm khi mở màn. Đã bổ sung vào A.4.1.2, A.4.1.3 (BR-hoa-don-01-012), A.4.1.4 (STT 7) và A.6 (#15). Các phần B, C, D, E không bị ảnh hưởng. |

## Mục lục các phần

| Phần | Màn | Ghi chú |
| :---- | :---- | :---- |
| A | Màn Danh sách hoá đơn (/invoice) | Mã chức năng: `FR-LIST-NN`, `US-LIST-NN` |
| B | Màn Hoá đơn EasyInvoice (/invoice-ei) | Mã chức năng: `FR-EI-NN`, `US-EI-NN` |
| C | Màn Hoá đơn sàn TMĐT | Mã chức năng: `FR-ECOM-NN`, `US-ECOM-NN` |
| D | Màn Cấu hình hoá đơn | Mã chức năng: `FR-CFG-NN`, `US-CFG-NN` |
| E | Màn Hoá đơn từ thuế (EB HUB / Tổng cục Thuế) | Mã chức năng: `FR-TAX-NN`, `US-TAX-NN` |

**Quy ước của bản gộp:** mã chức năng và user story có tiền tố theo phần (ví dụ `FR-EI-03`); số mục có tiền tố chữ cái của phần (ví dụ `B.4.3`); mã BR giữ nguyên vì đã khác nhau theo từng phần. Mỗi phần giữ nguyên mục 1–6 và phần Open questions riêng. Mọi chỗ ghi `[ASSUMPTION]` là suy đoán từ code, chưa kiểm chứng bằng chạy ứng dụng.


---

## PHẦN A — Nghiệp vụ màn Hoá đơn — Phát hành, Sửa, Xem, Gửi mail, Đổi mẫu số, Xuất Excel



### Tài liệu liên quan

| Tên tài liệu | Nguồn/Link |
| :---- | :---- |
| Màn danh sách hoá đơn (route `/invoice`) | FE: `src/main/webapp/app/pages/invoice/list/invoice-list.component.{ts,html}` |
| Các modal con của màn | FE: `pages/invoice/list/{view-detail-invoice, invoice-error-modal, invoice-pattern-invalid, update-invoice-pattern-modal}`, `layouts/modal/invoice-update`, `pages/invoice/modal-warning-save-invoice`, `shared/modal/{confirm-dialog, response-modal, export-file-notification-modal, issue-invoice-alert}` |
| Cảnh báo readiness hoá đơn | FE: `shared/service/issue-invoice.service.ts` |
| Toast lỗi/thành công toàn cục | FE: `core/interceptor/response.interceptor.ts` |
| API quản lý hoá đơn | BE: `web/rest/InvoiceManagementResource.java`, `service/impl/InvoiceManagementServiceImpl.java` |
| Nội dung thông báo tiếng Việt | FE: `i18n/vi/{activate,invoice,global,error,report}.json`; BE: `easypos-libs-v0/easypos-model/.../i18n_custom/messages_vi.properties` và `easypos-backend/.../i18n/messages_vi.properties` |

**Lưu ý về nguồn đầu vào và phạm vi:**
- "Màn Hoá đơn" trong tài liệu này được hiểu là **màn Danh sách hoá đơn** (menu Hoá đơn, route `/invoice`, tiêu đề "Danh sách hóa đơn") cùng các modal mở ra từ màn này.
- Chưa có Figma/wireframe — mục 4.x.1 chỉ dựng khung theo template/code. Không có tài liệu Phân tích ảnh hưởng → mục 5 chỉ ghi quan sát sơ bộ.
- Tên class/method/số dòng code đã được lược khỏi nội dung; chỉ giữ điều kiện nghiệp vụ và câu thông báo hiển thị.
- Nhánh FE `deploy-realese` được đọc từ ref `origin/deploy-realese` (đã `git fetch` lại ngày 18/12/2026, commit `799140916c`, PR #5176 ngày 17/12/2026 17:15; các phần B–E được viết khi ref còn ở `b3a06d6434` nhưng đã đối chiếu diff, xem lịch sử), không checkout (working tree FE đang ở nhánh `deploy20260519` và có thay đổi chưa commit ở `.prettierrc`). BE đang ở đúng nhánh `deploy-realese`, đồng bộ với origin.
- Bản dịch thông báo BE nằm ở thư viện `easypos-libs-v0` — thư mục này **không phải git repo** nên không xác định được phiên bản/nhánh; nội dung có thể lệch với bản chạy thật.

### A.1. Tổng Quan

#### A.1.1 Mục đích

Mô tả nghiệp vụ của màn **Danh sách hoá đơn** trên EasyPOS: tra cứu hoá đơn theo trạng thái/ngày/khách hàng/mã CQT, phát hành hoá đơn (đơn lẻ và hàng loạt), sửa hoá đơn chưa phát hành, xem PDF, gửi mail, đổi mẫu số hoá đơn hàng loạt, xuất Excel. Trọng tâm là liệt kê **đầy đủ mọi toast/pop-up cảnh báo, thông báo, báo lỗi** để phục vụ kiểm thử và đối chiếu khi người dùng phản ánh.

#### A.1.2 Đối tượng sử dụng

| Role | Mô tả |
| :---- | :---- |
| Thu ngân / Kế toán | Tra cứu, phát hành, sửa, xem, gửi mail, xuất Excel hoá đơn. Nút Phát hành / Sửa / Gửi mail hiển thị theo quyền `INVOICE_RELEASE` / `INVOICE_UPDATE` / `INVOICE_SEND_MAIL` |
| Quản lý cửa hàng | Giám sát hoá đơn lỗi, xử lý cảnh báo cấu hình, gia hạn gói hoá đơn |
| CSKH / Test | Tra cứu nguyên văn toast và điều kiện phát sinh |
| Dev | Đối chiếu mã lỗi, điều kiện nghiệp vụ |

#### A.1.3 Phạm vi áp dụng

* Cửa hàng có kết nối dịch vụ hoá đơn điện tử: EasyInvoice (EI), NGP, VTE, Mobifone (MOBI). Một số nhánh khác nhau theo nhà cung cấp (ghi rõ trong từng mục).
* Áp dụng nền tảng: Web. Cùng API còn được gọi từ luồng khác (BE), nhưng tài liệu chỉ mô tả hành vi trên màn Hoá đơn web.
* **Ngoài phạm vi**: màn `/invoice-ei`, hoá đơn sàn TMĐT, màn Cấu hình hoá đơn, đồng bộ EI, luồng tạo hoá đơn từ đơn hàng/Bán hàng (xem SRS Bán hàng).

#### A.1.4 Tổng quan luồng nghiệp vụ (Business process)

```mermaid
flowchart TD
    A[Mở màn Hoá đơn] --> B[Tải danh sách + tổng tiền + cảnh báo hết hoá đơn]
    B --> C{Thao tác}
    C -->|Chọn tab / lọc / tìm| B
    C -->|Phát hành 1 hoá đơn| D[FR-LIST-02]
    C -->|Phát hành hàng loạt| E[FR-LIST-03]
    C -->|Sửa hoá đơn chưa phát hành| F[FR-LIST-04]
    C -->|Xem PDF| G[FR-LIST-05]
    C -->|Gửi mail| H[FR-LIST-06]
    C -->|Đổi mẫu số hàng loạt| I[FR-LIST-07]
    C -->|Xuất Excel| J[FR-LIST-08]
    C -->|Bấm biểu tượng cảnh báo| K[FR-LIST-09 Xem lỗi phát hành]
```

### A.2. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích |
| :---- | :---- | :---- | :---- |
| US-LIST-01 | Thu ngân/Kế toán | lọc hoá đơn theo trạng thái, ngày, khách hàng, mã CQT, từ khoá | tìm nhanh hoá đơn cần xử lý |
| US-LIST-02 | Thu ngân/Kế toán | phát hành hoá đơn (một hoặc nhiều) và biết rõ hoá đơn nào lỗi, vì sao | hoá đơn lên cơ quan thuế đúng hạn |
| US-LIST-03 | Thu ngân/Kế toán | sửa khách hàng, ngày, mẫu số, tiền, phương thức thanh toán của hoá đơn chưa phát hành | sửa sai trước khi phát hành |
| US-LIST-04 | Thu ngân | xem PDF và gửi hoá đơn cho khách qua email | giao hoá đơn cho khách |
| US-LIST-05 | Kế toán | đổi mẫu số hàng loạt cho hoá đơn chưa phát hành (kể cả đổi rồi phát hành ngay) | xử lý hoá đơn sai năm/trống mẫu số |
| US-LIST-06 | Quản lý | được cảnh báo khi cấu hình hoá đơn lỗi hoặc sắp hết số lượng hoá đơn | tránh bị khoá tạo đơn |
| US-LIST-07 | CSKH/Test | tra cứu nguyên văn toast và điều kiện phát sinh | xác định nhanh nguyên nhân |

### A.3. Danh sách các chức năng

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng | Độ ưu tiên |
| :---- | :---- | :---- | :---- | :---- | :---- |
| FR-LIST-01 | Thu ngân/Kế toán | Danh sách hoá đơn | Tra cứu, lọc, chọn hoá đơn, cảnh báo hết hoá đơn | Tab trạng thái, khoảng ngày (tối đa 12 tháng/365 ngày), từ khoá, khách hàng, mã CQT, cấu hình cột, chọn nhiều | P1 |
| FR-LIST-02 | Thu ngân/Kế toán | Danh sách hoá đơn | Phát hành 1 hoá đơn | Kiểm tra cấu hình, readiness, ngày phát sinh, mẫu số, rồi gửi phát hành (ký token nếu cấu hình) | P1 |
| FR-LIST-03 | Thu ngân/Kế toán | Danh sách hoá đơn | Phát hành hàng loạt | Phát hành các hoá đơn đã chọn / toàn bộ kết quả lọc, hiện bảng kết quả xử lý | P1 |
| FR-LIST-04 | Thu ngân/Kế toán | Modal Sửa hoá đơn | Sửa hoá đơn chưa phát hành | Đổi khách hàng, ngày, mẫu số, tiền thuế, phương thức thanh toán | P2 |
| FR-LIST-05 | Thu ngân | Danh sách hoá đơn | Xem hoá đơn (PDF) và xem chi tiết | Mở PDF hoá đơn; hoá đơn thuế tích hợp mở modal xem trước | P2 |
| FR-LIST-06 | Thu ngân | Danh sách hoá đơn | Gửi hoá đơn qua email | Nhập tối đa 5 email, gửi qua nhà cung cấp hoá đơn | P2 |
| FR-LIST-07 | Kế toán | Danh sách hoá đơn | Đổi mẫu số hoá đơn hàng loạt | Đổi mẫu số cho hoá đơn chưa phát hành, tuỳ chọn phát hành ngay (xử lý nền) | P2 |
| FR-LIST-08 | Thu ngân/Kế toán | Danh sách hoá đơn | Xuất Excel | Xuất danh sách hoá đơn / chi tiết hoá đơn | P2 |
| FR-LIST-09 | Thu ngân/Quản lý | Danh sách hoá đơn | Xem lỗi phát hành & hướng dẫn khắc phục | Biểu tượng cảnh báo trên dòng hoá đơn lỗi, modal hướng dẫn, tour hướng dẫn lần đầu | P2 |
| FR-LIST-10 | Hệ thống | Toàn cục | Toast/pop-up dùng chung | Toast lỗi từ interceptor, pop-up phiên hết hạn, quá nhiều yêu cầu, mất mạng | P2 |

| Priority | Ý nghĩa |
| :---- | :---- |
| P1 | Bắt buộc, ảnh hưởng trực tiếp đến nghiệp vụ chính |
| P2 | Quan trọng nhưng có thể triển khai sau P1 |
| P3 | Có thể thực hiện ở phase sau |

### A.4. Chi tiết các chức năng

#### A.4.0. Quy ước hiển thị thông báo (áp dụng cho mọi FR)

| Cơ chế | Mô tả |
| :---- | :---- |
| Toast thành công / lỗi do màn tự gọi | Tiêu đề thường là "Thông báo" (`global.info.notify`) hoặc không tiêu đề |
| Toast lỗi tự động của interceptor | Mọi request **không phải GET** và không bị chặn toast sẽ hiện toast lỗi tiêu đề "Thông báo" với nội dung = `message` BE trả về (nếu BE trả `status=false` ở HTTP 200 thì dùng `message[0].message`, hoặc `data.error`); nếu chưa có bản dịch thì hiện nguyên mã lỗi (`code`) |
| Request GET lỗi | **Không** hiện toast tự động (tải danh sách, tổng tiền, chi tiết hoá đơn lỗi → chỉ ghi console, màn hình không báo gì) |
| Bản dịch lỗi BE | BE dịch mã lỗi sang tiếng Việt theo ngôn ngữ request; mã chưa có bản dịch hiện nguyên mã thô |
| Pop-up xác nhận | `ConfirmDialog` (tiêu đề, nội dung, nút) hoặc modal riêng |

#### A.4.1. FR-LIST-01 – Tra cứu, lọc, chọn hoá đơn, cảnh báo hết hoá đơn

##### A.4.1.1. Màn hình chức năng

Chưa có Figma/wireframe — khung dựng từ code. [ASSUMPTION]

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Tiêu đề | "Danh sách hóa đơn" | Kèm banner cảnh báo hết hoá đơn/ hoá đơn lỗi (thu gọn được) |
| 2 | Nút | "Kết xuất" (dropdown: "Hóa đơn", "Chi tiết hóa đơn") | Xuất Excel (FR-LIST-08) |
| 3 | Tab trạng thái | Tất cả · Chưa phát hành · Hoá đơn mới tạo lập · Hoá đơn chờ ký (chỉ khi dịch vụ MOBI) · Đang kiểm tra · Hợp lệ · Không hợp lệ · (Bị huỷ) | Tab "Bị huỷ" dùng mã trạng thái 5 (hiển thị chữ "Hóa đơn bị huỷ") |
| 4 | Bộ lọc | Khoảng ngày | Mặc định hôm nay (loại hình businessType = 4: từ hôm qua đến hôm nay); tối đa 12 tháng hoặc 365 ngày |
| 5 | Bộ lọc | Ô tìm kiếm (từ khoá) | Không cho nhập khoảng trắng (chặn phím cách, dán thì bỏ khoảng trắng); tìm theo mã đơn hàng; chuỗi toàn chữ số tìm thêm theo số hoá đơn |
| 6 | Bộ lọc | Chọn khách hàng | Danh sách có tìm kiếm, cuộn tải thêm (50/lần), mặc định "Tất cả" |
| 7 | Bộ lọc | Mã CQT (trong khung "Bộ lọc") | Khớp chính xác, bỏ khoảng trắng; có nút "Bỏ lọc", "Lọc" |
| 8 | Bảng | Cột (cấu hình được): thông tin KH, mã đơn hàng, ngày hoá đơn, mẫu số, số hoá đơn, mã CQT, tổng tiền, trạng thái, kết quả CQT, nguồn hoá đơn (HĐ từ POS / HĐ bán ra), VAT… | Cấu hình cột lưu theo thiết bị. Nhấn mã đơn hàng chuyển sang màn Đơn hàng với từ khoá = mã đơn |
| 9 | Thanh chọn | Checkbox từng dòng / cả trang / chọn tất cả kết quả | Chỉ hiện ở tab Tất cả… (khi `type` rỗng, 0 hoặc 2); toolbar có "Cập nhật mẫu số hóa đơn" (chỉ tab Chưa phát hành) và "Phát hành" |
| 10 | Cột thao tác | Biểu tượng: cảnh báo, Phát hành, Sửa, Xem hoá đơn, Gửi | Hiện theo trạng thái (xem BR) |
| 11 | Chân bảng | Phân trang, "Tổng tiền" | Tổng tiền của toàn bộ kết quả lọc |
| 12 | Banner | `jhi-invoice-warning-alert` | Cảnh báo hết hoá đơn / số hoá đơn còn lại, hoá đơn chưa phát hành/ lỗi theo ngày |
| 13 | Dòng rỗng | "Không tìm thấy dữ liệu" | Khi danh sách rỗng |

##### A.4.1.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Xem và lọc danh sách hoá đơn, chọn hoá đơn để thao tác hàng loạt |
| Điều kiện kích hoạt | Người dùng có quyền xem hoá đơn (`INVOICE_VIEW`), mở menu Hoá đơn |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Mở màn Hoá đơn | Tải cấu hình công ty, cấu hình cột, danh mục khách hàng/nhóm hàng; xác định khoảng ngày mặc định; thử kết nối công cụ ký số (không báo lỗi nếu thất bại) |
| 2 | — | Nếu dịch vụ = EI và công ty có tiền tố mã CQT + mẫu số: gọi kiểm tra số hoá đơn còn lại; nếu cần cảnh báo thì hiện banner (BR-hoa-don-01-010) |
| 2b | — | Nếu **đã có dữ liệu readiness trong bộ nhớ đệm** (lưu 30 phút, do một màn khác đã gọi trước đó) và dịch vụ = EI có mẫu số: hiện pop-up "Cảnh báo cấu hình hóa đơn" nếu dữ liệu đệm có cảnh báo, người dùng chọn "Để sau" để đóng (BR-hoa-don-01-012). Nếu chưa có dữ liệu đệm thì **không** gọi API và không hiện gì |
| 3 | — | Gọi song song danh sách (phân trang) và tổng tiền; hiện bảng và tổng tiền |
| 4 | Chọn tab / đổi khoảng ngày / tìm / chọn khách / lọc mã CQT | Về trang 1, bỏ chọn, tải lại |
| 5 | Nhấn một dòng | Mở modal "Xem chi tiết" hoá đơn (có các nút Phát hành, Sửa, Xem hoá đơn, Gửi mail tuỳ trạng thái) |

**Alternative flow**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Vào từ biểu đồ thống kê hoá đơn ở Dashboard | Áp bộ lọc (ngày, trạng thái) từ Dashboard; khoảng ngày vượt 12 tháng/365 ngày bị tự co lại (BR-hoa-don-01-002) |
| A2 | Nhấn nút trong banner cảnh báo | Chuyển tab "Chưa phát hành", đặt khoảng ngày theo ngày có hoá đơn chưa phát hành/lỗi, tìm lại |
| A3 | Nhấn "Gia hạn ngay" trong banner | Mở modal thông tin gói dịch vụ |
| A4 | Lần đầu thấy biểu tượng cảnh báo trên dòng | Hiện tour hướng dẫn một lần (lưu cờ ở trình duyệt) — xem mục A.4.9 |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Khoảng ngày vượt 12 tháng (từ đầu tháng đến cuối tháng) hoặc 365 ngày (phía BE) | (BE) "Chỉ được chọn tối đa 12 tháng (từ ngày đầu tháng đến ngày cuối tháng) hoặc tối đa 365 ngày." — **GET nên không hiện toast** | Danh sách không tải được, màn hình không báo (BR-hoa-don-01-003) |
| E2 | Id khách hàng âm (BE) | "customerId không hợp lệ" — không hiện toast (GET) | Danh sách không tải được |
| E3 | Danh sách rỗng | "Không tìm thấy dữ liệu" (dòng trong bảng) | — |
| E4 | Chọn "Cập nhật mẫu số" khi chưa chọn dòng nào và không chọn tất cả | Không có thông báo | Không làm gì |

##### A.4.1.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-01-001 | Tab → bộ lọc trạng thái: Tất cả = không lọc; Chưa phát hành = hoá đơn chưa có trạng thái; Mới tạo lập = status 0; Chờ ký (MOBI) = status −1; Đang kiểm tra / Hợp lệ / Không hợp lệ / Bị huỷ lọc theo "kết quả CQT" (−1 / 1 / −2 / 5) |
| BR-hoa-don-01-002 | Khoảng ngày tối đa 12 tháng hoặc 365 ngày; FE tự rút ngắn khi nhận bộ lọc từ Dashboard/URL, BE từ chối nếu vượt (xem E1) |
| BR-hoa-don-01-003 | Tải danh sách/tổng tiền là GET nên lỗi không hiện toast |
| BR-hoa-don-01-004 | Từ khoá: tìm theo mã đơn hàng; toàn chữ số thì tìm thêm theo số hoá đơn; bị bỏ qua khi có số hoá đơn hợp lệ |
| BR-hoa-don-01-005 | Mã CQT khớp chính xác sau khi bỏ khoảng trắng |
| BR-hoa-don-01-006 | Sắp xếp mặc định theo ngày phát sinh giảm dần; sắp xếp được theo ngày hoá đơn và số hoá đơn |
| BR-hoa-don-01-007 | Ô chọn dòng chỉ hiện ở tab Tất cả / Chưa phát hành / Mới tạo lập–chờ ký; nếu "chọn tất cả" đang bật mà tổng số kết quả tăng lên thì bỏ chọn toàn bộ |
| BR-hoa-don-01-008 | Xuất Excel đồng bộ tối đa 2.500 hoá đơn (hàm cũ, hiện nút Kết xuất dùng hàm xuất bất đồng bộ nên không áp giới hạn này ở FE) |
| BR-hoa-don-01-009 | Biểu tượng thao tác theo dòng: Phát hành khi chưa có kết quả CQT và status rỗng/0/−1; Sửa khi chưa có kết quả CQT và status rỗng; Xem khi kết quả CQT ∈ {−1,1,−2} hoặc status ∈ {0,−1,1,5}; Gửi mail khi kết quả CQT ∈ {−1,1,−2} hoặc status = 1; Cảnh báo khi status rỗng/0 và có `errorPublish` |
| BR-hoa-don-01-010 | Cảnh báo hết hoá đơn chỉ kiểm tra khi dịch vụ = EI, có tiền tố mã CQT và có mẫu số |
| BR-hoa-don-01-011 | Nhân viên chỉ thấy hoá đơn theo quyền "xem tất cả"/"chỉ của mình" (lọc theo nhân viên ở BE) |
| BR-hoa-don-01-012 | (Mới, PR #5233 / EPB-28698) Khi mở màn Danh sách hoá đơn, FE kiểm tra cảnh báo cấu hình hoá đơn **chỉ dựa trên bộ nhớ đệm readiness** (không gọi API issue-readiness); chỉ áp dụng khi dịch vụ = EI và có mẫu số. Pop-up cho phép bỏ qua ("Để sau"), không khoá màn hình và không điều hướng. Nội dung pop-up như FR-LIST-02 STT 2–10 |

##### A.4.1.4. Danh mục đầy đủ Toast/Popup — FR-LIST-01

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Cảnh báo (banner) | Số hoá đơn còn lại thấp | "Quý khách còn {{count}} hóa đơn cho mẫu {{pattern}}, vui lòng gia hạn sớm!" (tiêu đề "Cảnh báo hết hóa đơn") | Banner + nút "Gia hạn ngay" |
| 2 | Cảnh báo (banner) | Đã hết số hoá đơn | "Số lượng hóa đơn mẫu {{pattern}} đã hết, hóa đơn mới sẽ bị lỗi khi phát hành. Vui lòng gia hạn ngay!" · "Đã hết số lượng hóa đơn, không thể phát hành hóa đơn mới" · "Số lượng hóa đơn của quý khách đã hết" · "Vui lòng liên hệ 19003369 để được hỗ trợ" | Banner |
| 3 | Cảnh báo (banner) | Có hoá đơn chưa phát hành/lỗi theo ngày | "{{dates}} có tổng {{unissuedCount}} hóa đơn chưa phát hành và {{errorCount}} hóa đơn lỗi" / "{{dates}} có {{errorCount}} hóa đơn lỗi" / "{{dates}} có tổng {{unissuedCount}} hóa đơn chưa phát hành" | Nhấn để lọc tab Chưa phát hành theo ngày |
| 4 | Thông tin (dòng bảng) | Danh sách rỗng | "Không tìm thấy dữ liệu" | — |
| 5 | Lỗi (không hiện toast) | Khoảng ngày vượt giới hạn / id khách hàng âm / lỗi mạng khi GET | (BE) "Chỉ được chọn tối đa 12 tháng (từ ngày đầu tháng đến ngày cuối tháng) hoặc tối đa 365 ngày." · "customerId không hợp lệ" — FE không hiển thị | Màn hình giữ nguyên dữ liệu cũ |
| 6 | Tooltip | Rê chuột vào biểu tượng cảnh báo trên dòng | Nội dung lỗi phát hành của hoá đơn | — |
| 7 | Cảnh báo (pop-up readiness, mới) | Mở màn Hoá đơn khi bộ nhớ đệm readiness đã có và chứa cảnh báo | Tiêu đề "Cảnh báo cấu hình hóa đơn" + các mục cảnh báo như FR-LIST-02 STT 2–10 (tài khoản kết nối, loại ký HSM, chứng thư số, mẫu số, hết số lượng hoá đơn…) + nút "Để sau" | Đóng pop-up, tiếp tục dùng màn; nút xử lý ("Cập nhật ngay", "Mở EasyInvoice"…) chuyển màn tương ứng. Không hiện khi chưa có dữ liệu đệm |

#### A.4.2. FR-LIST-02 – Phát hành 1 hoá đơn

##### A.4.2.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Nút (thao tác dòng / trong modal chi tiết) | "Phát hành" | Cần quyền `INVOICE_RELEASE` |
| 2 | Pop-up | "Cảnh báo cấu hình hóa đơn" (readiness) | Nhiều dòng cảnh báo, nút xử lý tuỳ loại |
| 3 | Pop-up | "Thông báo" xác nhận chuyển ngày hiện tại | Khi ngày phát sinh < hôm nay |
| 4 | Pop-up | "Mẫu số hóa đơn không hợp lệ" (chọn lại mẫu số) | Khi mẫu số trống/khác năm hiện tại |
| 5 | Pop-up | "Phát hành hóa đơn" xác nhận | Nút "Phát hành" |
| 6 | Pop-up | "Thông báo" ký token (loại hình TOKEN mới tạo lập) | Chỉ nút Huỷ |

##### A.4.2.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Gửi một hoá đơn lên nhà cung cấp hoá đơn để phát hành |
| Điều kiện kích hoạt | Hoá đơn chưa có kết quả CQT và status rỗng/0/−1; người dùng có quyền phát hành |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm "Phát hành" | Kiểm tra công ty đã cấu hình hoá đơn điện tử (BR-hoa-don-02-001) |
| 2 | — | Kiểm tra readiness (chỉ dịch vụ EI có mẫu số): gọi API issue-readiness; nếu có cảnh báo hiện pop-up "Cảnh báo cấu hình hóa đơn" (BR-hoa-don-02-002) |
| 3 | — | Nếu loại hình phát hành = Token mới tạo lập và hoá đơn status = 0: hiện pop-up "Thông báo" hướng dẫn lên phát hành từ hoá đơn (dừng) |
| 4 | — | Nếu ngày phát sinh < hôm nay: hiện pop-up "Thông báo" hỏi chuyển về ngày hiện tại (BR-hoa-don-02-003) |
| 5 | Xác nhận | Hiện pop-up "Phát hành hóa đơn": "Bạn có chắc chắn muốn phát hành hóa đơn này không?" |
| 6 | Bấm "Phát hành" | Kiểm tra mẫu số (BR-hoa-don-02-004); nếu hợp lệ gọi API phát hành |
| 7 | — | Thành công: đóng pop-up, hiện toast thành công (nội dung do BE trả), tải lại danh sách |

**Alternative flow**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Dịch vụ VTE | Bỏ qua kiểm tra mẫu số ở FE |
| A2 | Mẫu số sai và người dùng chọn mẫu số mới | Gọi API đổi mẫu số + phát hành (FR-LIST-07), toast "Gửi dữ liệu thành công!", tải lại danh sách; **không** phát hành tiếp bằng luồng thường |
| A3 | Loại hình = Token mới tạo lập và hoá đơn status ≠ rỗng | Mở công cụ ký số, lấy hash từ BE, ký, gửi phát hành kèm chữ ký; tối đa 20 hoá đơn mỗi lần (BR-hoa-don-02-006) |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Công ty chưa cấu hình hoá đơn điện tử | Pop-up "Cảnh báo" — "Bạn chưa cấu hình hóa đơn điện tử. Vui lòng cấu hình hệ thống để tiếp tục phát hành hóa đơn." (nút "Cấu hình", "Đóng") | Dừng; nút "Cấu hình" chuyển sang màn Cấu hình hoá đơn |
| E2 | Readiness có cảnh báo | Pop-up "Cảnh báo cấu hình hóa đơn" (chi tiết mục A.4.2.4) | Chọn "Để sau" để tiếp tục phát hành; nút xử lý chuyển màn cấu hình/EasyInvoice thì dừng |
| E3 | Mẫu số trống hoặc khác năm hiện tại | Pop-up "Mẫu số hóa đơn không hợp lệ" | Chọn mẫu số mới để tiếp tục hoặc đóng để huỷ |
| E4 | Chưa cài chứng thư số / công cụ ký (Token) | Toast lỗi "Vui lòng cài đặt chứng thư số trước khi phát hành hóa đơn!" (tiêu đề "Thông báo") | Dừng |
| E5 | Lỗi từ BE (xem mục A.4.2.4 STT 20–23) | Toast lỗi của interceptor | Dừng, giữ nguyên hoá đơn |
| E6 | Hoá đơn có kết quả CQT khác rỗng/0 | Hoá đơn hiện trong kết quả với ghi chú "Trạng thái hóa đơn không hợp lệ" (khi phát hành qua danh sách) | Không đưa vào hàng đợi phát hành |

##### A.4.2.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-02-001 | Phải có cấu hình hoá đơn điện tử mới được phát hành |
| BR-hoa-don-02-002 | Readiness: kiểm tra tài khoản kết nối, loại ký HSM, chứng thư số, mẫu số, hạn mức số hoá đơn, mẫu hàng hoá đặc trưng, quyền thay thế/điều chỉnh; kết quả được lưu đệm 30 phút |
| BR-hoa-don-02-003 | Ngày phát sinh nhỏ hơn hôm nay → hỏi xác nhận chuyển về ngày hiện tại (BE cập nhật ngày khi phát hành) |
| BR-hoa-don-02-004 | Hoá đơn chưa phát hành phải có mẫu số và hai chữ số năm trong mẫu số (vị trí 3–4) phải bằng năm hiện tại; riêng VTE bỏ qua kiểm tra năm; hoá đơn đã có trạng thái (status ≠ rỗng) bỏ qua kiểm tra này |
| BR-hoa-don-02-005 | Khi phát hành, hệ thống tạo tác vụ (task log) rồi xử lý nền; toast thành công nghĩa là đã nhận yêu cầu, không phải hoá đơn đã được cơ quan thuế chấp nhận |
| BR-hoa-don-02-006 | Phát hành bằng token tối đa 20 hoá đơn/lần |
| BR-hoa-don-02-007 | Hoá đơn có kết quả CQT khác rỗng/0 không được đưa vào phát hành (kể cả khi chọn hàng loạt) |
| BR-hoa-don-02-008 | Hoá đơn xăng dầu (gas) phát hành theo lô khi nhà cung cấp cho phép và không phải phát hành đơn lẻ |

##### A.4.2.4. Danh mục đầy đủ Toast/Popup — FR-LIST-02

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Cảnh báo (pop-up) | Chưa cấu hình hoá đơn điện tử | Tiêu đề "Cảnh báo": "Bạn chưa cấu hình hóa đơn điện tử. Vui lòng cấu hình hệ thống để tiếp tục phát hành hóa đơn." · nút "Cấu hình" / "Đóng" | Chặn phát hành |
| 2 | Cảnh báo (pop-up readiness) | Tài khoản kết nối hoá đơn không hợp lệ | Tiêu đề pop-up "Cảnh báo cấu hình hóa đơn"; mục: "Tài khoản kết nối hóa đơn không đúng" — "Tài khoản kết nối hóa đơn chưa hợp lệ hoặc đã hết hiệu lực. Bạn cập nhật lại thông tin kết nối để tiếp tục phát hành hóa đơn và đồng bộ trạng thái hóa đơn." · nút "Cập nhật ngay" | Chuyển màn Cấu hình hoá đơn |
| 3 | Cảnh báo (pop-up readiness) | Loại ký HSM không được phép | "Loại hình phát hành hóa đơn không được hỗ trợ" — "Loại hình phát hành hóa đơn {{method}} không được hỗ trợ khi chọn ký token trên hệ thống hóa đơn. Bạn cần cập nhật lại Loại hình phát hành hóa đơn hoặc chọn lại loại ký trên trang hóa đơn EasyInvoice" · nút "Cập nhật loại hình" | Chuyển màn cấu hình |
| 4 | Cảnh báo (pop-up readiness) | Chưa có chứng thư số | "Chứng thư số không hợp lệ" — "Chứng thư số không hợp lệ, bạn cần đăng ký lại hoặc chọn chứng thư số hợp lệ trên trang EasyInvoice" · nút "Mở EasyInvoice" | Mở EasyInvoice ở tab mới |
| 5 | Cảnh báo (pop-up readiness) | Chứng thư số hết hạn | "Chứng thư số hết hạn" — (mô tả như STT 4) · nút "Mở EasyInvoice" | Như trên |
| 6 | Cảnh báo (pop-up readiness) | Lỗi chứng thư khác | Tiêu đề = thông điệp lỗi do EasyInvoice trả — (mô tả như STT 4) | Như trên |
| 7 | Cảnh báo (pop-up readiness) | Lỗi mẫu số đang dùng | Tiêu đề = "{{message}}" do dịch vụ trả; mô tả "Cập nhật mẫu số hóa đơn đang dùng." · nút "Cập nhật mẫu số" | Chuyển màn cấu hình |
| 8 | Cảnh báo (pop-up readiness) | Hết số lượng hoá đơn của mẫu đang dùng | "Gói hóa đơn đã hết số lượng" — "Gia hạn gói để tiếp tục phát hành hóa đơn." | Không có nút xử lý |
| 9 | Cảnh báo (pop-up readiness) | Bị chặn bán hàng nhưng không rõ lý do cụ thể | "Cấu hình hóa đơn chưa đầy đủ hoặc đã bị chặn phát hành hóa đơn" — "Cấu hình hóa đơn chưa đầy đủ hoặc đã bị chặn phát hành hóa đơn, vui lòng kiểm tra và cập nhật lại thông tin." | — |
| 10 | Cảnh báo (chân pop-up readiness) | Pop-up có thời hạn khoá | "Lưu ý: Quý khách cần xử lý toàn bộ cảnh báo trước {{time}} ngày {{date}} để đảm bảo tính năng tạo đơn hàng không bị gián đoạn. Sau thời hạn trên, hệ thống sẽ tự động khóa tính năng này." (khi không có hạn: "Vui lòng xử lý toàn bộ cảnh báo trong vòng 12 giờ. Nếu quá thời hạn, hệ thống sẽ tự động khóa tính năng tạo đơn hàng.") | Nút "Để sau" tiếp tục phát hành; nút "Bỏ qua"/"Xác nhận"/"Cập nhật"/"Cài đặt ngay" tuỳ ngữ cảnh |
| 11 | Cảnh báo (pop-up) | Loại hình phát hành = Token mới tạo lập, status = 0 | Tiêu đề "Thông báo": "Quý khách vui lòng lên hóa đơn phát hành hóa đơn để ký gửi thông điệp!" · nút "Hủy" | Dừng |
| 12 | Cảnh báo (pop-up xác nhận) | Ngày phát sinh < hôm nay | Tiêu đề "Thông báo": "Tồn tại hóa đơn có ngày tạo lập nhỏ hơn ngày hiện tại. Bạn có muốn chuyển những hóa đơn này về ngày hiện tại không?" · nút "Đồng ý" | Đồng ý → tiếp tục phát hành |
| 13 | Xác nhận (pop-up) | Phát hành 1 hoá đơn | Tiêu đề "Phát hành hóa đơn": "Bạn có chắc chắn muốn phát hành hóa đơn này không?" · nút "Phát hành" | Đồng ý → kiểm tra mẫu số → gọi API |
| 14 | Cảnh báo (pop-up) | Mẫu số trống | Tiêu đề "Mẫu số hóa đơn không hợp lệ": "Mẫu số hóa đơn đang để trống vui lòng cập nhật lại mẫu số để phát hành" | Chọn mẫu số mới |
| 15 | Cảnh báo (pop-up) | Mẫu số khác năm hiện tại | Tiêu đề "Mẫu số hóa đơn không hợp lệ": "Mẫu số hóa đơn chọn khác năm hiện tại vui lòng cập nhật lại mẫu số để phát hành" | Chọn mẫu số mới |
| 16 | Lỗi (validate trong pop-up chọn mẫu số) | Gửi khi chưa chọn mẫu số | Ô chọn đổi viền đỏ (không có toast); nội dung validate trong modal Sửa là "Vui lòng chọn mẫu số hóa đơn!" | Chặn gửi |
| 17 | Thành công (toast) | Đổi mẫu số + phát hành 1 hoá đơn thành công | "Gửi dữ liệu thành công!" | Tải lại danh sách sau 0,5 giây |
| 18 | Thành công (toast) | Phát hành 1 hoá đơn thành công | Nội dung do BE trả (`reason`) — theo đoán từ code là "Gửi dữ liệu thành công" [ASSUMPTION: cần Test chốt câu thật] | Đóng pop-up, tải lại danh sách |
| 19 | Lỗi (toast) | Không cài chứng thư số (Token) | "Vui lòng cài đặt chứng thư số trước khi phát hành hóa đơn!" (tiêu đề "Thông báo") | Dừng |
| 20 | Lỗi (toast) | Token: chọn quá 20 hoá đơn | "Vui lòng chọn tối đa 20 hóa đơn để phát hành" (tiêu đề "Thông báo") | Dừng |
| 21 | Thành công (toast) | Token: ký và gửi xong | "Phát hành hóa đơn thành công" | Đóng pop-up |
| 22 | Lỗi (toast, từ BE) | Task type không xác định được (trạng thái/loại hình không khớp) | "Loại nhật ký không được để trống" | Dừng |
| 23 | Lỗi (toast, từ BE) | Lỗi kết nối nhà cung cấp hoá đơn | Nội dung do nhà cung cấp/BE trả (không liệt kê hết ở đây); nếu chưa dịch sẽ hiện mã thô | Dừng |

#### A.4.3. FR-LIST-03 – Phát hành hàng loạt

##### A.4.3.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Nút trên thanh chọn | "Phát hành" | Ở tab có ô chọn |
| 2 | Pop-up | "Phát hành hóa đơn" xác nhận hàng loạt | |
| 3 | Modal kết quả | "Kết quả xử lý" | Số chứng từ xử lý / thành công / không thành công; bảng hoá đơn lỗi (Mã ĐH, Lỗi hóa đơn, Ngày hóa đơn, Mẫu số, Mã CQT), có thanh chọn để cập nhật mẫu số cho hoá đơn lỗi |

##### A.4.3.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Phát hành nhiều hoá đơn cùng lúc (đã chọn hoặc toàn bộ kết quả lọc) |
| Điều kiện kích hoạt | Đã chọn ít nhất một hoá đơn hoặc "chọn tất cả" |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Chọn hoá đơn, bấm "Phát hành" | Kiểm tra đã chọn (BR-hoa-don-03-001), kiểm tra readiness (như FR-LIST-02 bước 2) |
| 2 | — | Nếu có hoá đơn trong phạm vi chọn có ngày phát sinh < hôm nay: hỏi chuyển ngày hiện tại (chỉ kiểm tra trên các dòng đang tải ở trang hiện tại) |
| 3 | — | Nếu chọn đúng 1 hoá đơn: chạy luồng FR-LIST-02 |
| 4 | Xác nhận | Pop-up "Phát hành hóa đơn": "Bạn có chắc chắn muốn phát hành những hóa đơn này không?" |
| 5 | Đồng ý | Kiểm tra readiness lần nữa; gọi API phát hành hàng loạt kèm bộ lọc hiện tại |
| 6 | — | Hiện modal "Kết quả xử lý"; đóng modal thì tải lại danh sách |

**Alternative flow**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Loại hình = Token mới tạo lập | Giới hạn 20 hoá đơn, ký số rồi phát hành (như FR-LIST-02 A3) |
| A2 | Không có hoá đơn nào khớp phạm vi | BE trả kết quả 0/0/0, modal hiện 0 chứng từ |
| A3 | Hoá đơn xăng dầu, nhà cung cấp hỗ trợ lô | Gom lô theo mẫu số rồi mới tạo tác vụ (hoá đơn chưa đủ lô vẫn được tạo tác vụ cuối quá trình) |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Chưa chọn hoá đơn | Toast lỗi "Vui lòng chọn hóa đơn để phát hành" (tiêu đề "Thông báo") | Dừng |
| E2 | Mẫu số của hoá đơn chưa phát hành trống | Dòng lỗi trong modal kết quả: "Mẫu số hóa đơn để trống, cập nhật lại mẫu số để phát hành hóa đơn" | Hoá đơn bị loại, mẫu số lỗi được lưu vào hoá đơn |
| E3 | Mẫu số khác năm hiện tại (không phải VTE) | Dòng lỗi: "Mẫu số hóa đơn khác năm hiện tại, cập nhật lại mẫu số để phát hành hóa đơn" | Như trên |
| E4 | Hoá đơn có kết quả CQT khác rỗng/0 | Dòng lỗi: "Trạng thái hóa đơn không hợp lệ" | Hoá đơn bị loại |
| E5 | API phát hành hàng loạt lỗi (HTTP lỗi) | Toast lỗi hiển thị nguyên đối tượng lỗi trả về (`toast.error(error.error)`) [ASSUMPTION: có thể hiện "[object Object]" hoặc rỗng — Test tái hiện] | Đóng pop-up, bỏ chọn |
| E6 | Id khách hàng âm | "customerId không hợp lệ" | Dừng |

##### A.4.3.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-03-001 | Phải chọn ít nhất 1 hoá đơn hoặc chọn tất cả |
| BR-hoa-don-03-002 | Phạm vi hàng loạt = danh sách chọn, hoặc (chọn tất cả) toàn bộ kết quả khớp bộ lọc trừ các dòng bỏ chọn |
| BR-hoa-don-03-003 | Phát hành hàng loạt chạy theo lô 500 hoá đơn/lô; mỗi lô tạo task log rồi đẩy hàng đợi |
| BR-hoa-don-03-004 | Hoá đơn lỗi mẫu số/trạng thái không dừng cả lô — chỉ bị loại và liệt kê trong kết quả |
| BR-hoa-don-03-005 | Kết quả = tổng số, số thành công (= tổng − lỗi), số lỗi, danh sách lỗi; "thành công" nghĩa là đã tạo tác vụ phát hành |
| BR-hoa-don-03-006 | Mẫu số lỗi của hoá đơn được lưu để hiện cảnh báo trên dòng (nút cảnh báo) |

##### A.4.3.4. Danh mục đầy đủ Toast/Popup — FR-LIST-03

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi (toast) | Bấm Phát hành khi chưa chọn | "Vui lòng chọn hóa đơn để phát hành" (tiêu đề "Thông báo") | Dừng |
| 2 | Cảnh báo (pop-up) | Có hoá đơn ngày < hôm nay | "Tồn tại hóa đơn có ngày tạo lập nhỏ hơn ngày hiện tại. Bạn có muốn chuyển những hóa đơn này về ngày hiện tại không?" | Đồng ý → tiếp tục |
| 3 | Xác nhận (pop-up) | Phát hành hàng loạt | Tiêu đề "Phát hành hóa đơn": "Bạn có chắc chắn muốn phát hành những hóa đơn này không?" · nút "Phát hành" | Gọi API |
| 4 | Thông báo (modal) | Có kết quả xử lý | Tiêu đề "Kết quả xử lý": "Số chứng từ được xử lý: {n}" · "Số chứng từ xử lý thành công: {n}" · "Số chứng từ xử lý không thành công: {n}" | Đóng → tải lại danh sách |
| 5 | Lỗi (dòng trong modal) | Mẫu số trống | "Mẫu số hóa đơn để trống, cập nhật lại mẫu số để phát hành hóa đơn" | Loại hoá đơn khỏi lô |
| 6 | Lỗi (dòng trong modal) | Mẫu số khác năm | "Mẫu số hóa đơn khác năm hiện tại, cập nhật lại mẫu số để phát hành hóa đơn" | Loại hoá đơn khỏi lô |
| 7 | Lỗi (dòng trong modal) | Hoá đơn có kết quả CQT | "Trạng thái hóa đơn không hợp lệ" | Loại hoá đơn khỏi lô |
| 8 | Lỗi (toast) | Token: > 20 hoá đơn | "Vui lòng chọn tối đa 20 hóa đơn để phát hành" | Dừng |
| 9 | Lỗi (toast) | HTTP lỗi khi phát hành hàng loạt | Đối tượng lỗi hiển thị trực tiếp (xem E5) | Đóng pop-up, bỏ chọn |
| 10 | Lỗi (toast, BE) | Id khách hàng âm | "customerId không hợp lệ" | Dừng |
| 11 | Các pop-up readiness | Như FR-LIST-02 STT 2–10 | — | — |

#### A.4.4. FR-LIST-04 – Sửa hoá đơn chưa phát hành

##### A.4.4.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Modal | "Sửa hóa đơn" | Mở từ biểu tượng Sửa hoặc từ modal chi tiết |
| 2 | Trường | Chọn khách hàng | Tìm kiếm, cuộn tải thêm |
| 3 | Trường | Tổng tiền trước thuế · Tổng tiền thuế · Tổng tiền thanh toán | Tổng tiền = trước thuế + thuế (tự tính khi đổi trước thuế) |
| 4 | Trường | Chọn ngày tạo lập | Không được ở tương lai (BE) |
| 5 | Trường | Mẫu số hóa đơn | Bắt buộc; mẫu số không hợp lệ bị vô hiệu hoá trong danh sách |
| 6 | Trường | Phương thức thanh toán: Tiền mặt / Chuyển khoản / Khác (nhập tay) | |
| 7 | Nút | "Hủy" · "Cập nhật" | |
| 8 | Pop-up | "Cảnh báo!" | Khi tổng tiền = 0 |

##### A.4.4.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Sửa thông tin hoá đơn trước khi phát hành |
| Điều kiện kích hoạt | Hoá đơn chưa có kết quả CQT và status rỗng; người dùng có quyền `INVOICE_UPDATE` |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm biểu tượng Sửa | Mở modal, tải chi tiết hoá đơn, danh sách khách hàng và danh sách mẫu số |
| 2 | Sửa trường, bấm "Cập nhật" | Kiểm tra mẫu số đã chọn (BR-hoa-don-04-001) |
| 3 | — | Nếu tổng tiền = 0: hiện pop-up "Cảnh báo!" (BR-hoa-don-04-002) |
| 4 | — | Gọi API sửa; BE kiểm tra hoá đơn chưa phát hành ở nhà cung cấp (BR-hoa-don-04-003) |
| 5 | — | Thành công: toast "Cập nhật hóa đơn thành công", đóng modal, tải lại danh sách sau 0,3 giây |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Chưa chọn mẫu số | Viền đỏ ô mẫu số + dòng chữ "Vui lòng chọn mẫu số hóa đơn!" | Chặn gửi |
| E2 | Id trên đường dẫn ≠ id trong nội dung | "ID không hợp lệ" | Chặn |
| E3 | Không tìm thấy hoá đơn trong công ty | "Không tìm thấy hóa đon" (câu nguồn sai chính tả "hóa đon") | Chặn |
| E4 | Khách hàng mới không tồn tại/ngừng hoạt động | "Không tìm thấy thông tin khách hàng" | Chặn |
| E5 | Ngày hoá đơn ở tương lai | "Ngày hóa đơn không được lớn hơn ngày hiện tại" | Chặn |
| E6 | Hoá đơn đã tồn tại/đã phát hành ở nhà cung cấp (EI, NGP, VTE, MOBI) | "Hóa đơn đã phát hành, không thể sửa thông tin" | Chặn |

##### A.4.4.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-04-001 | Mẫu số là bắt buộc khi sửa (kiểm tra ở FE) |
| BR-hoa-don-04-002 | Tổng tiền = 0 thì phải xác nhận mới lưu |
| BR-hoa-don-04-003 | Trước khi sửa, BE hỏi nhà cung cấp xem hoá đơn (theo ikey) đã tồn tại chưa; nếu có thì không cho sửa. Bỏ qua kiểm tra này nếu công ty chưa có URL cấu hình hoá đơn |
| BR-hoa-don-04-004 | Đổi khách hàng thì cập nhật toàn bộ thông tin khách (tên, người mua, SĐT, địa chỉ, MST, CCCD); chỉ ghi đè phương thức thanh toán, tiền, thuế, ngày, mẫu số khi có gửi giá trị |
| BR-hoa-don-04-005 | Với loại hoá đơn một thuế/nhiều thuế, thuế suất mặc định (KCT/KTT) được ghi nhận là 0 |
| BR-hoa-don-04-006 | Phương thức thanh toán nhập ngoài Tiền mặt/Chuyển khoản/Tiền mặt-Chuyển khoản được hiểu là "Khác" |

##### A.4.4.4. Danh mục đầy đủ Toast/Popup — FR-LIST-04

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi (validate) | Chưa chọn mẫu số | "Vui lòng chọn mẫu số hóa đơn!" | Chặn |
| 2 | Cảnh báo (pop-up) | Tổng tiền thanh toán = 0 | Tiêu đề "Cảnh báo!": "Hóa đơn chưa có giá trị [Tổng tiền thanh toán]. Bạn có muốn tiếp tục lưu hóa đơn không?" · nút "Quay lại" / "Đồng ý" | Đồng ý → gọi API |
| 3 | Thành công (toast) | Sửa thành công | "Cập nhật hóa đơn thành công" | Đóng modal, tải lại |
| 4 | Lỗi (toast) | ID không khớp | "ID không hợp lệ" | Chặn |
| 5 | Lỗi (toast) | Không tìm thấy hoá đơn | "Không tìm thấy hóa đon" | Chặn |
| 6 | Lỗi (toast) | Khách hàng không tồn tại | "Không tìm thấy thông tin khách hàng" | Chặn |
| 7 | Lỗi (toast) | Ngày hoá đơn tương lai | "Ngày hóa đơn không được lớn hơn ngày hiện tại" | Chặn |
| 8 | Lỗi (toast) | Hoá đơn đã phát hành | "Hóa đơn đã phát hành, không thể sửa thông tin" | Chặn |
| 9 | Cảnh báo (pop-up, dạng ConfirmDialog khác, **không thấy được gọi từ màn này**) | Xác nhận sửa hoá đơn khi tổng tiền = 0 | Tiêu đề "Xác nhận sửa hóa đơn": "Hóa đơn chưa có giá trị [Tổng tiền thanh toán]. Bạn có muốn tiếp tục sửa hóa đơn không?" | Hằng số có trong code, xem Open question |

#### A.4.5. FR-LIST-05 – Xem hoá đơn (PDF) và xem chi tiết

##### A.4.5.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Biểu tượng | "Xem hóa đơn" | Mở PDF ở tab mới |
| 2 | Modal | "Xem chi tiết" | Mở khi nhấn dòng |
| 3 | Modal | Xem trước PDF hoá đơn thuế | Khi nguồn hoá đơn = hoá đơn thuế tích hợp (`typeSource = 1`) |

##### A.4.5.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Xem hoá đơn dạng PDF |
| Điều kiện kích hoạt | Hoá đơn có kết quả CQT ∈ {−1, 1, −2} hoặc status ∈ {0, −1, 1, 5} |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm "Xem hóa đơn" | Nếu là hoá đơn thuế tích hợp: lấy hoá đơn thuế theo đơn hàng rồi mở modal xem trước |
| 2 | — | Ngược lại: gọi API view-pdf (theo nhà cung cấp EI/NGP/VTE/MOBI) |
| 3 | — | Thành công: toast + mở PDF ở tab mới |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Không tìm thấy hoá đơn thuế | Toast lỗi: lý do do BE trả, mặc định "Không tìm thấy hóa đơn thuế" | Dừng |
| E2 | Ikey rỗng | "Ikey không được bỏ trống" | Dừng |
| E3 | Không tìm thấy hoá đơn (hoặc hoá đơn EI) | "Không tìm thấy hóa đơn" | Dừng |
| E4 | Lỗi từ nhà cung cấp hoá đơn (URL trống/không hợp lệ, tài khoản/mật khẩu trống) | Toast lỗi mã lỗi thô hoặc câu: "URL đang bỏ trống" · "URL không hợp lệ" · "Tài khoản không hợp lệ" · "Mật khẩu đang bỏ trống" | Dừng |

##### A.4.5.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-05-001 | PDF được lấy qua API của nhà cung cấp hoá đơn tương ứng; BE không giữ kết nối DB trong lúc chờ |
| BR-hoa-don-05-002 | Hoá đơn VTE ở chế độ thủ công/mới tạo lập mà status = 0 thì lấy PDF "bản nháp" (import) |
| BR-hoa-don-05-003 | Trong lúc mở PDF, FE luôn hiện toast thành công với nội dung do BE trả (là "Gửi dữ liệu thành công") — xem Open question |

##### A.4.5.4. Danh mục đầy đủ Toast/Popup — FR-LIST-05

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Thành công (toast) | Lấy PDF thành công | Tiêu đề "Thông báo": "Gửi dữ liệu thành công" [ASSUMPTION: nội dung `reason` do BE trả] | Mở PDF tab mới |
| 2 | Lỗi (toast) | Hoá đơn thuế không tìm thấy | `reason` do BE trả, mặc định "Không tìm thấy hóa đơn thuế" | Dừng |
| 3 | Lỗi (toast) | Lỗi nghiệp vụ từ API | Mã lỗi `message[0].code` (tiêu đề "Thông báo") | Dừng |
| 4 | Lỗi (toast) | Ikey rỗng | "Ikey không được bỏ trống" | Dừng |
| 5 | Lỗi (toast) | Không tìm thấy hoá đơn | "Không tìm thấy hóa đơn" | Dừng |
| 6 | Lỗi (toast) | Cấu hình tài khoản EI sai | "URL đang bỏ trống" · "URL không hợp lệ" · "Tài khoản không hợp lệ" · "Mật khẩu đang bỏ trống" | Dừng |
| 7 | Thông báo | Xem lỗi PDF lần chuyển sang modal PDF hoá đơn thuế | Modal xem trước PDF (không có chữ cố định) | — |

#### A.4.6. FR-LIST-06 – Gửi hoá đơn qua email

##### A.4.6.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Biểu tượng | "Gửi" (quyền `INVOICE_SEND_MAIL`) | |
| 2 | Modal | "Gửi mail" | Ô nhập nhiều email ngăn cách bằng dấu phẩy |
| 3 | Biểu tượng cảnh báo | Chấm than đỏ cạnh ô nhập | Tooltip chứa lỗi |
| 4 | Nút | "Hủy" · "Gửi" | |

##### A.4.6.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Gửi hoá đơn đã phát hành cho khách qua email |
| Điều kiện kích hoạt | Hoá đơn có kết quả CQT ∈ {−1,1,−2} hoặc status = 1 |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm "Gửi" | Mở modal nhập email |
| 2 | Nhập email | FE kiểm tra: từng email đúng định dạng, không trùng, tối đa 5; sai thì viền đỏ + tooltip |
| 3 | Bấm "Gửi" | Gọi API; modal đóng ngay (không chờ kết quả) |
| 4 | — | Thành công: toast với nội dung BE trả |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Email sai định dạng | Tooltip: bản dịch `easyPos.alert.email` (nguồn i18n không có trong các file đã đọc — [ASSUMPTION] cần Test lấy câu thật) | Viền đỏ; **nút Gửi vẫn bấm được** |
| E2 | Quá 5 email | Tooltip `easyPos.alert.maxNumberOfEmail` | Như trên |
| E3 | Email trùng | Tooltip `easyPos.alert.duplicatedEmail` | Như trên |
| E4 | BE: thiếu id/ikey/email | "Không tìm thấy id đơn hàng" · "Ikey hóa đơn không được bỏ trống" · "Email không được để trống" | Toast lỗi |
| E5 | BE: không tìm thấy hoá đơn | "Không tìm thấy hóa đơn" | Toast lỗi |
| E6 | BE (EI/NGP): email trùng | "Không được nhập trùng email" | Toast lỗi |
| E7 | BE (EI/NGP): email sai | "Email không hợp lệ" | Toast lỗi |
| E8 | BE (EI/NGP): quá 5 email | "Số lượng mail tối đa" (câu thiếu số, dễ hiểu nhầm) | Toast lỗi |
| E9 | BE (MOBI): email sai | "Email đăng nhập không hợp lệ" (câu không đúng ngữ cảnh — đây là câu của "email đăng nhập") | Toast lỗi |
| E10 | BE (VTE): có email gửi thất bại | "Gửi dữ liệu thất bại" | Toast lỗi |

##### A.4.6.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-06-001 | Tối đa 5 email, không trùng, đúng định dạng — kiểm tra ở cả FE (chỉ cảnh báo, không chặn) và BE (chặn) |
| BR-hoa-don-06-002 | Với VTE, email gửi theo hồ sơ khách ở nhà cung cấp, không dùng email nhập (FE vẫn bắt nhập) |
| BR-hoa-don-06-003 | Mobifone: danh sách email tách bằng dấu phẩy; EI/NGP: gửi lần lượt từng email |

##### A.4.6.4. Danh mục đầy đủ Toast/Popup — FR-LIST-06

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Cảnh báo (tooltip) | Email sai định dạng | Giá trị i18n `easyPos.alert.email` (chưa tìm được bản dịch trong file đã đọc) | Viền đỏ, không chặn nút Gửi |
| 2 | Cảnh báo (tooltip) | Quá 5 email | Giá trị i18n `easyPos.alert.maxNumberOfEmail` | Như trên |
| 3 | Cảnh báo (tooltip) | Email trùng | Giá trị i18n `easyPos.alert.duplicatedEmail` | Như trên |
| 4 | Thành công (toast) | Gửi thành công | "Gửi dữ liệu thành công" | — |
| 5 | Lỗi (toast) | Thiếu id/ikey/email | "Không tìm thấy id đơn hàng" · "Ikey hóa đơn không được bỏ trống" · "Email không được để trống" | — |
| 6 | Lỗi (toast) | Không tìm thấy hoá đơn | "Không tìm thấy hóa đơn" | — |
| 7 | Lỗi (toast) | Email trùng (BE) | "Không được nhập trùng email" | — |
| 8 | Lỗi (toast) | Email sai (BE) | "Email không hợp lệ" | — |
| 9 | Lỗi (toast) | Quá 5 email (BE) | "Số lượng mail tối đa" | — |
| 10 | Lỗi (toast) | MOBI email sai | "Email đăng nhập không hợp lệ" | — |
| 11 | Lỗi (toast) | VTE gửi thất bại | "Gửi dữ liệu thất bại" | — |

#### A.4.7. FR-LIST-07 – Đổi mẫu số hoá đơn hàng loạt

##### A.4.7.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Nút trên thanh chọn | "Cập nhật mẫu số hóa đơn" | Chỉ hiện ở tab Chưa phát hành |
| 2 | Modal | "Cập nhật mẫu số hóa đơn" | "Cập nhật lại mẫu số hóa đơn cho tất cả hóa đơn được chọn (**n** hóa đơn)."; ô "Chọn mẫu số hóa đơn"; tuỳ chọn "Phát hành ngay" |
| 3 | Modal | "Mẫu số hóa đơn không hợp lệ" | Dùng khi phát hành 1 hoá đơn sai mẫu số |

##### A.4.7.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Đổi mẫu số cho các hoá đơn chưa phát hành (và tuỳ chọn phát hành ngay) |
| Điều kiện kích hoạt | Có hoá đơn được chọn hoặc "chọn tất cả"; tab Chưa phát hành |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Chọn hoá đơn, bấm "Cập nhật mẫu số hóa đơn" | Mở modal, hiện số hoá đơn (chọn tất cả: tổng − số dòng bỏ chọn) |
| 2 | Chọn mẫu số (chỉ mẫu số trạng thái hợp lệ mới chọn được), bấm Cập nhật | Gửi API; BE trả ngay "OK" và xử lý ở nền theo lô |
| 3 | — | Toast thành công; đóng modal; tải lại sau 0,5 giây |
| 4 | — | Nếu có tuỳ chọn "Phát hành ngay": sau khi đổi mẫu số BE phát hành tiếp ở nền |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Chưa chọn mẫu số | Viền đỏ ô chọn (không có toast); câu validate của ô: "Vui lòng chọn mẫu số hóa đơn!" | Chặn gửi |
| E2 | Mẫu số rỗng ở BE | "Mẫu số hóa đơn không được để trống" | Toast lỗi |
| E3 | Không chọn tất cả mà danh sách id rỗng | "Danh sách hóa đơn không được để trống" | Toast lỗi |
| E4 | Khoảng ngày vi phạm giới hạn (khi chọn tất cả) | "Chỉ được chọn tối đa 12 tháng … hoặc tối đa 365 ngày." (hoặc câu lỗi ngày của BE) | Toast lỗi |
| E5 | Lỗi khác | Lấy theo thứ tự: `reason`, `message[0].message`, `title`, mặc định "Đã có lỗi xảy ra" | Toast lỗi, modal vẫn mở |
| E6 | Đổi thành công nhưng xử lý nền lỗi (ví dụ lỗi cập nhật DB) | Không có thông báo cho người dùng (chỉ ghi log) | Hoá đơn có thể không đổi mẫu số — cần Test |

##### A.4.7.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-07-001 | Chỉ mẫu số trạng thái hợp lệ (VALID_1/VALID_2) được chọn |
| BR-hoa-don-07-002 | API trả "OK" ngay, xử lý nền: cập nhật mẫu số theo lô, nếu bật phát hành thì phát hành tiếp |
| BR-hoa-don-07-003 | Chọn tất cả: BE tự tìm danh sách id theo bộ lọc rồi trừ các id bỏ chọn; chỉ đổi hoá đơn chưa phát hành (bộ lọc "chưa có trạng thái") |
| BR-hoa-don-07-004 | Đổi mẫu số khi phát hành 1 hoá đơn: dùng id hoá đơn đó và phát hành ngay |
| BR-hoa-don-07-005 | Kết quả phát hành trong nền chỉ ghi log (tổng/thành công/lỗi), không hiển thị cho người dùng |

##### A.4.7.4. Danh mục đầy đủ Toast/Popup — FR-LIST-07

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Thông báo (modal) | Mở modal | Tiêu đề "Cập nhật mẫu số hóa đơn": "Cập nhật lại mẫu số hóa đơn cho tất cả hóa đơn được chọn (n hóa đơn)." | — |
| 2 | Lỗi (validate) | Chưa chọn mẫu số | "Vui lòng chọn mẫu số hóa đơn!" (viền đỏ) | Chặn |
| 3 | Thành công (toast) | Cập nhật thành công | Nội dung BE trả; mặc định "Cập nhật mẫu số hóa đơn thành công!" | Đóng modal, tải lại |
| 4 | Thành công (toast) | Đổi + phát hành 1 hoá đơn | "Gửi dữ liệu thành công!" | Tải lại |
| 5 | Lỗi (toast) | Mẫu số rỗng | "Mẫu số hóa đơn không được để trống" | Modal vẫn mở |
| 6 | Lỗi (toast) | Danh sách rỗng khi không chọn tất cả | "Danh sách hóa đơn không được để trống" | Như trên |
| 7 | Lỗi (toast) | Lỗi khác | `reason` / `message[0].message` / `title` / "Đã có lỗi xảy ra" | Như trên |
| 8 | Thông báo (modal) | Kết quả khi có `countAll` | Modal "Kết quả xử lý" như FR-LIST-03 STT 4 | Đóng → tải lại |

#### A.4.8. FR-LIST-08 – Xuất Excel

##### A.4.8.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Nút | "Kết xuất" → "Hóa đơn" / "Chi tiết hóa đơn" | |
| 2 | Modal | "Xuất File" | Thông báo đang xử lý, có liên kết đến lịch sử đồng bộ |
| 3 | Thông báo đẩy | Thông báo MQTT hoàn tất xuất file | Component `jhi-mqtt-export-excel-notification` (nội dung do BE/MQTT gửi — chưa đọc) |

##### A.4.8.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Xuất danh sách hoá đơn hoặc chi tiết hoá đơn ra Excel theo bộ lọc hiện tại |
| Điều kiện kích hoạt | Danh sách đang có dữ liệu |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm "Hóa đơn" hoặc "Chi tiết hóa đơn" | Nếu danh sách rỗng: cảnh báo, dừng |
| 2 | — | Gửi API kèm bộ lọc, danh sách chọn |
| 3 | — | BE trả file ngay: toast "Xuất file Excel thành công", tải file |
| 4 | — | Hoặc BE xử lý nền (dữ liệu lớn): modal "Xuất File" báo đang xử lý, file có ở mục thông báo / lịch sử đồng bộ |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Danh sách rỗng | Toast cảnh báo "Không có dữ liệu để xuất excel" | Dừng |
| E2 | Đã có tiến trình xuất khác đang chạy (khoá 30 giây theo công ty) | Toast lỗi "Có lỗi xảy ra khi xuất Excel" (FE) — nội dung BE "Có tiến trình khác đang được xử lý." bị FE thay | Dừng |
| E3 | Phản hồi không có file và không phải "[SUCCESS_PROCESSING]" | Toast cảnh báo "Định dạng phản hồi không mong đợi" | Dừng |
| E4 | Lỗi HTTP | Toast lỗi "Có lỗi xảy ra khi xuất Excel" | Dừng |
| E5 | Bấm xuất lần 2 khi đang xuất | Không có thông báo; lần bấm hai chỉ reset cờ đang xuất | Không gọi API |

##### A.4.8.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-08-001 | Mỗi công ty chỉ chạy một tiến trình xuất tại một thời điểm (khoá 30 giây) |
| BR-hoa-don-08-002 | Dữ liệu lớn hơn ngưỡng cấu hình của loại "Danh sách hoá đơn" được xử lý nền, trả "[SUCCESS_PROCESSING]" |
| BR-hoa-don-08-003 | Phạm vi xuất = danh sách chọn, hoặc toàn bộ kết quả khớp bộ lọc nếu chọn tất cả |
| BR-hoa-don-08-004 | Hàm xuất đồng bộ cũ (giới hạn 2.500 hoá đơn, câu "Vui lòng xuất excel với tổng số hoá đơn không vượt quá 2500") còn trong code nhưng nút hiện tại không gọi |

##### A.4.8.4. Danh mục đầy đủ Toast/Popup — FR-LIST-08

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Cảnh báo (toast) | Danh sách rỗng | "Không có dữ liệu để xuất excel" | Dừng |
| 2 | Thành công (toast) | Nhận file ngay | Tiêu đề "Xuất file": "Xuất file Excel thành công" | Tải file về |
| 3 | Thông báo (modal) | BE xử lý nền | Tiêu đề "Xuất File": "Hệ thống đang xử lý xuất file, bạn vui lòng chờ trong giây lát." · "Sau khi xử lý xong bạn có thể tải file bằng cách vào: tài khoản → lịch sử đồng bộ hoặc Xem tại đây tại phần thông báo." | Đóng modal tuỳ ý |
| 4 | Cảnh báo (toast) | Phản hồi lạ | "Định dạng phản hồi không mong đợi" | Dừng |
| 5 | Lỗi (toast) | Lỗi HTTP (gồm cả lỗi "tiến trình khác đang xử lý") | "Có lỗi xảy ra khi xuất Excel" | Dừng |
| 6 | Lỗi (toast, BE) | Tiến trình khác đang chạy | "Có tiến trình khác đang được xử lý." (có thể không hiển thị do FE thay) | — |
| 7 | Lỗi (toast, hàm cũ) | > 2.500 hoá đơn | "Vui lòng xuất excel với tổng số hoá đơn không vượt quá 2500" | Không còn đường vào từ UI |
| 8 | Lỗi (toast, hàm cũ) | Lỗi xuất | "Có lỗi xảy ra lúc yêu cầu xuất excel khách hàng/nhà cung cấp!!" (câu sai ngữ cảnh) | Không còn đường vào từ UI |
| 9 | Thành công (toast, hàm cũ) | Xuất xong | "Yêu cầu xuất file Excel thành công " | Không còn đường vào từ UI |

#### A.4.9. FR-LIST-09 – Xem lỗi phát hành & hướng dẫn khắc phục

##### A.4.9.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Biểu tượng cảnh báo | Hiện trên dòng hoá đơn status rỗng/0 có `errorPublish` | Rê chuột hiện nội dung lỗi |
| 2 | Tour hướng dẫn | Nhắc nhấn biểu tượng cảnh báo | Hiện **một lần** (cờ lưu ở trình duyệt) khi biểu tượng lần đầu hiện ra trong màn hình |
| 3 | Modal lỗi hóa đơn | "Thông báo lỗi" | Nội dung lỗi + hướng giải quyết + nút khắc phục |

##### A.4.9.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Giúp người dùng hiểu vì sao hoá đơn phát hành lỗi và sửa nhanh |
| Điều kiện kích hoạt | Hoá đơn lỗi có `errorPublish` (do tác vụ nền ghi) |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Nhấn biểu tượng cảnh báo | Nếu `errorPublish` là JSON có `actionKey`: mở modal lỗi (nội dung `solution` hoặc `message`); ngược lại chỉ tooltip |
| 2 | Bấm nút khắc phục | Chuyển màn theo `actionKey`: INVOICE_CONFIG (Cấu hình hoá đơn), CUSTOMER (Khách hàng), PUBLISH_INVOICE (màn Hoá đơn), PACKAGE_INFO (mở modal thông tin gói) |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | `errorPublish` không phải JSON hoặc không có `actionKey` | Tooltip/Modal hiện nguyên chuỗi lỗi | Không có nút khắc phục |

##### A.4.9.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-09-001 | Nội dung lỗi phát hành (`errorPublish`) do tác vụ nền (service hoá đơn) ghi, không nằm trong repo này — nội dung có thể khác nhau theo nhà cung cấp |
| BR-hoa-don-09-002 | Chỉ 4 `actionKey` được hỗ trợ: INVOICE_CONFIG, CUSTOMER, PUBLISH_INVOICE, PACKAGE_INFO |

##### A.4.9.4. Danh mục đầy đủ Toast/Popup — FR-LIST-09

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Hướng dẫn (tour) | Lần đầu thấy biểu tượng cảnh báo | Tiêu đề "Hướng dẫn": "Nhấn vào để xem chi tiết lỗi và hướng dẫn khắc phục (nếu có)" · nút "Đóng" | Ghi cờ đã xem |
| 2 | Cảnh báo (tooltip) | Rê chuột biểu tượng cảnh báo | Nội dung lỗi (chuỗi hoặc `message` trong JSON) | — |
| 3 | Thông báo (modal) | Nhấn biểu tượng có `actionKey` | Tiêu đề "Thông báo lỗi" + nội dung lỗi/`solution` + nút "Hướng dẫn sửa lỗi" [ASSUMPTION: tiêu đề nút lấy từ `easyPos.invoice.fixError`] | Mở nơi khắc phục |

#### A.4.10. FR-LIST-10 – Toast/Pop-up dùng chung (interceptor)

##### A.4.10.1. Màn hình chức năng

Các thông báo toàn cục xuất hiện trên mọi màn, bao gồm màn Hoá đơn.

##### A.4.10.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Hiển thị lỗi chung của API không do màn tự xử lý |
| Điều kiện kích hoạt | Request không phải GET và không gắn cờ bỏ qua toast lỗi |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Phản hồi 200 nhưng `status=false` | Toast "Thông báo" + `message[0].message` (hoặc `data.error`) | Giữ nguyên màn |
| E2 | HTTP lỗi có `message` | Toast "Thông báo" + `message[0].message`, thiếu thì hiện mã lỗi thô | Như trên |
| E3 | Mất mạng (`navigator.onLine = false`) với POST/PUT/DELETE/PATCH | Toast "Thông báo": "Mất kết nối internet, vui lòng kiểm tra lại đường truyền và thử lại sau." | Dừng |
| E4 | HTTP 429 | Toast "Thông báo": "Bạn đang thực hiện quá nhiều yêu cầu trong thời gian ngắn. Vui lòng thử lại sau." (chỉ hiện 1 toast tại một thời điểm) | Dừng |
| E5 | Phiên hết hạn (token) | Pop-up "Đăng nhập thất bại": "Phiên đăng nhập của quý khách đã hết hạn. Quý khách vui lòng đăng nhập lại để tiếp tục sử dụng phần mềm." | Về màn đăng nhập |
| E6 | Hết hạn dùng thử | Pop-up: "Thời hạn dùng thử của phần mềm ĐÃ HẾT HẠN. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." | Chặn |
| E7 | Tài khoản bị khoá/hết hạn | Pop-up: "Tài khoản của bạn đã bị khóa hoặc hết hạn phần mềm. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." | Chặn |
| E8 | Mã lỗi tài khoản hoá đơn không có quyền (huỷ đơn kiểm tra hoá đơn) | Pop-up lỗi tài khoản hoá đơn (nội dung tại mục cấu hình hoá đơn, chưa đọc) | — |

##### A.4.10.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-10-001 | GET lỗi không hiện toast; các lỗi tiêu đề luôn là "Thông báo" |
| BR-hoa-don-10-002 | Mã lỗi chưa có bản dịch hiện nguyên mã thô |
| BR-hoa-don-10-003 | Một số mã lỗi (phiên hết hạn, hết hạn dùng thử, tài khoản khoá, chưa chọn loại hình lần đầu, PTTT đã phát sinh giao dịch, spam) được xử lý bằng pop-up/toast riêng thay vì toast chung |

##### A.4.10.4. Danh mục đầy đủ Toast/Popup — FR-LIST-10

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi (toast) | `status=false` ở HTTP 200 / HTTP lỗi | `message[0].message` hoặc mã thô | — |
| 2 | Lỗi (toast) | Mất mạng | "Mất kết nối internet, vui lòng kiểm tra lại đường truyền và thử lại sau." | — |
| 3 | Lỗi (toast) | HTTP 429 | "Bạn đang thực hiện quá nhiều yêu cầu trong thời gian ngắn. Vui lòng thử lại sau." | — |
| 4 | Lỗi (pop-up) | Token hết hạn | Tiêu đề "Đăng nhập thất bại": "Phiên đăng nhập của quý khách đã hết hạn…" | Đăng nhập lại |
| 5 | Lỗi (pop-up) | Hết hạn dùng thử | "Thời hạn dùng thử của phần mềm ĐÃ HẾT HẠN…" | Chặn |
| 6 | Lỗi (pop-up) | Tài khoản khoá/hết hạn | "Tài khoản của bạn đã bị khóa hoặc hết hạn phần mềm…" | Chặn |

### A.5. Luồng ảnh hưởng

Chưa có tài liệu Phân tích ảnh hưởng (impact). Quan sát sơ bộ: phát hành hoá đơn tạo task log và đẩy hàng đợi → **nhà cung cấp hoá đơn (EI/NGP/VTE/MOBI)** và **cơ quan thuế** (kết quả CQT); đổi mẫu số/phát hành nền ảnh hưởng **số lượng hoá đơn còn lại** (cảnh báo hết hoá đơn) và **khoá tạo đơn** ở màn Bán hàng khi readiness bị chặn (`isSalesBlocked`); xuất Excel dùng **MQTT/lịch sử đồng bộ**; hoá đơn liên kết **đơn hàng** (mã đơn) và **khách hàng**.

### A.6. Ghi chú kỹ thuật & Open questions (cần PO/Dev/Test xác nhận)

| # | Nội dung | Mức |
| :---- | :---- | :---- |
| 1 | Phạm vi "màn hoá đơn" có đúng là màn Danh sách hoá đơn không? | Cần xác nhận |
| 2 | Chức năng **Xoá hoá đơn** (modal xác nhận "Xóa hóa đơn": "Bạn có chắc chắn muốn xóa hóa đơn này không? Hành động này không thể hoàn tác." cho hoá đơn nháp / "…xóa hóa đơn này không?" cho hoá đơn khác, nút "Xóa hóa đơn") có mã trong FE và API BE (`PUT /client/page/invoice/delete/{id}`, thành công "Xóa hóa đơn thành công", lỗi "Hóa đơn không được xóa" khi đã có kết quả CQT), nhưng **không có nút nào gọi** trên màn này → hiện không dùng được từ UI | Cần xác nhận |
| 3 | BE đã **comment** các `@CheckAuthorize` của toàn bộ API hoá đơn → quyền chỉ do FE ẩn nút (và cấu hình ở lớp khác nếu có) | Rủi ro bảo mật |
| 4 | Toast thành công khi mở PDF mỗi lần ("Gửi dữ liệu thành công") là câu không đúng ngữ cảnh | UX |
| 5 | Câu lỗi sai chính tả/ngữ cảnh: "Không tìm thấy hóa đon"; "Số lượng mail tối đa" (thiếu số); "Email đăng nhập không hợp lệ" (khi gửi mail Mobifone); "Có lỗi xảy ra lúc yêu cầu xuất excel khách hàng/nhà cung cấp!!" ở hàm xuất cũ | UX |
| 6 | Lỗi phát hành hàng loạt: `toast.error(error.error)` truyền nguyên đối tượng → có thể hiện sai nội dung | Cần Test |
| 7 | Nút "Gửi" email vẫn bấm được khi FE báo email sai/trùng/quá 5 (chỉ viền đỏ) | UX |
| 8 | Đổi mẫu số nền: lỗi cập nhật/phát hành ở luồng nền không có thông báo cho người dùng | Cần Test |
| 9 | Kiểm tra ngày phát sinh < hôm nay khi phát hành hàng loạt chỉ xét các dòng đã tải ở trang hiện tại | Cần xác nhận |
| 10 | Mã code ký token gán `service = 'VTE'` thay vì so sánh (`=` thay vì `==`) trong luồng ký số → luôn gửi thêm hash; cần Dev xác nhận có chủ ý | Rủi ro |
| 11 | `easyPos.alert.email/maxNumberOfEmail/duplicatedEmail` (tooltip gửi mail) chưa tìm thấy bản dịch trong các file i18n đã đọc | Cần bổ sung |
| 12 | Câu "toast thành công" phát hành 1 hoá đơn lấy từ `reason` do BE trả — chưa xác định chính xác chuỗi | Cần Test |
| 13 | Nội dung `errorPublish`, thông báo MQTT khi xuất Excel xong và pop-up readiness phụ thuộc service/FE khác — chưa liệt kê hết biến thể | Giới hạn nguồn |
| 14 | Bản dịch thông báo BE lấy từ `easypos-libs-v0` (không phải git repo, không rõ nhánh) | Giới hạn nguồn |
| 15 | Pop-up readiness khi mở màn (PR #5233) chỉ hiện nếu đã có dữ liệu đệm, nên người dùng vào thẳng màn Hoá đơn lần đầu (chưa qua màn Bán hàng/Đơn hàng) sẽ không thấy; đồng thời cảnh báo hết hoá đơn đã có banner riêng → có thể thấy hai kênh cảnh báo cho cùng một vấn đề. Cần PO xác nhận chủ ý. Chưa xác minh bằng chạy app | Cần xác nhận |


---

## PHẦN B — Nghiệp vụ màn Hoá đơn EasyInvoice — Xem, Phát hành, Sửa, Gửi mail, Lấy dữ liệu từ EasyInvoice


### Tài liệu liên quan

| Tên tài liệu | Nguồn/Link |
| :---- | :---- |
| Màn Hoá đơn EasyInvoice (route `/easy-pos/invoice/invoice-ei`) | FE: `src/main/webapp/app/pages/invoice/invoice-ei-list/invoice-ei-list.component.{ts,html}`, `pages/invoice/invoice-routing.module.ts` |
| Modal Chi tiết hoá đơn | FE: `pages/invoice/invoice-ei-list/invoice-ei-details-modal/invoice-ei-details-modal.component.{ts,html}` |
| Modal Lấy dữ liệu hoá đơn từ EasyInvoice | FE: `pages/invoice/invoice-sync-ei/invoice-sync-ei.component.{ts,html}`, `pages/invoice/invoice-sync-ei/model/InvoiceSyncModel.ts` |
| Modal Sửa hoá đơn + cảnh báo tổng tiền = 0 | FE: `layouts/modal/invoice-update/update-invoice.component.{ts,html}`, `pages/invoice/modal-warning-save-invoice/*` |
| Modal xác nhận dùng chung | FE: `shared/modal/confirm-dialog/*`, `constants/modal.const.ts`, `pages/order/model/dialogModal.model.ts` |
| Gọi API, hằng số API, trạng thái hoá đơn | FE: `pages/invoice/service/invoice.service.ts`, `constants/api.constants.ts`, `constants/invoice.constants.ts` |
| Màn có dùng nhưng không còn đường vào (xem Open questions) | FE: `pages/invoice/invoice-detail/invoice-detail.component.{ts,html}` |
| Menu, quyền, điều hướng | FE: `layouts/sidebar/sidebar.component.{ts,html}`, `config/authority.constants.ts`, `shared/service/auth-guard.service.ts`, `layouts/main/main-routing.module.ts` |
| Toast lỗi/thành công toàn cục | FE: `core/interceptor/response.interceptor.ts`, `constants/common.constants.ts` |
| Cột hiển thị cấu hình được, icon thao tác | FE: `shared/modal/setting-list/setting-list.const.ts`, `layouts/new-base-template/list-action/*`, `layouts/new-base-template/selected-date/*` |
| API quản lý hoá đơn | BE: `web/rest/InvoiceManagementResource.java`, `service/impl/InvoiceManagementServiceImpl.java`, `repository/impl/InvoiceRepositoryImpl.java`, `integration/easyinvoice/api/EasyInvoiceApiClient.java`, `util/CommonIntegrated.java` |
| Cách BE trả lỗi/dịch thông báo | BE: `config/RestResponseEntityExceptionHandler.java`, `config/ResponseBodyTranslationFilter.java`; lib: `easypos-libs-v0/easypos-model/.../util/BaseCommon.java`, `.../config/BaseMessageSourceConfig.java` |
| Nội dung thông báo tiếng Việt | FE: `i18n/vi/{activate,invoice,global,error,bill,customer,order,product,receipt-payment,manageProduct,excel,sidebar,title}.json`; BE: `easypos-libs-v0/easypos-model/src/main/resources/i18n_custom/messages_vi.properties` và `easypos-backend/src/main/resources/i18n/messages_vi.properties` |

**Lưu ý về nguồn đầu vào và phạm vi:**
- Tài liệu này mô tả **màn Hoá đơn EasyInvoice** (menu Hoá đơn › "Hóa đơn EasyInvoice"; tiêu đề trang "Danh sách hóa đơn đồng bộ từ EasyInvoice"; đường dẫn thực tế `/easy-pos/invoice/invoice-ei`) cùng các modal mở ra từ màn này. Màn **Danh sách hoá đơn** (`/invoice`) đã có SRS riêng (`srs-man-hoa-don.md`), không lặp lại ở đây.
- Chưa có Figma/wireframe — mục 4.x.1 chỉ dựng khung theo code. Không có tài liệu Phân tích ảnh hưởng → mục 5 chỉ ghi quan sát sơ bộ. **[ASSUMPTION]**
- Tên class/method/số dòng code đã được lược khỏi nội dung; chỉ giữ điều kiện nghiệp vụ và câu thông báo hiển thị. Đường dẫn file chỉ nằm ở bảng "Tài liệu liên quan".
- FE đọc từ ref `origin/deploy-realese` đã có sẵn trên máy (không `fetch`, không `checkout`; working tree FE đang ở nhánh khác và có thay đổi chưa commit nên không dùng). BE đang ở đúng nhánh `deploy-realese`. Không chạy ứng dụng — **mọi hành vi hiển thị trong tài liệu được suy ra từ đọc code, chưa kiểm chứng trên giao diện thật**; chỗ nào suy luận thêm có gắn **[ASSUMPTION]**.
- Bản dịch thông báo BE nằm ở thư viện `easypos-libs-v0` (không phải git repo) nên không xác định được phiên bản/nhánh; nội dung có thể lệch với bản chạy thật.
- Câu thông báo trả về từ **EasyInvoice/dịch vụ hoá đơn bên ngoài** và nội dung lỗi phát hành do **dịch vụ hoá đơn chạy nền** (không nằm trong 2 repo đã đọc) **không liệt kê được** — ghi rõ tại từng FR.

### B.1. Tổng Quan

#### B.1.1 Mục đích

Mô tả nghiệp vụ của màn **Hoá đơn EasyInvoice** trên EasyPOS: xem danh sách hoá đơn đã được **đồng bộ từ hệ thống EasyInvoice về EasyPOS** (lọc theo kết quả CQT, ngày, tên khách hàng, số hoá đơn), xem chi tiết, xem PDF, phát hành, sửa, gửi email hoá đơn, và **lấy dữ liệu hoá đơn từ EasyInvoice** về EasyPOS. Trọng tâm là liệt kê **đầy đủ mọi toast/pop-up cảnh báo, thông báo, báo lỗi** (kể cả lỗi BE với nội dung tiếng Việt nguyên văn tra từ file bản dịch) để phục vụ kiểm thử và đối chiếu khi người dùng phản ánh.

#### B.1.2 Đối tượng sử dụng

| Role | Mô tả |
| :---- | :---- |
| Kế toán / Quản lý cửa hàng | Có quyền "Cấu hình hoá đơn điện tử – xem" (mã `1803`) để vào màn; lấy dữ liệu từ EasyInvoice, xem danh sách, chi tiết, PDF |
| Thu ngân / Kế toán | Nút Phát hành / Sửa / Gửi mail trên dòng hiển thị theo quyền `INVOICE_RELEASE` (0801) / `INVOICE_UPDATE` (0803) / `INVOICE_SEND_MAIL` (0804) |
| CSKH / Test | Tra cứu nguyên văn toast và điều kiện phát sinh |
| Dev | Đối chiếu mã lỗi, điều kiện nghiệp vụ, các điểm lệch (mục 6) |

#### B.1.3 Phạm vi áp dụng

* Cửa hàng dùng dịch vụ hoá đơn **EasyInvoice (EI)**: mục menu "Hóa đơn EasyInvoice" chỉ hiện khi dịch vụ của công ty là EI hoặc chưa khai báo dịch vụ (BR-hoa-don-ei-01-001). Các dịch vụ NGP/VTE/MOBI không có mục menu này; tuy nhiên URL vẫn truy cập được nếu có quyền (xem Open questions).
* Nền tảng: Web.
* **Ngoài phạm vi**: màn Danh sách hoá đơn `/invoice` (xem SRS riêng), Cấu hình hoá đơn, Hoá đơn sàn TMĐT, màn Đơn hàng/Bán hàng, Xuất Excel (nút Excel và thanh chọn nhiều của màn này đã bị comment trong code — xem Open questions).

#### B.1.4 Tổng quan luồng nghiệp vụ (Business process)

```mermaid
flowchart TD
    A[Mở màn Hoá đơn EasyInvoice] --> B[Tải danh sách hoá đơn đã đồng bộ]
    B --> C{Thao tác}
    C -->|Chọn tab / lọc / tìm| B
    C -->|Bấm dòng hoá đơn| D[FR-EI-02 Xem chi tiết]
    C -->|Icon Xem hoá đơn| E[FR-EI-03 Xem PDF]
    C -->|Icon Phát hành| F[FR-EI-04 Phát hành 1 hoá đơn]
    C -->|Icon Sửa| G[FR-EI-05 Sửa hoá đơn]
    C -->|Icon Gửi| H[FR-EI-06 Gửi mail]
    C -->|Nút Lấy dữ liệu hóa đơn| I[FR-EI-07 Lấy dữ liệu từ EasyInvoice]
    I -->|Đồng bộ xong yêu cầu| B
```

### B.2. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích |
| :---- | :---- | :---- | :---- |
| US-EI-01 | Kế toán | xem danh sách hoá đơn đã đồng bộ từ EasyInvoice, lọc theo kết quả CQT, ngày, tên khách hàng, số hoá đơn | tìm nhanh hoá đơn cần đối soát |
| US-EI-02 | Kế toán | xem chi tiết và PDF hoá đơn | đối soát nội dung hoá đơn |
| US-EI-03 | Kế toán | lấy hoá đơn đã lập trên EasyInvoice (theo mẫu số, trạng thái, kết quả CQT, khoảng ngày) về EasyPOS | dữ liệu hoá đơn trên EasyPOS đầy đủ, không phải nhập lại |
| US-EI-04 | Thu ngân/Kế toán | phát hành, sửa, gửi email hoá đơn từ danh sách | xử lý hoá đơn chưa lên cơ quan thuế và giao hoá đơn cho khách |
| US-EI-05 | CSKH/Test | tra cứu nguyên văn toast và điều kiện phát sinh | xác định nhanh nguyên nhân khi khách phản ánh |

### B.3. Danh sách các chức năng

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng | Độ ưu tiên |
| :---- | :---- | :---- | :---- | :---- | :---- |
| FR-EI-01 | Kế toán/Quản lý | Hoá đơn EasyInvoice | Truy cập màn, tra cứu, lọc, cấu hình cột | Menu/quyền, 4 tab kết quả CQT, khoảng ngày, từ khoá tên khách hàng, số hoá đơn, cột cấu hình, phân trang | P1 |
| FR-EI-02 | Kế toán | Modal Chi tiết hoá đơn | Xem chi tiết hoá đơn | Bấm dòng → modal chỉ xem (thông tin chung, dòng hàng, tổng tiền) | P2 |
| FR-EI-03 | Kế toán | Hoá đơn EasyInvoice | Xem hoá đơn (PDF) | Icon "Xem hóa đơn" → mở PDF ở tab mới | P2 |
| FR-EI-04 | Thu ngân/Kế toán | Hoá đơn EasyInvoice | Phát hành 1 hoá đơn | Icon "Phát hành" → xác nhận → gửi yêu cầu phát hành | P2 |
| FR-EI-05 | Thu ngân/Kế toán | Modal Sửa hoá đơn | Sửa hoá đơn | Đổi khách hàng, ngày, mẫu số, tiền thuế, phương thức thanh toán | P2 |
| FR-EI-06 | Thu ngân | Modal Gửi mail | Gửi hoá đơn qua email | Nhập email (tối đa 5, ngăn cách bằng dấu phẩy) → gửi qua EasyInvoice | P2 |
| FR-EI-07 | Kế toán | Modal Lấy dữ liệu hoá đơn | Lấy dữ liệu hoá đơn từ EasyInvoice | Tìm hoá đơn trên EasyInvoice theo bộ lọc, chọn và đồng bộ về EasyPOS (xử lý nền) | P1 |
| FR-EI-08 | Hệ thống | Toàn cục | Toast/pop-up dùng chung | Toast lỗi từ interceptor, pop-up phiên hết hạn/tài khoản khoá, quá nhiều yêu cầu, mất mạng | P2 |

| Priority | Ý nghĩa |
| :---- | :---- |
| P1 | Bắt buộc, ảnh hưởng trực tiếp đến nghiệp vụ chính |
| P2 | Quan trọng nhưng có thể triển khai sau P1 |
| P3 | Có thể thực hiện ở phase sau |

### B.4. Chi tiết các chức năng

#### B.4.0. Quy ước hiển thị thông báo (áp dụng cho mọi FR)

| Cơ chế | Mô tả |
| :---- | :---- |
| Toast thành công / lỗi do màn tự gọi | Có tiêu đề "Thông báo" (khi mã nguồn truyền tiêu đề) hoặc **không có tiêu đề** (phần lớn toast thành công của màn này không truyền tiêu đề) |
| Toast lỗi tự động của interceptor | Mọi request **không phải GET** (POST/PUT/DELETE) sẽ hiện toast lỗi tiêu đề "Thông báo" khi BE trả lỗi: nội dung = `message[0].message` BE trả (đã dịch sang tiếng Việt); nếu thiếu thì hiện mã lỗi (`code`) thô. Trường hợp BE trả HTTP 200 nhưng `status=false` cũng hiện toast như vậy |
| Request GET lỗi | **Không** hiện toast tự động (tải danh sách, chi tiết, mẫu số, xem PDF → màn hình không báo gì, chỉ ghi console) |
| Bản dịch lỗi BE | BE dịch mã lỗi theo ngôn ngữ request (mặc định `vi`); mã chưa có bản dịch hiện nguyên mã thô. Tra cứu: ưu tiên `easypos-libs-v0/.../i18n_custom/messages_vi.properties`, sau đó `easypos-backend/.../i18n/messages_vi.properties` |
| Lỗi "tích hợp" EasyInvoice | BE gắn tiền tố **"EasyInvoice: "** trước nội dung (ví dụ "EasyInvoice: Email không hợp lệ"). Với câu BE viết cứng bằng chữ (không phải mã), bản dịch tra không ra → dự kiến hiện **"EasyInvoice: null"** (**[ASSUMPTION]** — suy ra từ code, chưa chạy; xem Open questions #8) |
| Pop-up xác nhận | `ConfirmDialog` (tiêu đề, nội dung, nút "Hủy bỏ"/nút đồng ý) hoặc modal riêng của màn |
| Cột "Nội dung" trong các bảng 4.x.4 | Chữ in trong dấu ngoặc kép là nguyên văn từ i18n/bản dịch BE/code; "(BE)" là câu do BE trả; "[mã thô]" là câu chưa có bản dịch; "(không hiện toast)" nghĩa là lỗi xảy ra nhưng FE không hiển thị |

#### B.4.1. FR-EI-01 – Truy cập màn, tra cứu, lọc, cấu hình cột

##### B.4.1.1. Màn hình chức năng

Chưa có Figma/wireframe — khung dựng từ code. **[ASSUMPTION]**

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Tiêu đề trang | "Danh sách hóa đơn đồng bộ từ EasyInvoice" | Tab trình duyệt/menu: "Hóa đơn EasyInvoice" |
| 2 | Nút | "Lấy dữ liệu hóa đơn" | Mở modal FR-EI-07. **Không gắn quyền** riêng (xem Open questions #10) |
| 3 | Tab kết quả CQT | "Tất cả" · "Hóa đơn đang kiểm tra" · "Hóa đơn hợp lệ" · "Hóa đơn không hợp lệ" | Lọc theo kết quả CQT: không lọc / −1 / 1 / −2. Không có tab "Chưa phát hành", "Bị huỷ" |
| 4 | Bộ lọc | Khoảng ngày (Từ ngày – Đến ngày) | Mặc định: 7 ngày gần nhất (hôm nay −7 → hôm nay); cửa hàng loại hình 4: hôm qua → hôm nay. Không giới hạn ở FE (xem BR-hoa-don-ei-01-004) |
| 5 | Bộ lọc | Ô tìm kiếm, placeholder "Mã chứng từ, phân loại, KH" | Gửi lên dưới dạng **tên khách hàng** (bỏ dấu, khớp một phần); Enter hoặc bấm biểu tượng kính lúp |
| 6 | Nút | "Tìm kiếm" | Tải lại về trang 1 |
| 7 | Icon | Cấu hình cột hiển thị | Bật/tắt cột; lưu theo thiết bị + công ty |
| 8 | Icon | Bộ lọc (kèm số lượng bộ lọc đang áp dụng) | Mở khung "Bộ lọc": ô "Số hóa đơn" (chỉ nhập số, tối đa 2147483647, placeholder "Tìm kiếm"), nút "Bỏ lọc", nút "Lọc" |
| 9 | Bảng | STT + các cột cấu hình + "Thao tác" | Cột mặc định hiển thị: Ngày hóa đơn, Mã đơn hàng, Người mua, Thông tin KH, Ký hiệu hóa đơn, Trạng thái của Tổng cục thuế, Tổng tiền, Loại hóa đơn. Mặc định ẩn: Đơn vị, Mã khách hàng, Lỗi hóa đơn, Trường mở rộng, Ikey hóa đơn, Số hóa đơn, Ghi chú, Trạng thái hóa đơn, Mã CQT |
| 10 | Cột thao tác | Icon: "Phát hành", "Sửa", "Xem hóa đơn", "Gửi" | Hiện theo điều kiện BR-hoa-don-ei-01-007 |
| 11 | Chân bảng | Phân trang | Kích thước trang theo `size` trên URL/mặc định hệ thống |
| 12 | Dòng rỗng | "Không có dữ liệu" | Khi danh sách rỗng |

##### B.4.1.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Xem và lọc danh sách hoá đơn đã đồng bộ từ EasyInvoice |
| Điều kiện kích hoạt | Có quyền `1803` (EASY_INVOICE_CONFIG_VIEW); mở menu Hoá đơn › "Hóa đơn EasyInvoice" (dịch vụ EI hoặc chưa khai báo dịch vụ) hoặc vào thẳng đường dẫn |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Mở màn | Kiểm tra quyền (BR-hoa-don-ei-01-001); tải cấu hình cột của thiết bị; đặt khoảng ngày mặc định |
| 2 | — | Gọi danh sách (phân trang, có đếm tổng) theo tab/ngày/tên khách hàng/số hoá đơn; hiện bảng |
| 3 | Chọn tab / đổi khoảng ngày / nhập từ khoá rồi Enter / bấm "Tìm kiếm" / "Lọc" | Về trang 1, tải lại |
| 4 | Bấm "Bỏ lọc" trong khung Bộ lọc | Đặt lại khoảng ngày (hôm nay −7 → hôm nay), xoá "Số hóa đơn", tải lại, đóng khung Bộ lọc (**không** xoá từ khoá tìm kiếm) |
| 5 | Bấm một dòng (trừ ô Thao tác) | Mở modal chi tiết (FR-EI-02) |
| 6 | Bấm icon trên cột Thao tác | Mở luồng FR-EI-03/FR-EI-04/FR-EI-05/FR-EI-06 |
| 7 | Bấm "Lấy dữ liệu hóa đơn" | Mở modal FR-EI-07; đóng modal bằng thao tác đồng bộ thành công hoặc nút X → tải lại danh sách |

**Alternative flow**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Mở với tham số URL `type`, `page`, `size` | Áp tab/trang/kích thước trang tương ứng |
| A2 | Nhập ngày không hợp lệ (không đúng `DD/MM/YYYY`) | FE bỏ qua thay đổi, không tải lại |
| A3 | Nhập số hoá đơn rồi xoá sạch ô | Tự tải lại danh sách |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Không có quyền `1803` | Không có thông báo | Chuyển về trang chủ `easy-pos/home` |
| E2 | Danh sách rỗng | "Không có dữ liệu" (dòng trong bảng) | — |
| E3 | Khoảng ngày vượt giới hạn BE / thiếu ngày / từ ngày > đến ngày | (BE) xem bảng 4.1.4 — **không hiện toast** vì là GET | Danh sách không đổi, màn không báo gì |

##### B.4.1.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-ei-01-001 | Vào route cần quyền `1803` (Cấu hình hoá đơn điện tử – xem), **không** phải quyền xem hoá đơn `0802`. Mục menu con "Hóa đơn EasyInvoice" chỉ hiện khi có quyền `1803` **và** (dịch vụ công ty = EI hoặc chưa có dịch vụ); menu cha "Hoá đơn" hiện nếu có `0802` hoặc `1803`. Không đủ quyền khi vào thẳng URL → về trang chủ, không thông báo |
| BR-hoa-don-ei-01-002 | Màn đọc dữ liệu từ bảng hoá đơn EasyInvoice (hoá đơn đã đồng bộ về), **khác** bảng hoá đơn do EasyPOS lập ở màn `/invoice` |
| BR-hoa-don-ei-01-003 | Tab → bộ lọc kết quả CQT: Tất cả = không lọc; Đang kiểm tra = −1; Hợp lệ = 1; Không hợp lệ = −2 (BE lọc `tax_check_status` bằng đúng giá trị) |
| BR-hoa-don-ei-01-004 | BE bắt buộc có cả từ ngày và đến ngày; từ ngày không được sau đến ngày; khoảng ngày chỉ hợp lệ khi **không quá 365 ngày hoặc không quá 12 tháng** (tính từ đầu tháng đến cuối tháng). FE không chặn, không cảnh báo, không giới hạn ngày tương lai. Lọc theo **ngày hoá đơn** |
| BR-hoa-don-ei-01-005 | Ô tìm kiếm gửi lên là tên khách hàng; BE chuẩn hoá (bỏ dấu, không phân biệt hoa thường) và khớp một phần theo tên khách hàng đã chuẩn hoá. Placeholder "Mã chứng từ, phân loại, KH" không phản ánh đúng phạm vi tìm kiếm |
| BR-hoa-don-ei-01-006 | "Số hóa đơn" khớp chính xác (chuyển về số nguyên; không có chữ số hoặc vượt giới hạn số nguyên → không ra kết quả) |
| BR-hoa-don-ei-01-007 | Icon trên dòng: "Phát hành" và "Sửa" hiện khi kết quả CQT **trống hoặc = 0** (và có quyền 0801/0803); "Xem hóa đơn" hiện khi kết quả CQT ∈ {−1, 1, −2}, **không cần quyền**; "Gửi" hiện khi kết quả CQT ∈ {−1, 1, −2} và có quyền 0804. Cột Thao tác trống nếu không đủ điều kiện |
| BR-hoa-don-ei-01-008 | Sắp xếp luôn theo id giảm dần (mới đồng bộ nằm trên cùng) |
| BR-hoa-don-ei-01-009 | Nhân viên **không có quyền quản lý hoá đơn** (Invoice.MANAGE) và không phải chủ cửa hàng chỉ thấy hoá đơn do chính mình tạo ra (với hoá đơn đồng bộ: người đã bấm "Đồng bộ") |
| BR-hoa-don-ei-01-010 | Tải danh sách là GET nên mọi lỗi không hiện toast (BR-hoa-don-ei-08-001) |
| BR-hoa-don-ei-01-011 | Cấu hình cột lưu theo thiết bị + công ty; cột "Trạng thái" (STATUS) hiển thị: Chờ ký(−1)/Mới tạo lập(0)/Đã phát hành(1)/Đã khai báo thuế(2)/Bị thay thế(3)/Bị điều chỉnh(4)/Bị hủy(5)/Đã duyệt(6), giá trị khác → "Không xác định"; cột "Kết quả CQT": Mới tạo lập(0)/Không hợp lệ(−2)/Đang kiểm tra(−1)/Hợp lệ(1), khác → "Không xác định" |
| BR-hoa-don-ei-01-012 | Thay đổi ngày chỉ được áp dụng khi cả hai ngày hợp lệ; nút "Bỏ lọc" đặt khoảng ngày mặc định kiểu "−7 ngày" kể cả với cửa hàng loại hình 4 (mặc định ban đầu của loại hình 4 là hôm qua → hôm nay) |

##### B.4.1.4. Danh mục đầy đủ Toast/Popup — FR-EI-01

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Thông tin (dòng bảng) | Danh sách rỗng (kể cả khi BE trả `status=false`) | "Không có dữ liệu" | — |
| 2 | Lỗi (không hiện toast) | Khoảng ngày > 12 tháng và > 365 ngày | (BE) "Chỉ được chọn tối đa 12 tháng (từ ngày đầu tháng đến ngày cuối tháng) hoặc tối đa 365 ngày." | Danh sách giữ nguyên dữ liệu cũ |
| 3 | Lỗi (không hiện toast) | Thiếu từ ngày hoặc đến ngày | (BE) "Thời gian không để trống" | Như trên |
| 4 | Lỗi (không hiện toast) | Ngày không đúng định dạng BE | (BE) "Thời gian không hợp lệ" | Như trên |
| 5 | Lỗi (không hiện toast) | Từ ngày > đến ngày | (BE) "Thời gian từ ngày đến ngày không hợp lệ" | Như trên |
| 6 | Lỗi (không hiện toast) | Lỗi hệ thống/mạng khác khi tải danh sách | Không hiển thị gì (nếu là lỗi chưa bắt: BE "Lỗi hệ thống") | Như trên |
| 7 | Tooltip (rê chuột icon thao tác) | Rê chuột vào icon trên dòng | "Phát hành" · "Sửa" · "Xem hóa đơn" · "Gửi" | — |
| 8 | Tooltip (ô Tên khách hàng) | Rê chuột vào tên khách hàng | Nguyên tên khách hàng | — |
| 9 | Điều hướng (không thông báo) | Vào thẳng URL khi không có quyền `1803` | Không có nội dung | Chuyển về trang chủ |

#### B.4.2. FR-EI-02 – Xem chi tiết hoá đơn

##### B.4.2.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Tiêu đề modal | "Chi tiết hóa đơn - {{mẫu số}}" + trạng thái hoá đơn | Mẫu số và trạng thái lấy từ dòng được bấm; nút đóng "X" |
| 2 | Thông tin chung | Mẫu số · Mã cơ quan thuế · Tên khách hàng · Phương thức TT · Ngày hóa đơn | Giá trị trống hiển thị "--"; Tên khách hàng ưu tiên tên KH, thiếu thì lấy người mua |
| 3 | Bảng dòng hàng | STT · Tên sản phẩm · ĐVT · SL · Đơn giá · Chiết khấu · Thành tiền · (Thuế · Tiền thuế) · Tổng | Cột Thuế/Tiền thuế ẩn khi loại hoá đơn ∈ {0, 1}; dòng mã `CKKM` bị ẩn; thuế suất đặc biệt hiển thị "KCT", "KTT", "Khác", "Không áp dụng" |
| 4 | Tổng hợp | "Giảm giá đơn hàng" · "Tổng tiền trước thuế" · "Tổng tiền thuế" (chỉ khi có) · "Giảm trừ thuế" (chỉ khi có) · "Tổng tiền thanh toán" | Đơn vị "đ" |
| 5 | Dòng rỗng | "Không có dữ liệu" | Khi không có dòng hàng |

Modal chỉ xem — **không có nút Phát hành/Sửa/Gửi/Xem PDF** bên trong (khác modal chi tiết của màn `/invoice`).

##### B.4.2.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Xem nội dung chi tiết một hoá đơn đã đồng bộ |
| Điều kiện kích hoạt | Bấm vào một dòng (STT/ô dữ liệu) của bảng |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm dòng hoá đơn | Mở modal (đóng modal cũ nếu đang mở); hiện tiêu đề từ dòng |
| 2 | — | Gọi chi tiết hoá đơn theo id (bảng hoá đơn EasyInvoice); điền thông tin chung, dòng hàng, tổng tiền |
| 3 | Bấm "X" hoặc ra ngoài modal | Đóng modal |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Không tải được chi tiết (không tìm thấy hoá đơn của công ty, lỗi mạng) | Không hiện toast (GET, lỗi bị nuốt) | Modal vẫn mở, các trường hiển thị "--", bảng "Không có dữ liệu" |

##### B.4.2.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-ei-02-001 | Chi tiết lấy theo id và công ty đang đăng nhập; không thấy → BE trả lỗi "Không tìm thấy hóa đon" nhưng FE nuốt lỗi |
| BR-hoa-don-ei-02-002 | Khi mở chi tiết, nếu mã cơ quan thuế của hoá đơn trống hoặc không đúng định dạng mã CQT, BE tạo thêm tác vụ **kiểm tra hoá đơn** chạy nền (tác dụng phụ khi chỉ xem) |
| BR-hoa-don-ei-02-003 | Số tiền định dạng theo cấu hình làm tròn của công ty (số lượng, đơn giá, thành tiền) |

##### B.4.2.4. Danh mục đầy đủ Toast/Popup — FR-EI-02

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Pop-up (modal thông tin) | Bấm dòng hoá đơn | Tiêu đề "Chi tiết hóa đơn - {{code}}" + nhãn trạng thái (ví dụ "Đã phát hành"/"Không xác định") | Mở modal chỉ xem |
| 2 | Thông tin (dòng bảng) | Hoá đơn không có dòng hàng | "Không có dữ liệu" | — |
| 3 | Lỗi (không hiện toast) | Không tìm thấy hoá đơn theo id/công ty | (BE) "Không tìm thấy hóa đon" (HTTP 500; câu gốc có lỗi chính tả "đon") | Modal hiển thị "--" |

#### B.4.3. FR-EI-03 – Xem hoá đơn (PDF)

##### B.4.3.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Icon thao tác trên dòng | "Xem hóa đơn" | Hiện khi kết quả CQT ∈ {−1, 1, −2}; không cần quyền |

##### B.4.3.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Mở file PDF hoá đơn ở tab trình duyệt mới |
| Điều kiện kích hoạt | Hoá đơn có kết quả CQT ∈ {−1, 1, −2} |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm icon "Xem hóa đơn" | Gọi lấy PDF theo id hoá đơn EasyInvoice + ikey (GET) |
| 2 | — | BE lấy PDF từ EasyInvoice, trả về dạng base64 |
| 3 | — | Hiện toast thành công (BR-hoa-don-ei-03-002), mở PDF ở tab mới |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Thiếu ikey, không tìm thấy hoá đơn, lỗi cấu hình/kết nối EasyInvoice, EasyInvoice trả lỗi | **Không hiện thông báo nào** (xem bảng 4.3.4 và Open questions #5) | Không mở PDF, người dùng không biết nguyên nhân |

##### B.4.3.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-ei-03-001 | PDF luôn lấy qua dịch vụ hoá đơn của công ty (EI/NGP/VTE/MOBI) bằng ikey; màn này truyền `type=0` nên BE tra hoá đơn ở bảng hoá đơn EasyInvoice |
| BR-hoa-don-ei-03-002 | **Mỗi lần mở PDF thành công đều hiện toast "Gửi dữ liệu thành công"** (tiêu đề "Thông báo") — câu không đúng ngữ cảnh |
| BR-hoa-don-ei-03-003 | Xem PDF là GET; lỗi từ BE không có toast, và hàm xử lý lỗi của màn đọc sai cấu trúc lỗi (**[ASSUMPTION]**, suy ra từ code) nên cũng không hiện toast riêng |
| BR-hoa-don-ei-03-004 | Trình duyệt có thể chặn tab mới do mở sau khi gọi API (**[ASSUMPTION]**) |

##### B.4.3.4. Danh mục đầy đủ Toast/Popup — FR-EI-03

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Thành công (toast) | Lấy PDF thành công | Tiêu đề "Thông báo": "Gửi dữ liệu thành công" | Mở PDF ở tab mới |
| 2 | Lỗi (không hiện toast) | ikey rỗng | (BE) "EasyInvoice: null" — câu gốc "Ikey không được bỏ trống" viết cứng nên dự kiến không dịch được **[ASSUMPTION]** | Không mở PDF |
| 3 | Lỗi (không hiện toast) | Không tìm thấy hoá đơn trong bảng hoá đơn EasyInvoice | (BE) "EasyInvoice: null" — câu gốc "Không tìm thấy hóa đơn" **[ASSUMPTION]** | Như trên |
| 4 | Lỗi (không hiện toast) | Chưa cấu hình/URL cấu hình EasyInvoice trống hoặc sai | (BE) "EasyInvoice: null" — câu gốc "URL đang bỏ trống" / "URL không hợp lệ" **[ASSUMPTION]** | Như trên |
| 5 | Lỗi (không hiện toast) | Thiếu tài khoản/mật khẩu EasyInvoice | (BE) "Lỗi hệ thống" (câu gốc "Tài khoản không hợp lệ" / "Mật khẩu đang bỏ trống" nhưng là ngoại lệ chung nên BE trả "Lỗi hệ thống") **[ASSUMPTION]** | Như trên |
| 6 | Lỗi (không hiện toast) | Không kết nối được EasyInvoice | (BE) "EasyInvoice: null" — câu gốc "Không thể xem do kết nối đến hệ thống hóa đơn thất bại" **[ASSUMPTION]** | Như trên |
| 7 | Lỗi (không hiện toast) | EasyInvoice trả trạng thái khác 200 / thân rỗng | (BE) "Lỗi hệ thống" — câu gốc "Trạng thái trả về không thành công" / "Kết quả trả về đang bỏ trống" **[ASSUMPTION]** | Như trên |
| 8 | Lỗi (không hiện toast) | Lỗi trả về từ dịch vụ ngoài NGP/VTE/MOBI | Không liệt kê được — nằm trong thư viện tích hợp chưa đọc | — |

#### B.4.4. FR-EI-04 – Phát hành 1 hoá đơn

##### B.4.4.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Icon thao tác trên dòng | "Phát hành" | Cần quyền `INVOICE_RELEASE`; hiện khi kết quả CQT trống hoặc = 0 |
| 2 | Pop-up xác nhận | "Phát hành hóa đơn" | Nút "Hủy bỏ" và "Phát hành" |

##### B.4.4.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Gửi yêu cầu phát hành một hoá đơn lên nhà cung cấp hoá đơn |
| Điều kiện kích hoạt | Có quyền phát hành; hoá đơn chưa có kết quả CQT (trống hoặc 0) |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm icon "Phát hành" | Hiện pop-up "Phát hành hóa đơn": "Bạn có chắc chắn muốn phát hành hóa đơn này không?" |
| 2 | Bấm "Phát hành" | Gọi API phát hành với id + ikey hoá đơn |
| 3 | — | BE tạo tác vụ phát hành chạy nền, trả `status=true` |
| 4 | — | FE đóng pop-up, hiện toast thành công, tải lại danh sách |

**Alternative flow**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Bấm "Hủy bỏ" / nút X | Đóng pop-up, không gọi API |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | BE trả lỗi (mạng, 429, phiên hết hạn…) | Toast/pop-up chung (FR-EI-08) | Giữ nguyên danh sách |
| E2 | Hoá đơn bị BE loại (mẫu số trống/khác năm hiện tại, kết quả CQT ≠ 0/trống) | **Vẫn hiện toast thành công** (xem BR-hoa-don-ei-04-003) | Lỗi chỉ lưu vào hoá đơn, không thông báo cho người dùng |

##### B.4.4.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-ei-04-001 | Khác màn `/invoice`, màn này **không** kiểm tra ở FE: cấu hình hoá đơn điện tử, readiness (tài khoản/chứng thư số/số lượng hoá đơn), ngày phát sinh nhỏ hơn hôm nay, mẫu số trống/khác năm, ký token |
| BR-hoa-don-ei-04-002 | Toast thành công nghĩa là BE **đã nhận yêu cầu** (tạo tác vụ phát hành), không phải hoá đơn đã được CQT chấp nhận |
| BR-hoa-don-ei-04-003 | BE trả `status=true` và đếm lỗi trong dữ liệu trả về (`countFalse`, `dataFalse`) khi hoá đơn bị loại; FE không đọc phần này → hiện toast "Gửi dữ liệu thành công" kể cả khi 0 hoá đơn thực sự được đưa vào hàng đợi. Hoá đơn bị loại khi: mẫu số trống (lưu "Mẫu số hóa đơn để trống, cập nhật lại mẫu số để phát hành hóa đơn"), mẫu số khác năm hiện tại, trừ VTE (lưu "Mẫu số hóa đơn khác năm hiện tại, cập nhật lại mẫu số để phát hành hóa đơn"), kết quả CQT khác trống/0 (ghi chú "Trạng thái hóa đơn không hợp lệ") — kiểm tra mẫu số chỉ áp dụng khi hoá đơn chưa có trạng thái; hoá đơn đã có trạng thái bỏ qua |
| BR-hoa-don-ei-04-004 | **API phát hành tra hoá đơn theo id ở bảng hoá đơn EasyPOS (`invoice`), không phải bảng hoá đơn EasyInvoice** mà danh sách đang hiển thị; id của dòng ở màn này là id bảng hoá đơn EasyInvoice → có thể (a) không tìm thấy → toast thành công nhưng không làm gì, hoặc (b) trùng id với hoá đơn EasyPOS khác của cùng công ty → phát hành nhầm. **Cần Dev xác nhận** (Open questions #2) |
| BR-hoa-don-ei-04-005 | BE truyền cờ "cập nhật ngày" khi phát hành (ngày phát sinh về ngày hiện tại do tác vụ nền xử lý — nội dung tác vụ nằm ngoài repo đã đọc) **[ASSUMPTION]** |
| BR-hoa-don-ei-04-006 | Lỗi phát sinh trong lúc tạo tác vụ từng hoá đơn (ví dụ loại tác vụ không xác định: "Loại nhật ký không được để trống") bị BE ghi log và nuốt, **không** trả về người dùng (suy ra từ code) |
| BR-hoa-don-ei-04-007 | Nội dung lỗi phát hành thực tế (hoá đơn lỗi ở hàng đợi/dịch vụ hoá đơn) do dịch vụ nền ghi, không nằm trong 2 repo đã đọc — không liệt kê được |

##### B.4.4.4. Danh mục đầy đủ Toast/Popup — FR-EI-04

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Xác nhận (pop-up) | Bấm icon "Phát hành" | Tiêu đề "Phát hành hóa đơn": "Bạn có chắc chắn muốn phát hành hóa đơn này không?" · nút "Hủy bỏ" / "Phát hành" | "Phát hành" → gọi API; "Hủy bỏ" → đóng |
| 2 | Thành công (toast) | BE trả `status=true` | "Gửi dữ liệu thành công" (không tiêu đề; nội dung = `reason` BE trả, đã dịch từ mã SUCCESS_SEND_DETAIL) | Đóng pop-up, tải lại danh sách |
| 3 | Thành công giả (toast) | Hoá đơn bị BE loại (mẫu số/trạng thái) hoặc không tìm thấy trong bảng hoá đơn EasyPOS | Cũng "Gửi dữ liệu thành công" | Danh sách tải lại, hoá đơn vẫn "chưa phát hành" |
| 4 | Lỗi nội bộ (không hiện) | Mẫu số trống | (lưu vào hoá đơn) "Mẫu số hóa đơn để trống, cập nhật lại mẫu số để phát hành hóa đơn" | Không thông báo |
| 5 | Lỗi nội bộ (không hiện) | Mẫu số khác năm hiện tại (không phải VTE) | (lưu vào hoá đơn) "Mẫu số hóa đơn khác năm hiện tại, cập nhật lại mẫu số để phát hành hóa đơn" | Không thông báo |
| 6 | Lỗi nội bộ (không hiện) | Kết quả CQT khác trống/0 | "Trạng thái hóa đơn không hợp lệ" (ghi chú trong kết quả BE — câu viết cứng, không có trong bản dịch) | Không thông báo |
| 7 | Lỗi nội bộ (không hiện) | Loại tác vụ không xác định | (BE) "Loại nhật ký không được để trống" | Không thông báo (bị nuốt) |
| 8 | Lỗi (toast chung) | Lỗi mạng, quá nhiều yêu cầu, phiên hết hạn, lỗi hệ thống | Xem FR-EI-08 | — |

#### B.4.5. FR-EI-05 – Sửa hoá đơn

##### B.4.5.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Icon thao tác trên dòng | "Sửa" | Cần quyền `INVOICE_UPDATE`; hiện khi kết quả CQT trống hoặc = 0 |
| 2 | Modal | "Sửa hóa đơn" | Hai cột nhập liệu |
| 3 | Trường | "Chọn khách hàng" (placeholder "Tìm kiếm khách hàng") | Danh sách có tìm kiếm, cuộn tải thêm |
| 4 | Trường | "Tổng tiền trước thuế" | Chỉ đọc |
| 5 | Trường | "Ngày hóa đơn" (nhãn "Chọn ngày tạo lập") | Không chọn quá hôm nay |
| 6 | Trường | "Tổng tiền thuế" | Nhập được; khi đổi tự tính lại "Tổng tiền thanh toán" |
| 7 | Trường | "Mẫu số hóa đơn" `*` (placeholder "Chọn mẫu số hóa đơn") | Bắt buộc; mẫu số có trạng thái không hợp lệ bị làm mờ (không chọn được) |
| 8 | Trường | "Tổng tiền thanh toán" | Chỉ đọc = tiền trước thuế + tiền thuế |
| 9 | Trường | "Phương thức thanh toán": "Tiền mặt" · "Chuyển khoản" · "TM/CK" · "Khác" | Chọn "Khác" → hiện ô "Phương thức thanh toán khác" (placeholder "Nhập phương thức thanh toán...") |
| 10 | Nút | "Hủy bỏ", "Cập nhật" | — |

##### B.4.5.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Sửa thông tin hoá đơn chưa phát hành trước khi phát hành |
| Điều kiện kích hoạt | Có quyền cập nhật; hoá đơn chưa có kết quả CQT (trống hoặc 0) |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm icon "Sửa" | Gọi chi tiết hoá đơn theo id (bảng hoá đơn EasyPOS — xem BR-hoa-don-ei-05-001) rồi mở modal |
| 2 | — | Điền sẵn khách hàng, ngày, tiền, phương thức thanh toán; tải danh sách khách hàng và mẫu số |
| 3 | Sửa dữ liệu, bấm "Cập nhật" | Kiểm tra mẫu số bắt buộc (BR-hoa-don-ei-05-002); nếu "Tổng tiền thanh toán" = 0 hiện pop-up cảnh báo (BR-hoa-don-ei-05-003) |
| 4 | — | Gọi API cập nhật hoá đơn |
| 5 | — | Thành công: hiện toast, đóng modal, tải lại danh sách |

**Alternative flow**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Bấm "Hủy bỏ"/"X" | Đóng modal (vẫn tải lại danh sách vì modal đóng) |
| A2 | Tổng tiền thanh toán = 0, chọn "Quay lại" | Đóng pop-up cảnh báo, ở lại modal Sửa |
| A3 | Tổng tiền thanh toán = 0, chọn "Đồng ý" | Tiếp tục lưu |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Chưa chọn mẫu số | Viền đỏ ô chọn + dòng chữ "Vui lòng chọn mẫu số hóa đơn!" (không toast) | Chặn gửi |
| E2 | Không tải được chi tiết (không tìm thấy hoá đơn cùng id ở bảng hoá đơn EasyPOS) | Không toast (GET) | Bấm icon "Sửa" không có phản hồi |
| E3 | BE từ chối cập nhật | Toast lỗi chung (bảng 4.5.4) | Modal giữ nguyên |

##### B.4.5.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-ei-05-001 | **Cả bước tải chi tiết và bước cập nhật đều thao tác trên bảng hoá đơn EasyPOS (`invoice`) theo id**, trong khi dòng đang bấm thuộc bảng hoá đơn EasyInvoice → khả năng không tìm thấy hoặc sửa nhầm hoá đơn trùng id. **Cần Dev xác nhận** (Open questions #2) |
| BR-hoa-don-ei-05-002 | Mẫu số hóa đơn là bắt buộc ở FE |
| BR-hoa-don-ei-05-003 | Khi "Tổng tiền thanh toán" = 0 phải xác nhận qua pop-up "Cảnh báo!" mới lưu |
| BR-hoa-don-ei-05-004 | Ngày hoá đơn không được lớn hơn thời điểm hiện tại (ô chọn ngày chặn ở FE; BE chặn lại) |
| BR-hoa-don-ei-05-005 | Dịch vụ EI/NGP/VTE/MOBI: BE hỏi dịch vụ hoá đơn xem hoá đơn đã tồn tại (theo ikey/số) hay chưa; nếu đã tồn tại → "Hóa đơn đã phát hành, không thể sửa thông tin". Dịch vụ EI/NGP chỉ kiểm tra khi có URL cấu hình |
| BR-hoa-don-ei-05-006 | Đổi khách hàng: BE kiểm tra khách hàng còn hoạt động; ghi đè tên, người mua, SĐT, địa chỉ, MST, số định danh |
| BR-hoa-don-ei-05-007 | Phương thức thanh toán rỗng thì BE giữ nguyên giá trị cũ; chọn "Khác" mà bỏ trống ô nhập → không đổi |
| BR-hoa-don-ei-05-008 | "Tổng tiền trước thuế" và "Tổng tiền thanh toán" chỉ đọc; "Tổng tiền thanh toán" = trước thuế + thuế |

##### B.4.5.4. Danh mục đầy đủ Toast/Popup — FR-EI-05

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Cảnh báo (validate) | Bấm "Cập nhật" khi chưa chọn mẫu số | "Vui lòng chọn mẫu số hóa đơn!" (dưới ô chọn, ô đỏ; không toast) | Chặn gửi |
| 2 | Cảnh báo (pop-up) | Tổng tiền thanh toán = 0 | Tiêu đề "Cảnh báo!": "Hóa đơn chưa có giá trị [Tổng tiền thanh toán]. Bạn có muốn tiếp tục lưu hóa đơn không?" · nút "Quay lại" / "Đồng ý" (chữ viết cứng trong giao diện, không qua i18n) | "Đồng ý" → gọi API; "Quay lại" → đóng pop-up |
| 3 | Thành công (toast) | Cập nhật thành công | "Cập nhật hóa đơn thành công" (không tiêu đề) | Đóng modal, tải lại danh sách |
| 4 | Lỗi (toast, BE 400) | `id` URL khác `id` trong dữ liệu gửi | "ID không hợp lệ" | Dừng |
| 5 | Lỗi (toast, BE 400) | Không tìm thấy hoá đơn cùng id/công ty | "Không tìm thấy hóa đon" (câu gốc lỗi chính tả "đon") | Dừng |
| 6 | Lỗi (toast, BE 500) | Dịch vụ hoá đơn cho biết hoá đơn đã tồn tại/phát hành | "Hóa đơn đã phát hành, không thể sửa thông tin" | Dừng |
| 7 | Lỗi (toast, BE 400) | Khách hàng không tồn tại/đã ngừng | "Không tìm thấy thông tin khách hàng" | Dừng |
| 8 | Lỗi (toast, BE 400) | Ngày hoá đơn > hiện tại | "Ngày hóa đơn không được lớn hơn ngày hiện tại" | Dừng |
| 9 | Lỗi (không hiện toast) | Tải chi tiết hoá đơn trước khi mở modal lỗi | (BE) "Không tìm thấy hóa đon" | Không mở modal |
| 10 | Lỗi (toast chung) | Lỗi mạng, quá nhiều yêu cầu, phiên hết hạn… | Xem FR-EI-08 | — |

#### B.4.6. FR-EI-06 – Gửi hoá đơn qua email

##### B.4.6.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Icon thao tác trên dòng | "Gửi" | Cần quyền `INVOICE_SEND_MAIL`; hiện khi kết quả CQT ∈ {−1, 1, −2} |
| 2 | Modal | "Gửi mail" | — |
| 3 | Trường | Ô nhập email, placeholder "Email" | Văn bản tự do, **không có gợi ý định dạng, không validate ở FE** |
| 4 | Nút | "Hủy bỏ", "Gửi" | "Gửi" bị khoá khi đang tải (loading toàn cục) |

##### B.4.6.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Gửi hoá đơn đã có kết quả CQT tới email khách hàng |
| Điều kiện kích hoạt | Có quyền gửi mail; hoá đơn có kết quả CQT ∈ {−1, 1, −2} |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm icon "Gửi" | Mở modal "Gửi mail" |
| 2 | Nhập email (nhiều email cách nhau bằng dấu phẩy), bấm "Gửi" | **Đóng modal ngay**, gọi API gửi mail với id, ikey, chuỗi email |
| 3 | — | BE kiểm tra email (BR-hoa-don-ei-06-002…004), gửi từng email qua EasyInvoice |
| 4 | — | Thành công: toast thành công |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Để trống email | Toast "Email không được để trống" | Modal đã đóng, người dùng phải mở lại |
| E2 | Email trùng/sai định dạng/quá 5 | Toast lỗi (bảng 4.6.4) | Như trên |
| E3 | Lỗi từ EasyInvoice | Toast lỗi (bảng 4.6.4) | Có thể đã gửi một phần email trước đó |

##### B.4.6.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-ei-06-001 | Modal đóng ngay khi bấm "Gửi", không chờ kết quả; lỗi chỉ báo bằng toast phía sau |
| BR-hoa-don-ei-06-002 | Chuỗi email tách theo dấu phẩy; mỗi email được cắt khoảng trắng đầu/cuối |
| BR-hoa-don-ei-06-003 | Không được trùng email (kiểm tra trước, ném lỗi ở email trùng đầu tiên); email sai định dạng → "EasyInvoice: Email không hợp lệ" |
| BR-hoa-don-ei-06-004 | Tối đa 5 email/lần; vượt 5 → "Số lượng mail tối đa" (câu thông báo thiếu con số) |
| BR-hoa-don-ei-06-005 | BE gửi **từng email một** lên EasyInvoice; nếu một email lỗi giữa chừng, các email trước đó đã gửi, không rollback |
| BR-hoa-don-ei-06-006 | BE tra hoá đơn theo id ở bảng hoá đơn EasyPOS (chỉ để kiểm tra tồn tại) trước khi gửi bằng ikey; id của dòng màn này thuộc bảng hoá đơn EasyInvoice → có thể báo "không tìm thấy hoá đơn" dù ikey đúng. **Cần Dev xác nhận** (Open questions #2) |
| BR-hoa-don-ei-06-007 | Các nhánh Mobifone/VTE của BE (kiểm tra email khác, câu lỗi "Email đăng nhập không hợp lệ" cho Mobifone) không áp dụng cho màn EI nhưng URL vẫn truy cập được |

##### B.4.6.4. Danh mục đầy đủ Toast/Popup — FR-EI-06

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Pop-up (modal nhập) | Bấm icon "Gửi" | Tiêu đề "Gửi mail"; ô "Email"; nút "Hủy bỏ"/"Gửi" | — |
| 2 | Thành công (toast) | Gửi thành công | "Gửi dữ liệu thành công" (không tiêu đề; = `message[0].message`) | — |
| 3 | Lỗi (toast, BE 400) | Email rỗng/thiếu | "Email không được để trống" | Không gửi |
| 4 | Lỗi (toast, BE 400) | Thiếu id hoá đơn trong request | "Không tìm thấy id đơn hàng" (câu gốc dùng chung với đơn hàng) | Không gửi |
| 5 | Lỗi (toast, BE 400) | Thiếu ikey | "Ikey hóa đơn không được bỏ trống" | Không gửi |
| 6 | Lỗi (toast, BE 400) | Email trùng nhau | "Không được nhập trùng email" | Không gửi |
| 7 | Lỗi (toast, BE 500) | Email sai định dạng | "EasyInvoice: Email không hợp lệ" | Không gửi |
| 8 | Lỗi (toast, BE 400) | Hơn 5 email | "Số lượng mail tối đa" | Không gửi |
| 9 | Lỗi (toast, BE 500) | Không tìm thấy hoá đơn theo id ở bảng hoá đơn EasyPOS | "EasyInvoice: null" — câu gốc "Không tìm thấy hóa đơn" viết cứng **[ASSUMPTION]** | Không gửi |
| 10 | Lỗi (toast, BE 500) | Chưa cấu hình/URL EasyInvoice sai | "EasyInvoice: null" — câu gốc "URL đang bỏ trống" / "URL không hợp lệ" **[ASSUMPTION]** | Không gửi |
| 11 | Lỗi (toast, BE) | Thiếu tài khoản/mật khẩu EasyInvoice | "Lỗi hệ thống" — câu gốc "Tài khoản không hợp lệ" / "Mật khẩu đang bỏ trống" **[ASSUMPTION]** | Không gửi |
| 12 | Lỗi (toast, BE 500) | Gửi đến EasyInvoice thất bại | "EasyInvoice: null" — câu gốc "Gửi mail đến hệ thống hóa đơn thất bại" **[ASSUMPTION]** | Có thể đã gửi một phần |
| 13 | Lỗi (toast, BE 500) | EasyInvoice trả trạng thái khác 200 / thân rỗng | "EasyInvoice: null" — câu gốc "Trạng thái trả về không thành công" / "Kết quả trả về đang bỏ trống" **[ASSUMPTION]** | Như trên |
| 14 | Lỗi (toast, BE 500) | EasyInvoice báo lỗi phía máy trạm/hệ thống | "EasyInvoice: null" — câu gốc "Lỗi từ máy trạm" / "Lỗi hệ thống" **[ASSUMPTION]** | Như trên |
| 15 | Lỗi (toast chung) | Lỗi mạng, quá nhiều yêu cầu, phiên hết hạn… | Xem FR-EI-08 | — |

> Dòng 4, 5 chỉ phát sinh nếu FE gửi thiếu `invoiceId`/`ikey`; từ màn này gần như không xảy ra.

#### B.4.7. FR-EI-07 – Lấy dữ liệu hoá đơn từ EasyInvoice

##### B.4.7.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Nút mở modal | "Lấy dữ liệu hóa đơn" | Ở đầu trang; không gắn quyền riêng |
| 2 | Modal (cỡ lớn, không đóng khi bấm ra ngoài) | Tiêu đề "Lấy dữ liệu hóa đơn" | Nút đóng "X" |
| 3 | Bộ lọc | "Từ ngày" – "Đến ngày" | Mặc định hôm nay −7 → hôm nay; tối thiểu 4 năm trước |
| 4 | Bộ lọc | "Mẫu số hóa đơn" `(*)` | Danh sách mẫu số của công ty trên EasyInvoice; tự chọn mẫu số đầu tiên |
| 5 | Bộ lọc | "Trạng thái": "Tất cả" · "Hóa đơn có chữ ký số" · "Hóa đơn bị thay thế" · "Hóa đơn bị điều chỉnh" · "Hóa đơn bị hủy" | Mặc định "Tất cả" |
| 6 | Bộ lọc | "Kết quả trả về": "Tất cả" · "Hợp lệ" · "Không hợp lệ" · "Đang kiểm tra" | Mặc định "Tất cả" |
| 7 | Nút | "Đặt lại", "Tìm kiếm", "Đồng bộ" | "Đồng bộ" khoá khi chưa chọn dòng nào |
| 8 | Bảng kết quả | Ô chọn · STT · Mẫu số · Số hóa đơn · Ngày hoá đơn · Tên khách hàng · Tổng tiền · Trạng thái · Kết quả CQT · Thao tác | Dòng đã có trên EasyPOS: mờ, không có ô chọn, icon "Đã đồng bộ dữ liệu"; dòng chưa có: icon "Đồng bộ dữ liệu" |
| 9 | Dòng rỗng | "Không có dữ liệu" | — |
| 10 | Chân modal | Phân trang (kích thước 50/trang) | — |

##### B.4.7.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Kéo hoá đơn đã lập trên EasyInvoice về EasyPOS để xem và xử lý |
| Điều kiện kích hoạt | Bấm "Lấy dữ liệu hóa đơn" trên màn |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Mở modal | Đặt khoảng ngày/trạng thái mặc định; tải danh sách mẫu số của công ty |
| 2 | — | Nếu có mẫu số: chọn mẫu số đầu tiên và **tự tìm kiếm**; nếu không có: để trống mẫu số, không tìm |
| 3 | Bấm "Tìm kiếm" | Kiểm tra có mẫu số (BR-hoa-don-ei-07-001); gọi BE lấy dữ liệu từ EasyInvoice theo trang; BE đánh dấu dòng đã tồn tại trên EasyPOS (theo ikey, ở cả bảng hoá đơn EasyPOS và EasyInvoice) |
| 4 | Tích chọn dòng (hoặc ô chọn cả trang), bấm "Đồng bộ" — hoặc bấm icon "Đồng bộ dữ liệu" trên từng dòng | Gọi BE lưu dữ liệu |
| 5 | — | BE kiểm tra tham số rồi trả ngay "đã nhận yêu cầu", xử lý lưu ở nền |
| 6 | — | FE hiện toast thành công, đóng modal, tải lại danh sách ngoài |

**Alternative flow**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Bấm "Đặt lại" | Về khoảng ngày/trạng thái mặc định, tải lại mẫu số và tự tìm |
| A2 | Đổi trang | Tải trang tương ứng (50 hoá đơn/trang) |
| A3 | Đóng modal bằng "X" | Đóng và **luôn** tải lại danh sách ngoài (kể cả khi chưa đồng bộ gì) |
| A4 | Tích ô chọn ở tiêu đề bảng | Chế độ "chọn tất cả": BE tự lấy toàn bộ các trang theo bộ lọc hiện tại (trừ các dòng bị bỏ chọn) rồi lưu |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Chưa có mẫu số mà bấm "Tìm kiếm" | Toast lỗi "Mẫu số ký hiệu không được bỏ trống" | Dừng |
| E2 | Không tải được danh sách mẫu số | Không toast (GET) | Ô mẫu số trống, không tự tìm |
| E3 | Công ty chưa khai đủ cấu hình EasyInvoice (URL, tài khoản, mật khẩu) | Toast "Thông tin cấu hình EasyInvoice không hợp lệ" | Dừng |
| E4 | EasyInvoice trả lỗi HTTP khi tìm | Toast "Lỗi" (nội dung lỗi gốc của EasyInvoice không được hiển thị) | Dừng |
| E5 | Lỗi từng hoá đơn khi lưu nền (không có dòng hàng, dữ liệu sai…) | **Không có thông báo** (bị ghi log, bỏ qua) | Hoá đơn lỗi không được lưu |

##### B.4.7.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-ei-07-001 | Mẫu số hoá đơn là bắt buộc để tìm kiếm |
| BR-hoa-don-ei-07-002 | Bộ lọc "Trạng thái" = "Tất cả" gửi lên danh sách trạng thái {1, 3, 4, 5}; chọn cụ thể gửi đúng một trạng thái. "Kết quả trả về" = "Tất cả" gửi trống |
| BR-hoa-don-ei-07-003 | Hoá đơn đã tồn tại trên EasyPOS (trùng ikey trong bảng hoá đơn EasyPOS hoặc EasyInvoice) bị đánh dấu "đã đồng bộ", không chọn được, và BE bỏ qua khi lưu |
| BR-hoa-don-ei-07-004 | Lưu dữ liệu là **bất đồng bộ**: BE trả "Gửi yêu cầu đồng bộ thành công" ngay sau khi kiểm tra tham số (không đợi lưu xong); kết quả từng hoá đơn không trả về người dùng |
| BR-hoa-don-ei-07-005 | Chế độ "chọn tất cả": BE bắt buộc có bộ lọc gốc và tổng số trang ≥ 1 (nếu không: "Request lấy danh sách trống" / "Tổng số trang không hợp lệ"); chế độ chọn từng dòng: bắt buộc danh sách không rỗng ("Danh sách dữ liệu đồng bộ trống") |
| BR-hoa-don-ei-07-006 | Mỗi hoá đơn phải có ít nhất một dòng hàng, thiếu → bị bỏ qua (nội bộ: "Danh sách sản phẩm rỗng", không hiển thị) |
| BR-hoa-don-ei-07-007 | `comId` gửi lên phải là công ty của tài khoản đăng nhập hoặc chi nhánh trực thuộc; sai → "Công ty không tồn tại" (kèm pop-up đăng xuất, xem FR-EI-08) |
| BR-hoa-don-ei-07-008 | Thông tin kết nối EasyInvoice (URL, tài khoản, mật khẩu) lấy từ cấu hình công ty; thiếu bất kỳ mục nào → "Thông tin cấu hình EasyInvoice không hợp lệ" |
| BR-hoa-don-ei-07-009 | Khung "Kết quả xử lý" (Số hoá đơn được xử lý / đồng bộ thành công / không thành công / Ghi chú) có trong code nhưng **không bao giờ hiển thị** vì không có luồng nào chuyển sang chế độ này (mã chết) |
| BR-hoa-don-ei-07-010 | Không có quyền kiểm tra ở BE cho 2 API tìm/lưu dữ liệu đồng bộ (không gắn `@CheckAuthorize`) |

##### B.4.7.4. Danh mục đầy đủ Toast/Popup — FR-EI-07

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Pop-up (modal) | Bấm "Lấy dữ liệu hóa đơn" | Tiêu đề "Lấy dữ liệu hóa đơn" | Mở modal |
| 2 | Lỗi (toast) | Bấm "Tìm kiếm" khi chưa có mẫu số | "Mẫu số ký hiệu không được bỏ trống" (không tiêu đề) | Dừng |
| 3 | Thông tin (dòng bảng) | Kết quả tìm rỗng | "Không có dữ liệu" | — |
| 4 | Tooltip | Rê chuột icon chưa đồng bộ | "Đồng bộ dữ liệu" | — |
| 5 | Tooltip | Rê chuột icon đã đồng bộ | "Đã đồng bộ dữ liệu" | — |
| 6 | Thành công (toast) | BE nhận yêu cầu đồng bộ | "Gửi yêu cầu đồng bộ thành công" (không tiêu đề; lấy `message[0].message`) | Đóng modal, tải lại danh sách ngoài |
| 7 | Thành công (không hiện) | Tìm dữ liệu từ EasyInvoice thành công | (BE) "Lấy dữ liệu thành công" — FE không hiển thị | — |
| 8 | Lỗi (toast, BE 400) | Thiếu URL/tài khoản/mật khẩu EasyInvoice | "Thông tin cấu hình EasyInvoice không hợp lệ" | Dừng |
| 9 | Lỗi (toast, BE 500) | EasyInvoice trả lỗi HTTP khi tìm | "Lỗi" (mã ERROR; nội dung lỗi gốc của EasyInvoice bị bỏ — **[ASSUMPTION]** suy ra từ code) | Dừng |
| 10 | Lỗi (toast, BE) | Không kết nối được EasyInvoice (hết thời gian chờ…) | "Lỗi hệ thống" (HTTP 417) **[ASSUMPTION]** | Dừng |
| 11 | Lỗi (toast, BE 400) | Chọn tất cả nhưng thiếu bộ lọc gốc | "Request lấy danh sách trống" | Dừng (gần như không xảy ra từ UI) |
| 12 | Lỗi (toast, BE 400) | Chọn tất cả nhưng tổng số trang < 1 | "Tổng số trang không hợp lệ" | Dừng (gần như không xảy ra từ UI) |
| 13 | Lỗi (toast, BE 400) | Chọn từng dòng nhưng danh sách rỗng | "Danh sách dữ liệu đồng bộ trống" | Dừng (nút "Đồng bộ" đã khoá nên gần như không xảy ra) |
| 14 | Lỗi (toast, BE 400) | Thiếu `comId` | "Id công ty không được bỏ trống" | Dừng (gần như không xảy ra) |
| 15 | Lỗi (pop-up chung, BE 500) | `comId` không thuộc công ty/chi nhánh của người dùng | Pop-up "Đăng nhập thất bại": "Công ty không tồn tại, vui lòng kiểm tra lại tài khoản đăng nhập" (mã `COMPANY_NOT_EXISTS_CODE`, FR-EI-08) | Đăng xuất |
| 16 | Lỗi (không hiện) | Hoá đơn không có dòng hàng khi lưu nền | "Danh sách sản phẩm rỗng" | Hoá đơn bị bỏ qua, không báo |
| 17 | Lỗi (không hiện) | Lỗi khi lưu nền (toàn bộ) | Chỉ ghi log phía BE | Không báo; không có nội dung hiển thị |
| 18 | Lỗi (không hiện toast) | Không tải được danh sách mẫu số | Không có | Ô mẫu số trống |
| 19 | Chữ chết (không hiển thị) | — | "Số hoá đơn được xử lý:" · "Số hoá đơn đã đồng bộ thành công:" · "Số hoá đơn đã đồng bộ không thành công:" · "Ghi chú" | Không có luồng hiển thị (mã chết) |
| 20 | Lỗi (toast chung) | Mạng, 429, phiên hết hạn… | Xem FR-EI-08 | — |

#### B.4.8. FR-EI-08 – Toast/Pop-up dùng chung (interceptor)

##### B.4.8.1. Màn hình chức năng

Các thông báo toàn cục xuất hiện trên mọi màn, bao gồm màn Hoá đơn EasyInvoice và các modal của màn.

##### B.4.8.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Hiển thị lỗi chung của API không do màn tự xử lý |
| Điều kiện kích hoạt | Request không phải GET và không gắn cờ bỏ qua toast lỗi (riêng pop-up phiên/tài khoản áp dụng cho mọi phương thức khi là lỗi HTTP) |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Phản hồi 200 nhưng `status=false` | Toast "Thông báo" + `message[0].message` (hoặc `data.error`) | Giữ nguyên màn |
| E2 | HTTP lỗi có `message` | Toast "Thông báo" + `message[0].message`; thiếu thì hiện mã lỗi thô | Như trên |
| E3 | Mất mạng với POST/PUT/DELETE/PATCH | Toast "Thông báo": "Mất kết nối internet, vui lòng kiểm tra lại đường truyền và thử lại sau." | Dừng |
| E4 | HTTP 429 | Toast "Thông báo": "Bạn đang thực hiện quá nhiều yêu cầu trong thời gian ngắn. Vui lòng thử lại sau." (chỉ 1 toast tại một thời điểm) | Dừng |
| E5 | Phiên hết hạn (`TOKEN_EXPIRED`/`UNAUTHORIZED_TOKEN`) | Pop-up "Đăng nhập thất bại": "Phiên đăng nhập của quý khách đã hết hạn. Quý khách vui lòng đăng nhập lại để tiếp tục sử dụng phần mềm." — nút "Đồng ý" | Đăng xuất, về màn đăng nhập |
| E6 | Hết hạn dùng thử (`TRIAL_EXPIRED`) | Pop-up "Tài khoản hết hạn": "Thời hạn dùng thử của phần mềm ĐÃ HẾT HẠN. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." | Đăng xuất khi bấm "Đồng ý" |
| E7 | Tài khoản khoá/hết hạn (`ACCOUNT_EXPIRED`) | Pop-up "Tài khoản hết hạn": "Tài khoản của bạn đã bị khóa hoặc hết hạn phần mềm. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." | Như trên |
| E8 | Chưa thanh toán phí (`LOCKED_UNPAID_USER`/`PACKAGE_UNPAID_USER`/`OWNER_PACKAGE_NOT_FOUND`) | Pop-up "Đăng nhập thất bại": "Tài khoản của bạn đã bị khóa do chưa thanh toán phí phần mềm. Để tiếp tục sử dụng, vui lòng liên hệ 190056565 để được hỗ trợ thanh toán. Xin cảm ơn!" | Như trên |
| E9 | Công ty/tài khoản không tồn tại (`CURRENT_COMPANY_NOT_EXISTS_CODE`/`CURRENT_COMPANY_NOT_EXISTS`/`COMPANY_NOT_EXISTS_CODE`/`USER_NOT_FOUND`/`EMPLOYEE_DEACTIVATED_AT_COMPANY`) | Pop-up "Đăng nhập thất bại": "Công ty không tồn tại, vui lòng kiểm tra lại tài khoản đăng nhập" | Như trên |
| E10 | Đăng nhập lần đầu chưa chọn loại hình kinh doanh (`FIRST_TIME_LOGIN`) | Mở pop-up chọn loại hình kinh doanh (màn riêng, không thuộc tài liệu này) | — |
| E11 | Lỗi `CANCEL_BILL_CHECK_INVOICE_UNAUTHORIZED` | Toast (HTML, 10 giây, có nút đóng) "Thông tin tài khoản kết nối hóa đơn không hợp lệ. Vui lòng cập nhật để tiếp tục hủy đơn hàng. Tại đây" (liên kết sang Cấu hình hoá đơn) | — |
| E12 | Lỗi `VERSION_TRACKING_IS_EXIST` | Không hiện toast | Bỏ qua |
| E13 | Lỗi `PAYMENT_SOURCE_HAS_TRANSACTION` | Không có toast chung (để màn tự xử lý) | — |
| E14 | Lỗi body dạng Blob (request tải file) | Đọc JSON trong Blob rồi hiện toast "Thông báo" + `message`/`code` | Dừng |

##### B.4.8.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-ei-08-001 | GET lỗi không hiện toast; mọi toast lỗi chung có tiêu đề "Thông báo" |
| BR-hoa-don-ei-08-002 | Mã lỗi chưa có bản dịch hiện nguyên mã thô. Trong các mã interceptor xử lý riêng, **không có bản dịch BE** (mã thô nếu bị hiện): `UNAUTHORIZED_TOKEN`, `LOCKED_UNPAID_USER`, `CURRENT_COMPANY_NOT_EXISTS_CODE`, `VERSION_TRACKING_IS_EXIST` (đã được xử lý riêng bằng pop-up/bỏ qua nên người dùng không thấy mã thô) |
| BR-hoa-don-ei-08-003 | Khi pop-up phiên/tài khoản hiện ra, các toast đang mở bị xoá và toast mới bị chặn cho tới khi đóng pop-up; nút "Hủy bỏ" ẩn; đóng bằng "X" không tự đăng xuất |
| BR-hoa-don-ei-08-004 | Số điện thoại hỗ trợ trong pop-up chưa thanh toán (FE: 190056565) khác bản dịch BE (1900565653 hoặc 19003369) — xem Open questions #15 |

##### B.4.8.4. Danh mục đầy đủ Toast/Popup — FR-EI-08

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi (toast) | `status=false` ở HTTP 200 / HTTP lỗi (không phải GET) | Tiêu đề "Thông báo": `message[0].message` hoặc mã thô | — |
| 2 | Lỗi (toast) | Mất mạng | "Mất kết nối internet, vui lòng kiểm tra lại đường truyền và thử lại sau." | — |
| 3 | Lỗi (toast) | HTTP 429 | "Bạn đang thực hiện quá nhiều yêu cầu trong thời gian ngắn. Vui lòng thử lại sau." | Chỉ 1 toast cùng lúc |
| 4 | Lỗi (pop-up) | Token hết hạn | Tiêu đề "Đăng nhập thất bại": "Phiên đăng nhập của quý khách đã hết hạn. Quý khách vui lòng đăng nhập lại để tiếp tục sử dụng phần mềm." · nút "Đồng ý" | Đăng xuất, về `/login` |
| 5 | Lỗi (pop-up) | Hết hạn dùng thử | Tiêu đề "Tài khoản hết hạn": "Thời hạn dùng thử của phần mềm ĐÃ HẾT HẠN. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." · nút "Đồng ý" | Đăng xuất |
| 6 | Lỗi (pop-up) | Tài khoản khoá/hết hạn | Tiêu đề "Tài khoản hết hạn": "Tài khoản của bạn đã bị khóa hoặc hết hạn phần mềm. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." · nút "Đồng ý" | Đăng xuất |
| 7 | Lỗi (pop-up) | Chưa thanh toán phí / không có gói | Tiêu đề "Đăng nhập thất bại": "Tài khoản của bạn đã bị khóa do chưa thanh toán phí phần mềm. Để tiếp tục sử dụng, vui lòng liên hệ 190056565 để được hỗ trợ thanh toán. Xin cảm ơn!" · nút "Đồng ý" | Đăng xuất |
| 8 | Lỗi (pop-up) | Công ty/tài khoản/nhân viên không tồn tại | Tiêu đề "Đăng nhập thất bại": "Công ty không tồn tại, vui lòng kiểm tra lại tài khoản đăng nhập" · nút "Đồng ý" | Đăng xuất |
| 9 | Lỗi (toast HTML) | `CANCEL_BILL_CHECK_INVOICE_UNAUTHORIZED` | "Thông tin tài khoản kết nối hóa đơn không hợp lệ. Vui lòng cập nhật để tiếp tục hủy đơn hàng. Tại đây" (tiêu đề "Thông báo", có liên kết) | Liên kết sang Cấu hình hoá đơn |
| 10 | Thông báo (BE, mã chưa dịch ở FE) | `status=false` kèm câu BE | Mã thô nếu BE chưa dịch — các mã của màn này đều đã có bản dịch (xem bảng từng FR) | — |

### B.5. Luồng ảnh hưởng

Chưa có tài liệu Phân tích ảnh hưởng (impact). Quan sát sơ bộ (từ code):

- **Lấy dữ liệu từ EasyInvoice (FR-EI-07)** → ghi mới vào **bảng hoá đơn EasyInvoice** (nguồn của màn này), chạy nền sau khi trả yêu cầu thành công; bỏ qua hoá đơn đã tồn tại (trùng ikey) ở cả bảng hoá đơn EasyPOS lẫn EasyInvoice → không tạo trùng giữa hai nguồn.
- **Danh sách / chi tiết** → có thể sinh **tác vụ kiểm tra hoá đơn** chạy nền (khi mở chi tiết hoá đơn có mã CQT trống/sai định dạng; danh sách cũng khởi động kiểm tra nền cho các hoá đơn đang hiển thị) → ảnh hưởng **kết quả CQT / mã CQT** của hoá đơn **[ASSUMPTION]** (chưa đọc tác vụ nền).
- **Phát hành / Sửa / Gửi mail (FR-EI-04/05/06)** → thao tác theo id trên **bảng hoá đơn EasyPOS** → có khả năng ảnh hưởng nhầm hoá đơn EasyPOS (màn `/invoice`) trùng id (Open questions #2); phát hành tạo **task log** rồi đẩy hàng đợi tới **nhà cung cấp hoá đơn** và **cơ quan thuế**.
- **Gửi mail** → gọi **API gửi mail của EasyInvoice** từng email.
- **Xem PDF** → gọi **API getInvoicePdf của EasyInvoice** (hoặc NGP/VTE/MOBI nếu công ty dùng dịch vụ đó).

### B.6. Ghi chú kỹ thuật & Open questions (cần PO/Dev/Test xác nhận)

| # | Nội dung | Mức |
| :---- | :---- | :---- |
| 1 | Đường dẫn thực tế của màn là `/easy-pos/invoice/invoice-ei`; **quyền vào màn là `1803` (Cấu hình hoá đơn điện tử – xem)**, không phải quyền xem hoá đơn `0802`. Người chỉ có `0802` không thấy mục menu này; người chỉ có `1803` thấy màn nhưng icon Phát hành/Sửa/Gửi cần thêm 0801/0803/0804. Không đủ quyền khi vào URL → về trang chủ, không có thông báo | Cần xác nhận |
| 2 | **Lệch bảng dữ liệu (mức cao):** danh sách, chi tiết, PDF dùng **bảng hoá đơn EasyInvoice** (viewType = 0), nhưng **Phát hành, Sửa (tải + lưu) và Gửi mail gọi API theo bảng hoá đơn EasyPOS** bằng cùng id. Hậu quả có thể: không tìm thấy hoá đơn; hoặc thao tác nhầm hoá đơn EasyPOS cùng id trong cùng công ty. Hoá đơn đồng bộ từ EI thường đã có kết quả CQT (nên icon ẩn), nhưng hoá đơn có kết quả CQT trống/0 vẫn hiện icon Phát hành/Sửa. Chưa chạy thực tế — **[ASSUMPTION]** | Rủi ro cao — cần Dev xác nhận |
| 3 | Phát hành 1 hoá đơn: FE không kiểm tra cấu hình/readiness/mẫu số (khác màn `/invoice`); BE trả `status=true` kể cả khi hoá đơn bị loại (mẫu số trống/khác năm, kết quả CQT ≠ 0, hoặc không tìm thấy id) nên toast "Gửi dữ liệu thành công" hiện sai | Rủi ro / UX |
| 4 | Toast "Gửi dữ liệu thành công" hiện **mỗi lần mở PDF** (câu không đúng ngữ cảnh) | UX |
| 5 | Xem PDF lỗi: là GET nên không có toast tự động; hàm xử lý lỗi của màn đọc `error.error.message[0]` trong khi interceptor đã trả thẳng `message[0]` → dự kiến phát sinh lỗi JavaScript trong console, người dùng bấm "Xem hóa đơn" mà không thấy gì **[ASSUMPTION]** | Cần Test |
| 6 | Tải chi tiết (modal) và tải khi bấm "Sửa" lỗi → không có thông báo; modal chi tiết vẫn mở với toàn "--" | UX |
| 7 | Lỗi nhập ngày ngoài giới hạn (BE) không có thông báo ở FE: người dùng chọn >12 tháng thì danh sách giữ nguyên dữ liệu cũ mà không biết lý do; FE cũng không chặn trước | UX |
| 8 | Các câu lỗi tích hợp viết cứng bằng chữ ("Không tìm thấy hóa đơn", "Ikey không được bỏ trống", "URL đang bỏ trống", "URL không hợp lệ", "Không thể xem do kết nối đến hệ thống hóa đơn thất bại", "Gửi mail đến hệ thống hóa đơn thất bại", "Trạng thái trả về không thành công", "Kết quả trả về đang bỏ trống", "Lỗi từ máy trạm", "Lỗi hệ thống") được BE đưa qua bước tra bản dịch theo mã; tra không ra → dự kiến hiện **"EasyInvoice: null"** (cấu hình bản dịch không bật "dùng mã làm nội dung mặc định"). Cần Test xác nhận trên môi trường chạy thật | Cần Test |
| 9 | Một số ngoại lệ chung ("Tài khoản không hợp lệ", "Mật khẩu đang bỏ trống", "Trạng thái trả về không thành công" ở nhánh xem PDF) không có bản dịch và bị BE đổi thành "Lỗi hệ thống" (HTTP 417) | UX |
| 10 | Nút "Lấy dữ liệu hóa đơn" **không gắn quyền**; BE: các API của màn (`publish`, `view-pdf`, `send-mail`, `get-with-paging`, `by-id`, `modify`, `sync/get-data`, `sync/save-data`) đều **không có** `@CheckAuthorize` (đã bị comment hoặc chưa gắn) → quyền chỉ do FE ẩn icon (và route). Người gọi trực tiếp API vẫn thao tác được | Rủi ro bảo mật |
| 11 | Đồng bộ chạy nền: BE trả "Gửi yêu cầu đồng bộ thành công" ngay, FE đóng modal và tải lại danh sách tức thì → danh sách có thể chưa thấy hoá đơn mới; không có thông báo hoàn tất, không có thông báo lỗi từng hoá đơn (thiếu dòng hàng…); khung "Kết quả xử lý" (số xử lý/thành công/không thành công/ghi chú) là mã chết | Cần xác nhận |
| 12 | Modal Lấy dữ liệu: ô chọn ở tiêu đề bảng gửi chế độ "chọn tất cả theo bộ lọc" (BE lấy tất cả các trang), kể cả khi người dùng chỉ định chọn các dòng của trang hiện tại; BE bắt đầu lấy từ trang hiện tại và lặp theo tổng số trang → khi đang ở trang > 1 có thể lấy thừa/thiếu trang. Chưa chạy — **[ASSUMPTION]**, cần Test | Cần Test |
| 13 | Khi EasyInvoice trả lỗi HTTP lúc tìm, người dùng chỉ thấy "Lỗi" (nội dung gốc EasyInvoice bị bỏ) | UX |
| 14 | Mã không có đường vào trên màn (đang là mã chết): (a) mở modal Chi tiết cũ của màn `/invoice` (`invoice-detail`); (b) cấu hình danh sách `toggleSettingListModal`; (c) thanh chọn nhiều + nút Xuất Excel (đã comment trong HTML); (d) modal xóa/phát hành khai báo `@ViewChild` nhưng không có template. Không có chức năng Xóa hoá đơn trên màn này | Cần xác nhận |
| 15 | Số hỗ trợ khi tài khoản chưa thanh toán: FE "190056565" khác BE "1900565653 hoặc 19003369" (có thể FE thiếu một chữ số) | UX |
| 16 | Nội dung nhãn và placeholder lệch: placeholder ô tìm kiếm "Mã chứng từ, phân loại, KH" nhưng chỉ tìm theo tên khách hàng; cấu hình cột gọi là "Ký hiệu hóa đơn" nhưng tiêu đề cột là "Mẫu số hóa đơn"; "Bỏ lọc" không xoá từ khoá tìm kiếm; "Bỏ lọc" đặt ngày mặc định −7 ngày kể cả cửa hàng loại hình 4 | UX |
| 17 | Cột "Loại hóa đơn" mặc định bật nhưng hiển thị giá trị số thô (không có nhãn dịch); cột "Mã đơn hàng" mặc định bật nhưng hoá đơn đồng bộ từ EI thường không gắn đơn hàng (cột trống) **[ASSUMPTION]**; cột "Số hóa đơn" mặc định **ẩn** dù là khoá tra cứu chính | UX |
| 18 | Câu BE "Không tìm thấy hóa đon" (lỗi chính tả "đon"), "Số lượng mail tối đa" (thiếu số 5), "Email đăng nhập không hợp lệ" (nhánh Mobifone, sai ngữ cảnh) | UX |
| 19 | Modal "Gửi mail": đóng ngay khi bấm "Gửi" (lỗi chỉ báo qua toast sau đó, mất nội dung đã nhập); không có gợi ý "ngăn cách bằng dấu phẩy, tối đa 5 email"; không validate ở FE | UX |
| 20 | Modal Sửa: pop-up cảnh báo tổng tiền = 0 viết cứng chữ trong HTML (không i18n); nhãn "Phương thức thanh toán" và "Phương thức thanh toán khác" cũng viết cứng; khi danh sách khách hàng rỗng và hoá đơn chưa có khách hàng, đoạn tự chọn khách hàng đầu tiên đọc phần tử `[0]` của danh sách rỗng (lỗi JavaScript) **[ASSUMPTION]** | UX / Cần Test |
| 21 | Nhân viên không có quyền quản lý hoá đơn chỉ thấy hoá đơn do mình đồng bộ → hoá đơn đồng bộ bởi người khác (hoặc bởi chủ) không hiện cho nhân viên đó | Cần xác nhận |
| 22 | Mở chi tiết/danh sách có tác dụng phụ tạo tác vụ kiểm tra hoá đơn chạy nền; chưa đọc nội dung tác vụ nền (nằm ngoài repo) | Giới hạn nguồn |
| 23 | Nội dung lỗi phát hành (`errorPublish`), thông báo của EasyInvoice/NGP/VTE/MOBI khi gọi PDF/gửi mail, và thông báo của dịch vụ hoá đơn chạy nền **chưa liệt kê hết** (nằm ngoài `easypos-backend`) | Giới hạn nguồn |
| 24 | Bản dịch thông báo BE lấy từ `easypos-libs-v0` (không phải git repo, không rõ nhánh/commit) | Giới hạn nguồn |
| 25 | Danh sách dùng chung mảng thao tác cho mọi dòng (đổi trạng thái hiển thị từng dòng bằng cách ghi đè); chưa chắc hiển thị đúng khi dữ liệu đổi mà không tạo lại dòng — **[ASSUMPTION]**, cần Test | Cần Test |


---

## PHẦN C — Nghiệp vụ màn Hoá đơn sàn TMĐT — Danh sách, Sửa, Xuất từ đơn sàn, Thông báo sai sót, Cấu hình phát hành


### Tài liệu liên quan

| Tên tài liệu | Nguồn/Link |
| :---- | :---- |
| Danh sách hoá đơn sàn (route `ecommerce/e-commerce-invoice`) + modal xem chi tiết | FE: `src/main/webapp/app/pages/invoice/invoice-ecommerce/invoice-ecommerce.component.{ts,html}`, `pages/invoice/invoice-ecommerce/invoice-ecommerce-model-view/*` |
| Sửa / xem chi tiết hoá đơn sàn (route `ecommerce/e-commerce-invoice-detail`) | FE: `pages/invoice/invoice-ecommerce-detail/*`, `pages/invoice/model/invoice-ecommerce.model.ts` |
| Xuất hoá đơn từ đơn hàng sàn (route `ecommerce/e-commerce-orders-invoice`, modal mở từ màn Đơn hàng sàn / Đơn trả hàng sàn) | FE: `pages/e-commerce/orders-ecommerce-invoice/*`, `pages/e-commerce/orders-ecommerce-invoice/confirm-export-invoice/*`, `pages/e-commerce/orders-ecommerce/orders-ecommerce.component.ts` |
| Thông báo sai sót hoá đơn | FE: `pages/e-commerce/shared/notice-invoice-error/*`, `layouts/navbar/notification/notification.component.ts` |
| Cấu hình phát hành hoá đơn của gian hàng | FE: `pages/e-commerce/config-ecommerce/config-ecommerce-store/sections/invoice-release-section/*`, `pages/e-commerce/config-ecommerce/config-ecommerce-store/*`, `pages/e-commerce/config-ecommerce/config-ecommerce.component.ts` |
| Dịch vụ & hằng số dùng chung | FE: `pages/invoice/service/invoice.service.ts`, `constants/api.constants.ts`, `constants/modal.const.ts`, `shared/service/issue-invoice.service.ts`, `shared/service/chatbot.service.ts`, `shared/components/ai-error-toast/*` |
| Toast lỗi/thành công toàn cục | FE: `core/interceptor/response.interceptor.ts` |
| Nội dung thông báo tiếng Việt FE | FE: `src/main/webapp/i18n/vi/{activate,invoice,ecommecre,global,error,customer}.json` |
| API hoá đơn sàn (`/api/e-commerce/invoice/*`) | BE: `easypos-ecommerce/src/main/java/vn/softdreams/easypos/ecommerce/web/rest/InvoiceResource.java`, `service/impl/InvoiceServiceImpl.java`, `service/impl/ReportServiceImpl.java`, `repository/impl/InvoiceRepositoryCustomImpl.java` |
| Hằng số thông báo lỗi BE (tiếng Việt) | BE: `easypos-ecommerce/.../web/rest/errors/{ExceptionMessages,ExceptionConstants}.java`, `constants/ResultConstants.java`, `easypos-ecommerce/src/main/resources/i18n/messages_vi.properties` |
| Bản dịch mã lỗi BE (theo yêu cầu) | `easypos-libs-v0/easypos-model/src/main/resources/i18n_custom/messages_vi.properties`, `easypos-backend/src/main/resources/i18n/messages_vi.properties` — xem Open question 6.1 về việc module ecommerce không nạp các file này |

**Lưu ý về nguồn đầu vào và phạm vi:**
- "Hoá đơn sàn TMĐT" = hoá đơn của đơn hàng đồng bộ từ sàn thương mại điện tử (Shopee, Lazada, TikTok Shop…), lưu ở module `easypos-ecommerce`, **tách biệt** với màn Hoá đơn POS (`/invoice`, đã có SRS riêng `srs-man-hoa-don.md`).
- Chưa có Figma/wireframe — mục x.1 chỉ dựng khung từ code. [ASSUMPTION] Không có tài liệu Phân tích ảnh hưởng → mục 5 chỉ ghi quan sát sơ bộ.
- Tên class/method/số dòng code đã được lược khỏi nội dung; chỉ giữ điều kiện nghiệp vụ và câu thông báo hiển thị.
- FE chỉ được đọc qua ref `origin/deploy-realese` đã có sẵn trên máy (không `fetch`, không checkout; working tree FE đang ở nhánh khác và có thay đổi chưa commit). BE `easypos-backend` đọc trực tiếp ở nhánh `deploy-realese`; `easypos-ecommerce` là repo riêng, đọc ở HEAD hiện có.
- Nguyên văn toast lấy từ i18n FE (`vi/*.json`) hoặc chuỗi cố định trong code. Chuỗi **hard-code tiếng Việt trong code** (không qua i18n) được đánh dấu "(hard-code)". Lỗi BE: nội dung tiếng Việt lấy từ hằng số `_VI` của module ecommerce; mã không có bản dịch ghi "mã thô".
- Màn Đơn hàng sàn / Đơn trả hàng sàn chỉ được xét ở điểm đi vào (mở modal Xuất hoá đơn); không mô tả đầy đủ trong tài liệu này.

### C.1. Tổng Quan

#### C.1.1 Mục đích

Mô tả nghiệp vụ các màn **Hoá đơn sàn TMĐT** của EasyPOS: tra cứu, phát hành (một/hàng loạt), xoá hoá đơn chưa phát hành, sửa hoá đơn, xem PDF, gửi mail, xuất Excel; xuất hoá đơn từ đơn hàng sàn; gửi thông báo sai sót; cấu hình phát hành hoá đơn của gian hàng. Trọng tâm là liệt kê **đầy đủ mọi toast/pop-up cảnh báo, thông báo, báo lỗi** để phục vụ kiểm thử, đối chiếu khi người dùng phản ánh và nêu các điểm lệch/nghi vấn trong code.

#### C.1.2 Đối tượng sử dụng

| Role | Mô tả |
| :---- | :---- |
| Kế toán / Nhân viên bán hàng sàn | Tra cứu, sửa, xuất, phát hành, gửi mail, xuất Excel hoá đơn sàn. Nút Phát hành / Sửa / Gửi mail hiển thị theo quyền `INVOICE_RELEASE` / `INVOICE_UPDATE` / `INVOICE_SEND_MAIL` (chỉ ẩn ở FE, xem Open question 6.2) |
| Quản lý cửa hàng | Cấu hình phát hành hoá đơn cho gian hàng, xử lý cảnh báo cấu hình hoá đơn, gửi thông báo sai sót |
| CSKH / Test | Tra cứu nguyên văn toast và điều kiện phát sinh |

#### C.1.3 Phạm vi áp dụng

* Cửa hàng có liên kết gian hàng sàn TMĐT và kết nối dịch vụ hoá đơn điện tử (EI/EasyInvoice, VTE, MOBI…). Một số nhánh khác nhau theo nhà cung cấp (ghi rõ trong từng mục).
* Nền tảng: Web; có giao diện mobile (WebView/Flutter hoặc chiều rộng ≤ 576 px) cho danh sách, chi tiết (chỉ xem) và modal xuất hoá đơn.
* **Ngoài phạm vi**: màn Hoá đơn POS `/invoice`, luồng đồng bộ đơn hàng sàn, ghép cặp sản phẩm, màn Đơn hàng sàn (ngoài điểm mở modal), hạch toán/báo cáo.

#### C.1.4 Tổng quan luồng nghiệp vụ (Business process)

```mermaid
flowchart TD
    CFG[FR-ECOM-09 Cấu hình phát hành hoá đơn của gian hàng] --> ORD[Đơn hàng sàn]
    ORD -->|Nút Xuất hoá đơn trên đơn| EXP[FR-ECOM-07 Xuất hoá đơn từ đơn sàn]
    CFG -->|Tự động tạo hoá đơn theo cấu hình| INV
    EXP --> INV[Hoá đơn sàn chưa phát hành]
    INV --> LST[FR-ECOM-01 Danh sách hoá đơn sàn]
    LST --> DET[FR-ECOM-02 Xem chi tiết / PDF / Gửi mail]
    LST --> PUB[FR-ECOM-03 Phát hành 1 / hàng loạt]
    LST --> DEL[FR-ECOM-04 Xoá hoá đơn chưa phát hành]
    LST --> XLS[FR-ECOM-05 Xuất Excel]
    LST --> EDT[FR-ECOM-06 Sửa hoá đơn]
    PUB --> CQT[Hoá đơn hợp lệ / không hợp lệ tại CQT]
    CQT -->|Hoá đơn sai| ERR[FR-ECOM-08 Thông báo sai sót]
    ALL[FR-ECOM-10 Toast / pop-up dùng chung] -.-> LST
```

### C.2. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích |
| :---- | :---- | :---- | :---- |
| US-ECOM-01 | Kế toán | lọc hoá đơn sàn theo trạng thái, ngày, gian hàng, số hoá đơn, từ khoá | tìm nhanh hoá đơn cần xử lý |
| US-ECOM-02 | Kế toán | phát hành hoá đơn (một hoặc nhiều) và biết hoá đơn nào lỗi, vì sao | hoá đơn lên cơ quan thuế đúng hạn |
| US-ECOM-03 | Kế toán | sửa người mua, ngày, phương thức thanh toán, sản phẩm của hoá đơn chưa phát hành | sửa sai trước khi phát hành |
| US-ECOM-04 | Kế toán | xuất hoá đơn trực tiếp từ một đơn hàng sàn, kiểm tra lại thông tin trước khi xuất | tạo hoá đơn đúng dữ liệu đơn |
| US-ECOM-05 | Kế toán | xem PDF, gửi hoá đơn cho khách qua email | giao hoá đơn cho người mua |
| US-ECOM-06 | Quản lý | cấu hình tự động tạo / phát hành hoá đơn cho từng gian hàng | giảm thao tác thủ công |
| US-ECOM-07 | Quản lý | gửi thông báo sai sót cho hoá đơn đã phát hành | điều chỉnh hoá đơn sai với cơ quan thuế |
| US-ECOM-08 | Quản lý | được cảnh báo khi cấu hình hoá đơn lỗi | tránh bị khoá tính năng tạo đơn hàng |
| US-ECOM-09 | CSKH/Test | tra cứu nguyên văn toast và điều kiện phát sinh | xác định nhanh nguyên nhân |

### C.3. Danh sách các chức năng

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng | Độ ưu tiên |
| :---- | :---- | :---- | :---- | :---- | :---- |
| FR-ECOM-01 | Kế toán | Danh sách hoá đơn sàn | Tra cứu, lọc, chọn hoá đơn, banner cảnh báo | Tab trạng thái, khoảng ngày, gian hàng, số hoá đơn, từ khoá, chọn nhiều | P1 |
| FR-ECOM-02 | Kế toán | Danh sách hoá đơn sàn | Xem chi tiết, xem PDF, gửi mail | Modal chi tiết chỉ xem; mở PDF; gửi tối đa 5 email | P2 |
| FR-ECOM-03 | Kế toán | Danh sách hoá đơn sàn | Phát hành hoá đơn (1 và hàng loạt) | Kiểm tra ngày, xác nhận, ký token (nếu cấu hình), bảng kết quả xử lý | P1 |
| FR-ECOM-04 | Kế toán | Danh sách hoá đơn sàn | Xoá hoá đơn chưa phát hành | Xoá hoá đơn chưa có kết quả CQT (kèm xác nhận) | P2 |
| FR-ECOM-05 | Kế toán | Danh sách hoá đơn sàn | Xuất Excel | Xuất danh sách hoá đơn / chi tiết hoá đơn | P2 |
| FR-ECOM-06 | Kế toán | Sửa / chi tiết hoá đơn sàn | Sửa hoá đơn | Sửa người mua, thanh toán, sản phẩm, thuế; kiểm tra dữ liệu, xác nhận | P1 |
| FR-ECOM-07 | Kế toán | Modal Xuất hoá đơn (từ đơn sàn) | Xuất hoá đơn từ đơn hàng sàn | Rà soát dữ liệu đơn, xác nhận nguồn sản phẩm, tạo hoá đơn | P1 |
| FR-ECOM-08 | Quản lý | Modal Thông báo sai sót | Gửi thông báo sai sót hoá đơn | Chọn tỉnh/thành, ngày, lý do rồi gửi | P2 |
| FR-ECOM-09 | Quản lý | Cấu hình gian hàng — Cấu hình phát hành hoá đơn | Cấu hình phát hành hoá đơn của gian hàng | Tự động tạo hoá đơn, trạng thái đơn, loại hình phát hành, loại hoá đơn, thuế suất | P1 |
| FR-ECOM-10 | Hệ thống | Toàn cục | Toast/pop-up dùng chung | Cảnh báo cấu hình hoá đơn (readiness), toast tự động của interceptor, toast "Hỏi trợ lý AI" | P2 |

| Priority | Ý nghĩa |
| :---- | :---- |
| P1 | Bắt buộc, ảnh hưởng trực tiếp đến nghiệp vụ chính |
| P2 | Quan trọng nhưng có thể triển khai sau P1 |
| P3 | Có thể thực hiện ở phase sau |

### C.4. Chi tiết các chức năng

#### C.4.0. Quy ước hiển thị thông báo (áp dụng cho mọi FR)

| Cơ chế | Mô tả |
| :---- | :---- |
| Toast thành công / lỗi do màn tự gọi | Tiêu đề thường là "Thông báo" (`global.info.notify`) hoặc không tiêu đề; nội dung nguyên văn ghi ở bảng toast từng FR |
| Toast lỗi tự động của interceptor | Mọi request **không phải GET** hiện toast lỗi tiêu đề "Thông báo". HTTP 200 nhưng `status=false`: nội dung = `message[0].message`, hoặc `data.error`, hoặc `message`. HTTP lỗi: nội dung = `message[0].message`, nếu rỗng thì hiện mã lỗi thô (`message[0].code`). Lỗi từ request tải file (Excel) cũng được đọc ra và hiện toast |
| Request GET lỗi | **Không** hiện toast tự động (tải danh sách, chi tiết, banner, PDF lỗi → màn hình không báo, trừ khi màn tự hiện toast) |
| Toast "Hỏi trợ lý AI" (toast lỗi tuỳ biến) | Một số lỗi hiện toast thẻ đỏ có biểu tượng (!), nội dung lỗi làm tiêu đề, nút "Hỏi trợ lý AI" (mở chatbot kèm mã lỗi và dữ liệu phản hồi) và nút đóng; tự ẩn sau ~10 giây (rê chuột để giữ). Trong bảng ghi là "Toast AI" |
| Bản dịch lỗi BE (module ecommerce) | Lỗi nghiệp vụ trả HTTP 400 kèm `message[0].message` tiếng Việt (lấy từ hằng số `_VI` của module). Một số loại lỗi trả HTTP 404 (kèm `message` = chuỗi `_VI`) hoặc 417 (mã thô `EXCEPTION_ERROR`). Mã chưa có bản dịch hiện nguyên mã thô |
| Pop-up xác nhận | `ConfirmDialog` / `ConfirmExitDialog` (tiêu đề, nội dung, nút) hoặc modal riêng. Lưu ý: `ConfirmExitDialog` **luôn** hiện nút "Xác nhận" và "Hủy bỏ", bất kể chữ nút truyền vào |
| Chữ nút chuẩn | "Hủy bỏ" (`global.entity.action.cancel`), "Xác nhận" (`global.entity.action.confirm`), "Sửa" (`global.entity.action.edit`), "Thoát" (`global.button.cancel`) |

#### C.4.1. FR-ECOM-01 – Tra cứu, lọc, chọn hoá đơn, banner cảnh báo

##### C.4.1.1. Màn hình chức năng

Chưa có Figma/wireframe — khung dựng từ code. [ASSUMPTION]

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Tiêu đề | "Danh sách hóa đơn" | Kèm banner cảnh báo hoá đơn chưa phát hành/lỗi (thu gọn được) |
| 2 | Nút | "Xuất Excel" (dropdown: "Hóa đơn", "Chi tiết hoá đơn") | Mờ (không bấm được) khi danh sách rỗng — xem FR-ECOM-05 |
| 3 | Tab trạng thái | Tất cả · Hóa đơn chưa phát hành · Hóa đơn mới tạo lập · Hoá đơn chờ ký (chỉ khi dịch vụ hoá đơn = MOBI) · Hóa đơn đang kiểm tra · Hóa đơn hợp lệ · Hóa đơn không hợp lệ · Hóa đơn bị huỷ | Tab "bị huỷ" dùng trạng thái 5. Bản mobile không có tab chờ ký / đang kiểm tra / bị huỷ |
| 4 | Bộ lọc | Khoảng ngày | Mặc định hôm nay (businessType = 4: từ hôm qua đến hôm nay); tối đa 1 năm; không chọn quá ngày hiện tại |
| 5 | Bộ lọc | Ô từ khoá, placeholder "Tên KH, mã ĐH, mã CQT" | Tìm theo tên khách hàng, mã đơn hàng, mã cơ quan thuế |
| 6 | Bộ lọc (khung "Bộ lọc") | "Tìm kiếm gian hàng" (mặc định "Tất cả"), "Số hóa đơn" | Danh sách gian hàng loại trừ gian hàng ngừng hoạt động; nút "Bỏ lọc", "Lọc" |
| 7 | Bảng | Tên khách hàng · Mã đơn hàng (kèm biểu tượng/tên gian hàng) · Ngày hóa đơn · Mẫu số hóa đơn · Số hóa đơn · Mã cơ quan thuế · Tổng tiền · Trạng thái · Kết quả CQT · Thao tác | Cột thuế GTGT ẩn khi cấu hình loại hoá đơn = Hoá đơn bán hàng |
| 8 | Thanh chọn | Checkbox từng dòng / cả trang; nút "Phát hành" | Chỉ hiện ở tab Tất cả / Chưa phát hành / Mới tạo lập–chờ ký |
| 9 | Cột thao tác | Biểu tượng: cảnh báo, Phát hành, Sửa, Xoá (thùng rác), Xem PDF, Gửi mail | Hiện theo trạng thái (xem BR) |
| 10 | Dòng | Nhấn vào dòng | Mở modal "Chi tiết hoá đơn" (FR-ECOM-02). Lỗi phát hành (`errorPublish`) và lỗi CQT (`taxErrorMessage`) hiện chữ đỏ |
| 11 | Banner | "Cảnh báo hoá đơn chưa phát hành/lỗi" (thu gọn được) | Có liên kết "Hướng dẫn sửa lỗi" (mở ảnh hướng dẫn) và biểu tượng làm mới (giới hạn 3 giây/lần) |
| 12 | Phân trang | Phân trang / tổng số bản ghi | |

##### C.4.1.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục tiêu | Tra cứu và chọn hoá đơn sàn để xử lý tiếp |
| Actor | Kế toán |
| Điều kiện tiên quyết | Đăng nhập, cửa hàng có hoá đơn sàn |
| Hậu điều kiện | Danh sách hiển thị theo bộ lọc; khi mở trang hệ thống kiểm tra cấu hình hoá đơn (FR-ECOM-10) và đồng thời nền hệ thống tạo tác vụ kiểm tra trạng thái các hoá đơn trong trang |

**Main flow**

| Bước | Actor | Hành động | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1 | Kế toán | Mở màn Hoá đơn sàn | Kiểm tra readiness cấu hình hoá đơn (FR-ECOM-10); tải danh sách (theo ngày mặc định) và banner |
| 2 | Kế toán | Chọn tab / ngày / gian hàng / số hoá đơn / từ khoá rồi "Lọc" | Tải lại danh sách theo bộ lọc, sắp theo ngày hoá đơn giảm dần |
| 3 | Kế toán | Tích chọn dòng | Hiện thanh chọn với nút "Phát hành" |

**Alternative flow**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Mở màn kèm tham số mã đơn (đi từ màn Đơn hàng sàn khi đơn đã có hoá đơn) | Lọc theo mã đơn truyền vào và mở hoá đơn tương ứng [ASSUMPTION — chỉ đọc điểm điều hướng] |
| A2 | Nhấn vào banner cảnh báo | Chuyển tab "chưa phát hành", đặt khoảng ngày theo ngày có hoá đơn chưa phát hành/lỗi, tìm lại |
| A3 | Nhấn "Hướng dẫn sửa lỗi" | Mở modal ảnh hướng dẫn sửa lỗi |
| A4 | Mở từ thông báo hệ thống (loại "hoá đơn lỗi" / "hoá đơn chưa phát hành") | Mở màn với tab "không hợp lệ" / "chưa phát hành" / "mới tạo lập" tuỳ nội dung thông báo |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Tải danh sách / banner lỗi (GET) | Không hiện toast | Màn hình giữ dữ liệu cũ (Open question 6.2 mục banner) |
| E2 | Danh sách rỗng | Dòng bảng "Không tìm thấy dữ liệu" [ASSUMPTION: dùng chung chuỗi bảng trống] | Nút Xuất Excel mờ |

##### C.4.1.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hdsan-01-001 | Tab → bộ lọc: Tất cả = không lọc trạng thái; Chưa phát hành = hoá đơn chưa có trạng thái; Mới tạo lập = trạng thái 0; Chờ ký (MOBI) = trạng thái −1; Đang kiểm tra / Hợp lệ / Không hợp lệ lọc theo kết quả CQT (−1 / 1 / −2); Bị huỷ = trạng thái 5 |
| BR-hdsan-01-002 | Từ khoá khớp gần đúng (chứa) với tên khách hàng, mã đơn hàng hoặc mã cơ quan thuế; "Số hóa đơn" khớp chính xác (số nguyên) |
| BR-hdsan-01-003 | Khoảng ngày lọc theo ngày hoá đơn (ngày phát sinh); FE giới hạn tối đa 1 năm. BE ecommerce **không** kiểm tra giới hạn khoảng ngày (khác màn POS) |
| BR-hdsan-01-004 | Sắp xếp cố định theo ngày hoá đơn giảm dần |
| BR-hdsan-01-005 | Biểu tượng theo dòng: Phát hành khi chưa có kết quả CQT và trạng thái ∈ {rỗng, 0, −1}; Sửa khi chưa có kết quả CQT và trạng thái rỗng; Cảnh báo khi trạng thái rỗng và có lỗi phát hành; Xoá khi chưa có kết quả CQT và (trạng thái rỗng, hoặc trạng thái 0 với dịch vụ EI); Xem PDF khi kết quả CQT ∈ {−1,1,−2} hoặc trạng thái ∈ {0,−1,1,5}; Gửi mail khi kết quả CQT ∈ {−1,1,−2} hoặc trạng thái = 1 |
| BR-hdsan-01-006 | Biểu tượng Xoá **không** kiểm tra quyền ở FE; Phát hành/Sửa/Gửi mail kiểm tra quyền `INVOICE_RELEASE` / `INVOICE_UPDATE` / `INVOICE_SEND_MAIL` ở FE |
| BR-hdsan-01-007 | Cột/giá trị thuế GTGT ẩn khi cấu hình hoá đơn sàn có loại hoá đơn = Hoá đơn bán hàng |
| BR-hdsan-01-008 | Mỗi lần tải danh sách, BE tự tạo tác vụ nền kiểm tra trạng thái cho các hoá đơn trong trang (không có thông báo cho người dùng) |
| BR-hdsan-01-009 | Banner: BE đếm số hoá đơn lỗi của hôm nay/hôm qua và số hoá đơn chưa phát hành (theo ngày có lỗi); FE hiển thị theo ngày. Banner kiểu "Cấu hình hóa đơn chưa đầy đủ…" **không** hiển thị ở màn này (Open question 6.2) |

##### C.4.1.4. Danh mục đầy đủ Toast/Popup — FR-ECOM-01

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Cảnh báo (banner) | Có hoá đơn chưa phát hành và hoá đơn lỗi | "{dates} có tổng {n} hóa đơn chưa phát hành và {m} hóa đơn lỗi" (dates: "Ngày dd/MM/yyyy" hoặc "Ngày dd/MM/yyyy và ngày dd/MM/yyyy") | Nhấn banner → lọc tab chưa phát hành theo ngày |
| 2 | Cảnh báo (banner) | Chỉ có hoá đơn lỗi | "{dates} có {m} hóa đơn lỗi" | như trên |
| 3 | Cảnh báo (banner) | Chỉ có hoá đơn chưa phát hành | "{dates} có tổng {n} hóa đơn chưa phát hành" | như trên |
| 4 | Tooltip | Rê chuột vào biểu tượng cảnh báo trên dòng | Nội dung lỗi phát hành của hoá đơn (do BE ghi) | — |
| 5 | Lỗi (không hiện toast) | Tải danh sách / banner / chi tiết lỗi (GET) | Không có nội dung hiển thị | Màn hình giữ dữ liệu cũ |
| 6 | Pop-up cảnh báo cấu hình hoá đơn | Mở trang, cửa hàng đủ điều kiện kiểm tra (FR-ECOM-10) | Xem FR-ECOM-10 | — |

#### C.4.2. FR-ECOM-02 – Xem chi tiết, xem PDF, gửi mail

##### C.4.2.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Modal | "Chi tiết hoá đơn" | Mở khi nhấn vào dòng; chỉ xem, không có nút lưu. Hiển thị lỗi phát hành / lỗi CQT chữ đỏ |
| 2 | Biểu tượng | Xem PDF | Mở PDF hoá đơn từ nhà cung cấp hoá đơn |
| 3 | Biểu tượng | Gửi mail | Mở modal "Gửi mail" |
| 4 | Modal "Gửi mail" | Ô nhập email, placeholder "Cho phép nhập tối đa 5 mail và phân cách bởi dấu ','" | Viền đỏ + tooltip khi sai |
| 5 | Modal "Gửi mail" | Nút "Hủy bỏ", "Gửi" | Nút "Gửi" **vẫn bấm được** khi email sai (chỉ đổi viền) — Open question |

##### C.4.2.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục tiêu | Xem thông tin hoá đơn, mở PDF, gửi hoá đơn cho người mua |
| Actor | Kế toán |
| Điều kiện tiên quyết | Hoá đơn thoả điều kiện hiển thị biểu tượng (BR-hdsan-01-005); gửi mail cần quyền `INVOICE_SEND_MAIL` |
| Hậu điều kiện | PDF mở ở tab mới; email được gửi qua nhà cung cấp hoá đơn |

**Main flow**

| Bước | Actor | Hành động | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1 | Kế toán | Nhấn biểu tượng Xem PDF | Gọi nhà cung cấp lấy file; mở PDF; hiện toast "Gửi dữ liệu thành công" (xem Open question) |
| 2 | Kế toán | Nhấn biểu tượng Gửi mail, nhập tối đa 5 email phân cách dấu "," rồi "Gửi" | BE gửi email; toast thành công; đóng modal [ASSUMPTION: đóng modal khi thành công] |

**Alternative flow**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Nhập email sai định dạng / trùng / quá 5 | Viền đỏ ô nhập + tooltip tương ứng (xem bảng toast) |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Mở PDF lỗi | Toast AI (xem bảng) | Không mở PDF |
| E2 | BE từ chối gửi mail | Toast lỗi của interceptor (xem bảng) | Modal giữ nguyên |

##### C.4.2.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hdsan-02-001 | Gửi mail: tối đa 5 email, không trùng, đúng định dạng; kiểm tra lại ở BE (thứ tự: trùng → sai định dạng → quá 5 email) |
| BR-hdsan-02-002 | Cách gửi mail phụ thuộc dịch vụ hoá đơn: VTE gửi theo tài khoản VTE của cửa hàng; MOBI gửi qua Mobifone (kiểm tra định dạng từng email); dịch vụ còn lại (EasyInvoice) cần cấu hình URL/tài khoản/mật khẩu kết nối hoá đơn |
| BR-hdsan-02-003 | Mở PDF yêu cầu hoá đơn có `ikey`; nếu rỗng BE báo lỗi |
| BR-hdsan-02-004 | Việc ẩn/hiện nút phụ thuộc quyền chỉ kiểm tra ở FE (BE đã comment kiểm tra quyền) |

##### C.4.2.4. Danh mục đầy đủ Toast/Popup — FR-ECOM-02

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Toast thành công (tiêu đề "Thông báo") | Mở PDF thành công (mỗi lần mở) | "Gửi dữ liệu thành công" (BE trả sai ngữ cảnh) | Mở PDF |
| 2 | Toast AI | Mở PDF lỗi | Nội dung lỗi BE (mặc định "Lỗi" nếu BE không trả nội dung); mã lỗi gắn kèm `INVOICE_ECOMMERCE_VIEW_PDF_ERROR` | Nút "Hỏi trợ lý AI" |
| 3 | Lỗi BE (toast interceptor) | Mở PDF khi hoá đơn thiếu `ikey` / không tìm thấy hoá đơn | "EasyInvoice: Ikey không được bỏ trống" / "EasyInvoice: Không tìm thấy hóa đơn" — GET nên **không** hiện toast tự động, chỉ có Toast AI ở dòng 2 | — |
| 4 | Tooltip (viền đỏ) | Email sai định dạng | "Email không hợp lệ" | Viền đỏ ô nhập |
| 5 | Tooltip (viền đỏ) | Nhập quá 5 email | "Chỉ được tối đa 5 email" | Viền đỏ ô nhập |
| 6 | Tooltip (viền đỏ) | Nhập trùng email | "Không được nhập trùng email" | Viền đỏ ô nhập |
| 7 | Toast thành công | Gửi mail thành công | "Gửi dữ liệu thành công" (từ `message[0].message` BE) | Đóng modal |
| 8 | Toast lỗi BE (400) | Gửi mail trùng email (BE) | "Không được nhập trùng email" | Modal giữ nguyên |
| 9 | Toast lỗi BE (500) | Gửi mail email sai định dạng (EasyInvoice/MOBI) | "EasyInvoice: Email không hợp lệ" | — |
| 10 | Toast lỗi BE (400) | Gửi quá 5 email (BE) | "Chỉ được nhập tối đa 5 email" | — |
| 11 | Toast lỗi BE (500) | Không tìm thấy hoá đơn | "EasyInvoice: Không tìm thấy hóa đơn" | — |
| 12 | Toast lỗi BE (500) | Thiếu cấu hình kết nối hoá đơn | "EasyInvoice: URL đang bỏ trống" / "EasyInvoice: URL không hợp lệ" | — |
| 13 | Toast lỗi BE (417) | Thiếu tài khoản/mật khẩu kết nối hoá đơn, hoặc lỗi khi gọi nhà cung cấp | "EXCEPTION_ERROR" (mã thô — thông điệp cụ thể "Tài khoản không hợp lệ"/"Mật khẩu đang bỏ trống" bị mất vì ngoại lệ chung) | — |
| 14 | Toast lỗi BE (400) | Thiếu dữ liệu bắt buộc trong yêu cầu gửi mail (id hoá đơn, ikey, email) | Chuỗi JSON thô dạng `{"code": "INVOICE_IKEY_NOT_NULL","message": "Ikey hóa đơn không được bỏ trống"}` / "Email không được bỏ trống" [ASSUMPTION: FE không chặn trước nên có thể hiển thị cả chuỗi JSON] | — |

#### C.4.3. FR-ECOM-03 – Phát hành hoá đơn (1 và hàng loạt)

##### C.4.3.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Biểu tượng dòng | Phát hành | Phát hành 1 hoá đơn |
| 2 | Thanh chọn | "Phát hành" | Phát hành các hoá đơn đã chọn |
| 3 | Pop-up xác nhận | "Phát hành hóa đơn" (nút "Phát hành") | Xem bảng toast |
| 4 | Pop-up xác nhận ngày | "Thông báo" (nút "Đồng ý") | Khi có hoá đơn ngày tạo lập nhỏ hơn hôm nay |
| 5 | Modal kết quả | "Kết quả xử lý" (nút "Thoát") | Chỉ sau phát hành hàng loạt; bảng lỗi: Stt, Ngày hóa đơn, Mẫu số hóa đơn, Số hóa đơn, Mã cơ quan thuế, Kết quả CQT, Ghi chú |

##### C.4.3.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục tiêu | Đưa hoá đơn sàn lên nhà cung cấp hoá đơn / cơ quan thuế |
| Actor | Kế toán (quyền `INVOICE_RELEASE`) |
| Điều kiện tiên quyết | Hoá đơn có trạng thái rỗng / 0 / −1 và chưa có kết quả CQT |
| Hậu điều kiện | BE tạo tác vụ phát hành xử lý nền; danh sách tải lại |

**Main flow — phát hành 1 hoá đơn**

| Bước | Actor | Hành động | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1 | Kế toán | Nhấn biểu tượng Phát hành | Nếu cấu hình loại hình phát hành của gian hàng = "Token – Mới tạo lập" và hoá đơn đã ở trạng thái mới tạo lập: hiện pop-up "Thông báo" yêu cầu lên hoá đơn phát hành để ký (chỉ nút "Hủy"), dừng |
| 2 | Hệ thống | Nếu ngày hoá đơn nhỏ hơn hôm nay | Pop-up hỏi chuyển về ngày hiện tại; chọn "Đồng ý" để tiếp tục |
| 3 | Hệ thống | Hiện pop-up "Phát hành hóa đơn" | Chọn "Phát hành" để tiếp tục |
| 4 | Hệ thống | Gửi yêu cầu phát hành (danh sách gồm 1 id) | Toast thành công (nội dung do BE trả) và tải lại danh sách |

**Main flow — phát hành hàng loạt**

| Bước | Actor | Hành động | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1 | Kế toán | Tích chọn nhiều hoá đơn → "Phát hành" | Nếu chưa chọn: Toast AI nhắc chọn. Nếu chỉ chọn 1: chạy luồng phát hành 1 hoá đơn |
| 2 | Hệ thống | Kiểm tra ngày như trên; hiện pop-up "Phát hành hóa đơn" (số nhiều) | Chọn "Phát hành" |
| 3 | Hệ thống | BE tạo tác vụ; trả tổng số, số thành công, số lỗi và danh sách hoá đơn lỗi | Mở modal "Kết quả xử lý" |

**Alternative flow**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Cấu hình ký Token (kiểm tra theo cấu hình hoá đơn POS của cửa hàng) và hoá đơn có trạng thái khác rỗng | Chạy luồng ký token: tối đa 20 hoá đơn, cần cài chứng thư số/plugin; thành công toast "Phát hành hóa đơn thành công" |
| A2 | Hoá đơn đã có kết quả CQT khác 0 | BE đưa vào danh sách lỗi với ghi chú "Trạng thái hóa đơn không hợp lệ" |
| A3 | Hoá đơn mới tạo lập (trạng thái 0) với cấu hình "Hóa đơn mới tạo lập" / Token | BE tạo tác vụ nhập hoá đơn (import) thay vì phát hành |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Không chọn hoá đơn nào | Toast AI "Vui lòng chọn hóa đơn để phát hành" | Dừng |
| E2 | Ký token, chọn > 20 hoá đơn | Toast "Vui lòng chọn tối đa 20 hóa đơn để phát hành" | Dừng |
| E3 | Ký token, chưa cài chứng thư số | Toast AI "Vui lòng cài đặt chứng thư số trước khi phát hành hóa đơn!" | Dừng |
| E4 | BE trả lỗi HTTP | Toast của interceptor **và** Toast AI (hiện 2 toast) | Không mở modal kết quả |

##### C.4.3.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hdsan-03-001 | Chỉ hoá đơn chưa có kết quả CQT (rỗng hoặc 0) mới được đưa vào xử lý phát hành; hoá đơn khác vào danh sách lỗi "Trạng thái hóa đơn không hợp lệ" |
| BR-hdsan-03-002 | Việc phát hành chạy nền (tác vụ nền); phản hồi chỉ cho biết đã tạo tác vụ, kết quả CQT cập nhật sau (xem cột "Kết quả CQT") |
| BR-hdsan-03-003 | Đơn có hoá đơn điều chỉnh/đơn trả hàng được tách và xử lý riêng, không nằm trong bảng kết quả |
| BR-hdsan-03-004 | Ký token: tối đa 20 hoá đơn mỗi lần |
| BR-hdsan-03-005 | Danh sách phát hành hỗ trợ "chọn tất cả kết quả lọc" (loại trừ id bỏ chọn) ở BE; trên FE hiện tại gửi danh sách id đã chọn [ASSUMPTION] |
| BR-hdsan-03-006 | Màn danh sách **không** gọi lại bước kiểm tra readiness trước khi phát hành (màn POS có) — chỉ kiểm tra khi mở trang |

##### C.4.3.4. Danh mục đầy đủ Toast/Popup — FR-ECOM-03

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Pop-up thông báo | Cấu hình ecommerce = "Token – Mới tạo lập" và hoá đơn trạng thái 0 | Tiêu đề "Thông báo": "Quý khách vui lòng lên hóa đơn phát hành hóa đơn để ký gửi thông điệp!" — nút "Hủy" | Đóng, không phát hành |
| 2 | Pop-up xác nhận | Có hoá đơn ngày tạo lập < hôm nay | Tiêu đề "Thông báo": "Tồn tại hóa đơn có ngày tạo lập nhỏ hơn ngày hiện tại. Bạn có muốn chuyển những hóa đơn này về ngày hiện tại không?" — nút "Đồng ý" | Đồng ý → chuyển ngày về hiện tại và tiếp tục |
| 3 | Pop-up xác nhận | Phát hành 1 hoá đơn | Tiêu đề "Phát hành hóa đơn": "Bạn có chắc chắn muốn phát hành hóa đơn này không?" — nút "Phát hành" | Xác nhận → gọi phát hành |
| 4 | Pop-up xác nhận | Phát hành nhiều hoá đơn | Tiêu đề "Phát hành hóa đơn": "Bạn có chắc chắn muốn phát hành những hóa đơn này không?" — nút "Phát hành" | Xác nhận → gọi phát hành |
| 5 | Toast AI | Chưa chọn hoá đơn khi nhấn "Phát hành" | "Vui lòng chọn hóa đơn để phát hành" (mã `INVOICE_ECOMMERCE_SELECTION_REQUIRED`) | — |
| 6 | Toast cảnh báo | Ký token, chọn nhiều hơn 20 hoá đơn | "Vui lòng chọn tối đa 20 hóa đơn để phát hành" | — |
| 7 | Toast AI | Ký token, thiếu chứng thư số / plugin | "Vui lòng cài đặt chứng thư số trước khi phát hành hóa đơn!" | — |
| 8 | Toast thành công | Ký token thành công | "Phát hành hóa đơn thành công" | Tải lại danh sách |
| 9 | Toast thành công | Phát hành 1 hoá đơn (phản hồi `status=true`) | Nội dung = lý do BE trả: "SUCCESS" (mã thô — BE trả mã `SUCCESS` làm lý do, không có bản dịch) | Tải lại danh sách |
| 10 | Modal kết quả | Phát hành hàng loạt xong | Tiêu đề "Kết quả xử lý"; "Số chứng từ được xử lý: {n}", "Số chứng từ xử lý thành công: {n}", "Số chứng từ xử lý không thành công: {n}"; bảng cột Stt, Ngày hóa đơn, Mẫu số hóa đơn, Số hóa đơn, Mã cơ quan thuế, Kết quả CQT, Ghi chú; nút "Thoát" | Đóng modal, tải lại danh sách |
| 11 | Ghi chú dòng lỗi | Hoá đơn đã có kết quả CQT khác 0 | "Trạng thái hóa đơn không hợp lệ" | Dòng nằm trong bảng lỗi |
| 12 | Toast lỗi (interceptor) + Toast AI | BE trả lỗi HTTP khi phát hành | Nội dung lỗi BE (mặc định "Lỗi" nếu rỗng) — **hiện 2 toast** | — |
| 13 | Lỗi BE (417) | BE không tìm thấy danh sách hoá đơn cần phát hành hoặc lỗi hệ thống | "EXCEPTION_ERROR" (mã thô) [ASSUMPTION: theo xử lý ngoại lệ chung của module] | — |

#### C.4.4. FR-ECOM-04 – Xoá hoá đơn chưa phát hành

##### C.4.4.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Biểu tượng dòng | Thùng rác | Hiện theo BR-hdsan-01-005; không kiểm tra quyền ở FE |
| 2 | Pop-up xác nhận | "Xóa hóa đơn" (nút "Xóa hóa đơn") | Nội dung khác nhau theo trạng thái |

##### C.4.4.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục tiêu | Xoá hoá đơn sàn chưa phát hành để lập lại |
| Actor | Kế toán |
| Điều kiện tiên quyết | Hoá đơn chưa có kết quả CQT; trạng thái rỗng, hoặc 0 với dịch vụ EI |
| Hậu điều kiện | Hoá đơn bị xoá; đơn hàng sàn có thể xuất lại hoá đơn [ASSUMPTION]; với hoá đơn mới tạo lập, BE tạo tác vụ xoá hoá đơn chưa ký ở nhà cung cấp |

**Main flow**

| Bước | Actor | Hành động | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1 | Kế toán | Nhấn thùng rác | Hiện pop-up xác nhận |
| 2 | Kế toán | Nhấn "Xóa hóa đơn" | Gọi xoá; toast thành công; tải lại danh sách |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Hoá đơn không tồn tại | "Hoá đơn không tồn tại" | Toast interceptor |
| E2 | Hoá đơn không đủ điều kiện xoá (đã có kết quả CQT, trạng thái mới tạo lập với dịch vụ khác EI, thiếu `ikey`/mẫu số…) | "Hóa đơn không được xóa" | Toast interceptor |
| E3 | Lỗi xoá dữ liệu / tạo tác vụ xoá | "Failed to delete invoice and related data" / "Failed to create remove unsigned invoice task" (tiếng Anh, không dịch) | Toast interceptor |

##### C.4.4.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hdsan-04-001 | Chỉ xoá khi hoá đơn chưa có kết quả CQT hoặc kết quả CQT = chưa phát hành |
| BR-hdsan-04-002 | Hoá đơn trạng thái mới tạo lập (0) chỉ xoá được với dịch vụ EI và phải tạo tác vụ xoá hoá đơn chưa ký trên EasyInvoice |
| BR-hdsan-04-003 | BE không kiểm tra quyền xoá (comment) và FE không kiểm tra quyền — mọi người dùng có màn đều xoá được (Open question) |

##### C.4.4.4. Danh mục đầy đủ Toast/Popup — FR-ECOM-04

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Pop-up xác nhận | Hoá đơn trạng thái rỗng | Tiêu đề "Xóa hóa đơn": "Bạn có chắc chắn muốn xóa hóa đơn này không?" — nút "Xóa hóa đơn" | Xác nhận → gọi xoá |
| 2 | Pop-up xác nhận | Hoá đơn trạng thái 0 (mới tạo lập) | Tiêu đề "Xóa hóa đơn": "Bạn có chắc chắn muốn xóa hóa đơn này không?  Hành động này không thể hoàn tác." — nút "Xóa hóa đơn" | Xác nhận → gọi xoá |
| 3 | Toast thành công | Xoá hoá đơn chưa phát hành thành công | "Xóa hóa đơn thành công" | Tải lại danh sách |
| 4 | Toast thành công | Xoá hoá đơn mới tạo lập (EI) thành công | "Xoá hoá đơn mới tạo lập thành công" | Tạo tác vụ xoá; tải lại danh sách |
| 5 | Toast lỗi BE (404) | Hoá đơn không tồn tại | "Hoá đơn không tồn tại" | — |
| 6 | Toast lỗi BE (404) | Hoá đơn không được phép xoá | "Hóa đơn không được xóa" | — |
| 7 | Toast lỗi BE (417/500) | Xoá dữ liệu / tạo tác vụ thất bại | "Failed to delete invoice and related data" / "Failed to create remove unsigned invoice task" [ASSUMPTION: cách trả HTTP chưa xác minh] | — |

#### C.4.5. FR-ECOM-05 – Xuất Excel

##### C.4.5.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Nút dropdown | "Xuất Excel" | Mờ khi danh sách rỗng |
| 2 | Mục | "Hóa đơn" | Tải file "DS_HOA_DON" |
| 3 | Mục | "Chi tiết hoá đơn" | Tải file "DS_CHI_TIET_HOA_DON" |

##### C.4.5.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục tiêu | Xuất danh sách hoá đơn sàn (hoặc chi tiết từng dòng hàng) theo bộ lọc đang áp dụng |
| Actor | Kế toán |
| Điều kiện tiên quyết | Có ít nhất một hoá đơn trong danh sách |
| Hậu điều kiện | Trình duyệt tải file Excel; không có toast thành công |

**Main flow**

| Bước | Actor | Hành động | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1 | Kế toán | Chọn "Hóa đơn" hoặc "Chi tiết hoá đơn" | Gọi API xuất theo bộ lọc (trạng thái, ngày, từ khoá, số hoá đơn, gian hàng) |
| 2 | Hệ thống | Nhận file | Tải file về máy, không có thông báo |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Bộ lọc không có dữ liệu ở BE | "Không tìm thấy dữ liệu" | Toast do interceptor đọc lỗi từ file tải |

##### C.4.5.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hdsan-05-001 | File xuất là định dạng .xls; tên file cố định (không kèm ngày) |
| BR-hdsan-05-002 | Component tự nuốt lỗi (không hiện toast riêng); toast lỗi duy nhất đến từ interceptor |
| BR-hdsan-05-003 | Có một hàm xuất Excel chi tiết cũ (dùng API xuất của hoá đơn POS, có toast "Yêu cầu xuất file Excel thành công") **không được gắn vào giao diện** — mã chết, không tính vào danh mục |

##### C.4.5.4. Danh mục đầy đủ Toast/Popup — FR-ECOM-05

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Toast lỗi BE (400) | Xuất "Hóa đơn" hoặc "Chi tiết hoá đơn" nhưng BE không có dữ liệu | "Không tìm thấy dữ liệu" | Không tải file |
| 2 | Toast lỗi (interceptor) | Mất mạng / bị chặn quá nhiều yêu cầu | Xem FR-ECOM-10 | — |
| 3 | Không có thông báo | Xuất thành công | — | Tải file |

#### C.4.6. FR-ECOM-06 – Sửa hoá đơn sàn

##### C.4.6.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Tiêu đề | "Thông tin hóa đơn" (chế độ xem) / "Sửa hóa đơn" (chế độ sửa) | "Thông tin hóa đơn" là hard-code |
| 2 | Nút | "Sửa" | Vào chế độ sửa |
| 3 | Nút | "Hủy bỏ", "Cập nhật" | Ở chế độ sửa |
| 4 | Khối | Thông tin người mua / thanh toán / ngày hoá đơn / mẫu số | [ASSUMPTION — chi tiết trường đọc từ code, không có wireframe] |
| 5 | Bảng | Sản phẩm của hoá đơn (thêm, xoá, sửa tên, tính chất, số lượng, đơn giá, thuế) | Xoá dòng có xác nhận; không xoá được dòng cuối |
| 6 | Mobile | Chỉ xem | Không sửa được trên mobile |

##### C.4.6.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục tiêu | Sửa thông tin hoá đơn sàn chưa phát hành trước khi phát hành |
| Actor | Kế toán (quyền `INVOICE_UPDATE`) |
| Điều kiện tiên quyết | Hoá đơn chưa có kết quả CQT và trạng thái rỗng |
| Hậu điều kiện | Hoá đơn được cập nhật; quay lại danh sách |

**Main flow**

| Bước | Actor | Hành động | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1 | Kế toán | Nhấn biểu tượng Sửa ở danh sách | Mở trang chi tiết (chế độ sửa) |
| 2 | Kế toán | Chỉnh sửa rồi nhấn "Cập nhật" | Kiểm tra dữ liệu **lần lượt, dừng ở lỗi đầu tiên** (một toast mỗi lần) |
| 3 | Hệ thống | Nếu tổng tiền = 0 hoặc có thêm sản phẩm mới | Hiện pop-up xác nhận tương ứng |
| 4 | Kế toán | Xác nhận | Gọi cập nhật; toast thành công; quay lại danh sách |

**Alternative flow**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Rời trang khi dữ liệu đã thay đổi | Pop-up "Cảnh báo": chọn "Đồng ý" để lưu lại; "Hủy bỏ" thì vẫn rời trang (Open question) |
| A2 | Lưu thất bại | Phương thức thanh toán được chuyển sang ô "hình thức thanh toán khác" |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1–E11 | Sai dữ liệu | Xem bảng toast (dòng 1–11) | Dừng ở lỗi đầu tiên |
| E12 | BE từ chối | Toast lỗi interceptor (xem bảng) | Giữ nguyên trang |

##### C.4.6.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hdsan-06-001 | Thứ tự kiểm tra ở FE (dừng ở lỗi đầu): thuế sản phẩm khác nhau khi hoá đơn một thuế → mã số thuế > 14 ký tự → có mã số thuế nhưng thiếu địa chỉ → thiếu ngày tạo hoá đơn → thiếu phương thức thanh toán → không có sản phẩm → thiếu tên / tính chất / số lượng / đơn giá sản phẩm → thiếu thuế sản phẩm (khi loại hoá đơn ≠ bán hàng) |
| BR-hdsan-06-002 | Hoá đơn GTGT một thuế: mọi sản phẩm phải cùng thuế suất (BE kiểm tra lại) |
| BR-hdsan-06-003 | BE tính lại thành tiền = đơn giá × số lượng (làm tròn đơn giá theo cấu hình, mặc định 6 chữ số); dòng chiết khấu / phí vận chuyển lấy thành tiền = tổng trước thuế |
| BR-hdsan-06-004 | Sản phẩm bị bỏ khỏi yêu cầu sẽ bị xoá khỏi hoá đơn; sản phẩm thêm mới được gắn mã SKU người bán từ đơn hàng gốc nếu có |
| BR-hdsan-06-005 | Người dùng chịu trách nhiệm với cơ quan thuế về thay đổi sản phẩm (nội dung pop-up) |
| BR-hdsan-06-006 | BE tìm hoá đơn theo id + công ty + gian hàng; không thấy → lỗi "Hoá đơn không tồn tại" |
| BR-hdsan-06-007 | BE không kiểm tra quyền và không kiểm tra hoá đơn đã phát hành hay chưa khi cập nhật [ASSUMPTION — không thấy kiểm tra trong luồng cập nhật] (Open question) |

##### C.4.6.4. Danh mục đầy đủ Toast/Popup — FR-ECOM-06

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Toast lỗi (tiêu đề "Thông báo") | Hoá đơn một thuế nhưng sản phẩm có thuế suất khác nhau | "Thuế sản phẩm không hợp lệ" | Dừng |
| 2 | Toast lỗi | Mã số thuế quá 14 ký tự | "Mã số thuế tối đa là 14 ký tự" | Dừng |
| 3 | Toast lỗi | Có mã số thuế nhưng thiếu địa chỉ | "Địa chỉ không được để trống" | Dừng |
| 4 | Toast lỗi | Thiếu ngày tạo hoá đơn | "Ngày tạo hóa đơn được để trống" (nguyên văn nguồn, thiếu chữ "không") | Dừng |
| 5 | Toast lỗi | Thiếu phương thức thanh toán | "Phương thức thanh toán không được để trống" | Dừng |
| 6 | Toast lỗi | Không có sản phẩm | "Phải có ít nhất 1 sản phẩm trong hóa đơn" | Dừng |
| 7 | Toast lỗi | Thiếu tên sản phẩm | "Tên sản phẩm không được để trống" | Dừng |
| 8 | Toast lỗi | Thiếu tính chất sản phẩm | "Tính chất sản phẩm không được để trống" | Dừng |
| 9 | Toast lỗi | Thiếu số lượng | "Số lượng sản phẩm không được để trống." | Dừng |
| 10 | Toast lỗi | Thiếu đơn giá | "Đơn giá sản phẩm không được để trống." | Dừng |
| 11 | Toast lỗi | Loại hoá đơn ≠ bán hàng và thiếu thuế sản phẩm | "Thuế sản phẩm không được để trống" | Dừng |
| 12 | Toast lỗi | Xoá dòng sản phẩm cuối cùng | "Không thể xóa sản phẩm cuối cùng" | Không xoá |
| 13 | Pop-up xác nhận | Xoá một dòng sản phẩm | Tiêu đề "Cảnh báo xóa sản phẩm": "Bạn có chắc muốn xóa sản phẩm này?" — nút "Xác nhận", "Hủy bỏ" | Xác nhận → xoá dòng |
| 14 | Pop-up xác nhận | Tổng tiền thanh toán = 0 | Tiêu đề "Xác nhận sửa hoá đơn": "Hóa đơn chưa có giá trị [Tổng tiền thanh toán]. Bạn có muốn tiếp tục sửa hóa đơn không?" | Xác nhận → tiếp tục lưu |
| 15 | Pop-up xác nhận | Có thêm sản phẩm mới vào hoá đơn | Tiêu đề "Xác nhận sửa hoá đơn": "Bạn đã thực hiện thay đổi sản phẩm trong đơn hàng. Vui lòng kiểm tra lại thông tin sản phẩm và giá trị đơn hàng trước khi xác nhận để đảm bảo tính chính xác." + ghi chú "Lưu ý: Bạn sẽ chịu trách nhiệm với cơ quan thuế về các thay đổi này." | Xác nhận → tiếp tục lưu |
| 16 | Toast thành công | Cập nhật thành công | "Lưu dữ liệu thành công!" (lý do do BE trả) | Quay lại danh sách |
| 17 | Pop-up cảnh báo | Rời trang khi dữ liệu đã thay đổi | Tiêu đề "Cảnh báo": "Dữ liệu đã bị thay đổi, bạn có muốn lưu lại?" — nút "Hủy bỏ", "Đồng ý" | Đồng ý → lưu; Hủy bỏ → vẫn rời trang |
| 18 | Toast lỗi BE (400, mã thô) | Hoá đơn một thuế nhưng thuế sản phẩm khác nhau (BE) | "Thuế sản phẩm không hợp lệ" (mã = chính câu này; trả HTTP 404 theo xử lý ngoại lệ của module) | — |
| 19 | Toast lỗi BE (404) | Không tìm thấy hoá đơn | "Hoá đơn không tồn tại" | — |

#### C.4.7. FR-ECOM-07 – Xuất hoá đơn từ đơn hàng sàn

##### C.4.7.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Modal | "Xuất hóa đơn" (kèm mã đơn hàng) | Mở từ màn Đơn hàng sàn / Đơn trả hàng sàn khi đơn **chưa có hoá đơn** (đơn đã có hoá đơn thì chuyển sang màn Hoá đơn sàn). Đơn trả hàng dùng luồng xuất hoá đơn điều chỉnh |
| 2 | Khối | Thông tin người mua | Tên người mua/đơn vị, mã số thuế, địa chỉ, ngày tạo hoá đơn, phương thức thanh toán… [ASSUMPTION: nhóm trường theo tiêu đề khối] |
| 3 | Khối | Thông tin sản phẩm | Danh sách dòng hàng (thêm/xoá/sửa tên, tính chất, số lượng, đơn giá, thuế) |
| 4 | Khối | Chi tiết thanh toán | Tổng tiền trước thuế, thuế, tổng thanh toán |
| 5 | Nút | Quay lại / "Tạo hóa đơn" | Chữ nút lấy từ khoá `easyPos.ecommerce.button.back_page` / `.create_invoice` |
| 6 | Mobile | Màn con người mua / sản phẩm (nút "Xong"), chọn ngày (nút "Hủy"/"Xác nhận"), xác nhận xoá sản phẩm ngay trong màn | Chữ hard-code |
| 7 | Modal con | "Thông báo" (xác nhận nguồn sản phẩm) | Xem bảng toast; không hiện nếu cấu hình gian hàng "không hỏi lại" = 1 |

##### C.4.7.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục tiêu | Lập hoá đơn sàn cho một đơn hàng sàn sau khi kiểm tra/chỉnh dữ liệu |
| Actor | Kế toán |
| Điều kiện tiên quyết | Đơn hàng sàn chưa có hoá đơn; gian hàng đã cấu hình hoá đơn |
| Hậu điều kiện | Hoá đơn chưa phát hành được tạo (tự động phát hành sau đó nếu cấu hình là phát hành tự động); modal đóng, danh sách đơn tải lại |

**Main flow**

| Bước | Actor | Hành động | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1 | Kế toán | Nhấn nút xuất hoá đơn trên đơn | Mở modal với dữ liệu xem trước từ đơn |
| 2 | Kế toán | Rà soát/chỉnh sửa rồi nhấn "Tạo hóa đơn" | Kiểm tra dữ liệu — **hiện toast cho mọi lỗi cùng lúc** (không dừng ở lỗi đầu) |
| 3 | Hệ thống | Nếu cấu hình gian hàng không đặt "không hỏi lại" | Hiện modal "Thông báo" xác nhận nguồn sản phẩm (xem bảng) |
| 4 | Hệ thống | Nếu tổng tiền = 0 / lệch với đơn / có sản phẩm thêm tay | Hiện pop-up xác nhận tương ứng (tiêu đề "Xác nhận xuất hóa đơn") |
| 5 | Kế toán | Xác nhận | Gửi yêu cầu xuất (đơn trả hàng: xuất hoá đơn điều chỉnh); toast "Xuất hóa đơn thành công."; đóng modal |

**Alternative flow**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Có sản phẩm "chưa ghép cặp" (đơn không từ hoá đơn) | Modal cảnh báo nêu bảng sản phẩm chưa ghép cặp; chọn "Đi đến ghép cặp" để chuyển màn ghép cặp hoặc "Tiếp tục xuất hóa đơn" |
| A2 | Cấu hình tự động phát hành sau khi tạo | BE tự phát hành sau khi tạo hoá đơn |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Dữ liệu thiếu/sai | Toast (dòng 1–11 bảng toast), có thể nhiều toast | Không gửi |
| E2 | BE từ chối | Toast AI và/hoặc toast interceptor (dòng 22 trở đi) | Modal giữ nguyên |

##### C.4.7.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hdsan-07-001 | FE kiểm tra: tên người mua hoặc tên đơn vị; địa chỉ khi có mã số thuế; ngày tạo hoá đơn; phương thức thanh toán; ≥ 1 sản phẩm; tên, tính chất, số lượng, đơn giá từng sản phẩm; thuế sản phẩm (chỉ khi loại hoá đơn GTGT nhiều thuế); mã số thuế ≤ 14 ký tự. Mỗi điều kiện sai hiện một toast |
| BR-hdsan-07-002 | Nếu chênh lệch giữa (tổng trước thuế + tiền thuế) và tổng tiền đơn gốc vượt khoảng cho phép (> 1 hoặc < 0) thì cảnh báo "kiểm tra lại chi tiết tiền thanh toán" |
| BR-hdsan-07-003 | Sản phẩm thêm thủ công (mã `SP` + mã gian hàng) kích hoạt pop-up cảnh báo chịu trách nhiệm với cơ quan thuế |
| BR-hdsan-07-004 | Nguồn sản phẩm trên hoá đơn: theo sàn (đơn "từ hoá đơn") hoặc theo danh mục POS (đã ghép cặp) |
| BR-hdsan-07-005 | BE: chỉ tạo hoá đơn khi đơn chưa có hoá đơn; khoá xử lý 30 giây theo đơn để tránh tạo trùng |
| BR-hdsan-07-006 | BE: tên sản phẩm chứa emoji bị từ chối |
| BR-hdsan-07-007 | BE: bắt buộc có người mua hoặc tên đơn vị; có mã số thuế thì bắt buộc địa chỉ; khách hàng phải tồn tại và đang hoạt động |
| BR-hdsan-07-008 | BE: đơn trả hàng chỉ tạo hoá đơn điều chỉnh khi hoá đơn gốc hợp lệ |
| BR-hdsan-07-009 | BE: cửa hàng chưa kết nối hoá đơn điện tử (không có mẫu số) thì không tạo được hoá đơn |
| BR-hdsan-07-010 | Khi BE trả `status=false` ở HTTP 200, FE hiện Toast AI và interceptor hiện thêm toast — trùng lặp (Open question) |

##### C.4.7.4. Danh mục đầy đủ Toast/Popup — FR-ECOM-07

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Toast lỗi (tiêu đề "Thông báo") | Thiếu tên người mua và tên đơn vị | "Tên người mua hoặc tên đơn vị không được để trống" | Không gửi |
| 2 | Toast lỗi | Có mã số thuế nhưng thiếu địa chỉ | "Địa chỉ không được để trống" | như trên |
| 3 | Toast lỗi | Thiếu ngày tạo hoá đơn | "Ngày tạo hóa đơn được để trống" (nguyên văn nguồn, thiếu chữ "không") | như trên |
| 4 | Toast lỗi | Thiếu phương thức thanh toán | "Phương thức thanh toán không được để trống" | như trên |
| 5 | Toast lỗi | Không có sản phẩm | "Phải có ít nhất 1 sản phẩm trong hóa đơn" | như trên |
| 6 | Toast lỗi | Thiếu tên sản phẩm | "Tên sản phẩm không được để trống" | như trên |
| 7 | Toast lỗi | Thiếu tính chất sản phẩm | "Tính chất sản phẩm không được để trống" | như trên |
| 8 | Toast lỗi | Thiếu số lượng | "Số lượng sản phẩm không được để trống." | như trên |
| 9 | Toast lỗi | Thiếu đơn giá | "Đơn giá sản phẩm không được để trống." | như trên |
| 10 | Toast lỗi | Loại hoá đơn GTGT nhiều thuế, thiếu thuế sản phẩm | "Thuế sản phẩm không được để trống" | như trên |
| 11 | Toast lỗi | Mã số thuế quá 14 ký tự | "Mã số thuế tối đa là 14 ký tự" | như trên |
| 12 | Toast lỗi | Xoá dòng sản phẩm cuối cùng | "Không thể xóa sản phẩm cuối cùng" | Không xoá |
| 13 | Pop-up xác nhận | Xoá một dòng sản phẩm (web) | Tiêu đề "Cảnh báo xóa sản phẩm": "Bạn có chắc muốn xóa sản phẩm này?" — nút "Xác nhận", "Hủy bỏ" | Xác nhận → xoá dòng |
| 14 | Pop-up xác nhận (mobile) | Xoá sản phẩm trên mobile | `Bạn có muốn xoá sản phẩm "<tên sản phẩm>" không?` — nút "Hủy", "Xóa" (hard-code) | Xác nhận → xoá dòng |
| 15 | Modal thông báo (hard-code) | Cấu hình gian hàng không đặt "không hỏi lại"; đơn có sản phẩm chưa ghép cặp (đơn không từ hoá đơn) | Tiêu đề "Thông báo": "Hóa đơn có chứa Sản phẩm chưa được ghép cặp"; bảng sản phẩm; chữ đỏ "Nếu tiếp tục xuất hóa đơn thì các sản phẩm chưa được ghép cặp sẽ được lấy theo sàn"; nút "Đi đến ghép cặp" / "Tiếp tục xuất hóa đơn" | "Đi đến ghép cặp" → đóng modal và chuyển màn ghép cặp sản phẩm; "Tiếp tục xuất hóa đơn" → gửi xuất |
| 16 | Modal thông báo (hard-code) | Như trên, đơn lấy sản phẩm theo sàn | Tiêu đề "Thông báo": "Sản phẩm đang được lấy theo sàn" — nút "Hủy" / "Tiếp tục" | "Tiếp tục" → gửi xuất |
| 17 | Modal thông báo (hard-code) | Như trên, đơn lấy sản phẩm theo danh mục POS | Tiêu đề "Thông báo": "Sản phẩm đang được lấy theo danh mục POS" — nút "Hủy" / "Tiếp tục" | "Tiếp tục" → gửi xuất |
| 18 | Pop-up xác nhận | Tổng tiền thanh toán = 0 | Tiêu đề "Xác nhận xuất hóa đơn": "Hóa đơn chưa có giá trị [Tổng tiền thanh toán]. Bạn có muốn tiếp tục xuất hóa đơn không?" | Xác nhận → tiếp tục |
| 19 | Pop-up xác nhận | Tổng tiền hoá đơn lệch tổng tiền đơn hàng gốc | Tiêu đề "Xác nhận xuất hóa đơn": "Vui lòng kiểm tra lại chi tiết tiền thanh toán." | Xác nhận → tiếp tục |
| 20 | Pop-up xác nhận | Có sản phẩm thêm thủ công | Tiêu đề "Xác nhận xuất hóa đơn": "Bạn đã thực hiện thay đổi sản phẩm trong đơn hàng. Vui lòng kiểm tra lại thông tin sản phẩm và giá trị đơn hàng trước khi xác nhận để đảm bảo tính chính xác." + ghi chú "Bạn sẽ chịu trách nhiệm với cơ quan thuế về các thay đổi này." | Xác nhận → tiếp tục |
| 21 | Toast thành công | Xuất hoá đơn thành công | "Xuất hóa đơn thành công." (tiêu đề "Thông báo") | Đóng modal, tải lại danh sách đơn |
| 22 | Toast AI + toast interceptor | BE trả `status=false` | Nội dung lỗi BE (hiện 2 toast) | Modal giữ nguyên |
| 23 | Toast AI | BE trả lỗi HTTP | Nội dung lỗi BE; mặc định "Lỗi" | Modal giữ nguyên |
| 24 | Lỗi BE (400) | Tên sản phẩm chứa emoji | "Tên sản phẩm có chứa emoji không được hỗ trợ khi phát hành hóa đơn. Vui lòng xóa emoji khỏi tên sản phẩm rồi thử lại." | — |
| 25 | Lỗi BE (400) | Hoá đơn gốc chưa hợp lệ khi tạo hoá đơn điều chỉnh (đơn trả hàng) | "Hóa đơn gốc phải hợp lệ trước khi tạo hóa đơn điều chỉnh" | — |
| 26 | Lỗi BE (400) | Đơn đang được xử lý phát hành (khoá 30 giây) | "Đơn hàng đang được xử lý phát hành hóa đơn, vui lòng đợi giây lát." | — |
| 27 | Lỗi BE (400) | Đơn đã có hoá đơn | "Hóa đơn đã tồn tại" | — |
| 28 | Lỗi BE (400) | Thiếu người mua và tên đơn vị | "Tên đơn vị hoặc người mua không để trống" | — |
| 29 | Lỗi BE (404) | Không tìm thấy / khách hàng ngừng hoạt động | "Không tìm thấy thông tin người mua" | — |
| 30 | Lỗi BE (400) | Có mã số thuế, thiếu địa chỉ người mua | "Địa chỉ người mua không để trống" | — |
| 31 | Lỗi BE (400) | Cửa hàng chưa kết nối hoá đơn điện tử (không có mẫu số) | "Vui lòng kết nối HDDT để thực hiện tác vụ" | — |
| 32 | Lỗi BE (417) | Không tìm thấy đơn hàng; trạng thái đơn hàng không hợp lệ | "EXCEPTION_ERROR" (mã thô; thông điệp cụ thể "Trạng thái đơn hàng không hợp lệ, stauts: …" bị mất vì ngoại lệ chung) | — |
| 33 | Lỗi BE (400) | Thiếu mã đơn hàng / FKey trong yêu cầu | "Danh sách Code đơn hàng trống" / "FKey không để trống" [ASSUMPTION: có thể hiển thị cả chuỗi JSON thô nếu FE không chặn trước] | — |

#### C.4.8. FR-ECOM-08 – Gửi thông báo sai sót hoá đơn

##### C.4.8.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Modal | Thông báo sai sót [ASSUMPTION: tiêu đề theo khối i18n, chưa tra nguyên văn] | Mở khi bấm thông báo hệ thống loại 4 (subject `WEBHOOK_ORDER`) ở chuông thông báo |
| 2 | Chọn | "Tỉnh/thành theo ĐKKD" | Bắt buộc; danh sách tỉnh/thành |
| 3 | Ngày | "Ngày tạo lập" | Chỉ đọc |
| 4 | Ô nhập | "Lý do" | Bắt buộc |
| 5 | Nút | "Hủy bỏ", "Lưu" | Enter ở ô lý do cũng gửi |

##### C.4.8.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục tiêu | Gửi thông báo sai sót cho hoá đơn đã phát hành hợp lệ tới cơ quan thuế qua nhà cung cấp hoá đơn |
| Actor | Quản lý / Kế toán |
| Điều kiện tiên quyết | Có thông báo hệ thống loại 4, subject `WEBHOOK_ORDER` |
| Hậu điều kiện | BE tạo tác vụ nền gửi thông báo sai sót cho các hoá đơn hợp lệ của đơn |

**Main flow**

| Bước | Actor | Hành động | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1 | Người dùng | Bấm thông báo ở chuông thông báo | Mở modal |
| 2 | Người dùng | Chọn tỉnh/thành, nhập lý do, nhấn "Lưu" | FE kiểm tra; gửi yêu cầu; **đóng modal ngay**, không đợi phản hồi |
| 3 | Hệ thống | BE kiểm tra và tạo tác vụ | Toast thành công "Gửi thông báo sai sót thành công" |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Thiếu thời gian / tỉnh / lý do hoặc tỉnh không hợp lệ | Toast (dòng 1–4) | Không gửi, modal giữ nguyên |
| E2 | BE từ chối | Toast lỗi interceptor (dòng 6–12) | Modal **đã đóng** nên người dùng không thể sửa và gửi lại tại chỗ (Open question) |

##### C.4.8.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hdsan-08-001 | Tỉnh/thành phải nằm trong danh sách tỉnh/thành hợp lệ (BE kiểm tra lại) |
| BR-hdsan-08-002 | Ngày tạo lập phải đúng định dạng ngày giờ (BE kiểm tra) |
| BR-hdsan-08-003 | Số đơn hàng tồn tại phải bằng số đơn gửi lên và mỗi đơn phải có hoá đơn |
| BR-hdsan-08-004 | Chỉ hoá đơn đã phát hành (trạng thái 1) và hợp lệ tại CQT được gửi; nếu không có hoá đơn nào đủ điều kiện, BE báo "Trạng thái hóa đơn không hợp lệ" |
| BR-hdsan-08-005 | Gửi bằng tác vụ nền; nếu tạo tác vụ lỗi, BE trả `status=false` "Gửi dữ liệu thất bại" |
| BR-hdsan-08-006 | Thông báo loại `ECOMMERCE_INVOICE_ERROR` / `ECOMMERCE_INVOICE_UN_PUBLISHED` mở màn Hoá đơn sàn (FR-ECOM-01) ở tab tương ứng thay vì mở modal này |

##### C.4.8.4. Danh mục đầy đủ Toast/Popup — FR-ECOM-08

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Toast lỗi | Chưa có thời gian | "Thời gian không để trống" | Không gửi |
| 2 | Toast lỗi | Chưa chọn tỉnh/thành | "Tỉnh/thành không để trống" | Không gửi |
| 3 | Toast lỗi | Tỉnh/thành không thuộc danh sách | "Tỉnh/thành không hợp lệ" | Không gửi |
| 4 | Toast lỗi | Chưa nhập lý do | "Nội dung lý do không để trống" | Không gửi |
| 5 | Toast thành công | Gửi thành công | "Gửi thông báo sai sót thành công" | Modal đã đóng |
| 6 | Toast lỗi BE (400) | BE: tỉnh/thành không hợp lệ | "Tỉnh/thành không hợp lệ" | — |
| 7 | Toast lỗi BE (400) | BE: ngày tạo lập sai định dạng | "Thời gian không hợp lệ" | — |
| 8 | Toast lỗi BE (404, mã thô) | BE: số đơn hàng không khớp | "BILLS_INVALID" (mã thô — BE truyền ngược tham số nên chữ "Danh sách đơn hàng không hợp lệ" không được hiển thị) | — |
| 9 | Toast lỗi BE (404) | BE: đơn chưa có hoá đơn | "Hoá đơn không tồn tại" | — |
| 10 | Toast lỗi BE (400) | BE: không có hoá đơn nào đã phát hành và hợp lệ | "Trạng thái hóa đơn không hợp lệ" | — |
| 11 | Toast lỗi (interceptor, HTTP 200 `status=false`) | BE: tạo tác vụ thất bại | "Gửi dữ liệu thất bại" | — |
| 12 | Toast lỗi BE (400) | BE: thiếu dữ liệu bắt buộc (id công ty, id đơn, tỉnh, ngày tạo lập, lý do, phương thức thanh toán) | Các câu: "Id công ty không để trống", "ID đơn hàng trống", "Tỉnh/thành không để trống", "Ngày tạo lập không để trống", "Nội dung lý do không để trống", "Hình thức thanh toán không được bỏ trống" — [ASSUMPTION: có thể hiển thị cả chuỗi JSON thô `{"code": …,"message": …}`; "Hình thức thanh toán" bắt buộc ở BE nhưng modal FE không có ô này — cần xác minh FE có gửi hay không] | — |

#### C.4.9. FR-ECOM-09 – Cấu hình phát hành hoá đơn của gian hàng

##### C.4.9.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Khối | "Cấu hình phát hành hóa đơn" | Thuộc màn Cấu hình gian hàng sàn (từng gian hàng) |
| 2 | Radio | "Tự động tạo hóa đơn": Thủ công / Sau khi đồng bộ đơn hàng / Theo giờ | "Theo giờ" hiện thêm ô chọn nhiều giờ và "Tạo hóa đơn với đơn hàng được tạo từ ngày" |
| 3 | Chọn | "Trạng thái đơn hàng tạo hóa đơn" | Bắt buộc |
| 4 | Chọn | "Loại hình phát hành hóa đơn": HSM - Phát hành tự động / HSM - Phát hành thủ công / Token - Mới tạo lập / HSM - Hóa đơn mới tạo lập / HSM - Phát hành tự động theo giờ trong ngày | Mục cuối (id 4) hiện ô chọn giờ |
| 5 | Chọn | "Loại hình hóa đơn": Hóa đơn bán hàng / Hóa đơn GTGT một thuế / GTGT nhiều thuế | |
| 6 | Chọn | "Thuế suất" | Hiện khi hoá đơn một thuế |
| 7 | Khối khác | Khách hàng mặc định, hình thức thanh toán, chiết khấu, phí vận chuyển, tên sản phẩm (chính/biến thể), đơn giá | Các ô được kiểm tra ở bước lưu |
| 8 | Nút | "Lưu" | Desktop: kiểm tra ở khối con rồi kiểm tra lại ở màn cha; mobile: chỉ kiểm tra ở màn cha |

##### C.4.9.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục tiêu | Thiết lập cách hệ thống tạo/phát hành hoá đơn cho đơn hàng của một gian hàng |
| Actor | Quản lý (không kiểm tra quyền ở FE) |
| Điều kiện tiên quyết | Có gian hàng đã kết nối |
| Hậu điều kiện | Cấu hình được lưu và áp dụng cho các đơn mới |

**Main flow**

| Bước | Actor | Hành động | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1 | Quản lý | Chọn kiểu tự động tạo hoá đơn, trạng thái đơn, loại hình phát hành, loại hoá đơn, thuế suất | Hiện/ẩn các ô phụ thuộc |
| 2 | Quản lý | Nhấn "Lưu" | Kiểm tra theo thứ tự (xem bảng toast); gọi lưu |
| 3 | Hệ thống | Lưu thành công | Toast nội dung do BE trả |

**Alternative flow**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Chọn giờ phát hành trùng giờ phát hành của cửa hàng | Toast "Không được trùng với thời gian phát hành hóa đơn" |
| A2 | Chuyển tab/rời màn khi dữ liệu đã đổi | Pop-up "Cảnh báo": "Dữ liệu đã bị thay đổi, bạn có muốn lưu lại?" |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Sai dữ liệu | Toast cảnh báo (xem bảng) | Không lưu |

##### C.4.9.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hdsan-09-001 | Tự động tạo hoá đơn theo giờ phải chọn thời gian; loại hình "HSM - Phát hành tự động theo giờ trong ngày" phải chọn giờ phát hành; hai mốc giờ không được trùng nhau |
| BR-hdsan-09-002 | Hoá đơn một thuế phải chọn thuế suất; phải chọn đơn giá |
| BR-hdsan-09-003 | Không cho bật tự động tạo hoá đơn khi hoá đơn một thuế nhưng đơn giá trước thuế chưa chọn công thức tính; hoặc khi hoá đơn nhiều thuế mà sản phẩm chưa có thông tin thuế |
| BR-hdsan-09-004 | Phải bật ít nhất một trong hai thuộc tính tên sản phẩm (Tên sản phẩm chính / Tên biến thể) |
| BR-hdsan-09-005 | Giá trị loại hình phát hành của ecommerce: HSM tự động 0, HSM thủ công 1, Token mới tạo lập 2, HSM mới tạo lập 3, Tự động theo giờ 4 — **khác** quy ước hoá đơn POS (2 và 3 đổi chỗ) |
| BR-hdsan-09-006 | Kiểm tra trùng giờ phát hành so với giờ của cấu hình hoá đơn POS, không so với cấu hình ecommerce (Open question) |

##### C.4.9.4. Danh mục đầy đủ Toast/Popup — FR-ECOM-09

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Toast cảnh báo | Chọn giờ phát hành trùng giờ của cửa hàng | "Không được trùng với thời gian phát hành hóa đơn" | [ASSUMPTION: bỏ giờ vừa chọn] |
| 2 | Toast cảnh báo | Chưa chọn trạng thái đơn tạo hoá đơn | "Vui lòng chọn trạng thái đơn hàng tạo hóa đơn" | Không lưu |
| 3 | Toast cảnh báo | Tự động theo giờ nhưng chưa chọn giờ | "Lỗi thời gian tự động tạo hóa đơn" | Không lưu |
| 4 | Toast cảnh báo | Loại hình phát hành theo giờ nhưng chưa chọn giờ | "Lỗi thời gian phát hành hóa đơn" | Không lưu |
| 5 | Toast cảnh báo | Giờ phát hành trùng giờ tự động tạo | "Lỗi thời gian phát hành hóa đơn trùng thời gian tự động tạo hóa đơn" | Không lưu |
| 6 | Toast cảnh báo | Chưa chọn loại hình hoá đơn | "Vui lòng chọn loại hình hóa đơn" | Không lưu |
| 7 | Toast cảnh báo | Hoá đơn một thuế thiếu thuế suất | "Thuế xuất không được để trống" (nguyên văn nguồn, sai chính tả) | Không lưu |
| 8 | Toast cảnh báo | Chưa chọn đơn giá | "Vui lòng chọn đơn giá" | Không lưu |
| 9 | Toast cảnh báo | Chưa chọn khách hàng | "Vui lòng chọn khách hàng" | Không lưu |
| 10 | Toast cảnh báo | Chưa chọn hình thức thanh toán | "Vui lòng chọn hình thức thanh toán" | Không lưu |
| 11 | Toast cảnh báo | Chọn "khác" nhưng chưa nhập | "Vui lòng nhập hình thức thanh toán khác" | Không lưu |
| 12 | Toast cảnh báo | Chưa chọn loại chiết khấu | "Loại chiết khấu không được để trống" | Không lưu |
| 13 | Toast cảnh báo | Chưa nhập giá trị chiết khấu sản phẩm | "Giá trị chiết khấu sản phẩm không được để trống" | Không lưu |
| 14 | Toast cảnh báo | Chưa nhập phí vận chuyển | "Phí vận chuyển không được để trống" | Không lưu |
| 15 | Toast cảnh báo (màn cha) | Tự động tạo ≠ Thủ công, hoá đơn một thuế, chưa chọn công thức đơn giá | "Không thể chọn tạo đơn hàng tự động. Để tạo đơn hàng, Đơn giá sản phẩm trước thuế vui lòng chọn tính toán theo công thức để đảm bảo hóa đơn chính xác!" | Không lưu |
| 16 | Toast cảnh báo (màn cha) | Tự động tạo ≠ Thủ công, hoá đơn nhiều thuế | "Không thể chọn tạo đơn hàng tự động do chưa có thông tin thuế của sản phẩm!" | Không lưu |
| 17 | Toast cảnh báo (màn cha) | Tắt cả hai thuộc tính tên sản phẩm | "Vui lòng chọn ít nhất 1 trong 2 thuộc tính tên sản phẩm (Tên sản phẩm chính hoặc Tên biến thể)" | Không lưu |
| 18 | Toast thành công | Lưu thành công | Nội dung `message[0].message` do BE trả — **không tra được nguyên văn** (chưa đọc BE lưu cấu hình) | — |
| 19 | Pop-up cảnh báo | Chuyển tab / rời màn khi đã đổi dữ liệu | Tiêu đề "Cảnh báo": "Dữ liệu đã bị thay đổi, bạn có muốn lưu lại?" — nút "Hủy bỏ", "Đồng ý" | Đồng ý → lưu |
| 20 | Toast lỗi (interceptor) | BE từ chối lưu | Nội dung lỗi BE — **không tra được nguyên văn** (chưa đọc BE lưu cấu hình) | — |

#### C.4.10. FR-ECOM-10 – Toast/Pop-up dùng chung (cảnh báo cấu hình hoá đơn, interceptor, toast AI)

##### C.4.10.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Pop-up | "Cảnh báo cấu hình hóa đơn" | Hiện khi mở màn Hoá đơn sàn (và Đơn hàng sàn, Đơn trả hàng sàn, Dashboard, Quản lý, Đồng bộ sản phẩm, Ghép cặp, Báo cáo doanh thu) nếu cấu hình hoá đơn có lỗi |
| 2 | Nút | "Để sau", "Kiểm tra lại", "Xác nhận", nút theo từng cảnh báo | Xem bảng |
| 3 | Toast AI | Thẻ đỏ (!) + "Hỏi trợ lý AI" | Xem 4.0 |

##### C.4.10.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục tiêu | Cảnh báo sớm cấu hình hoá đơn lỗi và thống nhất cách hiển thị lỗi |
| Actor | Hệ thống |
| Điều kiện tiên quyết | Cửa hàng dùng dịch vụ EI và có mẫu số hoá đơn trong cấu hình hoá đơn POS |
| Hậu điều kiện | Pop-up cảnh báo hiển thị (kết quả kiểm tra được lưu đệm 30 phút) |

**Main flow**

| Bước | Actor | Hành động | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1 | Người dùng | Mở một trong các màn kể trên | Hệ thống kiểm tra tài khoản kết nối, loại hình ký, chứng thư số, mẫu số, số lượng hoá đơn |
| 2 | Hệ thống | Có cảnh báo | Hiện pop-up liệt kê từng cảnh báo kèm nút xử lý |
| 3 | Người dùng | "Cập nhật…" / "Mở EasyInvoice" / "Để sau" | Chuyển đến màn xử lý hoặc đóng |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Request không phải GET lỗi | Toast interceptor (xem bảng) | — |

##### C.4.10.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hdsan-10-001 | Pop-up readiness dùng cấu hình hoá đơn **POS** để xác định có kiểm tra hay không, nhưng khi tra loại hình phát hành thì dùng cấu hình **ecommerce** |
| BR-hdsan-10-002 | Thời hạn xử lý cảnh báo 12 giờ; sau đó hệ thống tự khoá tạo đơn hàng |
| BR-hdsan-10-003 | Chỉ một toast "quá nhiều yêu cầu" tại một thời điểm |
| BR-hdsan-10-004 | Request GET không hiện toast lỗi tự động |

##### C.4.10.4. Danh mục đầy đủ Toast/Popup — FR-ECOM-10

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Pop-up cảnh báo | Có cảnh báo cấu hình hoá đơn | Tiêu đề "Cảnh báo cấu hình hóa đơn"; lưu ý "Vui lòng xử lý toàn bộ cảnh báo trong vòng 12 giờ. Nếu quá thời hạn, hệ thống sẽ tự động khóa tính năng tạo đơn hàng." hoặc "Lưu ý: Quý khách cần xử lý toàn bộ cảnh báo trước {time} ngày {date} để đảm bảo tính năng tạo đơn hàng không bị gián đoạn. Sau thời hạn trên, hệ thống sẽ tự động khóa tính năng này."; nút "Để sau", "Kiểm tra lại" (khi có cảnh báo cấu hình → chuyển màn cấu hình ecommerce), "Xác nhận" | Đóng / chuyển màn |
| 2 | Cảnh báo (mục trong pop-up) | Tài khoản kết nối hoá đơn sai/hết hiệu lực | "Tài khoản kết nối hóa đơn không đúng" — "Tài khoản kết nối hóa đơn chưa hợp lệ hoặc đã hết hiệu lực. Bạn cập nhật lại thông tin kết nối để tiếp tục phát hành hóa đơn và đồng bộ trạng thái hóa đơn." — nút "Cập nhật ngay" | Chuyển màn cấu hình hoá đơn |
| 3 | Cảnh báo (mục) | Loại hình phát hành không hỗ trợ khi ký token | "Loại hình phát hành hóa đơn không được hỗ trợ" — "Loại hình phát hành hóa đơn {method} không được hỗ trợ khi chọn ký token trên hệ thống hóa đơn. Bạn cần cập nhật lại Loại hình phát hành hóa đơn hoặc chọn lại loại ký trên trang hóa đơn EasyInvoice" — nút "Cập nhật loại hình" | Chuyển màn cấu hình ecommerce |
| 4 | Cảnh báo (mục) | Chứng thư số không hợp lệ | "Chứng thư số không hợp lệ" — "Chứng thư số không hợp lệ, bạn cần đăng ký lại hoặc chọn chứng thư số hợp lệ trên trang EasyInvoice" — nút "Mở EasyInvoice" | Mở EasyInvoice ở tab mới |
| 5 | Cảnh báo (mục) | Chứng thư số hết hạn | "Chứng thư số hết hạn" (tiêu đề và mô tả cùng chữ) | — |
| 6 | Cảnh báo (mục) | Lỗi chứng thư số khác | Tiêu đề = thông điệp lỗi do dịch vụ hoá đơn trả (không cố định) | — |
| 7 | Cảnh báo (mục) | Lỗi mẫu số | Tiêu đề = thông điệp lỗi do dịch vụ trả; "Cập nhật mẫu số hoá đơn đang dùng." — nút "Cập nhật mẫu số" | Chuyển màn cấu hình |
| 8 | Cảnh báo (mục) | Hết số lượng hoá đơn | "Gói hóa đơn đã hết số lượng" — "Gia hạn gói để tiếp tục phát hành hóa đơn." | — |
| 9 | Cảnh báo (mục) | Cấu hình thiếu / bị chặn | "Cấu hình hóa đơn chưa đầy đủ hoặc đã bị chặn phát hành hóa đơn" — "Cấu hình hóa đơn chưa đầy đủ hoặc đã bị chặn phát hành hóa đơn, vui lòng kiểm tra và cập nhật lại thông tin." | — |
| 10 | Toast lỗi | Mất mạng khi POST/PUT/DELETE/PATCH | "Mất kết nối internet, vui lòng kiểm tra lại đường truyền và thử lại sau." | — |
| 11 | Toast lỗi | HTTP 429 | "Bạn đang thực hiện quá nhiều yêu cầu trong thời gian ngắn. Vui lòng thử lại sau." | Chỉ hiện một toast |
| 12 | Toast lỗi có liên kết | Lỗi `CANCEL_BILL_CHECK_INVOICE_UNAUTHORIZED` | "Thông tin tài khoản kết nối hóa đơn không hợp lệ. Vui lòng cập nhật để tiếp tục hủy đơn hàng." + liên kết "Tại đây" | Chuyển cấu hình |
| 13 | Pop-up | Phiên đăng nhập hết hạn | Tiêu đề "Đăng nhập thất bại": "Phiên đăng nhập của quý khách đã hết hạn. Quý khách vui lòng đăng nhập lại để tiếp tục sử dụng phần mềm." | Về màn đăng nhập |
| 14 | Pop-up | Dùng thử hết hạn | "Thời hạn dùng thử của phần mềm ĐÃ HẾT HẠN. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." | — |
| 15 | Pop-up | Tài khoản bị khoá / hết hạn | "Tài khoản của bạn đã bị khóa hoặc hết hạn phần mềm. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." | — |
| 16 | Pop-up | Chưa thanh toán phí | "Tài khoản của bạn đã bị khóa do chưa thanh toán phí phần mềm. Để tiếp tục sử dụng, vui lòng liên hệ 190056565 để được hỗ trợ thanh toán. Xin cảm ơn!" | — |
| 17 | Pop-up | Công ty bị xoá | "Công ty không tồn tại, vui lòng kiểm tra lại tài khoản đăng nhập" | — |
| 18 | Toast lỗi | Gói dịch vụ không hỗ trợ sàn TMĐT | "Chức năng liên quan đến sàn TMĐT không được hỗ trợ trong gói dịch vụ hiện tại của bạn. Vui lòng nâng cấp gói để sử dụng." | — |
| 19 | Toast lỗi (interceptor) | Mọi lỗi POST/PUT/DELETE khác | Tiêu đề "Thông báo"; nội dung = thông điệp BE hoặc mã thô | — |
| 20 | Toast AI | Lỗi được màn bắt riêng (xem các FR) | Nội dung lỗi; nút "Hỏi trợ lý AI" | Mở chatbot kèm mã lỗi |
| 21 | Toast lỗi kết nối gian hàng | Gian hàng hết hạn kết nối | "Gian hàng {{ shopName }} đang hết hạn kết nối, vui lòng kết nối lại." | [ASSUMPTION: chỉ đọc nguồn chuỗi; chưa xác định có hiện ở các màn hoá đơn sàn] |

### C.5. Luồng ảnh hưởng

Chưa có tài liệu Phân tích ảnh hưởng; quan sát sơ bộ từ code [ASSUMPTION]:

| Luồng | Ảnh hưởng |
| :---- | :---- |
| Màn Đơn hàng sàn / Đơn trả hàng sàn | Nút xuất hoá đơn mở FR-ECOM-07; đơn đã có hoá đơn chuyển sang FR-ECOM-01; sau khi xuất, danh sách đơn tải lại |
| Cấu hình hoá đơn POS (EasyInvoice) | Readiness (FR-ECOM-10) và kiểm tra ký token (FR-ECOM-03) dựa cấu hình POS → thay đổi cấu hình POS ảnh hưởng hoá đơn sàn |
| Tác vụ nền (task log) | Phát hành, kiểm tra trạng thái CQT, xoá hoá đơn chưa ký, gửi thông báo sai sót đều chạy nền; kết quả cập nhật bất đồng bộ |
| Thông báo hệ thống (chuông) | Mở FR-ECOM-08 hoặc FR-ECOM-01 tuỳ loại thông báo |
| Đồng bộ đơn hàng sàn / webhook | Sinh thông báo `WEBHOOK_ORDER` dẫn đến FR-ECOM-08 |
| Đơn trả hàng | Dùng luồng xuất hoá đơn điều chỉnh; yêu cầu hoá đơn gốc hợp lệ |

### C.6. Ghi chú kỹ thuật & Open questions (cần PO/Dev/Test xác nhận)

#### C.6.1. Về nguồn bản dịch lỗi BE

| # | Nội dung | Mức |
| :---- | :---- | :---- |
| 1 | Module `easypos-ecommerce` chỉ có `messages_vi.properties` riêng (24 dòng, không có khoá hoá đơn). Cấu hình nạp `i18n_custom/messages_vi.properties` của thư viện nằm ở gói không được module này quét → các file được nêu (libs, backend) **có thể không áp dụng** cho `/api/e-commerce/invoice/*`; nội dung tiếng Việt thực tế lấy từ hằng số `_VI` trong code module. Chưa xác minh bằng chạy app. [ASSUMPTION] | Cao |
| 2 | Lỗi nghiệp vụ kiểu "không tìm thấy" được trả HTTP **404** (không phải 400), lỗi chung trả HTTP **417** với mã thô `EXCEPTION_ERROR` làm mất thông điệp cụ thể (vd. "Trạng thái đơn hàng không hợp lệ", "Tài khoản không hợp lệ", "Mật khẩu đang bỏ trống") | Trung bình |
| 3 | Thư viện `easypos-libs-v0` không phải git repo → không biết phiên bản | Thấp |
| 4 | Mã `INVOICE_PRODUCT_VAT_RATE_INVALID` và `BILLS_INVALID` hiện **mã thô**/không đúng chữ do truyền sai/ngược tham số khi ném lỗi | Trung bình |
| 5 | Các yêu cầu có kiểm tra dữ liệu bắt buộc dùng thông điệp ở dạng chuỗi JSON `{"code":…,"message":…}`; chưa rõ FE có tách `message` ra hay hiện nguyên chuỗi | Trung bình |

#### C.6.2. Điểm lệch / lỗi / nghi vấn

| # | Nội dung | Mức |
| :---- | :---- | :---- |
| 1 | **Banner cảnh báo có thể không bao giờ hiện:** FE gọi `GET /e-commerce/invoice/get-status-recent` (không có id công ty) trong khi BE khai báo `/get-status-recent/{comId}` → nhiều khả năng 404, và vì là GET nên lỗi im lặng. Ngoài ra màn không truyền dữ liệu cấu hình công ty cho banner nên banner "Cấu hình hóa đơn chưa đầy đủ, còn thiếu…" cũng không bao giờ hiện ở màn này | Cao |
| 2 | **Quyền chỉ ẩn ở FE:** toàn bộ kiểm tra quyền ở tầng API hoá đơn sàn đã bị comment; API cập nhật/xuất/chi tiết không có kiểm tra quyền; biểu tượng Xoá không có kiểm tra quyền ở FE. Gọi API trực tiếp có thể xoá/sửa/phát hành không cần quyền | Cao |
| 3 | **Phát hành ký token kiểm tra sai cấu hình:** bước vào so sánh với cấu hình ecommerce (giá trị 2 = Token mới tạo lập) nhưng bước xác nhận lại so sánh cấu hình hoá đơn POS (giá trị 3 = Token mới tạo lập) — hai bộ giá trị đổi chỗ nhau → có thể chạy sai nhánh. Luồng ký token còn có phép gán thay vì so sánh dịch vụ (`= 'VTE'`) làm điều kiện luôn đúng, và bỏ qua chi tiết phản hồi | Cao |
| 4 | Toast thành công khi phát hành 1 hoá đơn hiện mã thô "SUCCESS" (BE trả mã làm lý do, không có chữ tiếng Việt) | Trung bình |
| 5 | Mỗi lần mở PDF hiện toast "Gửi dữ liệu thành công" (nội dung dành cho "gửi dữ liệu", sai ngữ cảnh) | Thấp |
| 6 | Màn danh sách không kiểm tra readiness trước khi phát hành (chỉ khi mở trang) | Trung bình |
| 7 | Modal Thông báo sai sót đóng ngay sau khi gửi, trước khi có phản hồi → lỗi chỉ hiện qua toast; người dùng phải mở lại từ thông báo để thử lại (chưa rõ thông báo còn hay không) | Trung bình |
| 8 | Toast trùng lặp: modal Xuất hoá đơn khi `status=false` (interceptor + Toast AI); phát hành hàng loạt khi lỗi HTTP (interceptor + Toast AI) | Thấp |
| 9 | Không nhất quán kiểm tra: Sửa hoá đơn dừng ở lỗi đầu tiên (1 toast), Xuất hoá đơn hiện toast cho mọi lỗi cùng lúc | Thấp |
| 10 | Mã chết / hàm không có API: hàm xuất Excel chi tiết cũ (dùng API xuất của hoá đơn POS) không gắn giao diện; hai hàm FE gọi `/e-commerce/invoice/publish` và `/e-commerce/invoice/modify/{id}` không có endpoint BE tương ứng và không được dùng | Thấp |
| 11 | Chữ nguồn sai/thiếu: "Ngày tạo hóa đơn được để trống" (thiếu "không"), "Thuế xuất không được để trống" (xuất → suất), "stauts" trong thông điệp BE, "Có lỗi xảy ra lúc yêu cầu xuất excel khách hàng/nhà cung cấp!!" (mã chết, sai ngữ cảnh) | Thấp |
| 12 | Một số chữ hard-code tiếng Việt, không qua i18n (modal xác nhận xuất hoá đơn, xác nhận xoá trên mobile, tiêu đề "Thông tin hóa đơn", placeholder hình thức thanh toán khác…) → không đổi được ngôn ngữ | Thấp |
| 13 | Pop-up xác nhận kiểu `ConfirmExitDialog` bỏ qua chữ nút truyền vào và luôn hiện "Xác nhận" | Thấp |
| 14 | Trang Sửa hoá đơn: khi rời trang chọn "Hủy bỏ" thì chuyển sang chế độ xem nhưng vẫn cho rời trang (trái kỳ vọng "ở lại") | Thấp |
| 15 | Nút "Gửi" của modal Gửi mail vẫn bấm được khi email sai; BE từ chối với chữ khác tooltip FE ("EasyInvoice: Email không hợp lệ" ≠ "Email không hợp lệ") | Thấp |
| 16 | Biểu tượng Xoá cho hoá đơn mới tạo lập (trạng thái 0) chỉ hiện với dịch vụ EI; thông điệp thành công khác nhau theo trạng thái ("Xóa hóa đơn thành công" / "Xoá hoá đơn mới tạo lập thành công") | Thấp |
| 17 | Kiểm tra trùng giờ phát hành ở màn cấu hình ecommerce so với giờ của cấu hình hoá đơn POS | Trung bình |
| 18 | Màn cấu hình: desktop kiểm tra 2 lần với 2 bộ quy tắc khác nhau, mobile chỉ 1 bộ → kết quả kiểm tra khác nhau theo thiết bị. Không kiểm tra quyền trên màn cấu hình | Trung bình |
| 19 | BE cập nhật hoá đơn không thấy ràng buộc trạng thái (hoá đơn đã phát hành vẫn có thể bị sửa nếu gọi API trực tiếp) [ASSUMPTION] | Trung bình |
| 20 | Màn danh sách không giới hạn khoảng ngày ở BE (FE chỉ giới hạn 1 năm), khác màn POS | Thấp |

#### C.6.3. Phần chưa đọc / chưa chắc

| # | Nội dung | Mức |
| :---- | :---- | :---- |
| 1 | Chưa đọc BE lưu cấu hình hoá đơn gian hàng và BE đồng bộ/tạo hoá đơn tự động → thông điệp BE của FR-ECOM-09 không tra được | Trung bình |
| 2 | Chưa đọc đầy đủ logic xem trước đơn (preview-from-order) và tạo hoá đơn hàng loạt (create) của BE | Thấp |
| 3 | Không chạy app nên mọi mô tả hiển thị (bố cục, tooltip, chữ nút) dựa trên code | Thấp |
| 4 | Chưa xác minh toast "Gian hàng … đang hết hạn kết nối" có hiện ở các màn hoá đơn sàn hay không; tiêu đề modal Thông báo sai sót chưa tra nguyên văn | Thấp |


---

## PHẦN D — SRS Cấu hình hoá đơn


### Tài liệu liên quan

| Loại | Đường dẫn / nguồn |
|---|---|
| FE - khung màn hình | `src/main/webapp/app/pages/invoice/invoice-configuration/invoice-configuration.component.{ts,html}` |
| FE - kết nối HĐĐT | `.../invoice-configuration/e-invoice-config/*`, `.../url-invoice-modal/*`, `.../remind-config-modal/*` |
| FE - bán hàng | `.../invoice-configuration/sale-configuration/*` |
| FE - sản phẩm / khách hàng / thông báo / HKD | `.../invoice-configuration/product-configuration/*`, `customer-config/*`, `notification-config/*`, `hkd-config/*` |
| FE - nhà thuốc | `.../invoice-configuration/pharma-config/*` (kèm `modal-guide-update-product`) |
| FE - kết nối ngân hàng | `.../invoice-configuration/bank-connect/*` (BIDV, TCB, VCB, modal QR, huỷ TCB, xác nhận OTP) |
| FE - thông tin cửa hàng | `.../invoice-configuration/store-info/*` |
| FE - kết nối Cơ quan Thuế | `.../invoice-configuration/tax-connection/*` |
| FE - interceptor lỗi dùng chung | `src/main/webapp/app/core/interceptor/response.interceptor.ts` (+ `modal.const.ts`) |
| FE - route | `app.routing.constants.ts` (INVOICE_CONFIG = `config/invoice/config`) |
| BE - API cấu hình | `easypos-backend/.../resource/ConfigManagementResource` và service tương ứng |
| BE - ngân hàng | `easypos-bank/.../controllers/BasePaymentResource`, `PaymentGatewayManagementResource`, `services/impl/payment/BasePaymentGatewayImpl`, `TCBBankService`, `VCBBankService`, `OnboardingStatusServiceIpml` |
| BE - nhà thuốc | `easypos-pharma/.../controllers/NationalPharmaController` |
| BE - thông báo | `easypos-account/.../ConfigController` (`/v1/accounts/notifications/configs`) |
| i18n | FE `i18n/vi/*.json`; BE `messages_vi.properties` (3 file nêu ở frontmatter) |

**Lưu ý về nguồn đầu vào và phạm vi**

- Tài liệu được viết **chỉ bằng đọc code**, không chạy ứng dụng, không sửa code. Hành vi thực tế (đặc biệt phần popup/toast do thư viện, phần dữ liệu cấu hình theo ngành nghề) cần được QA xác nhận khi chạy thật.
- Nội dung "nguyên văn" lấy từ file i18n FE hoặc chuỗi cố định trong code FE/BE. Mã lỗi BE không có bản dịch trong các file `messages_vi.properties` được ghi là **(mã thô)**. Chỗ chưa đủ chứng cứ được gắn `[ASSUMPTION]`.
- Cùng một mã lỗi có thể có ở nhiều file `messages_vi.properties` với câu chữ khác nhau (ví dụ mã lỗi nhà thuốc). Tài liệu ghi bản dịch của module trực tiếp xử lý API.
- **Không** mô tả chi tiết (chỉ nhắc ở mức điều hướng): Cấu hình mẫu in (editor), cài đặt font, tích hợp vận chuyển, EB, kê khai thuế, danh sách nguồn thanh toán, nội dung modal "Chọn người dùng". Các khối này là component khác, chưa đọc hết.
- Màn hình gồm nhiều tab chọn bằng tham số `type`; mỗi tab/khối là một FR riêng. Không nêu tên class/hàm/số dòng trong thân tài liệu.

---

### D.1. Giới thiệu

#### D.1.1 Mục đích

Màn hình **Cấu hình hoá đơn** (route `config/invoice/config`) là nơi chủ cửa hàng/quản lý thiết lập: kết nối hệ thống hoá đơn điện tử (HĐĐT: EI/NGP/VTE), cấu hình thông tin hoá đơn, cấu hình bán hàng, sản phẩm, khách hàng, thông báo, hộ kinh doanh (HKD), nhà thuốc (CSDL Dược Quốc gia), kết nối ngân hàng/cổng thanh toán (BIDV/TCB/VCB), thông tin cửa hàng, định dạng số, kết nối Cơ quan Thuế và một số cấu hình theo ngành (xăng dầu, vàng, khách sạn).

#### D.1.2 Đối tượng sử dụng

| Vai trò | Mô tả |
|---|---|
| Chủ cửa hàng / quản lý | Có quyền `COMPANY_CONFIG_UPDATE` - sửa cấu hình (một số nút kiểm quyền ở FE) |
| Người dùng có quyền `COMPANY_CONFIG_NOTIFICATION` | Thấy tab Cấu hình thông báo |
| Người dùng khác | Có thể xem màn hình; nhiều nút Sửa/Cập nhật không kiểm quyền (xem mục 6) |

#### D.1.3 Phạm vi

Trong phạm vi: các tab 0, 1, 4, 5, 6, 7, 8, 12, 17, 18, 19, 25 và các khối phụ (gas, vàng, khách sạn, publish-invoice). Ngoài phạm vi: xem "Lưu ý về nguồn đầu vào và phạm vi".

#### D.1.4 Luồng tổng quan

```mermaid
flowchart TD
    A[Vào màn Cấu hình hoá đơn] --> B{Tab đang chọn}
    B -->|Tab 0| C[Kết nối HĐĐT - Panel tài khoản]
    C -->|Kết nối thành công, tài khoản mới| D[Modal Thông báo kết nối thành công]
    D --> E[Panel Cấu hình thông tin hoá đơn - bắt buộc lưu]
    E -->|Lưu thành công| F[Được rời tab]
    B -->|Tab khác| G{shouldConfigInvoiceInfo?}
    G -->|Có| H[Toast: Vui lòng cấu hình thông tin hóa đơn!]
    G -->|Không| I[Mở tab: Bán hàng / Sản phẩm / Khách hàng / Thông báo / HKD / Nhà thuốc / Ngân hàng / Thuế / ...]
```

---

### D.2. User Story

| ID | Là | Tôi muốn | Để |
|---|---|---|---|
| US-CFG-01 | Chủ cửa hàng | Kết nối tài khoản HĐĐT và cấu hình thông tin hoá đơn | Phát hành hoá đơn từ đơn hàng |
| US-CFG-02 | Chủ cửa hàng | Huỷ liên kết tài khoản HĐĐT | Đổi nhà cung cấp/tài khoản |
| US-CFG-03 | Chủ cửa hàng | Cấu hình bán hàng, sản phẩm, khách hàng, định dạng số | Vận hành bán hàng đúng nghiệp vụ |
| US-CFG-04 | Chủ cửa hàng | Cấu hình email nhận thông báo đơn hàng/hoá đơn | Theo dõi sự cố |
| US-CFG-05 | Hộ kinh doanh | Cấu hình phương thức tổng hợp doanh thu | Lập sổ doanh thu |
| US-CFG-06 | Nhà thuốc | Kết nối CSDL Dược Quốc gia và cấu hình tự động liên thông | Liên thông phiếu nhập/xuất |
| US-CFG-07 | Chủ cửa hàng | Kết nối/huỷ BIDV, TCB, VCB | Nhận thanh toán QR |
| US-CFG-08 | Chủ cửa hàng | Kết nối tài khoản Cơ quan Thuế | Tự động tải hoá đơn mua vào |

---

### D.3. Danh sách chức năng

| FR | Tên chức năng | Ưu tiên |
|---|---|---|
| FR-CFG-01 | Khung màn hình & điều hướng tab | Cao |
| FR-CFG-02 | Kết nối tài khoản HĐĐT (EI/NGP/VTE/MOBI) | Cao |
| FR-CFG-03 | Huỷ liên kết tài khoản HĐĐT | Cao |
| FR-CFG-04 | Cấu hình thông tin hoá đơn (mẫu số, loại hình, VAT, phát hành, thời gian, lý do) | Cao |
| FR-CFG-05 | Cập nhật đường dẫn hoá đơn (modal URL) | Trung bình |
| FR-CFG-06 | Modal nhắc cấu hình sau khi kết nối | Trung bình |
| FR-CFG-07 | Mã Cơ quan Thuế cấp (làm mới) | Thấp |
| FR-CFG-08 | Cấu hình bán hàng (gồm cân điện tử) | Cao |
| FR-CFG-09 | Cấu hình sản phẩm (mã vạch, hàng đặc thù) | Trung bình |
| FR-CFG-10 | Cấu hình khách hàng | Trung bình |
| FR-CFG-11 | Cấu hình thông báo | Trung bình |
| FR-CFG-12 | Cấu hình HKD | Trung bình |
| FR-CFG-13 | Kết nối CSDL Dược Quốc gia (nhà thuốc) | Cao |
| FR-CFG-14 | Kết nối ngân hàng / cổng thanh toán (BIDV, TCB, VCB) | Cao |
| FR-CFG-15 | Xác nhận OTP (BIDV) | Cao |
| FR-CFG-16 | Thông tin cửa hàng | Cao |
| FR-CFG-17 | Định dạng số | Trung bình |
| FR-CFG-18 | Kết nối Cơ quan Thuế | Trung bình |
| FR-CFG-19 | Các khối phụ theo ngành (gas, vàng, khách sạn, điều chỉnh phát hành) | Thấp |
| FR-CFG-20 | Toast/Pop-up dùng chung (interceptor, xác thực phiên) | Cao |

Ưu tiên: **Cao** = ảnh hưởng phát hành hoá đơn/thanh toán; **Trung bình** = cấu hình nghiệp vụ; **Thấp** = khối phụ theo ngành.

---

### D.4.0 Quy ước hiển thị Toast / Popup

- Toast do thư viện ngx-toastr. Toast có "Thông báo" ở tiêu đề là toast có tiêu đề; toast không ghi tiêu đề là toast không tiêu đề.
- **Interceptor chung** (áp cho mọi FR):
  - Yêu cầu không phải GET, không gắn cờ bỏ qua toast lỗi: khi BE lỗi, FE hiện toast lỗi tiêu đề "Thông báo", nội dung = thông điệp BE đầu tiên (đã dịch) hoặc mã lỗi nếu không có thông điệp (mã thô).
  - HTTP 200 nhưng `status=false`: cũng hiện toast lỗi như trên.
  - Yêu cầu GET lỗi: **không** hiện toast.
  - Mất mạng: toast `error.noInternet`; HTTP 429: toast `error.spam` (xem FR-CFG-20).
- Do đó một số lỗi hiện **toast kép** (toast của component + toast interceptor) - ghi ở Open questions.
- Cột "Nội dung hiển thị" trong mục x.4 là nguyên văn. `{...}` là giá trị biến.
- Ký hiệu loại: Toast-S (thành công), Toast-E (lỗi), Toast-W (cảnh báo), Popup (modal/ConfirmDialog), Inline (thông báo dưới ô nhập).

---

### FR-CFG-01 Khung màn hình & điều hướng tab

#### D.1.1 Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
|---|---|---|---|
| 1 | Menu trái | Danh sách tab | Tab chọn theo `type` (0 HĐĐT, 1 Bán hàng, 2 Mẫu in, 3 Nhân viên (gas), 4 Cửa hàng, 5 Định dạng số, 6 Ngân hàng, 7 Vàng, 8 Cơ quan Thuế, 9 CH/CHPT, 10 Khách sạn, 11 Font, 12 Sản phẩm, 13 Điều chỉnh phát hành (chỉ EI), 14 Vận chuyển, 15 EB, 16 Kê khai thuế, 17 Nhà thuốc, 18 Khách hàng, 19 HKD, 20 Nguồn thanh toán, 25 Thông báo) |
| 2 | Hiển thị theo điều kiện | Một số tab | Theo ngành nghề (gas=4, vàng=5, khách sạn=1/2/6, nhà thuốc), loại dịch vụ HĐĐT, mã công ty, quyền |
| 3 | Tab 6 | Cấu hình thanh toán điện tử | **Mục menu đang bị comment** → chỉ vào được bằng `?type=6` |

#### D.1.2 Luồng xử lý

| Hạng mục | Nội dung |
|---|---|
| Mục đích UC | Chuyển giữa các tab cấu hình, chặn rời khi chưa cấu hình thông tin hoá đơn |
| Điều kiện kích hoạt | Mở route INVOICE_CONFIG; bấm tab; rời route |

**Main flow**
1. Mở màn hình → hiển thị tab theo `type` trên URL (mặc định 0).
2. Bấm tab khác → nếu không bị chặn thì đổi nội dung; dữ liệu chưa lưu bị bỏ.

**Alternative flow**
- A1. Tham số `?type=N` trên URL → mở thẳng tab N.

**Exception flow**
| Mã | Điều kiện | Thông báo hiển thị |
|---|---|---|
| E1 | Cờ "cần cấu hình thông tin hoá đơn" bật và đổi sang tab khác 0 | Toast-E: "Vui lòng cấu hình thông tin hóa đơn!" |
| E2 | Cờ như E1 và rời route | Toast-E như E1, ở lại màn |

#### D.1.3 Quy tắc nghiệp vụ

- BR-cau-hinh-hoa-don-01-001: Sau khi kết nối tài khoản HĐĐT mới thành công, người dùng phải lưu Cấu hình thông tin hoá đơn trước khi sang tab khác hoặc rời màn.
- BR-cau-hinh-hoa-don-01-002: Hộp xác nhận "Dữ liệu thay đổi / Dữ liệu đã bị thay đổi, bạn có muốn lưu lại?" đang bị comment → đổi tab **mất dữ liệu chưa lưu mà không hỏi** (xem mục 6).

#### D.1.4 Danh mục toast/popup

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-E | Đổi tab khi cờ cần cấu hình bật | Vui lòng cấu hình thông tin hóa đơn! | Giữ nguyên tab |
| 2 | Toast-E | Rời route khi cờ bật | Vui lòng cấu hình thông tin hóa đơn! | Chặn rời |
| 3 | Popup (đã comment, không chạy) | Đổi tab khi dữ liệu thay đổi | Tiêu đề "Dữ liệu thay đổi"; "Dữ liệu đã bị thay đổi, bạn có muốn lưu lại?"; nút "Cập nhật" | Không chạy - chỉ ghi nhận |

---

### FR-CFG-02 Kết nối tài khoản HĐĐT (EI/NGP/VTE/MOBI)

#### D.2.1 Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
|---|---|---|---|
| 1 | Badge | "Đăng nhập thành công" / "Đăng nhập thất bại" | Theo trạng thái login |
| 2 | Link | Đường dẫn hoá đơn | Ẩn với VTE; kèm nút "Cập nhật đường dẫn" (FR-CFG-05) |
| 3 | Select (*) | Hệ thống hoá đơn | Chỉ có EI, NGP, VTE (MOBI không chọn được ở dropdown - xem mục 6) |
| 4 | Input (*) | Tài khoản | |
| 5 | Input (*) | Mật khẩu | Có nút hiện/ẩn |
| 6 | Text | "Bạn đang sử dụng hệ thống hóa đơn điện tử {{serviceName}}. Xem thêm thông tin chi tiết truy cập" + link đăng nhập hệ thống hoá đơn/Cục Thuế | |
| 7 | Nút | Sửa / Hủy | Kiểm quyền COMPANY_CONFIG_UPDATE |
| 8 | Nút | Xóa liên kết (FR-CFG-03) | Hiện khi đã lưu account/url/password (VTE bỏ qua url) |
| 9 | Nút | Kết nối | |

#### D.2.2 Luồng xử lý

| Hạng mục | Nội dung |
|---|---|
| Mục đích UC | Kết nối tài khoản HĐĐT để phát hành hoá đơn |
| Điều kiện kích hoạt | Bấm "Sửa", nhập thông tin, bấm "Kết nối" |

**Main flow**
1. Chọn hệ thống, nhập tài khoản, mật khẩu (và đường dẫn nếu không phải VTE).
2. FE kiểm tra bắt buộc → gọi cập nhật kết nối.
3. BE kiểm tra URL/tên miền theo hệ thống, đăng nhập thử tới nhà cung cấp (EI/NGP; VTE sinh token).
4. Thành công: toast "Cập nhật thông tin thành công!"; trạng thái "Đăng nhập thành công".
5. Nếu tài khoản khác tài khoản cũ: reset mẫu số, loại hình, VAT, phương thức, thời gian; mở modal nhắc cấu hình (FR-CFG-06) và bật cờ bắt buộc lưu thông tin hoá đơn.

**Alternative flow**
- A1. Cùng tài khoản: chỉ cập nhật, không reset cấu hình.
- A2. EI không nhập thông tin: BE dùng EI mặc định và lấy URL theo username/mã số thuế.

**Exception flow**
| Mã | Điều kiện | Thông báo hiển thị |
|---|---|---|
| E1 | Chưa chọn hệ thống | Toast-E: "Vui lòng chọn hệ thống hóa đơn!" |
| E2 | Chưa nhập đường dẫn (không phải VTE) | Toast-E: "Vui lòng nhập đường dẫn!" |
| E3 | Chưa nhập tài khoản | Toast-E: "Vui lòng nhập tài khoản!" |
| E4 | Chưa nhập mật khẩu | Toast-E: "Vui lòng nhập mật khẩu!" |
| E5 | BE: URL sai định dạng | "Đường dẫn không đúng định dạng." |
| E6 | BE: tên miền không khớp hệ thống | "Cấu hình đến hệ thống Hóa đơn điện tử không chính xác (sai hệ thống)" |
| E7 | BE: đăng nhập nhà cung cấp thất bại | "Đăng nhập hệ thống hóa đơn điện tử thất bại" (hoặc thông điệp thô của nhà cung cấp EI/NGP) |
| E8 | BE: công ty không tồn tại | "Công ty không tồn tại" |

#### D.2.3 Quy tắc nghiệp vụ

- BR-cau-hinh-hoa-don-02-001: Tài khoản, mật khẩu, hệ thống bắt buộc; đường dẫn bắt buộc trừ VTE.
- BR-cau-hinh-hoa-don-02-002: EI phải chứa miền softdreams/easyinvoice; NGP phải chứa miền ngogiaphat.
- BR-cau-hinh-hoa-don-02-003: Đổi tài khoản (username) → reset toàn bộ cấu hình thông tin hoá đơn.
- BR-cau-hinh-hoa-don-02-004: Đăng nhập lỗi → trạng thái "Đăng nhập thất bại".
- BR-cau-hinh-hoa-don-02-005: Mật khẩu lưu dạng có thể giải mã và FE hiển thị lại trong ô mật khẩu (xem mục 6).

#### D.2.4 Danh mục toast/popup

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-E | Chưa chọn hệ thống | Vui lòng chọn hệ thống hóa đơn! | Không gọi BE |
| 2 | Toast-E | Thiếu đường dẫn (non-VTE) | Vui lòng nhập đường dẫn! | Không gọi BE |
| 3 | Toast-E | Thiếu tài khoản | Vui lòng nhập tài khoản! | Không gọi BE |
| 4 | Toast-E | Thiếu mật khẩu | Vui lòng nhập mật khẩu! | Không gọi BE |
| 5 | Toast-S | Kết nối thành công | Cập nhật thông tin thành công! | Trạng thái Đăng nhập thành công |
| 6 | Toast-E (interceptor) | BE lỗi URL | Đường dẫn không đúng định dạng. | loginStatus = thất bại |
| 7 | Toast-E (interceptor) | BE sai tên miền hệ thống | Cấu hình đến hệ thống Hóa đơn điện tử không chính xác (sai hệ thống) | loginStatus = thất bại |
| 8 | Toast-E (interceptor) | Đăng nhập nhà cung cấp lỗi / VTE lấy token lỗi | Đăng nhập hệ thống hóa đơn điện tử thất bại | loginStatus = thất bại |
| 9 | Toast-E (interceptor) | EI/NGP trả thông điệp thô | `{thông điệp của nhà cung cấp}` | loginStatus = thất bại |
| 10 | Toast-E (interceptor) | Công ty không tồn tại | Công ty không tồn tại | - |
| 11 | Popup | Tài khoản mới kết nối | Xem FR-CFG-06 | Reset cấu hình |

---

### FR-CFG-03 Huỷ liên kết tài khoản HĐĐT

#### D.3.1 Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
|---|---|---|---|
| 1 | Nút | Xóa liên kết | Ở panel tài khoản |
| 2 | ConfirmDialog (md) | "Thông báo" - "Bạn có chắc chắn muốn hủy liên kết hóa đơn?" - nút "Hủy"/"Xóa" (danger) | |

#### D.3.2 Luồng xử lý

| Hạng mục | Nội dung |
|---|---|
| Mục đích UC | Ngắt kết nối HĐĐT |
| Điều kiện kích hoạt | Bấm "Xóa liên kết" |

**Main flow**
1. Bấm "Xóa liên kết" → ConfirmDialog.
2. Bấm "Xóa" → FE gọi cập nhật kết nối với service/url/username/password = null.
3. BE reset cấu hình, xoá mã CQT nếu không có chi nhánh, xoá cache, đồng bộ CRM.
4. FE toast "Cập nhật thông tin thành công!".

**Alternative flow**: A1. Bấm "Hủy" → đóng dialog.

**Exception flow**
| Mã | Điều kiện | Thông báo hiển thị |
|---|---|---|
| E1 | Công ty không tồn tại | "Công ty không tồn tại" |

#### D.3.3 Quy tắc nghiệp vụ

- BR-cau-hinh-hoa-don-03-001: Huỷ liên kết đặt lại toàn bộ cấu hình thông tin hoá đơn.
- BR-cau-hinh-hoa-don-03-002: Màn này dùng API cập nhật kết nối với giá trị rỗng; API xoá riêng (thông báo BE "Xóa liên kết dịch vụ hóa đơn điện tử thành công") có tồn tại nhưng FE màn này không dùng (xem mục 6).

#### D.3.4 Danh mục toast/popup

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Popup | Bấm Xóa liên kết | Thông báo / Bạn có chắc chắn muốn hủy liên kết hóa đơn? / Hủy - Xóa | Xóa: gọi BE |
| 2 | Toast-S | Huỷ thành công | Cập nhật thông tin thành công! | Làm sạch form |
| 3 | Toast-E (interceptor) | Công ty không tồn tại | Công ty không tồn tại | - |

---

### FR-CFG-04 Cấu hình thông tin hoá đơn

#### D.4.1 Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
|---|---|---|---|
| 1 | Input + nút làm mới | Mã CQT cấp | Xem FR-CFG-07 |
| 2 | Input | Ký hiệu | Chỉ VTE |
| 3 | Select | Mẫu số ký hiệu | Bắt buộc khi đăng nhập thành công; chỉ mẫu trạng thái hợp lệ; tiền tố '1'/'2' giới hạn loại hình hoá đơn |
| 4 | Select | Loại hình hoá đơn | |
| 5 | Select | % VAT | Chỉ khi loại hình = 1; không có giá trị: "Giá trị không hợp lệ" |
| 6 | Select | Loại hình phát hành | Khoá (không sửa) khi đã có giá trị (xem E6) |
| 7 | Multi-select | Thời gian phát hành | 00:00-23:00 từng giờ; bắt buộc khi phát hành tự động |
| 8 | Textarea (chỉ EI) | Lý do thay thế/điều chỉnh mặc định | Có mô tả |
| 9 | Nút | Sửa / Hủy / Cập nhật | |

#### D.4.2 Luồng xử lý

| Hạng mục | Nội dung |
|---|---|
| Mục đích UC | Thiết lập mẫu số, loại hình, VAT, phương thức & giờ phát hành |
| Điều kiện kích hoạt | Bấm "Sửa" ở panel Cấu hình thông tin hóa đơn |

**Main flow**
1. Chọn mẫu số → FE kiểm tra trạng thái mẫu; lọc loại hình theo tiền tố.
2. Chọn loại hình, VAT (nếu cần), phương thức, thời gian.
3. Bấm "Cập nhật" → FE kiểm tra → gọi BE cập nhật.
4. BE lưu; FE toast "Cập nhật thông tin thành công!"; tắt cờ bắt buộc cấu hình.

**Alternative flow**
- A1. Hủy khi cờ bắt buộc còn bật → toast "Vui lòng cấu hình thông tin hóa đơn!" và vẫn ở chế độ sửa.
- A2. MOBI: bỏ lựa chọn "Token mới tạo lập", mặc định HSM tự động.

**Exception flow**
| Mã | Điều kiện | Thông báo hiển thị |
|---|---|---|
| E1 | Mẫu số không hợp lệ | Toast-E (tiêu đề Thông báo): "Mẫu số không hợp lệ. Vui lòng cập nhật Cấu hình hóa đơn điện tử" |
| E2 | Ký hiệu trống (VTE) | Inline: "Ký hiệu không được bỏ trống" |
| E3 | Mẫu số ký hiệu trống | Inline: "Mẫu số ký hiệu không được bỏ trống" |
| E4 | Loại hình hoá đơn trống | Inline: "Loại hình hoá đơn không được bỏ trống" |
| E5 | VAT trống | Inline: "Giá trị phần trăm thuế GTGT không được bỏ trống" |
| E6 | Click vào Loại hình phát hành khi đã set và đang không cho sửa | Popup: "Thông báo" / "Loại hình phát hành hóa đơn không được phép sửa. Vui lòng liên hệ hỗ trợ" |
| E7 | Loại hình phát hành trống | Inline: "Loại hình phát hành hóa đơn không được bỏ trống" |
| E8 | Thời gian trống (phát hành tự động) | Inline: "Thời gian không để trống" |
| E9 | BE: thuế suất trống | "Thuế xuất không được để trống" |
| E10 | BE: thời gian phát hành trống | "Thời gian phát hành hoá đơn không được để trống" |
| E11 | BE: ký hiệu trống (VTE) | "Kí hiệu hoá đơn không được để trống" |
| E12 | BE: loại hình phát hành null | "Loại hình phát hành hoá đơn không được để trống" |
| E13 | BE: loại hình hoá đơn null | "Loại hình hoá đơn không được để trống" |

#### D.4.3 Quy tắc nghiệp vụ

- BR-cau-hinh-hoa-don-04-001: Mẫu số phải ở trạng thái hợp lệ (VALID_1/VALID_2), nếu không thì bỏ chọn và báo lỗi.
- BR-cau-hinh-hoa-don-04-002: Mẫu bắt đầu '1' hoặc '2' giới hạn loại hình hoá đơn tương ứng.
- BR-cau-hinh-hoa-don-04-003: VAT chỉ hiển thị/bắt buộc khi loại hình = 1.
- BR-cau-hinh-hoa-don-04-004: Thời gian bắt buộc khi phát hành tự động.
- BR-cau-hinh-hoa-don-04-005: Loại hình phát hành đã đặt không được sửa (liên hệ hỗ trợ) khi đang ở chế độ sửa và giá trị cũ đã tồn tại.
- BR-cau-hinh-hoa-don-04-006: Doanh nghiệp xăng dầu có thêm kiểm tra khung giờ phát hành ở BE (mã lỗi chưa tra được bản dịch - ghi (mã thô)).

#### D.4.4 Danh mục toast/popup

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-E (có tiêu đề Thông báo) | Chọn mẫu số không hợp lệ | Mẫu số không hợp lệ. Vui lòng cập nhật Cấu hình hóa đơn điện tử | Xoá lựa chọn |
| 2 | Inline | Ký hiệu trống (VTE) | Ký hiệu không được bỏ trống | Chặn lưu |
| 3 | Inline | Mẫu số trống | Mẫu số ký hiệu không được bỏ trống | Chặn lưu |
| 4 | Inline | Loại hình hoá đơn trống | Loại hình hoá đơn không được bỏ trống | Chặn lưu |
| 5 | Inline | VAT trống | Giá trị phần trăm thuế GTGT không được bỏ trống | Chặn lưu |
| 6 | Inline | VAT không tìm thấy | Giá trị không hợp lệ | - |
| 7 | Inline | Phát hành trống | Loại hình phát hành hóa đơn không được bỏ trống | Chặn lưu |
| 8 | Inline | Thời gian trống | Thời gian không để trống | Chặn lưu |
| 9 | Popup | Click loại hình phát hành bị khoá | Thông báo / Loại hình phát hành hóa đơn không được phép sửa. Vui lòng liên hệ hỗ trợ / nút "Xác nhận" (ẩn "Hủy") | Đóng |
| 10 | Toast-E | Hủy khi cờ bắt buộc bật | Vui lòng cấu hình thông tin hóa đơn! | Không thoát chế độ sửa |
| 11 | Toast-S | Lưu thành công | Cập nhật thông tin thành công! | Tắt cờ bắt buộc |
| 12 | Toast-E (interceptor) | BE: VAT trống | Thuế xuất không được để trống | - |
| 13 | Toast-E (interceptor) | BE: thời gian trống | Thời gian phát hành hoá đơn không được để trống | - |
| 14 | Toast-E (interceptor) | BE: ký hiệu trống | Kí hiệu hoá đơn không được để trống | - |
| 15 | Toast-E (interceptor) | BE: loại hình phát hành null | Loại hình phát hành hoá đơn không được để trống | - |
| 16 | Toast-E (interceptor) | BE: loại hình hoá đơn null | Loại hình hoá đơn không được để trống | - |
| 17 | Toast-E (interceptor) | BE: gas sai khung giờ | (mã thô - chưa tra) | - |

---

### FR-CFG-05 Cập nhật đường dẫn hoá đơn

#### D.5.1 Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
|---|---|---|---|
| 1 | Modal | "Nhập đường dẫn hóa đơn điện tử" | |
| 2 | Input | Đường dẫn | Tự thêm https:// nếu thiếu |
| 3 | Nút | Hủy / Cập nhật | "Cập nhật" mờ khi trống hoặc sai định dạng |

#### D.5.2 Luồng xử lý

| Hạng mục | Nội dung |
|---|---|
| Mục đích UC | Sửa nhanh URL hoá đơn |
| Điều kiện kích hoạt | Bấm "Cập nhật đường dẫn" |

**Main flow**: Nhập URL → hợp lệ → "Cập nhật" → đóng modal và gán lại URL vào form (lưu khi bấm Kết nối).
**Alternative flow**: Bấm Hủy → đóng.
**Exception flow**
| Mã | Điều kiện | Thông báo hiển thị |
|---|---|---|
| E1 | URL sai định dạng (regex http(s)://tên miền/IPv4/localhost[:port][/path]) | Inline: "Định dạng đường dẫn không hợp lệ" |

#### D.5.3 Quy tắc nghiệp vụ
- BR-cau-hinh-hoa-don-05-001: URL phải là tên miền, IPv4 hoặc localhost, có thể kèm cổng và đường dẫn.

#### D.5.4 Danh mục toast/popup

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Popup | Bấm Cập nhật đường dẫn | Nhập đường dẫn hóa đơn điện tử | Mở modal |
| 2 | Inline | URL sai | Định dạng đường dẫn không hợp lệ | Vô hiệu nút Cập nhật |

---

### FR-CFG-06 Modal nhắc cấu hình sau khi kết nối

#### D.6.1 Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
|---|---|---|---|
| 1 | Modal | Tiêu đề "Thông báo kết nối thành công." | |
| 2 | Nội dung | "Kết nối tài khoản hóa đơn điện tử thành công. Vui lòng cập nhật và kiểm tra lại cấu hình thông tin hóa đơn bên dưới để đảm bảo quá trình phát hành không bị lỗi." | |
| 3 | Nút | "Cấu hình ngay" | Cuộn tới panel thông tin hoá đơn và bật chế độ sửa |

#### D.6.2 Luồng xử lý
| Hạng mục | Nội dung |
|---|---|
| Mục đích UC | Nhắc cấu hình thông tin hoá đơn |
| Điều kiện kích hoạt | Kết nối thành công với tài khoản khác tài khoản cũ |

**Main flow**: Hiện modal → "Cấu hình ngay" → cuộn + bật sửa.
**Alternative flow**: Không có (không có nút đóng riêng ngoài thao tác đóng modal chuẩn - [ASSUMPTION]).
**Exception flow**: Không có.

#### D.6.3 Quy tắc nghiệp vụ
- BR-cau-hinh-hoa-don-06-001: Modal chỉ hiện khi tài khoản đổi.
- BR-cau-hinh-hoa-don-06-002: Cờ bắt buộc cấu hình được bật cùng lúc (xem FR-CFG-01).

#### D.6.4 Danh mục toast/popup

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Popup | Kết nối tài khoản mới thành công | Thông báo kết nối thành công. / Kết nối tài khoản hóa đơn điện tử thành công. Vui lòng cập nhật và kiểm tra lại cấu hình thông tin hóa đơn bên dưới để đảm bảo quá trình phát hành không bị lỗi. / Cấu hình ngay | Cuộn và bật sửa panel 2 |

---

### FR-CFG-07 Mã Cơ quan Thuế cấp

#### D.7.1 Màn hình chức năng
| STT | Thành phần | Tên trường/nút | Ghi chú |
|---|---|---|---|
| 1 | Input + nút làm mới | Mã CQT cấp | Làm mới trạng thái mã |

#### D.7.2 Luồng xử lý
| Hạng mục | Nội dung |
|---|---|
| Mục đích UC | Kiểm tra mã CQT đã được cấp chưa |
| Điều kiện kích hoạt | Bấm biểu tượng làm mới |

**Main flow**: Gọi cập nhật mã CQT → có mã: toast-S; chưa có: toast-W.
**Alternative flow**: Không có. **Exception flow**: lỗi chung do interceptor.

#### D.7.3 Quy tắc nghiệp vụ
- BR-cau-hinh-hoa-don-07-001: Mã CQT do hệ thống HĐĐT cấp; FE chỉ cập nhật theo kết quả.

#### D.7.4 Danh mục toast/popup
| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-S | Đã có mã | Đã có mã cơ quan thuế cấp! | Cập nhật ô mã |
| 2 | Toast-W | Chưa có mã | Chưa có mã cơ quan thuế cấp | - |

---

### FR-CFG-08 Cấu hình bán hàng

#### D.8.1 Màn hình chức năng
| STT | Thành phần | Tên trường/nút | Ghi chú |
|---|---|---|---|
| 1 | Nhóm | Giảm giá & voucher | Loại hình giảm giá (bắt buộc) |
| 2 | Nhóm | Giảm trừ & thuế; Thuế TTĐB (chỉ EI; không hiện với vàng/vé/taxi/Petrolimex) | |
| 3 | Nhóm | Thanh toán (danh sách tên phương thức - Petrolimex, nhãn thanh toán) | Danh sách HTTT có comment "tạm ẩn" |
| 4 | Nhóm | Đơn hàng: mã đơn (mặc định/realtime/ngẫu nhiên), đơn lưu, hiển thị combo, số lượng đơn thuốc, giá xăng, cân điện tử, gán nhân viên theo SP, quản lý ca, bán âm kho | |
| 5 | Input | Tiền tố (mã đơn) | |
| 6 | Input | Hệ số mã ngẫu nhiên | 6-12 |
| 7 | Nút | Sửa / Hủy / Cập nhật | Kiểm quyền COMPANY_CONFIG_UPDATE |
| 8 | Modal | Cấu hình cân điện tử | Nhập prefix 2 chữ số |

#### D.8.2 Luồng xử lý
| Hạng mục | Nội dung |
|---|---|
| Mục đích UC | Cấu hình các tuỳ chọn bán hàng |
| Điều kiện kích hoạt | Bấm Sửa → chỉnh → Cập nhật |

**Main flow**: Sửa → FE kiểm tra → gọi BE cập nhật → toast thành công.
**Alternative flow**
- A1. Bật cân điện tử → modal "Cấu hình cân điện tử": nhập "Vui lòng nhập mã cân" (XX là 2 chữ số đầu của mã cân điện tử), giải thích XX/AAAAA/BBBBB/M; lưu ý "Mã vạch hàng hóa sử dụng cân điện tử chỉ hỗ trợ tối đa 5 ký tự" và "Đơn vị tính chính trong phần mềm phải là kg"; nút "Hủy"/"Lưu cấu hình".

**Exception flow** (xem 8.4)

#### D.8.3 Quy tắc nghiệp vụ
- BR-cau-hinh-hoa-don-08-001: Prefix cân điện tử gồm đúng 2 chữ số.
- BR-cau-hinh-hoa-don-08-002: Tiền tố mã đơn chỉ chữ cái và số, tối đa 30 ký tự; không được trống.
- BR-cau-hinh-hoa-don-08-003: Hệ số mã đơn ngẫu nhiên trong khoảng 6-12.
- BR-cau-hinh-hoa-don-08-004: Giá xăng/lít không được trùng, giá > 0.
- BR-cau-hinh-hoa-don-08-005: Tên phương thức thanh toán (Petrolimex) không trống, không trùng.
- BR-cau-hinh-hoa-don-08-006: Không cập nhật được khi kho đang có sản phẩm đặc trưng (BE).
- BR-cau-hinh-hoa-don-08-007: Thuế TTĐB chỉ cho phép khi hệ thống HĐĐT là EI và loại hình kinh doanh không thuộc vàng/vé/taxi/Petrolimex.

#### D.8.4 Danh mục toast/popup
| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-E | Prefix cân sai định dạng khi lưu | Vui lòng nhập prefix cân điện tử gồm đúng 2 ký tự số | Mở lại modal cân |
| 2 | Toast-E (tiêu đề Thông báo) | Prefix cân trong modal không đủ 2 số | Prefix cân điện tử phải gồm đúng 2 ký tự số | Giữ modal |
| 3 | Toast-E | Chưa chọn loại hình giảm giá | Loại hình giảm giá không được bỏ trống | Chặn lưu |
| 4 | Toast-E + Inline | Tiền tố mã đơn trống | Tiền tố không được bỏ trống | Chặn lưu |
| 5 | Toast-E | Nhập/dán tiền tố ký tự không hợp lệ | Tiền tố chỉ được chứa chữ cái, số | Loại ký tự |
| 6 | Toast-E | Tiền tố quá dài | Tiền tố không được vượt quá 30 ký tự | Cắt |
| 7 | Toast-E | Giá xăng không hợp lệ | Cấu hình giá xăng không hợp lệ | Chặn lưu |
| 8 | Toast-E | Giá tiền trùng | Giá tiền không được trùng! | Chặn lưu |
| 9 | Toast-E | Số lít trùng | Lít không được trùng! | Chặn lưu |
| 10 | Toast-W | Hệ số mã ngẫu nhiên ngoài 6-12 (khi lưu hoặc rời ô) | Vui lòng nhập số trong khoảng 6 đến 12 | Chặn lưu |
| 11 | Toast-E (tiêu đề Thông báo) | Tên HTTT trống | Tên phương thức thanh toán không được để trống! | Chặn lưu |
| 12 | Toast-E (tiêu đề Thông báo) | Tên HTTT trùng | Tên phương thức thanh toán không được trùng nhau! | Chặn lưu |
| 13 | Popup | Bật cân điện tử | Cấu hình cân điện tử (modal, nút Hủy / Lưu cấu hình) | Nhập prefix |
| 14 | Toast-S | Lưu thành công | Thông điệp BE `message[0].message` hoặc "Cập nhật cấu hình bán hàng thành công!" | Thoát chế độ sửa |
| 15 | Toast-E (interceptor) | BE: SP đặc trưng trong kho | Không được phép cập nhật cấu hình do đang tồn tại sản phẩm đặc trưng trong kho | - |
| 16 | Toast-E (interceptor) | BE: PTTT chỉ cho gas | Chức năng này chỉ áp dụng cho loại hình kinh doanh xăng dầu | - |
| 17 | Toast-E (interceptor) | BE: PTTT không tìm thấy | Không tìm thấy phương thức thanh toán | - |
| 18 | Toast-E (interceptor) | BE: loại chiết khấu sai | Cấu hình loại chiết khấu không hợp lệ | - |
| 19 | Toast-E (interceptor) | BE: tiền tố mã cân > 10 ký tự | Tiền tố mã cân không hợp lệ (tối đa 10 ký tự) | - |

---

### FR-CFG-09 Cấu hình sản phẩm

#### D.9.1 Màn hình chức năng
| STT | Thành phần | Tên trường/nút | Ghi chú |
|---|---|---|---|
| 1 | Switch | Tự động tạo mã vạch | |
| 2 | Radio | Loại mã vạch CODE128 (1) / EAN13 (2) | Có tooltip |
| 3 | Input | Tiền tố mã vạch (≤ 6) | EAN13 chỉ số |
| 4 | Input | Độ dài mã vạch (5-50) | |
| 5 | Switch | Hàng đặc thù | Ẩn với Petrolimex/vàng; taxi cố định |
| 6 | (Ẩn) | Lô, IMEI, bảo hành | Đã comment trong HTML nhưng vẫn gửi lên BE |
| 7 | Nút | Sửa / Hủy / Cập nhật | |

#### D.9.2 Luồng xử lý
| Hạng mục | Nội dung |
|---|---|
| Mục đích UC | Cấu hình sinh mã vạch và hàng đặc thù |
| Điều kiện kích hoạt | Sửa → Cập nhật |

**Main flow**: Nhập → kiểm tra FE → gọi BE → toast thành công.
**Alternative flow**: Tắt "Tự động tạo mã vạch" → bỏ qua kiểm tra mã vạch.
**Exception flow**: xem 9.4.

#### D.9.3 Quy tắc nghiệp vụ
- BR-cau-hinh-hoa-don-09-001: EAN13 - tiền tố chỉ số; CODE128 - chữ và số.
- BR-cau-hinh-hoa-don-09-002: Tiền tố ≤ 6; độ dài 5-50 và lớn hơn độ dài tiền tố ít nhất 1.
- BR-cau-hinh-hoa-don-09-003: Không đổi cấu hình hàng đặc thù khi đang tồn tại SP đặc trưng trong kho.

#### D.9.4 Danh mục toast/popup
| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Inline + Toast-E | EAN13 tiền tố có chữ | Tiền tố mã vạch của kiểu EAN13 chỉ được nhập số. | Chặn lưu |
| 2 | Inline + Toast-E | Tiền tố ký tự đặc biệt | Tiền tố mã vạch chỉ được nhập chữ và số. | Chặn lưu |
| 3 | Inline + Toast-E | Tiền tố trống | Tiền tố mã vạch không được để trống | Chặn lưu |
| 4 | Inline + Toast-E | Tiền tố > 6 | Tiền tố mã vạch tối đa 6 ký tự. | Chặn lưu |
| 5 | Inline + Toast-E | Độ dài trống | Độ dài mã vạch không được để trống | Chặn lưu |
| 6 | Inline + Toast-E | Độ dài ngoài 5-50 | Độ dài mã vạch phải nhập số từ 5 đến 50. | Chặn lưu |
| 7 | Inline + Toast-E | Độ dài ≤ tiền tố | Độ dài barcode phải lớn hơn số ký tự của tiền tố ít nhất 1 ký tự | Chặn lưu |
| 8 | Toast-S | Lưu thành công | `message[0].message` hoặc "Cập nhật cấu hình sản phẩm thành công!" | Thoát sửa |
| 9 | Toast-E | HTTP lỗi | Cập nhật cấu hình sản phẩm thất bại! | + toast interceptor (kép) |
| 10 | Toast-E | status=false có message | `message[0].message` | - |
| 11 | Toast-E (interceptor) | BE: SP đặc trưng trong kho | Không được phép cập nhật cấu hình do đang tồn tại sản phẩm đặc trưng trong kho | - |
| 12 | Toast-E (interceptor) | BE: tiền tố > 6 | Tiền tố mã vạch không hợp lệ (tối đa 6 ký tự) | - |
| 13 | Toast-E (interceptor) | BE: độ dài sai | Độ dài mã vạch không hợp lệ (5 - 50 ký tự) | - |
| 14 | Toast-E (interceptor) | BE: loại mã vạch sai | Loại mã vạch không hợp lệ | - |

---

### FR-CFG-10 Cấu hình khách hàng

#### D.10.1 Màn hình chức năng
| STT | Thành phần | Tên trường/nút | Ghi chú |
|---|---|---|---|
| 1 | Radio | Căn cứ xét nâng hạng thẻ khách hàng: "Theo tổng tiêu chí" (1) / "Theo tổng tiền nạp trong thẻ" (2) | |
| 2 | Switch | Kiểm tra trùng mã số thuế | "Khi bật, hệ thống sẽ chặn không cho phép tạo mới/cập nhật khách hàng nếu trùng mã số thuế đã tồn tại." |
| 3 | Nút | Sửa / Hủy / Cập nhật | Kiểm quyền |

#### D.10.2 Luồng xử lý
| Hạng mục | Nội dung |
|---|---|
| Mục đích UC | Cấu hình thẻ khách hàng và kiểm tra trùng MST |
| Điều kiện kích hoạt | Sửa → Cập nhật |

**Main flow**: Chọn → Cập nhật → toast thành công.
**Alternative flow**: Hủy → khôi phục giá trị cũ.
**Exception flow**: lỗi → toast "Lỗi lưu cấu hình".

#### D.10.3 Quy tắc nghiệp vụ
- BR-cau-hinh-hoa-don-10-001: Bật kiểm tra trùng MST → chặn tạo/sửa khách hàng trùng MST (hành vi thực thi ở màn khách hàng, ngoài phạm vi).

#### D.10.4 Danh mục toast/popup
| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-S | Lưu thành công | `message[0].message` hoặc "Lưu cấu hình thành công" | Thoát sửa |
| 2 | Toast-E | Lỗi khi gọi | Lỗi lưu cấu hình | - |

---

### FR-CFG-11 Cấu hình thông báo

#### D.11.1 Màn hình chức năng
| STT | Thành phần | Tên trường/nút | Ghi chú |
|---|---|---|---|
| 1 | Nhóm "Thông báo đơn hàng" | "Đơn hàng tạo thành công" | |
| 2 | Nhóm "Thông báo Hóa đơn điện tử" | "Hóa đơn chưa phát hành và mới tạo lập" (định kỳ, chọn giờ gửi), "Hóa đơn không hợp lệ" | Gợi ý "Khuyến nghị chọn thời gian ngừng bán hàng" |
| 3 | Tag-input | Email nhận | Tối đa 100 email, mỗi email ≤ 255 ký tự |
| 4 | Nút | Chọn người dùng | Modal "Chọn người dùng" (ngoài phạm vi) |
| 5 | Modal | "Xóa địa chỉ email" | Hủy bỏ / Xóa |
| 6 | Nút | Cập nhật | Khoá khi đang có ô nhập dở |

Hiển thị tab yêu cầu quyền COMPANY_CONFIG_NOTIFICATION.

#### D.11.2 Luồng xử lý
| Hạng mục | Nội dung |
|---|---|
| Mục đích UC | Cấu hình người/emails nhận thông báo |
| Điều kiện kích hoạt | Vào tab 25 |

**Main flow**: Thêm email/người dùng → Cập nhật → toast thành công.
**Alternative flow**: Bấm xoá email → modal xác nhận → Xóa.
**Exception flow**: xem 11.4.

#### D.11.3 Quy tắc nghiệp vụ
- BR-cau-hinh-hoa-don-11-001: Email ≤ 255 ký tự, đúng định dạng, không trùng; tối đa 100 email (vượt thì **bỏ qua im lặng**).
- BR-cau-hinh-hoa-don-11-002: Danh sách rỗng - hiển thị "Chưa thêm email. Thông báo này sẽ không được gửi qua email."
- BR-cau-hinh-hoa-don-11-003: Người dùng đã bị xoá/không còn dùng bị loại khỏi danh sách im lặng khi tải.

#### D.11.4 Danh mục toast/popup
| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Inline | Email > 255 | Email không được vượt quá {{length}} ký tự | Không thêm |
| 2 | Inline | Sai định dạng | Email không đúng định dạng | Không thêm |
| 3 | Inline | Trùng | Email này đã được thêm | Không thêm |
| 4 | Inline | Danh sách rỗng | Chưa thêm email. Thông báo này sẽ không được gửi qua email. | - |
| 5 | Popup | Xoá email | Xóa địa chỉ email / Bạn có chắc chắn muốn xóa thông báo tới email: {{email}}? Thao tác này không thể khôi phục. / Hủy bỏ - Xóa | Xóa: loại email |
| 6 | Toast-E | Khi lưu có email sai định dạng | Có {{count}} email không đúng định dạng! | Huỷ lưu |
| 7 | Toast-S | Lưu thành công | Cập nhật cấu hình thành công | - |
| 8 | Toast-E | Lưu thất bại | Cập nhật cấu hình thất bại (kèm "." + lý do nếu có) | - |

---

### FR-CFG-12 Cấu hình HKD

#### D.12.1 Màn hình chức năng
| STT | Thành phần | Tên trường/nút | Ghi chú |
|---|---|---|---|
| 1 | Radio | Phương thức tổng hợp doanh thu: "Theo đơn hàng" (0) / "Theo thủ công" (1) | |
| 2 | Select | Nhóm doanh thu (4 lựa chọn) | Chỉ khi `businessTypeHKD = 0` |
| 3 | Select | Năm (từ năm hiện tại lùi đến 2025, tối đa 6 năm) | |
| 4 | Input | Doanh thu còn lại (tối đa 1.000.000.000) | |
| 5 | Nút | Sửa / Cập nhật | Không có Hủy, không kiểm quyền |

#### D.12.2 Luồng xử lý
| Hạng mục | Nội dung |
|---|---|
| Mục đích UC | Cấu hình cách tổng hợp doanh thu HKD |
| Điều kiện kích hoạt | Sửa → Cập nhật |

**Main flow**: Chọn → Cập nhật → toast thành công.
**Alternative flow**: không có.
**Exception flow**: BE lỗi → interceptor.

#### D.12.3 Quy tắc nghiệp vụ
- BR-cau-hinh-hoa-don-12-001: FE không kiểm tra dữ liệu; BE bắt buộc loại doanh thu hợp lệ.
- BR-cau-hinh-hoa-don-12-002: Sau khi lưu màn vẫn ở chế độ sửa (xem mục 6).

#### D.12.4 Danh mục toast/popup
| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-S | Lưu thành công | Cập nhật cấu hình thành công | - |
| 2 | Toast-E (interceptor) | Loại doanh thu rỗng/sai | Thông tin loại doanh thu không được bỏ trống hoặc không hợp lệ | - |
| 3 | Toast-E (interceptor) | Lỗi lưu cấu hình | Lưu cấu hình lỗi | - |

---

### FR-CFG-13 Kết nối CSDL Dược Quốc gia (nhà thuốc)

#### D.13.1 Màn hình chức năng
| STT | Thành phần | Tên trường/nút | Ghi chú |
|---|---|---|---|
| 1 | Badge | "Đã kết nối" / "Kết nối thất bại" / "Chưa kết nối" | |
| 2 | Link | "Chưa có tài khoản? Nhấn vào đây để đăng ký" | |
| 3 | Input (*) | Tài khoản | |
| 4 | Input (*) | Mật khẩu | Hiện/ẩn |
| 5 | Select (*) | Loại cơ sở: Cơ sở xuất nhập khẩu, Cơ sở bán buôn, Cơ sở bán lẻ, Chuỗi nhà thuốc (khoá) | |
| 6 | Input | Số GCN kinh doanh | ≤ 200 ký tự (BE) |
| 7 | Nút | Kết nối | Phím Enter ngoài ô nhập cũng kích hoạt |
| 8 | Khối | Cấu hình tự động đồng bộ: "Tự động liên thông khi nhập / xuất kho"; radio Thủ công / Tự động | Tooltip "Tự động (gửi ngay sau mỗi lần nhập/xuất kho) hoặc Thủ công (chỉ gửi khi người dùng tự bấm "Liên thông")" |
| 9 | Modal | "Kết nối thành công" | Nút "Để sau" / "Cập nhật sản phẩm ngay" |

#### D.13.2 Luồng xử lý
| Hạng mục | Nội dung |
|---|---|
| Mục đích UC | Kết nối CSDL Dược & chọn chế độ liên thông |
| Điều kiện kích hoạt | Tab 17 (chỉ ngành nhà thuốc) |

**Main flow**
1. Nhập tài khoản, mật khẩu, loại cơ sở → "Kết nối".
2. BE kiểm tra loại hình, loại cơ sở, tài khoản chưa gắn công ty khác, đăng nhập Dược QG.
3. Thành công: toast + modal hướng dẫn 3 bước.
4. "Cập nhật sản phẩm ngay" → chuyển màn Sản phẩm và mở hướng dẫn liên thông; "Để sau" → đóng.
5. Đổi chế độ tự động/thủ công → lưu → toast.

**Alternative flow**: không có chức năng ngắt kết nối (xem mục 6).
**Exception flow**: xem 13.4.

#### D.13.3 Quy tắc nghiệp vụ
- BR-cau-hinh-hoa-don-13-001: Chỉ ngành nhà thuốc được kết nối.
- BR-cau-hinh-hoa-don-13-002: Một tài khoản Dược QG chỉ gắn một công ty đang hoạt động.
- BR-cau-hinh-hoa-don-13-003: Sản phẩm chưa cập nhật theo dữ liệu thuốc chưa liên thông được.
- BR-cau-hinh-hoa-don-13-004: Mật khẩu hiển thị lại trong form (BE trả về nguyên văn - xem mục 6).

#### D.13.4 Danh mục toast/popup
| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Inline | Thiếu tài khoản | Vui lòng nhập tên đăng nhập! | Chặn |
| 2 | Inline | Thiếu mật khẩu | Vui lòng nhập mật khẩu! | Chặn |
| 3 | Inline | Thiếu loại cơ sở | Vui lòng chọn loại cơ sở! | Chặn |
| 4 | Toast-S | Kết nối thành công | Kết nối tài khoản CSDL Dược thành công! | Badge "Đã kết nối" + mở modal |
| 5 | Popup | Sau kết nối | Kết nối thành công / Tài khoản đã kết nối với Cơ sở dữ liệu Dược Quốc gia. Để bắt đầu liên thông, thực hiện theo 3 bước: (1) Cập nhật / tạo mới sản phẩm theo dữ liệu thuốc từ CSDL Dược; (2) Liên thông tồn đầu kỳ tại Quản lý xuất nhập kho; (3) Các phiếu nhập / xuất sau đó tự liên thông theo cấu hình. Lưu ý: Sản phẩm chưa cập nhật sẽ chưa thể liên thông. / Để sau - Cập nhật sản phẩm ngay | Điều hướng |
| 6 | Toast-S | Lưu tự động đồng bộ | Cập nhật cấu hình tự động đồng bộ thành công! | - |
| 7 | Toast-E (interceptor) | Kết nối lỗi đăng nhập | Xác thực tài khoản không thành công! Vui lòng cập nhật lại thông tin tài khoản kết nối (bản dịch module pharma; bản libs: "Kết nối thất bại với hệ thống dược quốc gia") | Badge "Kết nối thất bại" |
| 8 | Toast-E (interceptor) | Không phải ngành nhà thuốc | Loại hình kinh doanh không hợp lệ | - |
| 9 | Toast-E (interceptor) | Loại cơ sở sai | loại cơ sở không hợp lệ | - |
| 10 | Toast-E (interceptor) | Tài khoản đã gắn công ty khác | Tài khoản đã được kết nối và đang ở trạng thái hoạt động | - |
| 11 | Toast-E (interceptor) | Validate BE thiếu username/password/loại cơ sở | Tên đăng nhập không được để trống / Mật khẩu không được để trống / Loại cơ sở không được để trống | - |
| 12 | Toast-E (interceptor) | Số GCN > 200 | Số giấy chứng nhận không được phép vượt quá 200 kí tự | - |
| 13 | Toast-E (interceptor) | Chưa có cấu hình khi lưu auto-sync | (mã thô / không tra thấy - có thể NPE ở BE) | - |

---

### FR-CFG-14 Kết nối ngân hàng / cổng thanh toán (BIDV, TCB, VCB)

#### D.14.1 Màn hình chức năng
| STT | Thành phần | Tên trường/nút | Ghi chú |
|---|---|---|---|
| 1 | Tiêu đề | "Cấu hình thanh toán điện tử" | Tab 6 - chỉ vào bằng `?type=6` |
| 2 | Switch | "Tích hợp cổng thanh toán" | |
| 3 | Khối BIDV | Loại: "Hộ kinh doanh" / "Doanh nghiệp"; ô thông tin; ô đồng ý điều khoản | |
| 4 | Khối TCB | Tên cửa hàng, Hộ kinh doanh, Chủ tài khoản, CCCD | |
| 5 | Khối VCB | Kênh liên kết, Chủ tài khoản, Số điện thoại, Số tài khoản, Thông tin thiết bị | |
| 6 | Nút | Kết nối / Cập nhật / Huỷ kết nối / Huỷ yêu cầu kết nối | |
| 7 | Modal QR xác thực | "Quét mã Qr code xác thực tài khoản" | VCB: "Dùng camera hoặc ứng dụng quét QR để mở ứng dụng Vietcombank và hoàn tất xác thực tài khoản." TCB: "Dùng camera hoặc ứng dụng quét QR trên điện thoại mở app Techcombank và hoàn tất xác thực tài khoản." |
| 8 | Đếm ngược | "Thời gian xác thực còn lại"; "Quý khách vui lòng truy cập ứng dụng Techcombank/Vietcombank để xác thực kết nối"; nút "XÁC THỰC NGAY" | |
| 9 | QR | "Mã Qr cửa hàng" + Download (TCB); VCB hiển thị QR khi trạng thái đã kết nối | |
| 10 | Modal huỷ TCB | "Huỷ liên kết TechComBank" / "Bạn vui lòng lên ứng dụng Techcombank để hủy kết nối" / link "HƯỚNG DẪN HỦY KẾT NỐI" / "Xác nhận" | |
| 11 | Liên kết | "Bạn chưa có tài khoản? Đăng ký BIDV trực tuyến ngay", "Đăng ký tài khoản ngay", "Hướng dẫn đăng ký tài khoản" | |
| 12 | Checkbox | "Tôi đã đọc và đồng ý để BIDV cung cấp thông báo "Có" giao dịch trên Tài khoản Định danh của tôi cho Công ty Cổ phần Đầu Tư Công Nghệ và Thương Mại Softdreams và đồng ý với Điều kiện & điều khoản sử dụng DỊCH VỤ" | Bắt buộc với BIDV HKD |

#### D.14.2 Luồng xử lý
| Hạng mục | Nội dung |
|---|---|
| Mục đích UC | Kết nối, cập nhật, huỷ liên kết cổng thanh toán |
| Điều kiện kích hoạt | Vào tab 6 qua URL |

**Main flow - BIDV**: Chọn loại → nhập → "Kết nối/Cập nhật" → BE kiểm tra → BE gọi BIDV gửi OTP → FE mở modal OTP (FR-CFG-15) → xác nhận → toast "Kết nối đã được thiết lập thành công" / "Cập nhật thành công" → tải lại trang sau 2 giây.
**Main flow - TCB**: Nhập → gửi yêu cầu → BE gọi BankHub, lưu cổng, TTL 24h → nhận traceId → hiển thị QR và đếm ngược → TCB gọi lại hệ thống, MQTT `{comId}/onboarding` thông báo kết quả → FE toast theo kết quả và nạp lại thông tin.
**Main flow - VCB**: Nhập → gửi yêu cầu → nhận token/URL → QR (mobile: mở app) → xác thực → MQTT.
**Alternative flow**
- A1. Huỷ kết nối: nếu hình thức thanh toán mặc định đang là cổng thanh toán → cảnh báo, chặn; ngược lại ConfirmDialog "Cảnh báo" → "Đồng ý" → gọi huỷ, tải lại sau 2 giây.
- A2. TCB đã kết nối → hiện modal huỷ qua app Techcombank thay vì gọi huỷ.
- A3. Bật/tắt "Tích hợp cổng thanh toán" → gọi cập nhật tích hợp.

**Exception flow**: xem 14.4.

#### D.14.3 Quy tắc nghiệp vụ
- BR-cau-hinh-hoa-don-14-001: Phải chọn ít nhất 1 cổng thanh toán khi bật tích hợp.
- BR-cau-hinh-hoa-don-14-002: Chuyển loại BIDV khi đang tích hợp HKD → phải huỷ kết nối HKD trước.
- BR-cau-hinh-hoa-don-14-003: Không huỷ khi hình thức thanh toán mặc định là cổng thanh toán/BIDV.
- BR-cau-hinh-hoa-don-14-004: Giới hạn BE khi đăng ký VCB: kênh ≤ 15, SĐT ≤ 10, họ tên ≤ 200, số TK ≤ 30; TCB: tên cửa hàng ≤ 255, tên khách ≤ 255, CCCD chỉ số ≤ 20, tên công ty ≤ 255.
- BR-cau-hinh-hoa-don-14-005: Yêu cầu TCB chưa được xác thực sẽ tự chuyển "chưa kết nối" khi hết hạn (job mỗi 1 giờ) và gửi thông báo "Yêu cầu tích hợp của bạn đã hết hạn".
- BR-cau-hinh-hoa-don-14-006: Token xác thực VCB chờ được lưu trong localStorage (xem mục 6).

#### D.14.4 Danh mục toast/popup
| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-E | Đổi loại BIDV khi HKD đang tích hợp | Bạn phải huỷ kết nối Hộ Kinh Doanh trước | Chặn thao tác |
| 2 | Toast-E | Tắt hết cổng / cập nhật không có cổng | Bạn phải chọn ít nhất 1 cổng thanh toán | Chặn |
| 3 | Toast-W | Huỷ khi mặc định là BIDV | Hình thức thanh toán mặc định hiện tại đang là BIDV, bạn vui lòng chọn lại hình thức khác trước khi huỷ | Chặn |
| 4 | Toast-W | Huỷ khi mặc định là cổng thanh toán (BIDV/TCB/VCB) | Hình thức thanh toán mặc định hiện tại đang là cổng thanh toán, bạn vui lòng chọn lại hình thức khác trước khi huỷ | Chặn |
| 5 | Popup | Huỷ liên kết | Cảnh báo / Bạn có muốn huỷ liên kết với ngân hàng này không? / Hủy - Đồng ý | Đồng ý: gọi huỷ, reload sau 2 giây |
| 6 | Popup | TCB đã kết nối, bấm huỷ | Huỷ liên kết TechComBank / Bạn vui lòng lên ứng dụng Techcombank để hủy kết nối / HƯỚNG DẪN HỦY KẾT NỐI / Xác nhận | Đóng |
| 7 | Popup | QR xác thực | Quét mã Qr code xác thực tài khoản (+ hướng dẫn VCB/TCB, đếm ngược, XÁC THỰC NGAY) | Mở ảnh QR phóng to khi bấm |
| 8 | Toast-S | BIDV kết nối xong | Kết nối đã được thiết lập thành công | Reload sau 2 giây |
| 9 | Toast-S | BIDV cập nhật xong | Cập nhật thành công | Reload sau 2 giây |
| 10 | Toast-S | MQTT TCB/VCB thành công | `{lý do/thông điệp từ MQTT}`, ví dụ "Tích hợp cửa hàng {tên} với TCB thành công" / "Tích hợp thành công tài khoản {tên} với Techcombank" | Nạp lại owner info, làm mới thông báo |
| 11 | Toast-E | MQTT REJECT/EXPIRED | `{lý do}`, ví dụ "Tích hợp cửa hàng {tên} bị từ chối: {lý do}" hoặc "Hết hạn yêu cầu tích hợp" | Trạng thái chưa kết nối |
| 12 | Toast-E | VCB form sai | `{tên trường} chưa chính xác hoặc đang bị thiếu` (Kênh kết nối / Số điện thoại / Tên Tài Khoản / Số tài khoản / Thông tin thiết bị) | Chặn |
| 13 | Toast-E | VCB form sai (chung) | Vui lòng điền đầy đủ thông tin bắt buộc | Chặn |
| 14 | Toast-E | VCB lỗi kết nối | Có lỗi khi kết nối Vietcombank | - |
| 15 | Toast-E | Mã xác thực VCB sai/hết hạn | Mã xác thực không hợp lệ hoặc đã hết hạn | - |
| 16 | Toast-E | Không có URL xác thực | Không tìm thấy đường dẫn xác thực | - |
| 17 | Toast-S | Bật/tắt tích hợp | `{reason từ BE}` (BE trả "Cập nhật thành công!") | - |
| 18 | Inline BIDV HKD | Chủ tài khoản | Chủ tài khoản là bắt buộc / Chủ tài khoản không hợp lệ | Chặn |
| 19 | Inline BIDV HKD | CCCD | Căn cước công dân là bắt buộc / Căn cước công dân không hợp lệ / Căn cước công dân không được vượt quá 50 ký tự! | Chặn |
| 20 | Inline BIDV HKD | Số điện thoại | Số điện thoại là bắt buộc / Số điện thoại Không hợp lệ / Số điện thoại không được vượt quá 50 ký tự! | Chặn |
| 21 | Inline BIDV HKD | Số tài khoản | Số tài khoản là bắt buộc / Số tài khoản không được vượt quá 10 ký tự! | Chặn |
| 22 | Inline BIDV DN | Id dịch vụ / mã dịch vụ | Id dịch vụ ... bắt buộc / Id dịch vụ không được vượt quá 10 ký tự! / Mã dịch vụ không được vượt quá 250 ký tự! (hiện ở ô chủ tài khoản) | Chặn |
| 23 | Inline TCB | Tên cửa hàng | Tên cửa hàng là bắt buộc / Tên cửa hàng không hợp lệ | Chặn |
| 24 | Inline TCB | Hộ kinh doanh | Hộ kinh doanh là bắt buộc / Hộ kinh doanh Không hợp lệ / Hộ kinh doanh không được vượt quá 50 ký tự! | Chặn |
| 25 | Inline TCB | Chủ tài khoản | Chủ tài khoản là bắt buộc / Chủ tài khoản không được vượt quá 10 ký tự! | Chặn |
| 26 | Inline TCB | CCCD | Căn cước công dân là bắt buộc / ... không hợp lệ / ... không được vượt quá 12 ký tự! | Chặn |
| 27 | Inline VCB | Các trường | Kênh liên kết là bắt buộc; Chủ tài khoản là bắt buộc / không hợp lệ; Số điện thoại là bắt buộc / Số điện thoại phải có 10 chữ số; Số tài khoản là bắt buộc / Số tài khoản không được vượt quá 30 ký tự | Chặn |
| 28 | Toast-E (interceptor) | BIDV: danh sách cổng trống | Danh sách cổng thanh toán không được để trống | - |
| 29 | Toast-E (interceptor) | BIDV thiếu loại tài khoản | Loại tài khoản không được bỏ trống | - |
| 30 | Toast-E (interceptor) | BIDV thiếu STK/Tên/CCCD/SĐT | Số tài khoản không được bỏ trống / Tên chủ tài khoản không được bỏ trống / CCCD không được bỏ trống / Số điện thoại không được bỏ trống | - |
| 31 | Toast-E (interceptor) | BIDV DN thiếu ID/mã dịch vụ/chủ TK | ID dịch vụ không được để trống / Mã dịch vụ không được để trống / Chủ tài khoản không được để trống | - |
| 32 | Toast-E (interceptor) | Gọi BIDV lỗi | Có lỗi xảy ra khi gọi tới hệ thống BIDV (hoặc mô tả lỗi của BIDV) | - |
| 33 | Toast-E (interceptor) | BIDV: STK đã liên kết (mã 182) | Số tài  khoản đã  tồn tại liên kết dịch vụ tại BIDV. Vui  lòng liên hệ  ngân  hàng  để được hỗ trợ. | - |
| 34 | Toast-E (interceptor) | Huỷ BIDV khi chưa liên kết | Vui lòng liên kết tài khoản BIDV trước khi thực hiện tác vụ | - |
| 35 | Toast-E (interceptor) | Huỷ TCB/VCB khi chưa có thông tin | không tìm thấy thông tin tích hợp | - |
| 36 | Toast-E (interceptor) | TCB đăng ký: validate BE | Vui lòng nhập tên cửa hàng / Tên cửa hàng chỉ chứa tối đa 255 ký tự / Vui lòng nhập mã khách hàng / CustomerName tối đa 255 ký tự / Vui lòng nhập số căn cước / NationalIdNo chỉ chứa số (tối đa 20) / Vui lòng nhập tên công ty / Tên công ty chỉ chứa tối đa 255 ký tự | - |
| 37 | Toast-E (interceptor) | VCB đăng ký: validate BE | Channel Id không được bỏ trống / Channel id không quá 10 ký tự (code giới hạn 15) / Số điện thoại không được bỏ trống / Số điện thoại không quá 10 ký tự / Tên khách hàng không được bỏ trống / Tên khách hàng không quá 200 ký tự / Số tài khoản không đươc để trống / Số tài khoản không dài quá 30 ký tự | - |
| 38 | Toast-E (interceptor) | TCB đăng ký: BankHub lỗi | Gọi API BankHub thất bại: {thông điệp} / Response từ  BankHub không hợp lệ | - |
| 39 | Toast-E (interceptor) | VCB: yêu cầu đang xử lý | Yêu cầu đang được xử lý. | - |
| 40 | Toast-E (interceptor) | VCB huỷ thất bại | Hủy kết nối thất bại! | - |
| 41 | Toast-E (interceptor) | Công ty không tồn tại (TCB) | (RuntimeException "Không tìm thấy công ty với comId = {id}" - không qua dịch, có thể ra 500) | - |

---

### FR-CFG-15 Xác nhận OTP (BIDV)

#### D.15.1 Màn hình chức năng
| STT | Thành phần | Tên trường/nút | Ghi chú |
|---|---|---|---|
| 1 | Modal | "Nhập mã xác nhận" | |
| 2 | Text | "Vui lòng kiểm tra Zalo hoặc SMS và nhập mã xác nhận" | Fallback trong template: "SMS hoặc Email" |
| 3 | Input | Mã 6 chữ số | |
| 4 | Text | "OTP sẽ hết hạn sau {{mm:ss}}" | 119 giây |
| 5 | Nút | "Xác nhận" | |
| 6 | Link | "Bạn không nhận được mã? Gửi lại" / "Gửi lại mã sau {{n}} giây" | 60 giây |

#### D.15.2 Luồng xử lý
| Hạng mục | Nội dung |
|---|---|
| Mục đích UC | Xác nhận đăng ký BIDV bằng OTP |
| Điều kiện kích hoạt | BE trả cờ gửi OTP sau khi kết nối/cập nhật BIDV |

**Main flow**: Nhập 6 số → "Xác nhận" → BE xác nhận → đóng modal.
**Alternative flow**: "Gửi lại" → gọi lại cập nhật cổng → toast thông điệp gửi OTP.
**Exception flow**: xem 15.4.

#### D.15.3 Quy tắc nghiệp vụ
- BR-cau-hinh-hoa-don-15-001: OTP đủ 6 số.
- BR-cau-hinh-hoa-don-15-002: Gửi lại sau mỗi 60 giây.
- BR-cau-hinh-hoa-don-15-003: Khi đếm ngược 119 giây về 0 FE không xử lý gì thêm (xem mục 6).
- BR-cau-hinh-hoa-don-15-004: Modal này cũng được dùng ở luồng kết nối cổng thanh toán của màn Nguồn thanh toán (ngoài phạm vi).

#### D.15.4 Danh mục toast/popup
| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-E | Nhập < 6 số | Vui lòng nhập đầy đủ mã xác nhận | Chặn |
| 2 | Toast-S | Gửi lại OTP thành công | `{reason}` - BE trả "Gửi mã OTP thành công!" | Đặt lại đếm 60 giây |
| 3 | Toast-E | Xác nhận thất bại | Đăng ký thất bại | Đóng modal (+ toast kép với interceptor) |
| 4 | Toast-E (interceptor) | OTP sai/hết hạn | Mã xác minh không chính xác hoặc đã hết hạn | - |

---

### FR-CFG-16 Thông tin cửa hàng

#### D.16.1 Màn hình chức năng
| STT | Thành phần | Tên trường/nút | Ghi chú |
|---|---|---|---|
| 1 | Nhóm | Thông tin cửa hàng: tên cửa hàng, MST (không sửa), địa chỉ, email, mã địa điểm kinh doanh (≤ 5), biển số, mã cơ sở y tế (nhà thuốc) | [ASSUMPTION] nhãn chi tiết theo template chưa đọc |
| 2 | Nhóm | Người liên hệ: tài khoản (không sửa), họ tên, SĐT, email | |
| 3 | Nhóm | Ngân hàng: tên ngân hàng, số tài khoản, tên người thụ hưởng | |
| 4 | Nút | Sửa / Hủy / Cập nhật | |

#### D.16.2 Luồng xử lý
| Hạng mục | Nội dung |
|---|---|
| Mục đích UC | Cập nhật thông tin cửa hàng |
| Điều kiện kích hoạt | Sửa → Cập nhật |

**Main flow**: Nhập → FE kiểm tra lần lượt, dừng ở lỗi đầu tiên → BE lưu → toast thành công.
**Alternative flow**: không có.
**Exception flow**: xem 16.4.

#### D.16.3 Quy tắc nghiệp vụ
- BR-cau-hinh-hoa-don-16-001: Không cho sửa MST và tên đăng nhập (BE chặn).
- BR-cau-hinh-hoa-don-16-002: Tên ngân hàng và số/tên tài khoản phải cùng có hoặc cùng trống.
- BR-cau-hinh-hoa-don-16-003: Số tài khoản phải chứa ít nhất một chữ số.
- BR-cau-hinh-hoa-don-16-004: Nhà thuốc bắt buộc mã cơ sở y tế và số điện thoại.

#### D.16.4 Danh mục toast/popup
| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-E (Thông báo) | Mã cơ sở y tế trống | Mã cơ sở y tế không được để trống | Chặn |
| 2 | Toast-E (Thông báo) | Tên cửa hàng trống | Tên cửa hàng không được bỏ trống | Chặn |
| 3 | Toast-E (Thông báo) | MST trống | Mã số thuế không được bỏ trống | Chặn |
| 4 | Toast-E (Thông báo) | Tài khoản trống | Tài khoản không được bỏ trống | Chặn |
| 5 | Toast-E (Thông báo) | SĐT trống (nhà thuốc) | Số điện thoại không được để trống | Chặn |
| 6 | Toast-E (Thông báo) | Họ tên trống | Họ tên người liên hệ không được bỏ trống | Chặn |
| 7 | Toast-E (Thông báo) | Mã địa điểm > 5 | Mã địa điểm kinh doanh không được quá 5 ký tự | Chặn |
| 8 | Toast-E (Thông báo) | Tên cửa hàng > 255 | Tên cửa hàng không được quá 255 ký tự | Chặn |
| 9 | Toast-E (Thông báo) | Họ tên > 100 | Họ và tên không được quá 100 ký tự | Chặn |
| 10 | Toast-E (Thông báo) | Địa chỉ > 255 | Địa chỉ không được quá 255 ký tự | Chặn |
| 11 | Toast-E (Thông báo) | Email > 100 | Email không được quá 100 ký tự | Chặn |
| 12 | Toast-E (Thông báo) | Tên ngân hàng > 400 | Tên ngân hàng không được quá 400 ký tự | Chặn |
| 13 | Toast-E (Thông báo) | Số TK > 30 | Số tài khoản không được quá 30 ký tự | Chặn |
| 14 | Toast-E (Thông báo) | Số TK không có chữ số | Số tài khoản phải chứa ít nhất một chữ số | Chặn |
| 15 | Toast-E (Thông báo) | Tên người thụ hưởng > 50 | Tên người thụ hưởng không được quá 50 ký tự | Chặn |
| 16 | Toast-E (Thông báo) | Mã CSKCB > 50 | Mã cơ sở khám chữa bệnh không được quá 50 ký tự | Chặn |
| 17 | Toast-S | Lưu thành công | `{reason từ BE}` | Thoát sửa |
| 18 | Toast-E (interceptor) | BE: mã CSKCB | Mã cơ sở khám chữa bệnh không được vượt quá 50 kí tự | - |
| 19 | Toast-E (interceptor) | BE: công ty/ người dùng | Công ty không hợp lệ / Tài khoản không tồn tại / Id công ty không được bỏ trống | - |
| 20 | Toast-E (interceptor) | BE: sửa MST/username | Không được phép sửa mã số thuế / Không được phép sửa tên đăng nhập | - |
| 21 | Toast-E (interceptor) | BE: ngân hàng thiếu/thừa | Tên tài khoản và số tài khoản ngân hàng phải để trống khi không chọn ngân hàng / Tên tài khoản và số tài khoản ngân hàng không được để trống khi đã chọn ngân hàng | - |
| 22 | Toast-E (interceptor) | BE: tên cửa hàng/MST/tài khoản/họ tên | Không để trống tên công ty / Không để trống mã số thuế công ty / Tên đăng nhập không được bỏ trống / Họ tên người liên hệ không được bỏ trống | - |
| 23 | Toast-E (interceptor) | BE: email | Email không được vượt 100 ký tự. / Email không hợp lệ | - |
| 24 | Toast-E (interceptor) | BE: biển số / mã địa điểm | Biển số xe không hợp lệ / Mã địa điểm kinh doanh không được vượt quá 5 ký tự | - |

---

### FR-CFG-17 Định dạng số

#### D.17.1 Màn hình chức năng
| STT | Thành phần | Tên trường/nút | Ghi chú |
|---|---|---|---|
| 1 | Select | Dấu ngăn cách | |
| 2 | Input | Số chữ số thập phân (số lượng, đơn giá, ...) | |
| 3 | Nút | Sửa / Hủy / Cập nhật | |

#### D.17.2 Luồng xử lý
| Hạng mục | Nội dung |
|---|---|
| Mục đích UC | Cấu hình định dạng hiển thị số |
| Điều kiện kích hoạt | Sửa → Cập nhật |

**Main flow**: Chọn → kiểm tra → BE lưu → toast.
**Alternative flow**: không có. **Exception flow**: xem 17.4.

#### D.17.3 Quy tắc nghiệp vụ
- BR-cau-hinh-hoa-don-17-001: Dấu ngăn cách và số chữ số thập phân bắt buộc.
- BR-cau-hinh-hoa-don-17-002: Điều kiện kiểm "số lượng" ở FE bị sai (chỉ kiểm tra đơn giá - xem mục 6).

#### D.17.4 Danh mục toast/popup
| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-E (Thông báo) | Dấu ngăn cách trống | Dấu ngăn cách không được để trống | Chặn |
| 2 | Toast-E (Thông báo) | Số chữ số thập phân trống | Số chữ số phần thập phân không được để trống | Chặn |
| 3 | Toast-S | Lưu thành công | `{reason từ BE}` | Thoát sửa |
| 4 | Toast-E | Lưu thất bại | `message[0].message` | - |
| 5 | Toast-E (interceptor) | BE: dấu ngăn cách sai | Dấu ngăn cách không hợp lệ | - |
| 6 | Toast-E (interceptor) | BE: số thập phân sai | Cấu hình số lượng số thập phân không hợp lệ | - |
| 7 | Toast-E (interceptor) | BE: trường null | Định dạng số không được bỏ trống | - |

---

### FR-CFG-18 Kết nối Cơ quan Thuế

#### D.18.1 Màn hình chức năng
| STT | Thành phần | Tên trường/nút | Ghi chú |
|---|---|---|---|
| 1 | Tiêu đề | "Cấu hình kết nối Cơ Quan Thuế" | |
| 2 | Mô tả | "Vui lòng đăng nhập bằng tài khoản Cơ quan Thuế đã cấp cho đơn vị tại {{link}} để tự động tải về hoá đơn theo Nghị định 70/2025/NĐ-CP" | |
| 3 | Input (*) | Tên đăng nhập | |
| 4 | Input (*) | Mật khẩu | Hiện/ẩn |
| 5 | Badge | "Xác minh thành công" / "Xác minh thất bại" / "Đang chờ xác minh" | |
| 6 | Switch | Tự động đồng bộ hóa đơn: "Tự động đồng bộ hóa đơn mua vào từ Cơ quan Thuế, mỗi 60 phút một lần." | Chỉ khi xác minh thành công |

#### D.18.2 Luồng xử lý
| Hạng mục | Nội dung |
|---|---|
| Mục đích UC | Kết nối tài khoản Cơ quan Thuế để tự động tải hoá đơn |
| Điều kiện kích hoạt | Tab 8 |

**Main flow**: Nhập → gửi yêu cầu → toast gửi thành công → trạng thái "Đang chờ xác minh" → kết quả về qua WebSocket `callBackTaxAccountLoginStatus:{comId}` → toast + badge.
**Alternative flow**: Bật/tắt tự động đồng bộ → lưu → toast.
**Exception flow**: xem 18.4.

#### D.18.3 Quy tắc nghiệp vụ
- BR-cau-hinh-hoa-don-18-001: Tên đăng nhập, mật khẩu bắt buộc.
- BR-cau-hinh-hoa-don-18-002: Đổi tên đăng nhập → tự động đồng bộ về tắt.
- BR-cau-hinh-hoa-don-18-003: Mật khẩu được tải/lưu/trả về dạng rõ (xem mục 6).

#### D.18.4 Danh mục toast/popup
| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Inline | Thiếu tên đăng nhập | Tên đăng nhập không được để trống! | Chặn |
| 2 | Inline | Thiếu mật khẩu | Mật khẩu không được để trống! | Chặn |
| 3 | Toast-S | Gửi yêu cầu thành công | Gửi yêu cầu kết nối thành công! | Badge "Đang chờ xác minh" |
| 4 | Toast-S | WebSocket: xác minh OK | Xác minh thành công | Badge thành công |
| 5 | Toast-E | WebSocket: xác minh lỗi | Xác minh thất bại | Badge thất bại |
| 6 | Toast-S | Lưu tự động đồng bộ | Cập nhật cấu hình tự động đồng bộ hóa đơn thành công. | - |
| 7 | Toast-E | Lưu đồng bộ thất bại (status 0) | Không lưu được cấu hình tự động đồng bộ. Vui lòng thử lại. | - |

BE tích hợp thuế (easypos-tax-integration) chưa đọc → lỗi BE không liệt kê.

---

### FR-CFG-19 Các khối phụ theo ngành

#### D.19.1 Màn hình chức năng
| STT | Thành phần | Tên trường/nút | Ghi chú |
|---|---|---|---|
| 1 | Tab 3 (gas) | Cấu hình nhân viên mặc định | Đổi người dùng mặc định có xác nhận xoá dữ liệu cấu hình |
| 2 | Tab 7 (vàng) | Bảng cấu hình sản phẩm vàng (mã config, tên hiển thị, kiểu dữ liệu, giá trị, lên hoá đơn, tiền công) | Tối đa số dòng/công thức theo kiểm tra |
| 3 | Tab 10 (khách sạn) | Thời gian làm tròn theo ngày/giờ | Nhãn cố định trong code |
| 4 | Tab 13 (chỉ EI) | Điều chỉnh phát hành hoá đơn | |
| 5 | Tab 14 | Tích hợp vận chuyển | Ngoài phạm vi |

#### D.19.2 Luồng xử lý
| Hạng mục | Nội dung |
|---|---|
| Mục đích UC | Cấu hình theo ngành |
| Điều kiện kích hoạt | Mở tab tương ứng |

**Main flow**: Sửa → kiểm tra → lưu → toast.
**Alternative flow**: Xoá dòng vàng → ConfirmExitDialog.
**Exception flow**: xem 19.4.

#### D.19.3 Quy tắc nghiệp vụ
- BR-cau-hinh-hoa-don-19-001: Tiền công theo từng sản phẩm không áp dụng với hoá đơn GTGT nhiều thuế.
- BR-cau-hinh-hoa-don-19-002: Kiểu dữ liệu Combobox bắt buộc có giá trị dữ liệu.
- BR-cau-hinh-hoa-don-19-003: Cấu hình lên hoá đơn không được trùng nhau.
- BR-cau-hinh-hoa-don-19-004: Số công thức không nhiều hơn số sản phẩm.
- BR-cau-hinh-hoa-don-19-005: Làm tròn theo ngày cần thời gian làm tròn.

#### D.19.4 Danh mục toast/popup
| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Popup (gas) | Đổi người dùng mặc định | Xác nhận / Tất cả dữ liệu về cấu hình {TK/CD} sẽ bị xoá và không thể khôi phục. Bạn có chắc chắn? / Hủy - Xác nhận | Xác nhận: xoá cấu hình cũ |
| 2 | Toast-S (gas) | Lưu nhân viên | `{reason}` | - |
| 3 | Toast-E (Thông báo, vàng) | Mã config trống | Mã config sản phẩm là bắt buộc. | Chặn |
| 4 | Toast-E (Thông báo, vàng) | Tên hiển thị trống/ > 400 | Tên hiển thị là bắt buộc. | Chặn |
| 5 | Toast-E (Thông báo, vàng) | Kiểu dữ liệu trống | Kiểu dữ liệu là bắt buộc. | Chặn |
| 6 | Toast-E (Thông báo, vàng) | Combobox thiếu giá trị | Giá trị dữ liệu là bắt buộc khi chọn kiểu dữ liệu là Combobox. | Chặn |
| 7 | Toast-E (Thông báo, vàng) | Dữ liệu tính toán có ký tự | Dữ liệu tính toán không được chứa ký tự. | Chặn |
| 8 | Toast-E (Thông báo, vàng) | Lên hoá đơn trùng | Cấu hình lên hóa đơn không được trùng nhau. | Chặn |
| 9 | Toast-E (Thông báo, vàng) | Tiền công + GTGT nhiều thuế | Tiền công theo từng sản phẩm không áp dụng loại hình hóa đơn GTGT nhiều thuế | Chặn; cũng hiện khi tick ô tiền công |
| 10 | Toast-E (Thông báo, vàng) | Thêm dòng quá giới hạn | Sản phẩm không được quá 5 dòng | Chặn (điều kiện `> 5` cho phép 6 dòng - xem mục 6) |
| 11 | Toast-E (Thông báo, vàng) | Công thức vượt số SP | Số công thức không được nhiều hơn số sản phẩm | Chặn |
| 12 | Popup (vàng) | Xoá dòng | Xác nhận xóa dòng / Bạn có chắc chắn muốn xóa hàng này không? / Hủy - Xác nhận | Xác nhận: xoá |
| 13 | Toast-S (vàng) | Lưu thành công | `{reason}` | - |
| 14 | Toast-W (khách sạn) | Làm tròn theo ngày chưa có thời gian | Vui lòng nhập thời gian làm tròn | Chặn |
| 15 | Toast-S (khách sạn) | Lưu thành công | `{reason}` - BE: "Lưu thông tin cấu hình thành công" | - |
| 16 | Toast-E (interceptor, khách sạn) | BE lỗi | Lưu cấu hình lỗi | - |
| 17 | Toast-S (điều chỉnh phát hành) | Lưu thành công | `{reason}` - BE: "Lưu thông tin cấu hình thành công" | - |
| 18 | Toast-E (điều chỉnh phát hành) | Lưu thất bại | `message[0].message` | - |

---

### FR-CFG-20 Toast/Pop-up dùng chung (interceptor)

#### D.20.1 Màn hình chức năng
Áp dụng toàn ứng dụng, hiển thị khi API trả lỗi.

#### D.20.2 Luồng xử lý
| Hạng mục | Nội dung |
|---|---|
| Mục đích UC | Thông báo lỗi chung |
| Điều kiện kích hoạt | Phản hồi lỗi từ API |

**Main flow**: Interceptor nhận lỗi → toast "Thông báo" + thông điệp BE đầu tiên (hoặc mã lỗi).
**Alternative flow**: Phiên hết hạn/tài khoản khoá... → popup xác nhận và đăng xuất.
**Exception flow**: xem 20.4.

#### D.20.3 Quy tắc nghiệp vụ
- BR-cau-hinh-hoa-don-20-001: GET lỗi không toast.
- BR-cau-hinh-hoa-don-20-002: Yêu cầu có cờ bỏ qua toast lỗi không hiện toast chung.
- BR-cau-hinh-hoa-don-20-003: Mã lỗi `PAYMENT_SOURCE_HAS_TRANSACTION` do component xử lý riêng.

#### D.20.4 Danh mục toast/popup
| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
|---|---|---|---|---|
| 1 | Toast-E | Lỗi BE (không GET) | `{message[0].message hoặc mã lỗi}` (tiêu đề "Thông báo") | - |
| 2 | Toast-E | HTTP 200, status=false | như trên | - |
| 3 | Toast-E | Mất mạng | `error.noInternet` [nguyên văn chưa tra] | - |
| 4 | Toast-E | HTTP 429 | `error.spam` [nguyên văn chưa tra] | - |
| 5 | Popup | Token hết hạn | Đăng nhập thất bại / Phiên đăng nhập của quý khách đã hết hạn. Quý khách vui lòng đăng nhập lại để tiếp tục sử dụng phần mềm. | Về đăng nhập |
| 6 | Popup | Hết hạn dùng thử | Tài khoản hết hạn / Thời hạn dùng thử của phần mềm ĐÃ HẾT HẠN. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm. | - |
| 7 | Popup | Tài khoản khoá/hết hạn | Tài khoản hết hạn / Tài khoản của bạn đã bị khóa hoặc hết hạn phần mềm. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm. | - |
| 8 | Popup | Chưa thanh toán | Tài khoản của bạn đã bị khóa do chưa thanh toán phí phần mềm. Để tiếp tục sử dụng, vui lòng liên hệ 190056565 để được hỗ trợ thanh toán. Xin cảm ơn! | - |
| 9 | Popup | Công ty bị xoá | Công ty không tồn tại, vui lòng kiểm tra lại tài khoản đăng nhập | - |
| 10 | Toast-E (có link "Tại đây") | Huỷ đơn khi HĐĐT sai tài khoản | Thông tin tài khoản kết nối hóa đơn không hợp lệ. Vui lòng cập nhật để tiếp tục hủy đơn hàng. + link "Tại đây" tới màn Cấu hình hoá đơn | Điều hướng |
| 11 | Toast-E (400 từ kiểm tra cấu hình) | `INVOICE_CONNECTION_INCOMPLETE` | Thông tin kết nối Hóa đơn điện tử chưa đầy đủ ({0}). Vui lòng kiểm tra lại cấu hình. | Dùng ở màn bán hàng |
| 12 | Toast-E (400 từ kiểm tra cấu hình) | `INVOICE_CONFIG_MISSING` | Vui lòng hoàn thiện cấu hình thông tin hóa đơn ({0}) trước khi thực hiện thanh toán. | Dùng ở màn bán hàng |

(Tiêu đề popup 6-9 có thể khác; chỉ tiêu đề của dòng 5 và 6/7 "Tài khoản hết hạn" được tra - các dòng còn lại [ASSUMPTION].)

---

### D.5. Luồng ảnh hưởng

| Cấu hình | Ảnh hưởng tới |
|---|---|
| Kết nối HĐĐT (FR-CFG-02/03/04) | Phát hành hoá đơn từ đơn hàng; kiểm tra cấu hình khi thanh toán (FR-CFG-20 #11-12); huỷ đơn (FR-CFG-20 #10); CRM |
| Cấu hình bán hàng (FR-CFG-08) | Màn bán hàng: giảm giá, mã đơn, cân điện tử, bán âm kho, ca |
| Cấu hình sản phẩm (FR-CFG-09) | Tạo SP, sinh mã vạch, hàng đặc thù |
| Khách hàng (FR-CFG-10) | Tạo/sửa khách hàng (trùng MST), xét hạng thẻ |
| Thông báo (FR-CFG-11) | Email/thông báo đơn hàng và hoá đơn |
| HKD (FR-CFG-12) | Sổ/ báo cáo doanh thu HKD |
| Nhà thuốc (FR-CFG-13) | Liên thông phiếu nhập/xuất, màn Sản phẩm |
| Ngân hàng (FR-CFG-14/15) | Thanh toán QR, hình thức thanh toán mặc định, thông báo MQTT |
| Cơ quan Thuế (FR-CFG-18) | Tải hoá đơn mua vào |

---

### D.6. Ghi chú kỹ thuật & Open questions

| # | Nội dung | Mức |
|---|---|---|
| 1 | Tab "Kết nối ngân hàng" (type 6) đã bị comment ở menu → chỉ vào được bằng `?type=6`; không tìm thấy nơi điều hướng tới. Cần xác nhận có chủ ý ẩn không | Cao |
| 2 | Mật khẩu tài khoản HĐĐT lưu dạng giải mã được và FE hiển thị lại; mật khẩu Dược QG và Cơ quan Thuế BE trả về dạng rõ và nạp vào form; token xác thực VCB lưu ở localStorage | Cao |
| 3 | `@CheckAuthorize` bị comment/không có ở nhiều API cập nhật cấu hình (kết nối HĐĐT, thông tin hoá đơn, bán hàng, sản phẩm, định dạng số, thông tin cửa hàng, publish-invoice) → quyền chỉ kiểm ở FE; tab HKD/ngân hàng/nhà thuốc/thuế thiếu kiểm quyền trên nút | Cao |
| 4 | MOBI: danh sách dịch vụ ở dropdown kết nối không có MOBI, nhưng logic có nhánh MOBI; BE không có nhánh kiểm tra đăng nhập MOBI (lưu không kiểm) | Trung bình |
| 5 | Hộp xác nhận "Dữ liệu thay đổi" đã comment → đổi tab mất dữ liệu không báo | Trung bình |
| 6 | Huỷ liên kết dùng API cập nhật với giá trị null thay vì API xoá riêng; thông báo thành công là "Cập nhật thông tin thành công!" thay vì "Xóa liên kết dịch vụ hóa đơn điện tử thành công" | Thấp |
| 7 | Modal cảnh báo MST khác ("Cảnh báo kết nối hóa đơn" / "Mã số thuế cấu hình khác với mã số thuế cửa hàng...") được khai báo nhưng không mở ở đâu (code chết?); route `invoice/connect` cũng có vẻ legacy | Thấp |
| 8 | BE `update-invoice-data-config` có thể NPE khi loại hình phát hành/loại hình hoá đơn null trong khi FE chỉ bắt buộc khi đăng nhập thành công | Trung bình |
| 9 | Form ngân hàng: số tài khoản báo "≤ 10 ký tự" trong khi control cho 50; TCB "Chủ tài khoản ≤ 10" không có luật tương ứng; ô chủ tài khoản BIDV DN hiện thông báo "Mã dịch vụ"; thông báo BE VCB "Channel id không quá 10 ký tự" nhưng code giới hạn 15 | Trung bình |
| 10 | TCB: URL QR dùng `vcb.traceId` (nghi nhầm); bộ đếm TCB không clear; OTP hết hạn 119 giây không xử lý; OTP hướng dẫn "Zalo hoặc SMS" vs fallback "SMS hoặc Email"; OTP thất bại và cập nhật sản phẩm thất bại có thể ra toast kép | Trung bình |
| 11 | Định dạng số: điều kiện kiểm số thập phân của "số lượng" luôn sai (`!quantity == null`) → chỉ kiểm đơn giá | Trung bình |
| 12 | Cấu hình vàng: kiểm "Sản phẩm không được quá 5 dòng" dùng `> 5` → thực tế cho 6 dòng | Thấp |
| 13 | Cấu hình sản phẩm: ô Lô/IMEI/bảo hành đã comment nhưng vẫn gửi; tooltip CODE128/EAN13 chưa tra nội dung | Thấp |
| 14 | HKD: sau lưu vẫn ở chế độ sửa, không có Hủy/validation FE | Thấp |
| 15 | Thông báo: giới hạn 100 email bỏ qua im lặng; người dùng bị xoá bị loại im lặng | Thấp |
| 16 | Nhà thuốc: có chuỗi i18n `disconnectPharmaConfirm/disconnectPharmaSuccess` nhưng không có UI ngắt kết nối; BE lưu auto-sync có thể lỗi khi chưa có cấu hình (chưa kết nối) | Trung bình |
| 17 | `NATIONAL_PHARMA_CONNECT_ERROR`, `COM_ID_MUST_NOT_NULL` và vài mã có bản dịch khác nhau giữa các file `messages_vi.properties` → bản hiển thị phụ thuộc module | Thấp |
| 18 | libs-v0 không phải git repo → bản dịch có thể khác runtime | Thấp |
| 19 | Một số lỗi BE (kiểm tra khung giờ ngành gas, tích hợp thuế, TCB "Không tìm thấy công ty" RuntimeException) chưa tra được bản dịch hoặc không qua dịch | Trung bình |
| 20 | Chưa đọc: nội dung các khối ngoài phạm vi (mẫu in, font, vận chuyển, EB, kê khai thuế, nguồn thanh toán, modal chọn người dùng), nhãn chi tiết HTML thông tin cửa hàng, toàn bộ BE dịch vụ tích hợp thuế | Trung bình |


---

## PHẦN E — Nghiệp vụ màn Hoá đơn từ thuế — Đồng bộ, Xem PDF, Tạo phiếu nhập kho / Tạo đơn hàng, Kết nối tài khoản Cơ quan Thuế


### Tài liệu liên quan

| Tên tài liệu | Nguồn/Link |
| :---- | :---- |
| Route, menu, guard của nhóm màn | FE: `src/main/webapp/app/constants/app.routing.constants.ts`, `pages/tax-invoice/tax-invoice.routes.ts`, `layouts/main/main-routing.module.ts`, `shared/guard/config.guard.ts` |
| Danh sách hoá đơn thuế | FE: `pages/tax-invoice/tax-invoices/tax-invoices.component.{ts,html}`, `pages/tax-invoice/shared/{constants,enums,types,services}/*` |
| Modal đồng bộ hoá đơn | FE: `pages/tax-invoice/shared/components/sync-invoice-modal/*` |
| Lịch sử đồng bộ | FE: `pages/tax-invoice/tax-invoice-sync-history/*` |
| Xem trước hoá đơn / xuất PDF | FE: `pages/tax-invoice/shared/components/preview-invoice-pdf-modal/*`; mở từ `pages/invoice/list/invoice-list.component.ts` |
| Tạo phiếu nhập kho từ hoá đơn mua vào | FE: `pages/tax-invoice/warehouse-import/*`, `shared/components/{tax-invoice-import-warehouse-info, tax-invoice-product-table, payment-info, confirm-payment-modal, change-cost-modal, change-discount-modal, modal-select-surcharge, confirm-delete-product-modal}/*` |
| Tạo đơn hàng từ hoá đơn bán ra | FE: `pages/tax-invoice/create-bill/*`, `shared/components/tax-invoice-create-bill/*` |
| Cấu hình kết nối tài khoản Cơ quan Thuế | FE: `pages/invoice/invoice-configuration/tax-connection-config/*`, `pages/invoice/invoice-configuration/invoice-configuration.component.html` |
| Liên kết với đơn hàng | FE: `pages/order/order-list/order.component.ts`; BE `easypos-backend`: `service/impl/{BillValidateService,BillManagementServiceImpl,BillInvoiceCancelService,RsInoutWardManagementServiceImpl}`, các event listener xoá đơn/phiếu nhập, client gọi dịch vụ thuế |
| Dịch vụ tích hợp thuế (API, callback, Mongo) | BE: `easypos-invoice/easypos-tax-integration/src/main/java/com/softdreams/taxintegration/{resource, service/impl, repository, dto, constants}` |
| Route gateway tới dịch vụ thuế | `easypos-backoffice/easypos-gateway-cloud/src/main/resources/config/application-{dev,prod}.yml` |
| Toast lỗi/thành công toàn cục | FE: `core/interceptor/response.interceptor.ts` |
| Nội dung thông báo tiếng Việt | FE: `i18n/vi/{tax-invoice,activate,global,error,...}.json`; BE tax-integration: `src/main/resources/i18n/messages_vi.properties`; BE: `easypos-libs-v0/easypos-model/.../i18n_custom/messages_vi.properties` và `easypos-backend/.../i18n/messages_vi.properties` |

**Lưu ý về nguồn đầu vào và phạm vi:**
- **Cách hiểu "Hoá đơn từ thuế" (đã chọn):** là các **hoá đơn điện tử tải về từ Tổng cục Thuế** (qua nhà trung gian EB HUB) bằng tài khoản Cơ quan Thuế của cửa hàng, theo hai chiều: **Hoá đơn mua vào** → tạo **phiếu nhập kho**; **Hoá đơn bán ra** → tạo **đơn hàng** (nguồn đơn "ĐH từ HĐ bán ra"). Trong code gọi là `tax-invoice` (route `/tax-invoice`). **[ASSUMPTION]** Đây **không phải** màn `/invoice` (hoá đơn do POS phát hành lên thuế, đã có SRS "màn Hoá đơn"); chỉ phần "xem PDF hoá đơn bán ra từ thuế" mở từ màn `/invoice` được đưa vào FR-TAX-04. Nếu ý bạn là màn khác (ví dụ Tờ khai thuế / trạng thái đăng ký kê khai ở Dashboard), cần chạy lại.
- "Đăng ký/trạng thái tích hợp thuế" được hiểu là **cấu hình kết nối tài khoản Cơ quan Thuế** và trạng thái xác minh (FR-TAX-08). Trạng thái đăng ký kê khai thuế ở Dashboard (`sync tax status`) thuộc nghiệp vụ khác, **ngoài phạm vi**.
- Chưa có Figma/wireframe — mục x.1 chỉ dựng khung theo code/template. Chưa có tài liệu Phân tích ảnh hưởng → mục 5 chỉ ghi quan sát sơ bộ.
- Tên class/method/số dòng code đã được lược khỏi nội dung; chỉ giữ điều kiện nghiệp vụ và câu thông báo hiển thị.
- FE chỉ được đọc từ ref `origin/deploy-realese` đã có sẵn trên máy (không checkout/fetch; working tree FE đang ở nhánh khác và có thay đổi chưa commit). BE `easypos-backend` đang ở đúng nhánh `deploy-realese`.
- **Dịch vụ `easypos-tax-integration`**: repo local đang ở nhánh `deploy20260608` (commit `83191f6913`, ngày 31/10/2026), **chậm 10 commit so với `origin/deploy20260608`** và **không có nhánh `deploy-realese`** → không xác định được đây có đúng phiên bản chạy thật hay không. Sai khác với tip origin nhỏ (log, cộng dồn tổng hoá đơn của lịch sử đồng bộ). Riêng API cấu hình tự động đồng bộ chỉ có ở `origin/dev` (xem Open questions #1).
- `easypos-libs-v0` / `easypos-libs-v1` **không phải git repo** → không xác định phiên bản; bản dịch thông báo BE có thể lệch với bản chạy thật. Dạng chính xác của phản hồi lỗi BE (trường chứa nội dung thông báo) không kiểm chứng được do hai thư viện lệch nhau — mọi chỗ ghi "nội dung do BE trả về" là **[ASSUMPTION]** theo cách interceptor FE đọc `message[0].message`.

### E.1. Tổng Quan

#### E.1.1 Mục đích

Mô tả nghiệp vụ của nhóm màn **Hoá đơn từ thuế** trên EasyPOS: kết nối tài khoản Cơ quan Thuế, đồng bộ hoá đơn mua vào / bán ra về hệ thống, xem danh sách và PDF hoá đơn, tạo **phiếu nhập kho** từ hoá đơn mua vào, tạo **đơn hàng** từ hoá đơn bán ra, liên kết hoá đơn thuế với phiếu/đơn đã tạo, theo dõi lịch sử đồng bộ. Trọng tâm là liệt kê **đầy đủ mọi toast/pop-up cảnh báo, thông báo, báo lỗi** để phục vụ kiểm thử và đối chiếu khi người dùng phản ánh.

#### E.1.2 Đối tượng sử dụng

| Role | Mô tả |
| :---- | :---- |
| Kế toán / Thu ngân | Đồng bộ, tra cứu hoá đơn thuế, tạo phiếu nhập kho / đơn hàng từ hoá đơn |
| Quản trị cửa hàng | Cấu hình kết nối tài khoản Cơ quan Thuế (trong Cấu hình hoá đơn), theo dõi lịch sử đồng bộ |
| CSKH / Test | Tra cứu nguyên văn toast và điều kiện phát sinh |
| Dev | Đối chiếu mã lỗi/điều kiện nghiệp vụ giữa FE – dịch vụ tích hợp thuế – POS BE |

Không có kiểm tra quyền (Authority) theo từng nút; truy cập màn chỉ cần đã đăng nhập và tính năng không bị khoá (xem FR-TAX-01, Open questions #17).

#### E.1.3 Phạm vi áp dụng

* Cửa hàng có bật tính năng **Hoá đơn mua vào** (`TAX_INVOICE`) và/hoặc **Hoá đơn bán ra** (`TAX_INVOICE_SELL_OUT`). Nếu cả hai đều bị khoá → modal "Chức năng hiện tại đang tạm khóa." (FR-TAX-01).
* Hai loại hoá đơn đồng bộ: **Hóa đơn điện tử** (tối đa 31 ngày/lần đồng bộ) và **Hóa đơn từ máy tính tiền** (tối đa 10 ngày/lần).
* Nền tảng: Web.
* **Ngoài phạm vi**: màn `/invoice` (hoá đơn POS phát hành), màn Tờ khai thuế, các modal dùng chung do màn khác sở hữu (thêm nhà cung cấp/khách hàng, thêm sản phẩm/đơn vị tính, chọn lô, chọn phụ thu — chỉ ghi các thông báo thuộc riêng luồng này), nội dung lỗi của API POS `bill/create` và `rs-inward/create` (xem SRS Bán hàng / Nhập kho), tích hợp `easypos-integration-gas` (không có liên quan trong code đã đọc).

#### E.1.4 Tổng quan luồng nghiệp vụ (Business process)

```mermaid
flowchart TD
    A[Cấu hình kết nối tài khoản Cơ quan Thuế - FR-TAX-08] --> B{Xác minh thành công?}
    B -->|Không| A
    B -->|Có| C[Đồng bộ hoá đơn - FR-TAX-02]
    C --> D[EB HUB tải hoá đơn từ Tổng cục Thuế rồi gọi callback về dịch vụ thuế - FR-TAX-09]
    D --> E[Danh sách hoá đơn thuế - FR-TAX-01]
    C --> H[Lịch sử đồng bộ - FR-TAX-03]
    E -->|Xem PDF| F[FR-TAX-04]
    E -->|Mua vào, chưa lập phiếu| G[Tạo phiếu nhập kho - FR-TAX-05]
    E -->|Bán ra, hoá đơn mới, chưa lập đơn| I[Tạo đơn hàng - FR-TAX-06]
    G --> J[Liên kết hoá đơn - phiếu/đơn - FR-TAX-07]
    I --> J
    J -->|Xoá phiếu nhập / đơn| E
```

### E.2. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích |
| :---- | :---- | :---- | :---- |
| US-TAX-01 | Quản trị | kết nối tài khoản Cơ quan Thuế của đơn vị và biết trạng thái xác minh | để hệ thống tự tải hoá đơn về |
| US-TAX-02 | Kế toán | đồng bộ hoá đơn mua vào / bán ra theo khoảng ngày và theo dõi tiến trình | có đủ hoá đơn thuế trong phần mềm |
| US-TAX-03 | Kế toán | lọc/tìm hoá đơn thuế, xem trạng thái "đã/chưa lập phiếu" | biết hoá đơn nào cần xử lý |
| US-TAX-04 | Kế toán | xem hoá đơn dạng PDF và xuất PDF | đối chiếu, lưu trữ |
| US-TAX-05 | Kế toán / Thủ kho | tạo phiếu nhập kho từ hoá đơn mua vào với ghép đúng nhà cung cấp, sản phẩm, đơn vị tính, kho, lô | nhập kho nhanh, đúng hoá đơn |
| US-TAX-06 | Thu ngân / Kế toán | tạo đơn hàng từ hoá đơn bán ra với ghép đúng khách hàng, sản phẩm, kho, lô | ghi nhận doanh thu/xuất kho khớp hoá đơn |
| US-TAX-07 | Kế toán | từ hoá đơn mở lại phiếu/đơn đã lập (mã chứng từ) | truy vết chứng từ |
| US-TAX-08 | CSKH/Test | tra cứu nguyên văn toast và điều kiện phát sinh | xác định nhanh nguyên nhân |

### E.3. Danh sách các chức năng

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng | Độ ưu tiên |
| :---- | :---- | :---- | :---- | :---- | :---- |
| FR-TAX-01 | Kế toán/Thu ngân | Hóa đơn từ thuế (`/tax-invoice`) | Danh sách hoá đơn thuế, tìm kiếm, bộ lọc, cấu hình cột, khoá tính năng | Tab Mua vào/Bán ra, khoảng ngày, từ khoá, số hoá đơn, bộ lọc, cột cấu hình được, điều hướng theo mã chứng từ | P1 |
| FR-TAX-02 | Kế toán | Modal "Đồng bộ hóa đơn" | Đồng bộ hoá đơn từ thuế | Chọn loại hoá đơn, khoảng thời gian, gửi yêu cầu đồng bộ; tạo lại tiến trình | P1 |
| FR-TAX-03 | Kế toán/Quản trị | Lịch sử đồng bộ hóa đơn từ thuế | Lịch sử đồng bộ và hủy tiến trình | Danh sách tiến trình, lọc, tạo lại, hủy tiến trình | P2 |
| FR-TAX-04 | Kế toán | Modal "Hóa đơn" | Xem hoá đơn dạng PDF và xuất PDF | Giải nén gói hoá đơn, hiển thị, xuất PDF; mở từ màn `/invoice` | P2 |
| FR-TAX-05 | Kế toán/Thủ kho | Tạo phiếu nhập kho | Tạo phiếu nhập kho từ hoá đơn mua vào | Ghép NCC/sản phẩm/ĐVT/kho/lô, chiết khấu, chi phí, phụ thu, thanh toán | P1 |
| FR-TAX-06 | Thu ngân/Kế toán | Thông tin đơn hàng | Tạo đơn hàng từ hoá đơn bán ra | Ghép khách hàng/sản phẩm/kho/lô, thanh toán | P1 |
| FR-TAX-07 | Hệ thống | Nhiều màn | Liên kết hoá đơn thuế ↔ phiếu nhập kho / đơn hàng | Gắn mã chứng từ, gỡ liên kết khi xoá, giới hạn thao tác với đơn "ĐH từ HĐ bán ra" | P1 |
| FR-TAX-08 | Quản trị | Cấu hình hoá đơn → Cấu hình kết nối Cơ Quan Thuế | Kết nối tài khoản Cơ quan Thuế, trạng thái xác minh, tự động đồng bộ | Nhập tài khoản/mật khẩu, nhận kết quả xác minh qua WebSocket | P1 |
| FR-TAX-09 | Hệ thống | Không có giao diện | Callback và xử lý nền của dịch vụ thuế | Nhận kết quả đăng nhập thuế, danh sách hoá đơn, chi tiết hoá đơn từ EB HUB | P2 |
| FR-TAX-10 | Hệ thống | Toàn cục | Toast/pop-up dùng chung | Toast lỗi interceptor, pop-up phiên hết hạn, tài khoản khoá, spam, mất mạng | P2 |

| Priority | Ý nghĩa |
| :---- | :---- |
| P1 | Bắt buộc, ảnh hưởng trực tiếp đến nghiệp vụ chính |
| P2 | Quan trọng nhưng có thể triển khai sau P1 |
| P3 | Có thể thực hiện ở phase sau |

### E.4. Chi tiết các chức năng

#### E.4.0. Quy ước hiển thị thông báo (áp dụng cho mọi FR)

| Cơ chế | Mô tả |
| :---- | :---- |
| Toast thành công / lỗi do màn tự gọi | Tiêu đề thường là "Thông báo" hoặc không tiêu đề |
| Toast lỗi tự động của interceptor | Mọi request **không phải GET** hiện toast lỗi tiêu đề "Thông báo" với nội dung = thông báo BE trả về (nếu HTTP 200 nhưng `status=false` thì dùng `message[0].message` hoặc `data.error`); nếu BE chưa có bản dịch thì hiện nguyên **mã lỗi thô**. Nội dung thông báo BE **[ASSUMPTION]** lấy từ `message[0].message` |
| Request GET lỗi | **Không** hiện toast tự động (tải danh sách, lịch sử đồng bộ, tải tài khoản, tải chi tiết hoá đơn lỗi → màn hình không báo gì) |
| Toast kép | Một số luồng POST lỗi hiện **hai toast**: toast của interceptor (nội dung BE) và toast riêng của màn (ví dụ "Nhập kho thất bại. Vui lòng thử lại sau!") — ghi rõ ở từng FR |
| Bản dịch lỗi BE | Dịch vụ thuế dịch mã lỗi theo `messages_vi.properties` của chính nó và thư viện chung; mã không có bản dịch hiện mã thô |
| Pop-up xác nhận | `ConfirmDialog` (tiêu đề, nội dung, nút "Hủy bỏ" + nút xác nhận) hoặc modal riêng |
| Kiểm tra dữ liệu trước khi gửi | Nhiều lỗi hiển thị bằng toast cảnh báo, kèm tô viền đỏ/tooltip ở dòng liên quan |

#### E.4.1. FR-TAX-01 – Danh sách hoá đơn thuế, tìm kiếm, bộ lọc, cấu hình cột, khoá tính năng

##### E.4.1.1. Màn hình chức năng

Chưa có Figma/wireframe — khung dựng từ code. [ASSUMPTION]

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Menu | Mục "Hóa đơn từ thuế" trong nhóm menu Hoá đơn | Nhãn: "Hóa đơn từ thuế" khi cả hai tính năng đều bật; chỉ bật một chiều thì "Hóa đơn mua vào" hoặc "Hóa đơn bán ra". Route `/tax-invoice`, chỉ yêu cầu đăng nhập |
| 2 | Tiêu đề trang | "Hóa đơn từ thuế" (tiêu đề tab trình duyệt); "Danh sách hóa đơn" | — |
| 3 | Nút | "Đồng bộ hóa đơn" | Mở modal đồng bộ (FR-TAX-02) |
| 4 | Tab chiều hoá đơn | "Hóa đơn mua vào" / "Hóa đơn bán ra" | Chỉ hiện khi có từ 2 chiều khả dụng; tab bị khoá không chọn được |
| 5 | Bộ lọc | Khoảng thời gian (Từ ngày – Đến ngày) | Mặc định 7 ngày gần nhất; chọn nhanh: Hôm nay, Hôm qua, Tuần này, Tháng này, Tháng trước, 7 ngày trước, 30 ngày trước, Tùy chỉnh |
| 6 | Bộ lọc | Ô "Tìm kiếm..." (Enter để tìm) | Mua vào: khớp tên/mã số thuế nhà cung cấp; Bán ra: khớp tên/mã số thuế khách hàng |
| 7 | Bộ lọc | Ô "Nhập số hóa đơn" | Chỉ nhập số, tối đa bằng giá trị số nguyên lớn nhất |
| 8 | Khung "Bộ lọc" | Số hóa đơn; Trạng thái hóa đơn (Tất cả / Hóa đơn mới / thay thế / điều chỉnh / bị thay thế / bị điều chỉnh / bị hủy); Kết quả kiểm tra CQT (Đã cấp mã hóa đơn / Tổng cục thuế đã nhận không mã / Tổng cục thuế đã nhận hóa đơn có mã khởi tạo từ máy tính tiền); Trạng thái (Đã lập phiếu / Chưa lập phiếu); Loại hóa đơn (Hóa đơn điện tử / Hóa đơn từ máy tính tiền) | Nút "Bỏ lọc", "Lọc". Bộ lọc được nhớ theo từng chiều khi chuyển tab/quay lại màn |
| 9 | Cài đặt cột | Biểu tượng cài đặt cột | Lưu theo thiết bị. Mua vào: Mẫu số, Ký hiệu, Số hóa đơn, Ngày hóa đơn, Nhà cung cấp, Mã số thuế, Tổng tiền, Mã chứng từ, Trạng thái hóa đơn, Kết quả kiểm tra CQT, Loại hóa đơn. Bán ra: thay "Nhà cung cấp/Mã số thuế" bằng "Khách hàng" |
| 10 | Bảng | Cột "Tổng tiền" | Hiển thị giá trị tuyệt đối (hoá đơn điều chỉnh/thay thế có thể âm) |
| 11 | Bảng | Cột "Mã chứng từ" | Dòng đã lập phiếu/đơn: bấm để mở màn Phiếu nhập kho (mua vào) hoặc Đơn hàng (bán ra) theo mã liên kết |
| 12 | Bảng | Ô không có dữ liệu | Hiển thị "_ _ _" |
| 13 | Cột thao tác | "Tạo phiếu nhập kho" | Mua vào, chưa có chứng từ liên kết, có gói hoá đơn (FR-TAX-05) |
| 14 | Cột thao tác | "Tạo đơn hàng" | Bán ra, chưa có chứng từ liên kết, có gói hoá đơn, trạng thái hoá đơn = "Hóa đơn mới" (FR-TAX-06) |
| 15 | Cột thao tác | "Xem hóa đơn dạng PDF" | Có gói hoá đơn (FR-TAX-04) |
| 16 | Dòng rỗng | "Không có dữ liệu" | Khi danh sách rỗng |
| 17 | Chân bảng | Phân trang | — |

##### E.4.1.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Tra cứu hoá đơn đã đồng bộ từ thuế theo chiều mua vào/bán ra và chuyển sang thao tác tiếp theo |
| Điều kiện kích hoạt | Người dùng đã đăng nhập, vào menu "Hóa đơn từ thuế" hoặc `/tax-invoice` |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Mở màn | Kiểm tra khoá tính năng; nếu không bị chặn, chọn tab chiều đầu tiên khả dụng, tải danh sách 7 ngày gần nhất |
| 2 | Đổi tab / khoảng ngày / từ khoá / bộ lọc / Enter | Tải lại danh sách theo bộ lọc (sắp xếp mặc định theo ngày hoá đơn giảm dần, rồi số hoá đơn) |
| 3 | Bấm "Mã chứng từ" | Chuyển tới màn Phiếu nhập kho (mua vào) hoặc Đơn hàng (bán ra) với tham số mã chứng từ |
| 4 | Bấm "Tạo phiếu nhập kho" / "Tạo đơn hàng" | Chuyển sang FR-TAX-05 / FR-TAX-06 với `tax_invoice_id` |
| 5 | Bấm "Xem hóa đơn dạng PDF" | Mở modal FR-TAX-04 |
| 6 | Bấm "Đồng bộ hóa đơn" | Mở modal FR-TAX-02; đóng modal có "reload" → tải lại danh sách sau khoảng 300ms |

**Alternative flow**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Cả hai tính năng `TAX_INVOICE` và `TAX_INVOICE_SELL_OUT` bị khoá | Hiện modal "Thông báo": "Chức năng hiện tại đang tạm khóa." |
| A2 | Tính năng bật nhưng cấu hình từ xa có thông điệp | Hiện modal thông điệp tối đa 1 lần/ngày, có ô "Không hiển thị lại trong hôm nay" |
| A3 | Chỉ một chiều khả dụng | Ẩn tab, dùng chiều đó |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Tải danh sách lỗi (GET) | Không có toast | Giữ nguyên màn |

##### E.4.1.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-tu-thue-01-001 | Chỉ hoá đơn có kết quả kiểm tra CQT ∈ {5 "Đã cấp mã hóa đơn", 6 "Tổng cục thuế đã nhận không mã", 8 "Tổng cục thuế đã nhận hóa đơn có mã khởi tạo từ máy tính tiền"} mới được lưu về hệ thống; hoá đơn đã tồn tại (trùng mã hoá đơn của thuế) không lưu lại |
| BR-hoa-don-tu-thue-01-002 | Bộ lọc "Trạng thái": Đã lập phiếu = hoá đơn có chứng từ liên kết; Chưa lập phiếu = chưa có chứng từ |
| BR-hoa-don-tu-thue-01-003 | Từ khoá tìm theo chiều: mua vào → tên/MST bên bán; bán ra → tên/MST bên mua |
| BR-hoa-don-tu-thue-01-004 | Khoảng ngày lọc theo ngày phát sinh hoá đơn; mặc định 7 ngày gần nhất |
| BR-hoa-don-tu-thue-01-005 | Hiển thị cột "Tổng tiền" bằng giá trị tuyệt đối |
| BR-hoa-don-tu-thue-01-006 | "Tạo phiếu nhập kho" chỉ hiện khi: chiều mua vào, chưa có chứng từ liên kết và có gói hoá đơn — **không phụ thuộc trạng thái hoá đơn** (hoá đơn bị hủy/thay thế/điều chỉnh vẫn hiện, xem Open questions #9) |
| BR-hoa-don-tu-thue-01-007 | "Tạo đơn hàng" chỉ hiện khi: chiều bán ra, chưa có chứng từ liên kết, có gói hoá đơn và trạng thái hoá đơn = "Hóa đơn mới" |
| BR-hoa-don-tu-thue-01-008 | "Xem hóa đơn dạng PDF" hiện khi hoá đơn có gói hoá đơn (file zip) |
| BR-hoa-don-tu-thue-01-009 | Cấu hình cột lưu theo thiết bị (tách riêng cho mua vào và bán ra) |
| BR-hoa-don-tu-thue-01-010 | Chỉ bị chặn toàn màn khi **cả hai** khoá tính năng đều bị khoá; không có kiểm tra quyền (Authority) cho từng nút |

##### E.4.1.4. Danh mục đầy đủ Toast/Popup — FR-TAX-01

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Pop-up (cảnh báo) | Cả hai tính năng hoá đơn thuế bị khoá | Tiêu đề "Thông báo": "Chức năng hiện tại đang tạm khóa." | Chặn vào màn |
| 2 | Pop-up (thông tin) | Tính năng bật và có thông điệp cấu hình từ xa | Nội dung do cấu hình từ xa quy định (chưa xác định được); ô "Không hiển thị lại trong hôm nay" | Hiện tối đa 1 lần/ngày nếu tích ô |
| 3 | Thông tin (dòng bảng) | Danh sách rỗng | "Không có dữ liệu" | — |
| 4 | Lỗi (không hiện toast) | Lỗi tải danh sách (GET) | (không hiển thị) | Giữ nguyên màn |

#### E.4.2. FR-TAX-02 – Đồng bộ hoá đơn từ thuế

##### E.4.2.1. Màn hình chức năng

Chưa có Figma/wireframe — khung dựng từ code. [ASSUMPTION]

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Tiêu đề modal | "Đồng bộ hóa đơn" | Không đóng khi bấm nền (backdrop tĩnh) |
| 2 | Ghi chú | "Vui lòng truy cập Đồng bộ hóa đơn từ thuế để theo dõi tiến trình đồng bộ." | Liên kết tới Lịch sử đồng bộ (FR-TAX-03) |
| 3 | Lưu ý (chỉ khi chọn "Hóa đơn từ máy tính tiền") | "Lưu ý: Theo quy định của cơ quan Thuế, hóa đơn khởi tạo từ máy tính tiền chỉ hỗ trợ đồng bộ trong vòng 10 ngày." | — |
| 4 | Dropdown | Loại hóa đơn: "Hóa đơn điện tử" / "Hóa đơn từ máy tính tiền" | Placeholder "Chọn loại hóa đơn" |
| 5 | Dropdown | Khoảng thời gian: Hôm nay, Hôm qua, Tuần này, Tháng này, Tháng trước, 7 ngày trước, 30 ngày trước, Tùy chỉnh | — |
| 6 | Chọn ngày | "Chọn thời gian" (Từ ngày – Đến ngày) | Ngày tối đa là hôm nay |
| 7 | Nút | "Hủy" / "Đồng bộ" | — |
| 8 | Chế độ "tạo lại" | Câu hỏi "Bạn có muốn tạo lại tiến tính đồng bộ từ ngày {{ fromDate }} đến ngày {{ toDate }}?" | Mở từ nút "Tạo lại tiến trình đồng bộ" ở lịch sử (FR-TAX-03); thay cho các trường nhập |

##### E.4.2.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Gửi yêu cầu tải hoá đơn từ Cơ quan Thuế về hệ thống theo khoảng ngày và loại hoá đơn |
| Điều kiện kích hoạt | Bấm "Đồng bộ hóa đơn" ở FR-TAX-01, hoặc "Tạo lại tiến trình đồng bộ" ở FR-TAX-03 |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Chọn loại hoá đơn và khoảng thời gian | Chọn nhanh sẽ tự điền ngày; chọn "Tùy chỉnh" để nhập tay |
| 2 | Bấm "Đồng bộ" | FE kiểm tra: từ ngày ≤ đến ngày; số ngày ≤ 31 (hoá đơn điện tử) / 10 (máy tính tiền) |
| 3 | — | Gửi yêu cầu tạo tiến trình đồng bộ (chiều theo tab đang chọn) tới dịch vụ thuế |
| 4 | — | Thành công: toast "Gửi yêu cầu đồng bộ thành công!", đóng modal, danh sách tải lại |

**Alternative flow**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Chế độ tạo lại | Dùng đúng ngày/loại/chiều của tiến trình cũ, không cho sửa |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Từ ngày > Đến ngày | Toast "Thời gian đồng bộ không hợp lệ!" | Không gửi |
| E2 | Vượt số ngày tối đa | Toast "Thời gian đồng bộ không được vượt quá {{ value }} ngày!" | Không gửi |
| E3 | Chưa có tài khoản thuế | Toast lỗi BE "Không tìm thấy thông tin tài khoản kết nối hệ thống Thuế" | Modal giữ nguyên |
| E4 | Tài khoản thuế chưa xác minh | Toast lỗi BE "Tài khoản hệ thống Thuế của bạn chưa được xác minh, vui lòng kiểm tra lại" | Như trên |
| E5 | EB HUB từ chối/lỗi | Toast lỗi BE "Không thể tạo tiến trình đồng bộ lúc này, vui lòng thử lại sau" | Như trên |

##### E.4.2.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-tu-thue-02-001 | Hoá đơn điện tử đồng bộ tối đa 31 ngày/lần; hoá đơn từ máy tính tiền tối đa 10 ngày/lần — **chỉ FE kiểm tra**, BE không kiểm tra giới hạn (xem Open questions #12) |
| BR-hoa-don-tu-thue-02-002 | Chỉ tạo tiến trình khi tài khoản thuế của cửa hàng đã tồn tại và ở trạng thái "Xác minh thành công" |
| BR-hoa-don-tu-thue-02-003 | Tiến trình mới có trạng thái "Đang đồng bộ"; kết quả cập nhật khi EB HUB gọi lại (FR-TAX-09) |
| BR-hoa-don-tu-thue-02-004 | Yêu cầu bắt buộc: Từ ngày, Đến ngày, Loại hoá đơn (hợp lệ), Chiều đồng bộ (mua vào/bán ra) — FE luôn điền sẵn nên các lỗi BE tương ứng gần như không gặp |

##### E.4.2.4. Danh mục đầy đủ Toast/Popup — FR-TAX-02

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Cảnh báo (toast) | Từ ngày lớn hơn Đến ngày | "Thời gian đồng bộ không hợp lệ!" | Không gửi yêu cầu |
| 2 | Cảnh báo (toast) | Số ngày vượt 31 (HĐ điện tử) / 10 (máy tính tiền) | "Thời gian đồng bộ không được vượt quá {{ value }} ngày!" | Không gửi yêu cầu |
| 3 | Thành công (toast) | Tạo tiến trình thành công | "Gửi yêu cầu đồng bộ thành công!" | Đóng modal, tải lại danh sách |
| 4 | Thông tin (trong modal) | Luôn hiện | "Vui lòng truy cập Đồng bộ hóa đơn từ thuế để theo dõi tiến trình đồng bộ." | Liên kết sang Lịch sử đồng bộ |
| 5 | Cảnh báo (trong modal) | Chọn loại "Hóa đơn từ máy tính tiền" | "Lưu ý: Theo quy định của cơ quan Thuế, hóa đơn khởi tạo từ máy tính tiền chỉ hỗ trợ đồng bộ trong vòng 10 ngày." | — |
| 6 | Xác nhận (trong modal) | Chế độ tạo lại tiến trình | "Bạn có muốn tạo lại tiến tính đồng bộ từ ngày {{ fromDate }} đến ngày {{ toDate }}?" (sai chính tả "tiến tính") | Bấm "Đồng bộ" để gửi |
| 7 | Lỗi (toast BE) | Chưa có tài khoản thuế (`MISSING_TAX_ACCOUNT`) | "Không tìm thấy thông tin tài khoản kết nối hệ thống Thuế" | — |
| 8 | Lỗi (toast BE) | Tài khoản chưa xác minh (`ACCOUNT_NOT_VERIFIED`) | "Tài khoản hệ thống Thuế của bạn chưa được xác minh, vui lòng kiểm tra lại" | — |
| 9 | Lỗi (toast BE) | EB HUB lỗi (`CREATE_INVOICE_TAX_SYNC_PROCESS_FAILED`, HTTP 500) | "Không thể tạo tiến trình đồng bộ lúc này, vui lòng thử lại sau" | — |
| 10 | Lỗi (toast BE) | Không lấy được token EB HUB (`GET_EB_TAX_HUB_TOKEN_ERROR`) | "Không thể kết nối tới hệ thống EB HUB" | — |
| 11 | Lỗi (toast BE) | Thiếu/không hợp lệ trường bắt buộc (hiếm gặp vì FE điền sẵn) | `FROM_DATE_NOT_NULL`: "Điều kiện tìm kiếm thiếu thông tin Từ ngày" · `TO_DATE_NOT_NULL`: "Điều kiện tìm kiếm thiếu thông tin Đến ngày" · `INVOICE_TYPE_NOT_NULL`: "Loại hóa đơn đồng bộ không được để trống" · `INVOICE_TYPE_INVALID`: "Loại hóa đơn đồng bộ không hợp lệ" · `INVOICE_DIRECTION_NOT_NULL`: "Loại hình đồng bộ hóa đơn (Mua vào/Bán ra) không được để trống" · `INVOICE_DIRECTION_INVALID`: "Loại hình đồng bộ hóa đơn (Mua vào/Bán ra) không hợp lệ." | — |

#### E.4.3. FR-TAX-03 – Lịch sử đồng bộ và hủy tiến trình

##### E.4.3.1. Màn hình chức năng

Chưa có Figma/wireframe — khung dựng từ code. [ASSUMPTION]

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Truy cập | Menu tài khoản (góc phải) → "Đồng bộ hóa đơn từ thuế"; liên kết trong modal đồng bộ | Mục menu hiện khi ít nhất một chiều tính năng bật. Route `/tax-invoice/sync-history`, tiêu đề tab "Lịch sử đồng bộ hóa đơn từ thuế" |
| 2 | Tiêu đề trang | "Lịch sử đồng bộ" | — |
| 3 | Nút | "Hủy tiến trình" | Hủy các tiến trình đang chạy (FR này, bước 4) |
| 4 | Tab chiều hoá đơn | "Hóa đơn mua vào" / "Hóa đơn bán ra" | Như FR-TAX-01 |
| 5 | Bộ lọc | Khoảng thời gian (mặc định 7 ngày gần nhất; không có "7/30 ngày trước") | — |
| 6 | Bộ lọc | Trạng thái: Đang đồng bộ / Thành công / Thất bại / Bị hủy | — |
| 7 | Bộ lọc | Loại hóa đơn; "Hình thức đồng bộ" (Thủ công/Tự động) | BE bỏ qua bộ lọc hình thức; cột này đang bị ẩn (Open questions #14) |
| 8 | Bảng | Thời gian đồng bộ, Đồng bộ từ ngày, Đồng bộ đến ngày, Loại hóa đơn, Trạng thái, Tổng số HĐ từ Thuế, Số HĐ tải thành công, Số HĐ hợp lệ | Ô trống hiển thị "_ _ _" |
| 9 | Cột thao tác | Biểu tượng cảnh báo (tooltip = nội dung lỗi) | Chỉ hiện khi tiến trình có nội dung lỗi |
| 10 | Cột thao tác | "Tạo lại tiến trình đồng bộ" | Hiện ở **mọi dòng** (Open questions #13) |
| 11 | Dòng rỗng | "Không có dữ liệu" | — |

##### E.4.3.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Theo dõi kết quả các lần đồng bộ, tạo lại hoặc hủy tiến trình |
| Điều kiện kích hoạt | Người dùng mở màn Lịch sử đồng bộ |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Mở màn / đổi tab / lọc | Tải danh sách tiến trình; BE cập nhật trạng thái các tiến trình chưa kết thúc từ EB HUB (lỗi chỉ ghi log) |
| 2 | Bấm "Tạo lại tiến trình đồng bộ" | Mở modal FR-TAX-02 ở chế độ tạo lại |
| 3 | Rê chuột biểu tượng cảnh báo | Tooltip nội dung lỗi của tiến trình |
| 4 | Bấm "Hủy tiến trình" | Hiện pop-up xác nhận "Hủy tiến trình đồng bộ"; chọn xác nhận → gửi yêu cầu hủy |
| 5 | — | Thành công: toast "Đã gửi yêu cầu hủy tiến trình đồng bộ!" và tải lại |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Chưa có tài khoản thuế | Toast BE "Không tìm thấy thông tin tài khoản kết nối hệ thống Thuế" | Giữ nguyên |
| E2 | Tài khoản chưa xác minh | Toast BE "Tài khoản hệ thống Thuế của bạn chưa được xác minh, vui lòng kiểm tra lại" | Giữ nguyên |
| E3 | EB HUB từ chối hủy | Toast BE "Hủy tiến trình đồng bộ thất bại" | Giữ nguyên |
| E4 | Tải danh sách lỗi (GET) | Không có toast | Giữ nguyên |

##### E.4.3.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-tu-thue-03-001 | Trạng thái tiến trình: Đang đồng bộ = 1, Thành công = 2, Thất bại = 3, Bị hủy = 4. Trạng thái "chờ" (0) có ở BE nhưng FE không có nhãn → hiện "_ _ _" |
| BR-hoa-don-tu-thue-03-002 | "Tổng số HĐ từ Thuế" = số hoá đơn EB HUB tìm thấy; "Số HĐ tải thành công" = số hoá đơn đã nhận; "Số HĐ hợp lệ" = số hoá đơn thoả điều kiện lưu (kết quả CQT 5/6/8) |
| BR-hoa-don-tu-thue-03-003 | Tạo lại tiến trình dùng lại đúng khoảng ngày, loại và chiều của tiến trình cũ |
| BR-hoa-don-tu-thue-03-004 | Nút "Hủy tiến trình" ở đầu trang gửi yêu cầu hủy tới EB HUB; hệ thống không chặn khi không có tiến trình nào đang chạy |
| BR-hoa-don-tu-thue-03-005 | Hành động "Ngưng đồng bộ" theo từng dòng đã bị bỏ (ẩn trong code, không có hiệu lực) |

##### E.4.3.4. Danh mục đầy đủ Toast/Popup — FR-TAX-03

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Pop-up xác nhận | Bấm "Hủy tiến trình" | Tiêu đề "Hủy tiến trình đồng bộ": "Bạn có chắc chắn muốn hủy tiến trình đồng bộ hóa đơn từ thuế?"; nút "Hủy bỏ" / "Xác nhận" | Xác nhận → gửi yêu cầu hủy |
| 2 | Thành công (toast) | Gửi yêu cầu hủy thành công | "Đã gửi yêu cầu hủy tiến trình đồng bộ!" | Tải lại danh sách |
| 3 | Lỗi (toast BE) | Chưa có tài khoản thuế | "Không tìm thấy thông tin tài khoản kết nối hệ thống Thuế" | — |
| 4 | Lỗi (toast BE) | Tài khoản chưa xác minh | "Tài khoản hệ thống Thuế của bạn chưa được xác minh, vui lòng kiểm tra lại" | — |
| 5 | Lỗi (toast BE) | EB HUB không hủy được (`CANCEL_INVOICE_TAX_SYNC_PROCESS_FAILED`) | "Hủy tiến trình đồng bộ thất bại" | — |
| 6 | Tooltip | Rê chuột vào biểu tượng cảnh báo trên dòng | Nội dung lỗi của tiến trình (có thể là văn bản lỗi thô của hệ thống hoặc "Dữ liệu trả về rỗng") | — |
| 7 | Thông tin (dòng bảng) | Danh sách rỗng | "Không có dữ liệu" | — |
| 8 | Lỗi (không hiện toast) | Lỗi tải danh sách (GET) / BE lỗi cập nhật trạng thái từ EB HUB | (không hiển thị) | Giữ nguyên |

#### E.4.4. FR-TAX-04 – Xem hoá đơn dạng PDF và xuất PDF

##### E.4.4.1. Màn hình chức năng

Chưa có Figma/wireframe — khung dựng từ code. [ASSUMPTION]

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Tiêu đề modal | "Hóa đơn" | — |
| 2 | Vùng hiển thị | Hoá đơn dựng từ gói hoá đơn (zip chứa mẫu hiển thị, dữ liệu, XML, ảnh chữ ký) | Hiển thị "Đang tải hóa đơn" khi đang tải |
| 3 | Nút | "Hủy" | Đóng modal |
| 4 | Nút | "Xuất PDF" | Tạo PDF từ nội dung đang hiển thị và mở tab mới |
| 5 | Điểm mở khác | Màn `/invoice`: biểu tượng xem PDF của hoá đơn có nguồn "HĐ bán ra" | Gọi lấy hoá đơn thuế theo mã đơn rồi mở cùng modal |

##### E.4.4.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Xem nội dung hoá đơn thuế đã tải về và xuất PDF |
| Điều kiện kích hoạt | "Xem hóa đơn dạng PDF" ở FR-TAX-01, hoặc xem PDF hoá đơn "HĐ bán ra" ở màn `/invoice` |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm xem PDF | Mở modal "Hóa đơn", hiện "Đang tải hóa đơn" |
| 2 | — | Tải gói hoá đơn, giải nén ngay trên trình duyệt, dựng hoá đơn |
| 3 | Bấm "Xuất PDF" | Tạo PDF và mở ở tab mới |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Tải/giải nén gói hoá đơn lỗi | "Không tải được hóa đơn!" | Ngưng loading, không toast |
| E2 | Xuất PDF lỗi | Không có thông báo (chỉ ghi console) | — |
| E3 | Từ `/invoice`: BE trả hoá đơn không có dữ liệu (HTTP 200, `status=false`) | Toast lỗi `reason` BE, hoặc "Không tìm thấy hóa đơn thuế" | Không mở modal |
| E4 | Từ `/invoice`: BE trả HTTP 400 "Không tìm thấy hoá đơn" | **Không hiện gì** (GET không toast, FE không xử lý lỗi) | — |

##### E.4.4.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-tu-thue-04-001 | Nội dung hoá đơn dựng từ gói hoá đơn tải về (không gọi lại thuế); mã trong gói được thực thi trên trình duyệt (Open questions #19) |
| BR-hoa-don-tu-thue-04-002 | Từ màn `/invoice`, chỉ đơn có nguồn "HĐ bán ra" (nguồn = 1) mới mở PDF hoá đơn thuế |
| BR-hoa-don-tu-thue-04-003 | Tra hoá đơn thuế theo mã đơn: BE chỉ khớp theo mã liên kết, không giới hạn theo công ty/chiều (Open questions #6) |

##### E.4.4.4. Danh mục đầy đủ Toast/Popup — FR-TAX-04

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Thông tin (trong modal) | Đang tải gói hoá đơn | "Đang tải hóa đơn" | — |
| 2 | Lỗi (trong modal) | Không tải/giải nén được | "Không tải được hóa đơn!" | Ngưng loading |
| 3 | Lỗi (toast) | Từ `/invoice`, phản hồi không có dữ liệu | `reason` do BE trả hoặc "Không tìm thấy hóa đơn thuế" | Không mở modal |
| 4 | Lỗi (không hiện gì) | Từ `/invoice`, BE ném lỗi `NOT_FOUND_TAX_INVOICE` ("Không tìm thấy hoá đơn") / `BILL_ID_ERROR` ("Mã hóa đơn không hợp lệ.") | (không hiển thị — GET) | Không phản hồi người dùng |
| 5 | Lỗi (không hiện gì) | Xuất PDF thất bại | (không hiển thị) | Ghi console |

#### E.4.5. FR-TAX-05 – Tạo phiếu nhập kho từ hoá đơn mua vào

##### E.4.5.1. Màn hình chức năng

Chưa có Figma/wireframe — khung dựng từ code. [ASSUMPTION]

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Route | `/tax-invoice/warehouse-import?tax_invoice_id=...` | Thiếu tham số → quay về danh sách |
| 2 | Tiêu đề | Tab "Tạo phiếu nhập kho"; tiêu đề trang "Thông tin nhập kho" | — |
| 3 | Lưu ý | "Để tạo phiếu nhập hàng, vui lòng kiểm tra và chọn đúng Nhà cung cấp, hàng hóa theo hóa đơn. Nếu chưa có trong hệ thống, bạn có thể tạo mới. Lưu ý hàng hóa cần có đơn vị tính giống với hóa đơn từ thuế." | — |
| 4 | Chọn | Nhà cung cấp ("Chọn nhà cung cấp") + nút thêm mới | Thêm mới điền sẵn mã số thuế/tên từ hoá đơn; viền đỏ khi chưa có NCC khớp |
| 5 | Chọn | Kho hàng ("Chọn kho hàng") | Tự chọn kho đầu tiên; viền đỏ khi rỗng |
| 6 | Bảng sản phẩm | "Sản phẩm từ thuế" (tên sp, ĐVT từ thuế), tên sản phẩm POS, Đơn vị tính, Số lượng, Giá nhập, Thành tiền, Giảm giá, Tổng tiền trước thuế, VAT(%), Tổng tiền thanh toán, Số lô (nếu loại hình có quản lý lô) | Dấu "+" tạo sản phẩm / đơn vị tính mới; tooltip cảnh báo từng dòng |
| 7 | Dòng rỗng | "Chưa có sản phẩm nào." | — |
| 8 | Khung thanh toán | Ngày tạo: {{ arisingDate }}; Tổng tiền hàng; Chiết khấu (modal); Chi phí phát sinh (modal); Phụ thu; Tổng tiền trước thuế; Tổng tiền thuế; Tổng tiền thanh toán; ô ghi chú "Nhập mô tả" | — |
| 9 | Nút | "Hủy" / "Nhập kho" | "Nhập kho" bị vô hiệu khi còn cảnh báo/lỗi ở dòng hoặc chưa có NCC; khi đang gửi hiện "Đang xử lý..." |
| 10 | Modal | "Xác nhận thanh toán" | Số tiền cần thanh toán, phương thức thanh toán, "Trả nhà cung cấp", Ghi nợ |
| 11 | Modal | "Xóa sản phẩm" | Khi đặt số lượng ≤ 0 |
| 12 | Modal | Chiết khấu / Chi phí phát sinh / Chọn phụ thu | Modal dùng chung |

##### E.4.5.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Lập phiếu nhập kho từ hoá đơn mua vào, ghép đúng nhà cung cấp, sản phẩm, đơn vị tính, kho, lô |
| Điều kiện kích hoạt | Bấm "Tạo phiếu nhập kho" ở FR-TAX-01 |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Mở màn | Tải chi tiết hoá đơn (chiều mua vào); BE ghép nhà cung cấp theo mã số thuế người bán, ghép sản phẩm/ĐVT theo từ điển đã lưu và đối chiếu |
| 2 | Chọn/ghép nhà cung cấp, kho, sản phẩm, ĐVT, lô; chỉnh chiết khấu/chi phí/phụ thu | Cập nhật tổng tiền; hiển thị cảnh báo dòng |
| 3 | Bấm "Nhập kho" | Kiểm tra hợp lệ (xem E-bảng); nếu đạt mở modal "Xác nhận thanh toán" |
| 4 | Chọn phương thức thanh toán, nhập số tiền trả | Kiểm tra số tiền; ghi nợ nếu có quyền công nợ |
| 5 | Xác nhận | Gửi tạo phiếu nhập kho; BE tạo phiếu nhập qua POS, gắn mã phiếu vào hoá đơn; toast "Nhập kho thành công!", đóng modal, quay về danh sách |

**Alternative flow**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Số lượng dòng ≤ 0 | Mở modal "Xóa sản phẩm"; xác nhận → xoá dòng; đóng không xác nhận → số lượng về 1 |
| A2 | Chưa có sản phẩm/ĐVT/NCC trong hệ thống | Dùng nút "+" để tạo mới ngay trong màn (modal dùng chung) |
| A3 | Sản phẩm chưa bật theo dõi tồn kho/lô | Mở modal "Thêm thông tin tồn kho" hoặc toast (xem 4.5.4) |
| A4 | Thêm phụ thu | Mở danh sách chọn phụ thu |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Hoá đơn không có chi tiết sản phẩm (`NOT_FOUND_TAX_CHILDREN_INVOICE`) | Hai toast: BE "Không tìm thấy sản phẩm trong hoá đơn đồng bộ" + FE "Không tìm thấy hóa đơn con!" | Giữ nguyên màn |
| E2 | Không tìm thấy hoá đơn (`NOT_FOUND_TAX_INVOICE`) | Toast BE "Không tìm thấy hoá đơn" | Màn trống |
| E3 | Kiểm tra dữ liệu trước khi nhập kho không đạt | Toast cảnh báo (xem 4.5.4) | Không gửi |
| E4 | Tạo phiếu thất bại | Hai toast: nội dung BE + "Nhập kho thất bại. Vui lòng thử lại sau!" | Giữ modal, chờ ~3 giây mới cho bấm lại |

##### E.4.5.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-tu-thue-05-001 | Nhà cung cấp tự ghép theo mã số thuế người bán trên hoá đơn; không ghép được → bắt buộc chọn lại hoặc thêm mới |
| BR-hoa-don-tu-thue-05-002 | Sản phẩm POS được ghép với dòng hoá đơn theo tên + đơn vị tính + mã; BE cảnh báo "Không thấy mặt hàng tương ứng và ĐVT không trùng với ĐVT từ thuế" khi không thấy sản phẩm, "ĐVT không trùng với ĐVT từ thuế" khi lệch ĐVT |
| BR-hoa-don-tu-thue-05-003 | Hai dòng hoá đơn trùng tên, ĐVT, mã không được ghép với hai sản phẩm POS khác nhau (`DUPLICATE_PRODUCT_MAPPING_FROM_TAX`) |
| BR-hoa-don-tu-thue-05-004 | Đơn vị tính của sản phẩm POS phải trùng đơn vị tính trên hoá đơn thuế |
| BR-hoa-don-tu-thue-05-005 | Sản phẩm dùng lô phải chọn lô; sản phẩm phải bật theo dõi tồn kho/lô khi nhập kho |
| BR-hoa-don-tu-thue-05-006 | Sản phẩm phải thuộc kho đã chọn |
| BR-hoa-don-tu-thue-05-007 | Số tiền trả phải ≥ số tiền cần thanh toán, trừ khi có quyền công nợ (Authority `DEBT_ADD`) và nhà cung cấp/khách không phải mặc định thì cho ghi nợ phần thiếu |
| BR-hoa-don-tu-thue-05-008 | Số tiền hoá đơn điều chỉnh/thay thế có thể âm → FE chuyển sang giá trị tuyệt đối khi lập phiếu |
| BR-hoa-don-tu-thue-05-009 | Sau khi tạo phiếu thành công, hoá đơn thuế được gắn mã phiếu (trạng thái "Đã lập phiếu"); BE **không** chặn tạo phiếu thứ hai cho hoá đơn đã có phiếu khi gọi API trực tiếp (Open questions #8) |
| BR-hoa-don-tu-thue-05-010 | Loại hình xăng dầu (gas): hình thức thanh toán chọn trong danh sách cố định + "Khác" (phải nhập tay, tối đa 50 ký tự) |
| BR-hoa-don-tu-thue-05-011 | Phụ thu dùng sản phẩm phụ thu mặc định của hệ thống; thiếu sản phẩm này không thêm được phụ thu |

##### E.4.5.4. Danh mục đầy đủ Toast/Popup — FR-TAX-05

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Thông tin (khung) | Luôn hiện | "Để tạo phiếu nhập hàng, vui lòng kiểm tra và chọn đúng Nhà cung cấp, hàng hóa theo hóa đơn. Nếu chưa có trong hệ thống, bạn có thể tạo mới. Lưu ý hàng hóa cần có đơn vị tính giống với hóa đơn từ thuế." | — |
| 2 | Lỗi (toast BE) | Không có chi tiết hoá đơn (`NOT_FOUND_TAX_CHILDREN_INVOICE`) | "Không tìm thấy sản phẩm trong hoá đơn đồng bộ" | Kèm toast #3 |
| 3 | Lỗi (toast FE) | Cùng điều kiện #2 | "Không tìm thấy hóa đơn con!" | — |
| 4 | Lỗi (toast BE) | Không tìm thấy hoá đơn (`NOT_FOUND_TAX_INVOICE`) | "Không tìm thấy hoá đơn" | — |
| 5 | Lỗi (không hiện gì) | Lỗi tải chi tiết khác (GET lỗi mạng, …) | (không hiển thị) | Màn trống |
| 6 | Cảnh báo (toast) | Bấm "Nhập kho" khi chưa có NCC khớp | "Không có nhà cung cấp trùng với nhà cung cấp từ thuế. Vui lòng chọn lại nhà cung cấp hoặc thêm mới!" | Không gửi |
| 7 | Cảnh báo (toast) | Chưa chọn kho | "Vui lòng chọn kho!" | Không gửi |
| 8 | Cảnh báo (toast) | Không còn sản phẩm | "Không có sản phẩm nào để nhập kho!" | Không gửi |
| 9 | Cảnh báo (toast) | Có sản phẩm chưa bật lô/theo dõi tồn kho | "Sản phẩm chưa bật sử dụng lô hàng hoặc theo dõi tồn kho." | Không gửi |
| 10 | Cảnh báo (toast) | Có sản phẩm không thuộc kho đã chọn | "Có sản phẩm không thuộc kho {{ name }}, vui lòng chọn kho hoặc sản phẩm khác." | Không gửi |
| 11 | Cảnh báo (toast) | Có sản phẩm lệch ĐVT hoặc không có ĐVT | "Có sản phẩm không trùng đơn vị tính từ thuế hoặc sản phẩm không có đơn vị tính." | Không gửi |
| 12 | Cảnh báo (toast) | Sản phẩm dùng lô nhưng chưa chọn lô | "Vui lòng chọn lô cho sản phẩm sử dụng lô!" | Không gửi |
| 13 | Cảnh báo (tooltip dòng) | Sản phẩm không thuộc kho đã chọn | "Sản phẩm không thuộc kho {{ name }}, vui lòng chọn kho hoặc sản phẩm khác." (đã gặp biến thể hiển thị "Sản phẩm sản phẩm không thuộc kho …" ở dòng — Open questions #22) | Vô hiệu nút "Nhập kho" |
| 14 | Cảnh báo (tooltip dòng) | ĐVT không trùng ĐVT từ thuế | "Đơn vị tính không trùng với đơn vị tính từ thuế." | Vô hiệu nút "Nhập kho" |
| 15 | Cảnh báo (tooltip dòng) | Sản phẩm không có ĐVT | "Sản phẩm không có đơn vị tính" | Vô hiệu nút "Nhập kho" |
| 16 | Cảnh báo (tooltip dòng, BE) | Không thấy sản phẩm tương ứng (`WARN_PRODUCT_NOT_FOUND`) | "Không thấy mặt hàng tương ứng và ĐVT không trùng với ĐVT từ thuế" | Vô hiệu nút "Nhập kho" |
| 17 | Cảnh báo (tooltip dòng, BE) | Lệch ĐVT (`WARN_UNIT_MISMATCH`) | "ĐVT không trùng với ĐVT từ thuế" | Vô hiệu nút "Nhập kho" |
| 18 | Thông tin (dòng bảng) | Không có dòng sản phẩm | "Chưa có sản phẩm nào." | — |
| 19 | Thông tin (nhãn) | Gợi ý trong dòng | "Tên sp từ thuế: {{ value }}" · "Đvt từ thuế: {{ value }}" · "Không tìn thấy sản phẩm tương ứng" (sai chính tả "tìn") | — |
| 20 | Cảnh báo (trong modal tạo sản phẩm) | Đơn vị tính từ thuế chưa có trong hệ thống | "Đơn vị tính {{ name }} không tồn tại trong hệ thống. Vui lòng thêm mới đơn vị tính!" | Gợi ý thêm đơn vị tính |
| 21 | Pop-up xác nhận | Số lượng dòng ≤ 0 | Tiêu đề "Xóa sản phẩm": "Bạn chắc chắn muốn xóa sản phẩm {{ name }} khỏi danh sách sản phẩm nhập kho?"; nút "Hủy" / "Xóa" | Xóa → bỏ dòng; đóng → số lượng về 1 |
| 22 | Cảnh báo (toast) | Sản phẩm là đơn vị tính chuyển đổi, không bật được theo dõi tồn kho | Tiêu đề "Thông báo": "Sản phẩm là đơn vị tính chuyển đổi không thể bật tồn kho" | Không bật |
| 23 | Pop-up | Sản phẩm cần bật theo dõi tồn kho | Modal "Thêm thông tin tồn kho" (tên sản phẩm, Theo dõi hàng tồn kho, giá nhập, số lượng; nút "Không lưu"/"Lưu"); thành công hiện toast nội dung BE (**[ASSUMPTION]** theo phản hồi API cập nhật sản phẩm) | Cập nhật sản phẩm |
| 24 | Cảnh báo (toast) | Thêm phụ thu nhưng thiếu sản phẩm phụ thu mặc định | "Không tìm thấy sản phẩm phụ thu!" | Không mở danh sách |
| 25 | Thông tin (dòng bảng) | Danh sách phụ thu rỗng | "Không có dữ liệu" | — |
| 26 | Pop-up | Bấm "Nhập kho" khi hợp lệ | Modal "Xác nhận thanh toán": "Số tiền cần thanh toán", "Phương thức thanh toán:", "Trả nhà cung cấp", "Ghi nợ" | Xem #27–31 |
| 27 | Cảnh báo (toast) | Chưa có phương thức thanh toán nào để chọn | "Vui lòng thêm phương thức thanh toán" | Không xác nhận |
| 28 | Cảnh báo (toast + dòng) | Chọn "Khác" nhưng chưa nhập hình thức thanh toán | "Vui lòng nhập hình thức thanh toán!" (cả toast và dòng lỗi dưới ô nhập) | Không xác nhận |
| 29 | Cảnh báo (toast + dòng) | Số tiền trả nhỏ hơn số tiền cần thanh toán (khi không ghi nợ) | "Số tiền trả phải lớn hơn hặc bằng số tiền cần thanh toán!" (sai chính tả "hặc") | Không xác nhận |
| 30 | Cảnh báo (toast) | Loại hình xăng dầu, chọn "Khác" chưa nhập hình thức thanh toán | "Vui lòng nhập hình thức thanh toán!" (cùng nội dung #28) | Không xác nhận |
| 31 | Pop-up | Thêm phương thức thanh toán mới | Modal tạo/sửa phương thức thanh toán dùng chung (không liệt kê chi tiết) | — |
| 32 | Thành công (toast) | Tạo phiếu nhập kho thành công | "Nhập kho thành công!" | Đóng modal, về danh sách |
| 33 | Lỗi (toast FE) | Tạo phiếu thất bại | "Nhập kho thất bại. Vui lòng thử lại sau!" (hiện thêm sau toast lỗi BE) | Giữ modal; chờ ~3 giây mới bấm lại |
| 34 | Lỗi (toast BE) | Hoá đơn không tồn tại khi tạo phiếu (`NOT_FOUND_TAX_INVOICE`) | "Không tìm thấy hoá đơn" | — |
| 35 | Lỗi (toast BE) | Không tạo được phiếu (`RS_INOUT_WARD_COULD_NOT_CREATE`) | "Không thể tạo được phiếu nhập kho" | — |
| 36 | Lỗi (toast BE) | Gọi POS BE không có dữ liệu (`ERROR_CALL_BACKEND`) | `ERROR_CALL_BACKEND` (mã thô, không có bản dịch) | — |
| 37 | Lỗi (toast BE) | Hai sản phẩm thuế trùng ghép cặp (`DUPLICATE_PRODUCT_MAPPING_FROM_TAX`) | "Các sản phẩm từ thuế có trùng tên, đơn vị tính và mã sản phẩm không thể ghép cặp với 2 sản phẩm khác nhau trong POS" | — |
| 38 | Lỗi (toast BE) | Thiếu/không hợp lệ dữ liệu phiếu nhập (kiểm tra bean của dịch vụ thuế) | `COMPANY_ID_NOT_NULL`: "Id công ty không được bỏ trống" · `RS_INOUT_WARD_TYPE_NOT_NULL`: "Loại giao dịch không để trống" · `RS_INOUT_WARD_TYPE_INVALID`: "Loại giao dịch không hợp lệ" · `RS_INOUT_WARD_QUANTITY_NOT_NULL`/`_INVALID`: "Tổng số lượng không để trống" (hai mã cùng nội dung) · `RS_INOUT_WARD_AMOUNT_NOT_NULL`: "Tổng tiền hàng không để trống" · `RS_INOUT_WARD_PAID_AMOUNT_NOT_NULL`: "Số tiền đã trả không được để trống" · `RS_INOUT_WARD_DEBT_NOT_NULL`: "Tổng tiền nợ không được để trống" · `RS_INOUT_WARD_DISCOUNT_AMOUNT_NOT_NULL`: "Tổng tiền chiết khấu không để trống" · `RS_INOUT_WARD_COST_AMOUNT_NOT_NULL`: "Tổng tiền chi phí phát sinh không để trống" · `RS_INOUT_WARD_TOTAL_AMOUNT_NOT_NULL`: "Tổng tiền thanh toán không để trống" · `RS_INOUT_WARD_DETAIL_NOT_EMPTY`: "Chi tiết nhập kho không để trống" · `RS_INOUT_WARD_PAYMENT_METHOD_NOT_BLANK`: "Hình thức thanh toán không để trống" · `RS_INOUT_WARD_DETAIL_POSITION_NOT_EMPTY`: "Số thứ tự sản phẩm không để trống" · `RS_INOUT_WARD_DETAIL_POSITION_INVALID_EMPTY`: "Số thứ tự sản phẩm không hợp lệ" · `RS_INOUT_WARD_DETAIL_AMOUNT_NOT_NULL`: "Thành tiền sản phẩm không để trống" · `RS_INOUT_WARD_DETAIL_TOTAL_AMOUNT_NOT_NULL`: "Tổng tiền thanh toán cho sản phẩm không để trống" · `PRODUCT_NAME_MUST_NOT_EMPTY`: "Tên sản phẩm không được để trống" · `PRODUCT_CODE_NOT_NULL`: "Mã sản phẩm không được để trống" · `PRODUCT_ID_NOT_NULL`: "ID sản phẩm không được để trống" · `PPU_ID_NOT_NULL`: "ID đơn vị tính không được để trống" · `PPU_ID_INVALID`: "ID đơn vị tính không hợp lệ" · `UNIT_ID_NOT_NULL`: "ID đơn vị tính không được để trống" · `QUANTITY_NOT_NULL`: "Số lượng không được để trống" · `QUANTITY_INVALID`: "Số lượng phải lớn hơn 0" · `UNIT_PRICE_NOT_NULL`: "Đơn giá không được để trống" · `TAX_INVOICE_ID_NOT_NULL`: "ID hóa đơn thuế không được để trống" | Thường bị FE chặn trước; chỉ gặp khi dữ liệu gửi lên thiếu |
| 39 | Lỗi (toast BE) | Lỗi nghiệp vụ của POS khi tạo phiếu nhập (tồn kho, lô, …) | Nội dung do POS BE trả về qua dịch vụ thuế (chưa liệt kê — xem SRS Nhập kho) | — |

#### E.4.6. FR-TAX-06 – Tạo đơn hàng từ hoá đơn bán ra

##### E.4.6.1. Màn hình chức năng

Chưa có Figma/wireframe — khung dựng từ code. [ASSUMPTION]

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Route | `/tax-invoice/create-bill?tax_invoice_id=...` | Thiếu tham số → quay về danh sách |
| 2 | Tiêu đề | Tab "Thông tin đơn hàng" | — |
| 3 | Lưu ý | "Để tạo đơn hàng, vui lòng kiểm tra và chọn đúng khách hàng, hàng hóa theo hóa đơn. Nếu chưa có trong hệ thống, bạn có thể tạo mới. Lưu ý hàng hóa cần có đơn vị tính giống với hóa đơn từ thuế." | — |
| 4 | Chọn | Khách hàng ("Chọn khách hàng") + nút thêm mới | Thêm mới điền sẵn thông tin từ hoá đơn; tự ghép theo mã khách hàng hoặc tên chuẩn hoá |
| 5 | Bảng sản phẩm | Sản phẩm từ thuế / Sản phẩm từ Pos, Mã SP, ĐVT, Số lượng, Đơn giá, Thuế, Thành tiền, Kho ("Chọn kho hàng", hiển thị Tồn/Cần/Thiếu), Lô ("Chọn lô hàng") | Nút "Tách sang kho khác", "Chọn lô" |
| 6 | Khung thanh toán | Tổng tiền đơn hàng, phụ thu ("Thêm phụ thu"), chiết khấu, ghi chú | — |
| 7 | Nút | "Hủy" / "Thanh toán" | "Thanh toán" chỉ hiện khi hoá đơn có trạng thái "Hóa đơn mới" |
| 8 | Nút (đã bị ẩn) | "Lưu đơn" | Đã comment trong giao diện (Open questions #10) |
| 9 | Modal | "Xác nhận thanh toán" (chiều bán ra) | Phương thức thanh toán dạng nhóm radio; "Phương thức thanh toán hóa đơn:" (tối đa 50 ký tự khi chọn "Khác") |

##### E.4.6.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Lập đơn hàng từ hoá đơn bán ra (nguồn đơn "ĐH từ HĐ bán ra") |
| Điều kiện kích hoạt | Bấm "Tạo đơn hàng" ở FR-TAX-01 (hoá đơn "Hóa đơn mới" chưa có đơn) |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Mở màn | Tải chi tiết hoá đơn (chiều bán ra); ghép khách hàng, sản phẩm |
| 2 | Chọn/đối chiếu khách hàng, sản phẩm, ĐVT, kho, lô | Hiển thị tồn kho, thiếu hàng |
| 3 | Bấm "Thanh toán" | Kiểm tra hợp lệ; nếu đạt mở "Xác nhận thanh toán" |
| 4 | Xác nhận | Gửi tạo đơn (kèm khoá chống trùng); BE tạo đơn qua POS với nguồn = 1, gắn mã đơn vào hoá đơn |
| 5 | — | Thành công: toast "Tạo đơn hàng thành công!" (hoặc nội dung BE), đóng modal, về danh sách |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Hoá đơn không có chi tiết (`NOT_FOUND_TAX_CHILDREN_INVOICE`) | Hai toast: BE "Không tìm thấy sản phẩm trong hoá đơn đồng bộ" + FE "Không tìm thấy hóa đơn con!" | Quay về danh sách |
| E2 | Kiểm tra dữ liệu không đạt | Toast cảnh báo (xem 4.6.4) | Không gửi |
| E3 | Hoá đơn không phải "Hóa đơn mới" | Toast BE `TAX_INVOICE_NOT_NEW` | Không tạo |
| E4 | Tạo đơn thất bại | Toast lỗi BE | Mở lại nút bấm; ở lại modal xác nhận |

##### E.4.6.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-tu-thue-06-001 | Chỉ hoá đơn có trạng thái "Hóa đơn mới" mới được tạo đơn (FE ẩn nút; BE từ chối `TAX_INVOICE_NOT_NEW`) |
| BR-hoa-don-tu-thue-06-002 | Khách hàng ghép theo mã khách hàng hoặc tên đã chuẩn hoá; không ghép được thì chọn hoặc thêm mới |
| BR-hoa-don-tu-thue-06-003 | Mỗi sản phẩm phải chọn kho; sản phẩm dùng lô phải chọn lô |
| BR-hoa-don-tu-thue-06-004 | Số lượng không vượt tồn kho, trừ khi công ty cho phép bán âm kho |
| BR-hoa-don-tu-thue-06-005 | ĐVT sản phẩm POS phải trùng ĐVT sản phẩm từ thuế |
| BR-hoa-don-tu-thue-06-006 | Đơn tạo từ hoá đơn có nguồn = 1 ("ĐH từ HĐ bán ra"); các hạn chế sau đó ở FR-TAX-07 |
| BR-hoa-don-tu-thue-06-007 | Mỗi lần tạo đơn gửi kèm khoá chống trùng (`uniqueKey`/`idempotencyKey` sinh ngẫu nhiên khi gửi) |
| BR-hoa-don-tu-thue-06-008 | Số lượng ≤ 0 → hỏi xoá sản phẩm khỏi đơn hàng; ghi chú tối đa 512 ký tự, tên người mua tối đa 100, phương thức thanh toán tối đa 50, tên sản phẩm tối đa 500 (kiểm tra ở BE) |

##### E.4.6.4. Danh mục đầy đủ Toast/Popup — FR-TAX-06

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Thông tin (khung) | Luôn hiện | "Để tạo đơn hàng, vui lòng kiểm tra và chọn đúng khách hàng, hàng hóa theo hóa đơn. Nếu chưa có trong hệ thống, bạn có thể tạo mới. Lưu ý hàng hóa cần có đơn vị tính giống với hóa đơn từ thuế." | — |
| 2 | Lỗi (toast BE + FE) | Không có chi tiết hoá đơn (`NOT_FOUND_TAX_CHILDREN_INVOICE`) | "Không tìm thấy sản phẩm trong hoá đơn đồng bộ" và "Không tìm thấy hóa đơn con!" | Về danh sách |
| 3 | Lỗi (toast BE) | Không tìm thấy hoá đơn | "Không tìm thấy hoá đơn" | — |
| 4 | Lỗi (toast) | Không lấy được thông tin sản phẩm khi chọn/ghép | "Không lấy được thông tin sản phẩm" | — |
| 5 | Cảnh báo (toast) | Bấm "Thanh toán" chưa chọn khách hàng | "Vui lòng chọn khách hàng!" | Không gửi |
| 6 | Cảnh báo (toast) | Có sản phẩm chưa chọn kho | "Có {{ count }} sản phẩm chưa chọn kho!" | Không gửi |
| 7 | Cảnh báo (toast) | Sản phẩm dùng lô chưa chọn lô | "Vui lòng chọn lô cho sản phẩm sử dụng lô!" | Không gửi |
| 8 | Cảnh báo (toast) | Số lượng vượt tồn kho (công ty không cho bán âm kho) | "Số lượng vượt quá tồn kho!" | Không gửi |
| 9 | Cảnh báo (toast) | ĐVT không trùng ĐVT sản phẩm từ thuế | "Đơn vị tính không trùng với đơn vị tính sản phẩm từ thuế!" | Không gửi |
| 10 | Cảnh báo (tooltip dòng) | Dòng chưa chọn kho | "Vui lòng chọn kho!" | — |
| 11 | Cảnh báo (tooltip dòng) | Dòng dùng lô chưa chọn lô | "Vui lòng chọn lô hàng!" | — |
| 12 | Cảnh báo (tooltip dòng) | Dòng vượt tồn kho | "Số lượng vượt quá tồn kho!" | — |
| 13 | Cảnh báo (toast) | Bấm "Chọn lô" khi chưa chọn kho | "Vui lòng chọn kho!" | Không mở chọn lô |
| 14 | Cảnh báo (toast) | Thêm phụ thu nhưng thiếu sản phẩm phụ thu mặc định | "Không tìm thấy sản phẩm phụ thu!" | — |
| 15 | Pop-up xác nhận | Số lượng dòng ≤ 0 | Tiêu đề "Xóa sản phẩm": "Bạn chắc chắn muốn xóa sản phẩm {{ name }} khỏi danh sách sản phẩm đơn hàng?"; nút "Hủy" / "Xóa" | Xóa → bỏ dòng; đóng → số lượng về 1 |
| 16 | Pop-up | Bấm "Thanh toán" hợp lệ | Modal "Xác nhận thanh toán" (chiều bán ra): "Số tiền cần thanh toán", "Phương thức thanh toán:", "Khách trả", "Ghi nợ" | Xem #17–19 |
| 17 | Cảnh báo (toast) | Chưa có phương thức thanh toán nào để chọn | "Vui lòng thêm phương thức thanh toán" | Không xác nhận |
| 18 | Cảnh báo (toast + dòng) | Chọn "Khác" chưa nhập phương thức thanh toán hoá đơn | "Vui lòng nhập hình thức thanh toán!" | Không xác nhận |
| 19 | Cảnh báo (toast + dòng) | Số tiền khách trả nhỏ hơn số cần thanh toán (không ghi nợ) | "Số tiền trả phải lớn hơn hặc bằng số tiền cần thanh toán!" | Không xác nhận |
| 20 | Thành công (toast) | Tạo đơn thành công | Nội dung do BE trả; mặc định "Tạo đơn hàng thành công!" | Đóng modal, về danh sách |
| 21 | Thành công (toast, không dùng) | Hàm "Lưu đơn" (nút đã ẩn) | "Lưu đơn hàng thành công!" | Không đạt tới được từ giao diện |
| 22 | Lỗi (toast BE) | Hoá đơn không phải "Hóa đơn mới" (`TAX_INVOICE_NOT_NEW`) | "Hệ thống chỉ cho phép tạo đơn hàng với trạng thái \"Hóa đơn mới\"" | Ở lại màn |
| 23 | Lỗi (toast BE) | Không tìm thấy hoá đơn (`NOT_FOUND_TAX_INVOICE`) | "Không tìm thấy hoá đơn" | — |
| 24 | Lỗi (toast BE) | Không tạo được đơn (`CREATE_BILL_FROM_INVOICE_FAILED`) | "Không thể tạo được đơn hàng từ hoá đơn đồng bộ từ thuế về" | — |
| 25 | Lỗi (toast BE) | Gọi POS BE không có dữ liệu (`ERROR_CALL_BACKEND`) | `ERROR_CALL_BACKEND` (mã thô) | — |
| 26 | Lỗi (toast BE) | Hai sản phẩm thuế trùng ghép cặp | "Các sản phẩm từ thuế có trùng tên, đơn vị tính và mã sản phẩm không thể ghép cặp với 2 sản phẩm khác nhau trong POS" | — |
| 27 | Lỗi (toast BE) | Kiểm tra dữ liệu đơn hàng của dịch vụ thuế không đạt (hiếm — FE đã chặn) | `TAX_INVOICE_ID_NOT_NULL`: "ID hóa đơn thuế không được để trống" · `BILL_DETAIL_NOT_NULL`: "Danh sách chi tiết hóa đơn không được để trống" · `CUSTOMER_ID_NOT_NULL`: "ID khách hàng không được để trống" · `BILL_DATE_NOT_NULL`: "Ngày hóa đơn không được để trống" · `DELIVERY_TYPE_INVALID`: "Hình thức giao hàng không hợp lệ" · `QUANTITY_PRODUCT_NOT_NULL`: "Số lượng sản phẩm không được để trống" · `QUANTITY_PRODUCT_INVALID`: "Số lượng sản phẩm không hợp lệ" · `TOTAL_PRETAX_NOT_NULL`: "Tổng tiền trước thuế không được để trống" · `TOTAL_PRE_TAX_INVALID`: "Tổng tiền trước thuế không hợp lệ" · `AMOUNT_NOT_NULL`: "Số tiền không được để trống" · `AMOUNT_INVALID`: "Số tiền không hợp lệ" · `AMOUNT_GREATER_THAN_ZERO`: "Số tiền phải lớn hơn 0" · `VAT_RATE_NOT_NULL`: "Thuế suất không được để trống" · `TOTAL_AMOUNT_NOT_NULL`: "Tổng tiền không được để trống" · `BILL_STATUS_IN_VALID`: "Trạng thái của hóa đơn không hợp lệ" · `DESCRIPTION_MAX_LENGTH`: "Ghi chú vượt quá độ dài cho phép" · `BILL_BUYER_NAME_MAX_LENGTH`: "Tên người mua vượt quá độ dài cho phép" · `PAYMENT_METHOD_MAX_LENGTH`: "Phương thức thanh toán vượt quá độ dài cho phép" · `UNIQUE_KEY_NOT_NULL`: "Khóa duy nhất (uniqueKey) không được để trống" · `PRODUCTS_NOT_NULL`: "Danh sách sản phẩm không được để trống" · `PRODUCT_ID_NOT_NULL`: "ID sản phẩm không được để trống" · `PRODUCT_ID_NOT_VALID`: "ID sản phẩm không hợp lệ" · `PPU_ID_NOT_NULL`: "ID đơn vị tính không được để trống" · `PRODUCT_NAME_NOT_NULL`: "Tên sản phẩm không được để trống" · `PRODUCT_NAME_MAX_LENGTH_INVALID`: "Tên sản phẩm vượt quá độ dài cho phép" · `UNIT_PRICE_INVALID`: "Đơn giá không hợp lệ" · `WAREHOUSE_ID_NULL`: "ID kho không được để trống" · `POSITION_ID_INVALID`: "Vị trí không hợp lệ" · `LICENSEPLATES_INVALID`: "Biển số xe không hợp lệ" · `TAXI_ADDRESS_INVALID`: "Địa chỉ taxi không hợp lệ" · `BILL_LICENSE_PLATE_NOT_NULL`: "Biển số xe không được để trống" · `FEATURE_NOT_NULL`: "Tính năng không được để trống" | Không tạo đơn |
| 28 | Lỗi (toast BE) | Lỗi nghiệp vụ của POS khi tạo đơn (tồn kho, lô, …) | Nội dung do POS BE trả về qua dịch vụ thuế (chưa liệt kê — xem SRS Bán hàng) | — |

#### E.4.7. FR-TAX-07 – Liên kết hoá đơn thuế ↔ phiếu nhập kho / đơn hàng

##### E.4.7.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Màn Hoá đơn từ thuế | Cột "Mã chứng từ"; bộ lọc "Đã lập phiếu / Chưa lập phiếu" | FR-TAX-01 |
| 2 | Màn Đơn hàng | Cột nguồn đơn "ĐH từ HĐ bán ra" | Đơn tạo từ FR-TAX-06 |
| 3 | Màn Hoá đơn (`/invoice`) | Nguồn hoá đơn "HĐ bán ra" (so với "HĐ từ POS") | Mở PDF hoá đơn thuế (FR-TAX-04) |
| 4 | Màn Đơn hàng | Hành động huỷ/trả/thay thế | Với đơn "ĐH từ HĐ bán ra": ẩn "Trả hàng" và "Thay thế", cho phép "Huỷ" |

##### E.4.7.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Giữ liên kết hai chiều giữa hoá đơn thuế và chứng từ POS, gỡ liên kết khi chứng từ bị xoá |
| Điều kiện kích hoạt | Tạo phiếu nhập/đơn từ hoá đơn thuế; xoá phiếu nhập/đơn; thao tác trả/thay thế/điều chỉnh/huỷ đơn "ĐH từ HĐ bán ra" |

**Main flow**

| Bước | Hành động | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Tạo phiếu nhập/đơn thành công (FR-TAX-05/06) | Dịch vụ thuế lưu mã chứng từ vào hoá đơn → cột "Mã chứng từ" có giá trị, trạng thái "Đã lập phiếu", ẩn nút tạo |
| 2 | Xoá phiếu nhập kho / xoá đơn hàng (đơn nguồn = 1) ở POS | Sau khi giao dịch xoá hoàn tất, POS BE gọi dịch vụ thuế gỡ liên kết; hoá đơn quay về "Chưa lập phiếu" |
| 3 | Huỷ đơn "ĐH từ HĐ bán ra" | Hoá đơn (đã phát hành) bị huỷ cục bộ (chỉ huỷ ở POS, không gửi huỷ lên thuế); đơn nguồn = 1 vẫn xoá được cùng hoá đơn theo luồng xoá đơn |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Thay thế đơn lấy từ thuế | Toast BE "Không thể thay thế hóa đơn được lấy từ cơ quan thuế" | Không thay thế |
| E2 | Trả hàng/điều chỉnh đơn lấy từ thuế | Toast BE "Không thể điều chỉnh hóa đơn được lấy từ cơ quan thuế" | Không thực hiện |
| E3 | Gỡ liên kết lỗi sau khi xoá phiếu/đơn | Không có thông báo (chỉ ghi log phía BE) | Hoá đơn vẫn "Đã lập phiếu" (Open questions #7) |
| E4 | Gỡ liên kết nhưng không tìm thấy | Lỗi nội bộ `RS_INOUT_WARD_NOT_FOUND_TO_DELETE` / `BILL_NOT_FOUND_TO_DELETE` (không hiển thị cho người dùng) | Ghi log |

##### E.4.7.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-tu-thue-07-001 | Một hoá đơn thuế liên kết với một chứng từ (phiếu nhập kho hoặc đơn hàng); FE ẩn nút tạo khi đã có liên kết, BE không chặn (Open questions #8) |
| BR-hoa-don-tu-thue-07-002 | Khi xoá phiếu nhập kho hoặc đơn hàng, liên kết được gỡ bất đồng bộ sau khi giao dịch xoá thành công; lỗi gỡ không báo cho người dùng |
| BR-hoa-don-tu-thue-07-003 | Đơn "ĐH từ HĐ bán ra" không được thay thế/điều chỉnh/trả hàng (BE chặn; FE ẩn nút trả/thay thế) |
| BR-hoa-don-tu-thue-07-004 | Đơn có hoá đơn hợp lệ không được huỷ: "Đơn hàng có hóa đơn hợp lệ, không được phép hủy đơn hàng" — áp dụng chung cho đơn có hoá đơn POS; với đơn "ĐH từ HĐ bán ra" FE vẫn cho phép huỷ (Open questions #15) |
| BR-hoa-don-tu-thue-07-005 | Mã chứng từ dùng chung một trường cho cả mã phiếu nhập kho và mã đơn hàng; tra theo mã không phân biệt công ty/chiều (Open questions #6) |

##### E.4.7.4. Danh mục đầy đủ Toast/Popup — FR-TAX-07

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi (toast BE) | Thay thế đơn "ĐH từ HĐ bán ra" (`CANNOT_REPLACE_TAX_INTEGRATION`) | "Không thể thay thế hóa đơn được lấy từ cơ quan thuế" | Không thay thế |
| 2 | Lỗi (toast BE) | Trả hàng/điều chỉnh đơn "ĐH từ HĐ bán ra" (`CANNOT_ADJUST_TAX_INTEGRATION`) | "Không thể điều chỉnh hóa đơn được lấy từ cơ quan thuế" | Không thực hiện |
| 3 | Cảnh báo (toast/nhãn) | Huỷ đơn có hoá đơn hợp lệ | "Đơn hàng có hóa đơn hợp lệ, không được phép hủy đơn hàng" | Không huỷ |
| 4 | Thông tin (nhãn) | Nguồn đơn/nguồn hoá đơn | "ĐH từ HĐ bán ra" · "HĐ bán ra" · "HĐ từ POS" · "ĐH từ POS" | — |
| 5 | Lỗi (không hiện) | Gỡ liên kết thất bại sau khi xoá phiếu/đơn | (không hiển thị) | Chỉ ghi log |
| 6 | Lỗi (không hiện) | Không tìm thấy chứng từ để gỡ (`RS_INOUT_WARD_NOT_FOUND_TO_DELETE`, `BILL_NOT_FOUND_TO_DELETE`) | Nội bộ: "Không tìm thấy phiếu nhập xuất kho từ hoá đơn đồng bộ về để xoá" · "Không tìm thấy bill tương ứng để xóa" | Ghi log |

#### E.4.8. FR-TAX-08 – Kết nối tài khoản Cơ quan Thuế, trạng thái xác minh, tự động đồng bộ

##### E.4.8.1. Màn hình chức năng

Chưa có Figma/wireframe — khung dựng từ code. [ASSUMPTION]

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Điều hướng | Cấu hình hoá đơn → mục "Cấu hình kết nối Cơ Quan Thuế" | Hiển thị theo cấu hình từ xa `TAX_CONNECTION/CD` (mặc định ẩn nếu không cấu hình) |
| 2 | Mô tả | "Vui lòng đăng nhập bằng tài khoản Cơ quan Thuế đã cấp cho đơn vị tại {{ link }} để tự động tải về hoá đơn theo Nghị định 70/2025/NĐ-CP" | Liên kết tới cổng hoadondientu của Tổng cục Thuế |
| 3 | Ô nhập | "Tên đăng nhập" (placeholder "Nhập tên đăng nhập") | Bắt buộc |
| 4 | Ô nhập | "Mật khẩu" (placeholder "Nhập mật khẩu") | Bắt buộc, có nút ẩn/hiện; mật khẩu hiện có được điền sẵn từ BE |
| 5 | Nút | "Kết nối" (khi chưa có tài khoản) · "Chỉnh sửa" / "Hủy" + "Cập nhật" (khi đã có) | — |
| 6 | Trạng thái | Nhãn "Đang chờ xác minh" / "Xác minh thành công" / "Xác minh thất bại" | Cập nhật tức thời qua WebSocket |
| 7 | Khối tự động đồng bộ (chỉ khi xác minh thành công) | "Cấu hình tự động đồng bộ hóa đơn"; công tắc "Tự động đồng bộ hóa đơn" — "Tự động đồng bộ hóa đơn mua vào từ Cơ quan Thuế, mỗi 60 phút một lần." | Lưu khi bật/tắt; đổi tên đăng nhập → tự tắt |

##### E.4.8.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Khai báo tài khoản Cơ quan Thuế để dịch vụ thuế đăng nhập và tải hoá đơn về |
| Điều kiện kích hoạt | Quản trị mở Cấu hình hoá đơn → "Cấu hình kết nối Cơ Quan Thuế" |

**Main flow**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Mở mục | Tải tài khoản hiện có (nếu có) và trạng thái; mở kênh WebSocket nhận kết quả xác minh |
| 2 | Nhập tên đăng nhập, mật khẩu; bấm "Kết nối"/"Cập nhật" | Kiểm tra bắt buộc; gửi lưu tài khoản; BE lưu, đặt trạng thái "Đang chờ xác minh", gọi EB HUB đăng nhập thuế |
| 3 | — | Toast "Gửi yêu cầu kết nối thành công!"; nhãn "Đang chờ xác minh" |
| 4 | — | EB HUB gọi lại (FR-TAX-09) → BE đặt "Xác minh thành công"/"Xác minh thất bại" và đẩy qua WebSocket; FE hiện toast tương ứng |
| 5 | Bật/tắt "Tự động đồng bộ hóa đơn" | Gửi cấu hình; toast kết quả |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Để trống tên đăng nhập/mật khẩu | Dòng lỗi dưới ô: "Tên đăng nhập không được để trống!" / "Mật khẩu không được để trống!" | Không gửi |
| E2 | EB HUB không kết nối được / đăng nhập thuế lỗi | Toast BE (xem 4.8.4) | Giữ nguyên |
| E3 | Lưu cấu hình tự động đồng bộ lỗi | Toast "Không lưu được cấu hình tự động đồng bộ. Vui lòng thử lại." | Hoàn lại công tắc |

##### E.4.8.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-tu-thue-08-001 | Mỗi cửa hàng có một tài khoản thuế; trạng thái: Đang chờ xác minh (0), Xác minh thành công (1), Xác minh thất bại (−1) |
| BR-hoa-don-tu-thue-08-002 | Tên đăng nhập và mật khẩu bắt buộc; BE giới hạn 1–50 ký tự mỗi trường, FE không đặt giới hạn độ dài (hằng số 400 không được dùng) (Open questions #4) |
| BR-hoa-don-tu-thue-08-003 | Chỉ đồng bộ hoá đơn khi trạng thái là "Xác minh thành công" (FR-TAX-02) |
| BR-hoa-don-tu-thue-08-004 | Kết quả xác minh phải về trong **khoảng 1 phút** (khoá liên kết tạm lưu 1 phút); callback muộn hơn có thể không cập nhật được (Open questions #11) |
| BR-hoa-don-tu-thue-08-005 | Tự động đồng bộ: mỗi 60 phút một lần, chỉ chiều hoá đơn mua vào; chỉ hiện khi xác minh thành công; đổi tên đăng nhập thì tự tắt |
| BR-hoa-don-tu-thue-08-006 | Mật khẩu được lưu và trả lại cho FE dạng rõ (Open questions #3) |

##### E.4.8.4. Danh mục đầy đủ Toast/Popup — FR-TAX-08

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Cảnh báo (dòng lỗi) | Để trống tên đăng nhập | "Tên đăng nhập không được để trống!" | Không gửi |
| 2 | Cảnh báo (dòng lỗi) | Để trống mật khẩu | "Mật khẩu không được để trống!" | Không gửi |
| 3 | Thành công (toast) | Gửi yêu cầu kết nối thành công | "Gửi yêu cầu kết nối thành công!" | Chuyển nhãn "Đang chờ xác minh" |
| 4 | Thông tin (nhãn) | Trạng thái chờ | "Đang chờ xác minh" | — |
| 5 | Thành công (toast, WebSocket) | EB HUB xác nhận đăng nhập thuế thành công | "Xác minh thành công" | Hiện khối tự động đồng bộ |
| 6 | Lỗi (toast, WebSocket) | Đăng nhập thuế thất bại | "Xác minh thất bại" | Cho nhập lại |
| 7 | Thành công (toast) | Lưu cấu hình tự động đồng bộ | "Cập nhật cấu hình tự động đồng bộ hóa đơn thành công." | — |
| 8 | Lỗi (toast) | Lưu cấu hình tự động đồng bộ không thành công | "Không lưu được cấu hình tự động đồng bộ. Vui lòng thử lại." | Hoàn lại công tắc |
| 9 | Lỗi (toast BE) | Không kết nối được EB HUB (`GET_EB_TAX_HUB_TOKEN_ERROR`) | "Không thể kết nối tới hệ thống EB HUB" | — |
| 10 | Lỗi (toast BE) | EB HUB từ chối đăng nhập (`LOGIN_TAX_HUB_FAILED`) | "Đăng nhập hệ thống Thuế thất bại" | — |
| 11 | Lỗi (toast BE) | Kiểm tra dữ liệu tài khoản (hiếm — FE đã chặn trống) | `USERNAME_TAX_ACCOUNT_NOT_NULL`: "Tên đăng nhập hệ thống Thuế không được để trống" · `USERNAME_TAX_ACCOUNT_INVALID_LENGTH`: "Tên đăng nhập hệ thống Thuế không hợp lệ, chỉ chấp nhận độ dài 1 - 50 ký tự" · `PASSWORD_TAX_ACCOUNT_NOT_NULL`: "Mật khẩu đăng nhập hệ thống Thuế không được để trống" · `PASSWORD_TAX_ACCOUNT_INVALID_LENGTH`: "Mật khẩu đăng nhập hệ thống Thuế không hợp lệ, chỉ chấp nhận độ dài 1 - 50 ký tự" | Không lưu |
| 12 | Lỗi (toast BE) | Cập nhật cấu hình đồng bộ thất bại (`UPDATE_INVOICE_TAX_AUTO_SYNC_CONFIG_FAILED`) | "Cập nhật cấu hình đồng bộ hóa đơn thất bại" | — |
| 13 | Lỗi (không hiện gì) | Tải tài khoản hiện có lỗi (GET) | (không hiển thị) | Form trống |
| 14 | Thông tin (nhãn) | Điều kiện tự động đồng bộ | "Cấu hình tự động đồng bộ hóa đơn" · "Tự động đồng bộ hóa đơn mua vào từ Cơ quan Thuế, mỗi 60 phút một lần." | — |
| 15 | Lỗi (toast BE) | Tính năng "Tự động đồng bộ" chưa có API trên nhánh dịch vụ thuế đã đọc (`PUT /v1/integration/tax/sync-process/auto-sync-config`) | Toast lỗi của gateway/BE (404 hoặc mã thô) — **[ASSUMPTION]** nội dung chưa xác định | Công tắc hoàn lại; xem Open questions #1 |

#### E.4.9. FR-TAX-09 – Callback và xử lý nền của dịch vụ thuế (không có giao diện)

##### E.4.9.1. Màn hình chức năng

Không có màn hình. Người dùng chỉ thấy kết quả gián tiếp qua FR-TAX-02, FR-TAX-03, FR-TAX-08. Dữ liệu thông báo realtime đi qua kênh WebSocket `/topics/callBackTaxAccountLoginStatus:{mã công ty}`.

##### E.4.9.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Nhận kết quả đăng nhập thuế, danh sách hoá đơn và chi tiết hoá đơn từ EB HUB |
| Điều kiện kích hoạt | EB HUB gọi `/api/p/v1/integration/tax/callback/{login-tax, invoices, invoices/detail}` (có chữ ký đối tác) |

**Main flow**

| Bước | Hành động hệ thống | Kết quả |
| :---- | :---- | :---- |
| 1 | Kiểm tra chữ ký đối tác | Sai/thiếu → HTTP 401 |
| 2 | `login-tax`: tra công ty theo mã tác vụ | Cập nhật trạng thái tài khoản (1 / −1), đẩy WebSocket (FR-TAX-08) |
| 3 | `invoices`: nhận danh sách hoá đơn | Chỉ lưu hoá đơn có kết quả CQT ∈ {5,6,8} và chưa tồn tại; cập nhật tổng/số tải/số hợp lệ của tiến trình; sau đó yêu cầu chi tiết hoá đơn |
| 4 | `invoices/detail`: nhận chi tiết (zip + dòng hàng) | Lưu chi tiết và đường dẫn gói hoá đơn (FR-TAX-04, FR-TAX-05, FR-TAX-06) |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Chữ ký sai/thiếu | Không hiển thị cho người dùng; mã `VERIFY_PARTNER_FAILED` / `MISSING_PARTNER_SIGNATURE` | HTTP 401 |
| E2 | Thiếu mã tác vụ/dữ liệu | Không hiển thị cho người dùng | Báo lỗi cho EB HUB |
| E3 | Tác vụ đã xử lý | Không hiển thị cho người dùng | Bỏ qua |
| E4 | Dữ liệu trả về rỗng | Ghi vào cột lỗi của lịch sử đồng bộ (tooltip FR-TAX-03): "Dữ liệu trả về rỗng" | Tiến trình đánh dấu thất bại |

##### E.4.9.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-tu-thue-09-001 | Chỉ hoá đơn có kết quả CQT 5/6/8 được lưu; hoá đơn tồn tại rồi không ghi đè |
| BR-hoa-don-tu-thue-09-002 | Trạng thái tiến trình đồng bộ: chờ 0, đang đồng bộ 1, thành công 2, thất bại 3, bị hủy 4 |
| BR-hoa-don-tu-thue-09-003 | Khi mở lịch sử đồng bộ, BE tự làm mới trạng thái các tiến trình chưa kết thúc từ EB HUB |
| BR-hoa-don-tu-thue-09-004 | Chi tiết hoá đơn chưa được xử lý hết thì hoá đơn chưa có gói PDF → không hiện "Xem hóa đơn dạng PDF"/nút tạo phiếu/đơn |

##### E.4.9.4. Danh mục đầy đủ Toast/Popup — FR-TAX-09

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi nội bộ (không hiển thị) | Thiếu chữ ký đối tác (`MISSING_PARTNER_SIGNATURE`) | "Thiếu thông tin chữ ký" | HTTP 401 |
| 2 | Lỗi nội bộ (không hiển thị) | Chữ ký không hợp lệ (`VERIFY_PARTNER_FAILED`) | "Thông tin chữ ký không hợp lệ" | HTTP 401 |
| 3 | Lỗi nội bộ (không hiển thị) | Thiếu mã tác vụ / dữ liệu (`MISSING_TASK_ID`, `MISSING_DATA_BODY`, `INVALID_TASK_ID`) | "Task ID không được để trống" · "Yêu cầu dữ liệu trong 'data' của yêu cầu không được bỏ trống" · "TaskId không hợp lệ" | Báo lỗi cho EB HUB |
| 4 | Lỗi nội bộ (không hiển thị) | Không tìm thấy công ty theo mã tác vụ (`COMPANY_NOT_FOUND_WITH_TASK_ID`) | "Không có thông tin công ty khớp với task ID {0}" | — |
| 5 | Lỗi nội bộ (không hiển thị) | Tác vụ/chi tiết đã xử lý (`TASK_ALREADY_PROCESSED`, `INVOICE_DETAIL_HAS_PROCESSED`) | "Tiến trình này đã được xử lý" · "Thông tin chi tiết của hóa đơn này đã được xử lý" | Bỏ qua |
| 6 | Lỗi nội bộ (không hiển thị) | Chi tiết không khớp hoá đơn nào (`INVALID_INVOICE_DETAIL`); lưu chi tiết lỗi (`SAVE_INVOICE_DETAIL_FAILED`); thiếu file zip (`INVOICE_ZIP_FILE_NULL`); gửi WebSocket lỗi (`SEND_DATA_TO_WEBSOCKET_FAIL`) | "Thông tin sản phẩm hóa đơn không khớp với hóa đơn nào" · "Lưu thông tin chi tiết hóa đơn thất bại" · "Nội dung file ZIP hóa đơn không được để trống" · "Gửi dữ liệu đến WebSocket lỗi" | Ghi log |
| 7 | Lỗi nội bộ (tooltip FR-TAX-03) | Dữ liệu trả về rỗng | "Dữ liệu trả về rỗng" | Tiến trình thất bại |

#### E.4.10. FR-TAX-10 – Toast/Pop-up dùng chung (interceptor)

##### E.4.10.1. Màn hình chức năng

Các thông báo toàn cục xuất hiện trên mọi màn, bao gồm các màn Hoá đơn từ thuế.

##### E.4.10.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Hiển thị lỗi chung của API không do màn tự xử lý |
| Điều kiện kích hoạt | Request không phải GET (POST/PUT/DELETE) và không gắn cờ bỏ qua toast lỗi |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Phản hồi 200 nhưng `status=false` | Toast "Thông báo" + `message[0].message` (hoặc `data.error`) | Giữ nguyên màn |
| E2 | HTTP lỗi có `message` | Toast "Thông báo" + `message[0].message`, thiếu thì hiện mã lỗi thô | Như trên |
| E3 | Mất mạng với POST/PUT/DELETE | Toast "Thông báo": "Mất kết nối internet, vui lòng kiểm tra lại đường truyền và thử lại sau." | Dừng |
| E4 | HTTP 429 | Toast "Thông báo": "Bạn đang thực hiện quá nhiều yêu cầu trong thời gian ngắn. Vui lòng thử lại sau." | Dừng |
| E5 | Phiên hết hạn | Pop-up "Đăng nhập thất bại": "Phiên đăng nhập của quý khách đã hết hạn. Quý khách vui lòng đăng nhập lại để tiếp tục sử dụng phần mềm." | Về màn đăng nhập |
| E6 | Hết hạn dùng thử | Pop-up: "Thời hạn dùng thử của phần mềm ĐÃ HẾT HẠN. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." | Chặn |
| E7 | Tài khoản khoá/hết hạn | Pop-up "Tài khoản hết hạn": "Tài khoản của bạn đã bị khóa hoặc hết hạn phần mềm. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." | Chặn |
| E8 | Tài khoản chưa thanh toán | Pop-up: "Tài khoản của bạn đã bị khóa do chưa thanh toán phí phần mềm. Để tiếp tục sử dụng, vui lòng liên hệ 190056565 để được hỗ trợ thanh toán. Xin cảm ơn!" | Chặn |
| E9 | Công ty bị xoá | Pop-up: "Công ty không tồn tại, vui lòng kiểm tra lại tài khoản đăng nhập" | Chặn |

##### E.4.10.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-hoa-don-tu-thue-10-001 | GET lỗi không hiện toast; tiêu đề toast lỗi luôn là "Thông báo" |
| BR-hoa-don-tu-thue-10-002 | Mã lỗi chưa có bản dịch hiện nguyên mã thô (ví dụ `ERROR_CALL_BACKEND`) |
| BR-hoa-don-tu-thue-10-003 | Lỗi xác thực của dịch vụ thuế phía EB HUB trả HTTP 401 — chưa xác định FE có nhầm với phiên hết hạn hay không (Open questions #20) |

##### E.4.10.4. Danh mục đầy đủ Toast/Popup — FR-TAX-10

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi (toast) | `status=false` ở HTTP 200 / HTTP lỗi | Tiêu đề "Thông báo": `message[0].message` hoặc mã thô | — |
| 2 | Lỗi (toast) | Mất mạng | "Mất kết nối internet, vui lòng kiểm tra lại đường truyền và thử lại sau." | — |
| 3 | Lỗi (toast) | HTTP 429 | "Bạn đang thực hiện quá nhiều yêu cầu trong thời gian ngắn. Vui lòng thử lại sau." | — |
| 4 | Lỗi (pop-up) | Token hết hạn | Tiêu đề "Đăng nhập thất bại": "Phiên đăng nhập của quý khách đã hết hạn. Quý khách vui lòng đăng nhập lại để tiếp tục sử dụng phần mềm." | Đăng nhập lại |
| 5 | Lỗi (pop-up) | Hết hạn dùng thử | "Thời hạn dùng thử của phần mềm ĐÃ HẾT HẠN. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." | Chặn |
| 6 | Lỗi (pop-up) | Tài khoản khoá/hết hạn | "Tài khoản của bạn đã bị khóa hoặc hết hạn phần mềm. Để tiếp tục sử dụng phần mềm, bạn vui lòng thanh toán hoặc gia hạn để sử dụng phần mềm." | Chặn |
| 7 | Lỗi (pop-up) | Chưa thanh toán | "Tài khoản của bạn đã bị khóa do chưa thanh toán phí phần mềm. Để tiếp tục sử dụng, vui lòng liên hệ 190056565 để được hỗ trợ thanh toán. Xin cảm ơn!" | Chặn |
| 8 | Lỗi (pop-up) | Công ty bị xoá | "Công ty không tồn tại, vui lòng kiểm tra lại tài khoản đăng nhập" | Chặn |
| 9 | Lỗi (toast) | Lỗi không dịch được của BE (chưa có bản dịch) | Mã lỗi thô (ví dụ `ERROR_CALL_BACKEND`) | — |
| 10 | Lỗi (toast BE, chung) | Lỗi hệ thống chung của thư viện BE | Tuỳ lỗi: "Yêu cầu không hợp lệ", "Lỗi không xác định", "Dữ liệu không hợp lệ" (nội dung cơ sở của thư viện, **[ASSUMPTION]** có thể hiển thị với mọi API dịch vụ thuế) | — |

### E.5. Luồng ảnh hưởng

Chưa có tài liệu Phân tích ảnh hưởng (impact). Quan sát sơ bộ:
- **Dịch vụ tích hợp thuế (`easypos-tax-integration`) và EB HUB** là nguồn dữ liệu duy nhất: đồng bộ, đăng nhập thuế, chi tiết hoá đơn đều qua EB HUB và callback.
- **Phiếu nhập kho / Đơn hàng**: tạo từ hoá đơn thuế gọi API của POS BE (tạo phiếu nhập `rs-inward/create`, tạo đơn `bill/create` với nguồn = 1). Ảnh hưởng **tồn kho, lô, công nợ nhà cung cấp/khách hàng, báo cáo bán hàng/nhập kho**.
- **Màn Đơn hàng / Hoá đơn (`/invoice`)**: nguồn "ĐH từ HĐ bán ra" ảnh hưởng điều kiện huỷ/trả/thay thế/xem PDF (FR-TAX-07, FR-TAX-04).
- **Xoá phiếu nhập kho / xoá đơn** ảnh hưởng ngược về trạng thái liên kết của hoá đơn thuế (không đồng bộ, lỗi chỉ ghi log).
- **Cấu hình hoá đơn** (mục kết nối thuế) ảnh hưởng toàn bộ chức năng đồng bộ.
- **Menu / tính năng**: khoá `TAX_INVOICE`, `TAX_INVOICE_SELL_OUT`, `TAX_CONNECTION/CD` ảnh hưởng hiển thị menu, màn và mục cấu hình.

### E.6. Ghi chú kỹ thuật & Open questions (cần PO/Dev/Test xác nhận)

| # | Nội dung | Mức |
| :---- | :---- | :---- |
| 1 | FE gọi `PUT /v1/integration/tax/sync-process/auto-sync-config` và đọc trường tự động đồng bộ của tài khoản, nhưng nhánh `easypos-tax-integration` đã đọc (`deploy20260608`, chậm origin 10 commit) **không có endpoint này** và phản hồi tài khoản **không có trường tự động đồng bộ**; API chỉ có ở `origin/dev` (trong đó có thêm lỗi "Tài khoản thuế %s đã được bật tự động đồng bộ tại chi nhánh %s. Vui lòng tắt tại chi nhánh đó trước khi bật tại đây." — chuỗi cố định, không qua bản dịch). → công tắc tự động đồng bộ có thể không hoạt động trên bản phát hành | Cần xác nhận / Rủi ro |
| 2 | Chưa xác định bản `easypos-tax-integration` đang chạy (không có nhánh `deploy-realese`; local chậm origin) và phiên bản `easypos-libs-v0/v1` (không phải git repo) | Giới hạn nguồn |
| 3 | Mật khẩu tài khoản thuế được **lưu dạng rõ** trong Mongo, **trả về dạng rõ** qua GET tài khoản và WebSocket rồi điền sẵn vào form FE, và còn **ghi vào log** (`toString` của yêu cầu lưu tài khoản) | Rủi ro bảo mật |
| 4 | BE giới hạn tên đăng nhập/mật khẩu 1–50 ký tự, FE không đặt maxlength (hằng số 400 không dùng) | UX / Cần xác nhận |
| 5 | Nhiều luồng hiện **toast kép** (BE + FE): chi tiết hoá đơn lỗi `NOT_FOUND_TAX_CHILDREN_INVOICE` và "Nhập kho thất bại. Vui lòng thử lại sau!" sau lỗi BE | UX |
| 6 | Tra hoá đơn thuế theo mã đơn/mã phiếu chỉ khớp theo mã liên kết, **không lọc theo công ty hay chiều**; mã phiếu nhập và mã đơn dùng chung một trường → nguy cơ trùng/rò rỉ giữa cửa hàng. Khi không tìm thấy, BE ném 400 nên màn `/invoice` không báo gì (GET không toast) | Rủi ro bảo mật / UX |
| 7 | Gỡ liên kết sau khi xoá phiếu nhập/đơn chạy bất đồng bộ, lỗi chỉ ghi log → hoá đơn có thể kẹt "Đã lập phiếu" dù chứng từ đã bị xoá | Cần xác nhận |
| 8 | BE không chặn tạo phiếu/đơn lần hai cho hoá đơn đã có liên kết (chỉ FE ẩn nút); BE kiểm tra trạng thái "Hóa đơn mới" cho tạo đơn nhưng **không** kiểm tra cho tạo phiếu nhập kho | Cần xác nhận / Rủi ro |
| 9 | "Tạo phiếu nhập kho" hiện cả với hoá đơn bị hủy/bị thay thế/bị điều chỉnh (không ràng buộc trạng thái) | Cần xác nhận |
| 10 | Nút "Lưu đơn" ở màn Tạo đơn hàng đã bị comment trong giao diện nhưng logic và toast "Lưu đơn hàng thành công!" vẫn còn | Cần xác nhận |
| 11 | Kết quả xác minh tài khoản thuế phải về trong ~1 phút (khoá Redis tạm); callback muộn có thể gây lỗi không có thông báo cho người dùng | Cần Test |
| 12 | Giới hạn 31/10 ngày đồng bộ chỉ kiểm tra ở FE; BE không giới hạn | Cần xác nhận |
| 13 | Lịch sử đồng bộ: "Tạo lại tiến trình đồng bộ" hiện ở mọi dòng (điều kiện chỉ-thất-bại đã bị comment); hành động "Ngưng đồng bộ" bị ẩn và hàm rỗng | UX |
| 14 | Bộ lọc/cột "Hình thức đồng bộ" (Thủ công/Tự động) có trên giao diện nhưng BE bỏ qua và cột đang ẩn | UX |
| 15 | Đơn "ĐH từ HĐ bán ra": FE cho phép Huỷ nhưng BE chuyển sang xoá cục bộ; thông báo "Đơn hàng có hóa đơn hợp lệ, không được phép hủy đơn hàng" chưa rõ có áp dụng cho nguồn này không | Cần Test |
| 16 | Trạng thái tiến trình "chờ" (0) của BE không có nhãn FE (hiện "_ _ _") | UX |
| 17 | Không có kiểm tra quyền (Authority) cho bất kỳ thao tác nào trong nhóm màn (route chỉ cần đăng nhập; chỉ có khoá tính năng) | Rủi ro bảo mật / Cần xác nhận |
| 18 | Một số tính năng/khung không có điểm vào: các thành phần lưới sản phẩm, nhóm tìm kiếm, danh sách nhóm sản phẩm (kèm toast "Đã bật chế đồ tìm kiếm mã vạch" / "Đã tắt chế độ tìm kiếm mã vạch") đã bị comment trong giao diện nhập kho — toast không thể xuất hiện | Cần xác nhận |
| 19 | Xem PDF chạy mã `details.js` trong gói hoá đơn ngay trên trình duyệt và chèn HTML trực tiếp (`innerHTML`) → rủi ro XSS nếu gói hoá đơn không đáng tin | Rủi ro bảo mật |
| 20 | Lỗi xác thực EB HUB trong dịch vụ thuế dùng loại lỗi trả HTTP 401 — chưa xác định FE có nhầm với phiên hết hạn (pop-up "Đăng nhập thất bại") hay không | Cần Test |
| 21 | Dạng chính xác của phản hồi lỗi BE (trường chứa thông báo) không kiểm chứng được do `easypos-libs-v1` local không khớp mã dịch vụ thuế (`result/total` so với `getData()/count()`); toàn bộ "nội dung BE" trong tài liệu là suy ra từ cách interceptor FE đọc `message[0].message` | Giới hạn nguồn |
| 22 | Lỗi chính tả/ngữ cảnh trong chuỗi hiển thị: "tiến tính", "hặc", "Chiếu khấu" (kiểu chiết khấu), "chế đồ", "tìn thấy", "Sản phẩm sản phẩm không thuộc kho" (nếu ghép tên ở dòng), hai mã `RS_INOUT_WARD_QUANTITY_NOT_NULL`/`_INVALID` cùng nội dung "Tổng số lượng không để trống" | UX |
| 23 | Hằng số loại thông tin bổ sung trong BE bị hoán đổi (`CURRENCY_UNIT` = "PaymentMethod", `PAYMENT_METHOD` = "CurrencyUnit") — cần Dev xác nhận có chủ ý | Rủi ro |
| 24 | `ERROR_CALL_BACKEND` không có bản dịch ở bất kỳ file nào đã đọc → người dùng thấy mã thô khi POS BE không trả dữ liệu | Cần bổ sung |
| 25 | Nội dung lỗi nghiệp vụ của POS BE khi tạo phiếu nhập/đơn hàng (tồn kho, lô, kiểm tra dữ liệu, …) không liệt kê ở đây vì nằm ở SRS Bán hàng/Nhập kho; modal thêm nhà cung cấp/khách hàng/sản phẩm/đơn vị tính/lô/phương thức thanh toán dùng chung cũng không liệt kê hết toast | Giới hạn phạm vi |
| 26 | Nội dung thông điệp của modal "tính năng đang bật" (cấu hình từ xa) không đọc được từ code | Giới hạn nguồn |
| 27 | Tiêu đề toast thành công khi bật theo dõi tồn kho lấy từ khoá `easyPos.product.info.message` — chưa xác định nội dung | Cần bổ sung |
| 28 | Hai cách hiểu "Hoá đơn từ thuế" (hoá đơn tải từ Tổng cục Thuế **hay** hoá đơn POS phát hành lên thuế ở `/invoice`) — chọn cách hiểu thứ nhất; trạng thái đăng ký kê khai ở Dashboard bị loại khỏi phạm vi | Cần xác nhận |
