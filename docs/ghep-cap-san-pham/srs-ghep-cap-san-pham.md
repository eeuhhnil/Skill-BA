# Nghiệp vụ Ghép cặp sản phẩm sàn TMĐT ↔ POS — easyposecommerce

## Lịch sử thay đổi tài liệu

| Ngày thay đổi | Vị trí thay đổi | Người viết | Mô tả thay đổi |
| :---- | :---- | :---- | :---- |
| 08/12/2026 | Toàn bộ | BA (đọc code) | Tạo mới — đọc trực tiếp code `easyposecommerce` nhánh `origin/deploy-realese` (production, mốc `57ac8f82`, 08/12/2026) để dựng SRS cho "màn Ghép cặp sản phẩm", trọng tâm liệt kê đầy đủ toast/pop-up cảnh báo – thông báo – báo lỗi |

## Tài liệu liên quan

| Tên tài liệu | Nguồn/Link |
| :---- | :---- |
| Code nguồn (nguồn chính của tài liệu này) | repo `easyposecommerce`, nhánh `origin/deploy-realese`, các file nêu tại từng mục bên dưới (kèm `file:line`) |
| Ghép cặp sản phẩm combo (POS) với sản phẩm trên sàn TMĐT (tài liệu cũ, tham khảo bổ sung — KHÔNG dùng làm nguồn chính vì chưa đối chiếu với code hiện tại) | `Ghép+cặp+sản+phẩm+combo+(POS)+với+sản+phẩm+trên+sàn+TMĐT.doc` |
| Phân tích hiệu năng API `pairing-v2` (APM, không phải tài liệu nghiệp vụ nhưng xác nhận đây là API đang chạy thật trên production) | `phan-tich-pairingProductV2.md` |

**Lưu ý về nguồn đầu vào:** Tài liệu này dựng **trực tiếp từ code** (không phải từ brief/wireframe/Figma), theo đúng yêu cầu. Do đó:
- Mục 4.x.1 (Màn hình chức năng) chỉ dựng được **khung** tên trường dựa theo field của DTO request/response — chưa có bố cục UI thật (vị trí, max length hiển thị, thứ tự tab...). **[ASSUMPTION]**
- Nhiều toast chỉ có **mã lỗi** (`errorKey`) chứ không có câu tiếng Việt cố định soạn sẵn trong resource bundle — câu hiển thị lấy trực tiếp từ `message` truyền vào exception lúc ném lỗi (xem mục 4.x.4 từng FR); đã trích nguyên văn khi code có, đánh dấu rõ khi không.
- Phần lớn luồng "Ghép cặp" (API `/pairing`, cũ — gọi tắt v1) phụ thuộc vào 3 class riêng theo từng sàn (`EcommerceShopee/EcommerceTiktok/EcommerceLazada`, package `service/impl/ecommerce_handler/`) — **chưa đọc sâu bên trong 3 class này** trong lượt dựng tài liệu này, chỉ ghi lại các toast phát sinh trực tiếp ở tầng gọi (`ProductServiceImpl.paringProduct`). Xem mục 4.5 và câu hỏi mở.
- Mục 5 (Luồng ảnh hưởng) chưa có vì chưa chạy `impact-analysis`.

## 1. Tổng quan

### 1.1 Mục đích

Tài liệu mô tả nghiệp vụ "Ghép cặp sản phẩm" của easyposecommerce: đồng bộ sản phẩm từ sàn TMĐT (Shopee/TikTok/Lazada) về hệ thống, gợi ý khớp với sản phẩm POS sẵn có, ghép cặp (hoặc tạo mới sản phẩm POS) theo từng biến thể/model trên sàn, huỷ ghép cặp, và dọn dữ liệu đồng bộ. Mục đích là liệt kê **đầy đủ mọi toast/pop-up cảnh báo, thông báo, báo lỗi** phát sinh trong các luồng trên, phục vụ kiểm thử và đối chiếu khi có khiếu nại của người dùng.

### 1.2 Đối tượng sử dụng

| Role | Mô tả |
| :---- | :---- |
| Nhân viên vận hành sàn TMĐT | Người trực tiếp thao tác màn Ghép cặp sản phẩm: đồng bộ, ghép/huỷ ghép sản phẩm sàn với sản phẩm POS |
| Quản lý cửa hàng | Giám sát việc ghép cặp, xử lý khi sản phẩm sàn thay đổi (platform changed) |
| CSKH / Test | Dùng danh mục toast để tra cứu lý do khi người dùng phản ánh lỗi ghép cặp |
| Dev | Đối chiếu mã lỗi/điều kiện nghiệp vụ khi sửa hoặc bổ sung chức năng |

### 1.3 Phạm vi áp dụng

Áp dụng cho các sàn TMĐT đã tích hợp: **Shopee, TikTok Shop, Lazada**. Áp dụng cho nền tảng: Web/API backend `easyposecommerce` (`POST/GET /api/e-commerce/product/*`, định nghĩa tại `ProductResource.java`). Không bao gồm phần hiển thị/validate phía frontend (ngoài phạm vi tài liệu này theo yêu cầu). **[ASSUMPTION — chưa xác nhận các khác biệt trên Mobile app]**

### 1.4 Tổng quan luồng nghiệp vụ (Business process)

```mermaid
flowchart TD
    A[Nhân viên bấm Đồng bộ sản phẩm sàn - FR-01] --> B[Hệ thống tạo task nền, kéo sản phẩm/biến thể từ sàn về sync_product/sync_variant]
    B --> C[Xem danh sách / chi tiết sản phẩm đã đồng bộ - FR-02]
    C --> D[Xem gợi ý khớp sản phẩm - FR-03]
    D --> E{Chọn xử lý từng biến thể}
    E -->|Ghép với sản phẩm POS có sẵn - method PARING| F[Ghép cặp sản phẩm - FR-04/FR-05]
    E -->|Tạo sản phẩm POS mới - method CREATE| F
    F --> G[Trạng thái pair_status cập nhật: PAIRING/PARTIAL_PAIRING]
    G --> H{Sàn thay đổi sau khi ghép?}
    H -->|Có| D
    H -->|Không cần nữa| I[Huỷ ghép cặp - FR-06]
    C --> J[Xoá biến thể đồng bộ rác - FR-07]
```

## 2. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích |
| :---- | :---- | :---- | :---- |
| US-01 | Nhân viên vận hành sàn | đồng bộ sản phẩm/biến thể từ gian hàng sàn về hệ thống | có dữ liệu để ghép cặp mà không phải nhập tay |
| US-02 | Nhân viên vận hành sàn | thấy gợi ý tự động sản phẩm sàn khớp với sản phẩm POS nào | ghép nhanh, giảm thao tác thủ công |
| US-03 | Nhân viên vận hành sàn | ghép một biến thể sàn với một sản phẩm POS có sẵn, hoặc tạo mới sản phẩm POS ngay từ sản phẩm sàn | xử lý được cả hai tình huống: đã có hàng trong POS hoặc hàng hoàn toàn mới |
| US-04 | Nhân viên vận hành sàn | khi bị chặn ghép cặp, thấy đúng nguyên nhân | tự sửa ngay, không phải hỏi CSKH |
| US-05 | Quản lý cửa hàng | huỷ ghép cặp khi ghép nhầm hoặc sàn đã ngừng bán | gỡ liên kết sai mà không ảnh hưởng sản phẩm POS gốc |
| US-06 | Nhân viên vận hành sàn | xoá các biến thể đồng bộ rác (lỗi, trùng, không còn trên sàn) | dọn dữ liệu đồng bộ sạch |
| US-07 | CSKH / Test | tra cứu đúng nguyên văn toast và điều kiện phát sinh | xác định nhanh nguyên nhân khi người dùng phản ánh |

## 3. Danh sách các chức năng

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng | Độ ưu tiên |
| :---- | :---- | :---- | :---- | :---- | :---- |
| FR-01 | Nhân viên vận hành sàn, Hệ thống | Màn Ghép cặp sản phẩm | Đồng bộ sản phẩm sàn | Kéo sản phẩm/biến thể từ Shopee/TikTok/Lazada về `sync_product`/`sync_variant`, chạy nền qua hàng đợi | P1 |
| FR-02 | Nhân viên vận hành sàn | Màn Ghép cặp sản phẩm | Danh sách & chi tiết sản phẩm đã đồng bộ | Xem danh sách sản phẩm sàn đã đồng bộ (lọc theo kho/từ khoá/trạng thái) và xem chi tiết 1 sản phẩm | P2 |
| FR-03 | Nhân viên vận hành sàn, Hệ thống | Màn Ghép cặp sản phẩm | Gợi ý khớp sản phẩm | Tự động gợi ý sản phẩm/biến thể sàn khớp với sản phẩm POS theo từng sàn | P1 |
| FR-04 | Nhân viên vận hành sàn | Màn Ghép cặp sản phẩm | Ghép cặp sản phẩm (v2 — luồng chính hiện tại) | Ghép từng biến thể sàn với sản phẩm POS có sẵn, hoặc tạo mới sản phẩm POS (kể cả combo) ngay trong 1 request | P1 |
| FR-05 | Nhân viên vận hành sàn | Màn Ghép cặp sản phẩm | Ghép cặp sản phẩm (v1 — API cũ) | API `/pairing` cũ, đi qua chain `EcommerceHandler` riêng từng sàn; chưa xác nhận FE còn gọi API này hay đã chuyển hẳn sang v2 | P3 |
| FR-06 | Quản lý cửa hàng, Nhân viên vận hành sàn | Màn Ghép cặp sản phẩm | Huỷ ghép cặp sản phẩm | Gỡ liên kết sản phẩm/biến thể sàn khỏi sản phẩm POS, theo cấp sản phẩm hoặc cấp biến thể | P1 |
| FR-07 | Nhân viên vận hành sàn | Màn Ghép cặp sản phẩm | Xoá biến thể đồng bộ | Xoá cứng bản ghi `sync_variant` (dọn dữ liệu đồng bộ rác) | P2 |

| Priority | Ý nghĩa |
| :---- | :---- |
| P1 | Bắt buộc, ảnh hưởng trực tiếp đến nghiệp vụ chính |
| P2 | Quan trọng nhưng có thể triển khai sau P1 |
| P3 | Có thể thực hiện ở phase sau / cần xác nhận còn dùng hay không |

## 4. Chi tiết các chức năng

### 4.1. FR-01 – Đồng bộ sản phẩm sàn

#### 4.1.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Nút hành động | Nút "Đồng bộ sản phẩm" | Gọi `POST /api/e-commerce/product/sync` (`ProductResource.java:35-37`). `comId` lấy từ JWT, không theo request (`ProductServiceImpl.java:213`). |
| 2 | Khối dữ liệu | Chọn gian hàng (shopId), nền tảng (platform: Shopee/TikTok/Lazada), danh sách sản phẩm cần đồng bộ (productIds), trang kế tiếp/kích thước trang/mốc thời gian đồng bộ gần nhất | `ProductSyncRequest` |
| 3 | Thông báo | Toast lỗi/thông báo | Không có title cố định "Thông báo" như màn Bán hàng — câu hiển thị trong toast = chính nội dung lỗi/thành công trả về (`ResultDTO.message`), xem 4.1.4 |

#### 4.1.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Kéo dữ liệu sản phẩm/biến thể mới nhất từ gian hàng sàn về hệ thống, làm nguyên liệu cho FR-02/FR-03/FR-04. |
| Điều kiện kích hoạt | Người dùng đã đăng nhập, đã chọn gian hàng cần đồng bộ, bấm "Đồng bộ sản phẩm". |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Chọn gian hàng/nền tảng, bấm "Đồng bộ sản phẩm" | Hệ thống lấy thông tin xác thực sàn (`authorizationService.commonGetAuthorizationDetail`, `ProductServiceImpl.java:215`) |
| 2 | — | Đặt khoá Redis chống đồng bộ trùng cho đúng gian hàng đó (`ProductConstants.SyncProductLock`) (BR-ghep-cap-01-001) |
| 3 | — | Dispatch theo `platform`: Shopee/TikTok/Lazada (`:232-238`); mỗi nhánh tạo bản ghi `EcommerceTaskLog` rồi đẩy vào hàng đợi, trả response ngay — **không chờ đồng bộ xong** (BR-ghep-cap-01-002) |
| 4 | — | Hệ thống trả về danh sách `taskIds` vừa tạo; việc kéo dữ liệu thật chạy ở consumer riêng (`processProductSyncTask` → `processProductSyncBackground`, dùng `SyncProductShopee/TikTok/Lazada`), ghi vào `sync_product`/`sync_variant` |
| 5 | — | Khi task chạy xong (thành công hoặc lỗi), xoá khoá Redis chống trùng |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Gian hàng đang có một lượt đồng bộ khác chạy (khoá Redis còn hiệu lực) (BR-ghep-cap-01-001) | "Hệ thống đang đồng bộ sản phẩm cho gian hàng này, vui lòng thử lại sau." | HTTP 200, `ResultDTO(status=false)`; không tạo task mới |
| E2 | `platform` không khớp Shopee/TikTok/Lazada | "Nền tảng không được hỗ trợ." | HTTP 200, `ResultDTO(status=false)`; xoá khoá vừa đặt |
| E3 | Lỗi bất kỳ trong khối xử lý chính (`try/catch Exception` bọc toàn bộ, `:242-246`) | `e.getMessage()` (câu lỗi gốc, không chuẩn hoá) | HTTP 200, `ResultDTO(status=false)`; xoá khoá + counter |
| E4 | Gian hàng không có sản phẩm mới nào để đồng bộ (`totalCount=0`) | "Đồng bộ đã hoàn tất. Không có sản phẩm mới nào." | Không phải lỗi — HTTP 200, `ResultDTO(status=true)` |
| E5 | Riêng Lazada: gian hàng có hơn 10.000 sản phẩm (`:5023-5027`) | "Gian hàng có hơn 10.000 sản phẩm. Phase hiện tại chưa hỗ trợ Lazada date-scrolling pagination." | `IllegalArgumentException` — HTTP 500 nếu không có handler riêng bắt |
| E6 | Lỗi lưu/đẩy task vào hàng đợi (`createAndSendTask`, `:5053-5071`) | "Cannot create task log for syncProduct" (tiếng Anh, không dịch) — bọc exception gốc | `RuntimeException` — HTTP 500 |

#### 4.1.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-ghep-cap-01-001 | Mỗi gian hàng chỉ được chạy 1 lượt đồng bộ tại một thời điểm (khoá Redis theo `shopId`, TTL 10 phút theo `SyncProductLock`) |
| BR-ghep-cap-01-002 | Đồng bộ chạy bất đồng bộ: request trả về ngay sau khi tạo task, việc kéo dữ liệu thật từ sàn chạy ở consumer hàng đợi riêng, không chặn người dùng |

#### 4.1.4. Danh mục đầy đủ Toast/Popup — FR-01

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Cảnh báo | Gian hàng đang đồng bộ dở | "Hệ thống đang đồng bộ sản phẩm cho gian hàng này, vui lòng thử lại sau." | Không tạo task mới |
| 2 | Lỗi | Nền tảng không hỗ trợ | "Nền tảng không được hỗ trợ." | Chặn |
| 3 | Lỗi | Lỗi bất kỳ trong luồng chính | (câu lỗi gốc của exception, không cố định) | Xoá khoá, không tạo task |
| 4 | Thông báo | Không có sản phẩm mới | "Đồng bộ đã hoàn tất. Không có sản phẩm mới nào." | Thành công, không phải lỗi |
| 5 | Lỗi | Lazada > 10.000 sản phẩm | "Gian hàng có hơn 10.000 sản phẩm. Phase hiện tại chưa hỗ trợ Lazada date-scrolling pagination." | Chặn (HTTP 500) |
| 6 | Lỗi hệ thống | Lỗi tạo/đẩy task log | "Cannot create task log for syncProduct" (⚠️ tiếng Anh) | HTTP 500 |

---

### 4.2. FR-02 – Danh sách & chi tiết sản phẩm đã đồng bộ

#### 4.2.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Bộ lọc danh sách | Gian hàng, kho, từ khoá, người tạo, khoảng ngày, trạng thái, trạng thái ghép cặp, trang/kích thước trang | `ProductSyncGetListRequest` — `POST /get-list-product-sync` |
| 2 | Dòng danh sách | Mã/tên sản phẩm sàn, giá, hình ảnh, tồn kho, ngày đồng bộ, người tạo, có biến thể hay không (`hasModel`), danh sách biến thể con | `SyncProductGetListDTO`/`SyncVariantGetListDTO` |
| 3 | Màn chi tiết | Toàn bộ thông tin 1 sản phẩm sync + danh sách biến thể | `GET /get-product-sync-detail/{id}` → `SyncVariantResponse` |

#### 4.2.2. Luồng xử lý

Thuần hiển thị dữ liệu, không có điều kiện chặn nghiệp vụ. Khi parse JSON (hình ảnh, giá, tên biến thể) lỗi, hệ thống chỉ ghi log (`log.warn`/`log.error`), **không** hiện toast lỗi cho người dùng — dữ liệu phần đó hiển thị rỗng/mặc định (BR-ghep-cap-02-001). Trường hợp sản phẩm không có biến thể hợp lệ, hệ thống trả danh sách rỗng và vẫn coi là thành công (`:309-311`).

#### 4.2.3. Danh mục đầy đủ Toast/Popup — FR-02

Không phát sinh toast lỗi hiển thị cho người dùng ở 2 API này (mọi lỗi parse dữ liệu chỉ ghi log phía server). **[Cần xác nhận với FE: có tự hiện toast "Không tải được dữ liệu" khi response rỗng/field null không, hay coi là bình thường — ngoài phạm vi backend của tài liệu này.]**

---

### 4.3. FR-03 – Gợi ý khớp sản phẩm

#### 4.3.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Bộ lọc | Gian hàng, từ khoá, trạng thái ghép cặp (`pairStatus`), id sản phẩm sync, mã sản phẩm sàn (`itemId`), trang/kích thước trang | `GET /get-list-product-matching` → `ProductMatchingGetListRequest` |
| 2 | Dòng gợi ý (cấp sản phẩm cha) | Tên/mã sản phẩm sàn, sàn, gian hàng, có biến thể hay không, số đã ghép/tổng số, trạng thái ghép cặp (`UN_PAIRING`/`PAIRING`/`PARTIAL_PAIRING`/`CHANGED`), cờ "sàn đã thay đổi" | `ProductMatchingResponse` |
| 3 | Dòng con (cấp biến thể) | Thông tin sàn (model/giá/ảnh/tên biến thể), lý do thay đổi trên sàn (vd biến thể đã bị xoá), phương thức xử lý gợi ý (PARING/CREATE), thông tin POS gợi ý (sản phẩm/đơn vị tính/combo), thông tin kho (có đồng bộ tồn kho hay chưa), mã/tên sau ghép | `ProductMatchingResponse.Pairing` |

#### 4.3.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Giảm thao tác thủ công: tự động gợi ý sản phẩm/biến thể sàn khớp với sản phẩm POS nào, theo quy tắc khớp riêng từng sàn. |
| Điều kiện kích hoạt | Người dùng mở màn Ghép cặp sản phẩm, đã có dữ liệu đồng bộ (FR-01). |

**Quy tắc khớp theo từng sàn** (`service/matching_product/*` — xác nhận đây là package đang chạy thật, package `service/impl/handler_matching_product/*` tương tự là **dead code**, không có call site nào, xem Phụ lục):

| Sàn | Tiêu chí khớp sản phẩm cha | Tiêu chí khi nhiều ứng viên trùng |
| :---- | :---- | :---- |
| Shopee | 1) Ưu tiên bản ghi đã ghép trước đó (theo `itemId`); 2) nếu chưa có, khớp theo `code2` (mã POS) == `productSku` (mã sàn) (BR-ghep-cap-03-001) | Không xử lý riêng — khớp đầu tiên tìm được |
| TikTok | 1) Giống Shopee (`itemId`); 2) khớp theo SKU **biến thể** (`modelSku`) map ngược ra sản phẩm cha (BR-ghep-cap-03-002) | Không xử lý riêng |
| Lazada | 1) Giống Shopee (`itemId`); 2) gom toàn bộ ứng viên POS trùng SKU biến thể, **chỉ tự khớp khi đúng 1 ứng viên duy nhất** (BR-ghep-cap-03-003) | Có ≥2 ứng viên trùng SKU → **bỏ qua, không tự gợi ý ghép** (tránh ghép nhầm); chỉ ghi log cảnh báo nội bộ, không có toast cho người dùng |

Các quy tắc khác áp dụng chung mọi sàn: biến thể khớp theo `modelId` (ưu tiên khoá `itemId_modelId`, fallback `modelId`); biến thể chưa khớp thử theo SKU, không có thì gợi ý phương thức `CREATE`; phát hiện biến thể "đã đổi trên sàn" bằng cách so khác `variantNameInfo`/`modelName`/`modelSku` giữa dữ liệu sync mới và bản ghi đã lưu (BR-ghep-cap-03-004); tên hiển thị sau ghép ưu tiên theo cấu hình công ty (`productNameSourceType`) — tên sàn hoặc tên PPU/POS (BR-ghep-cap-03-005); lọc theo `pairStatus` yêu cầu chỉ giữ cặp đã ghép hoặc chưa ghép tương ứng (BR-ghep-cap-03-006).

#### 4.3.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-ghep-cap-03-001 | Shopee: khớp theo liên kết đã ghép trước, nếu chưa có thì khớp theo `code2` == `productSku` |
| BR-ghep-cap-03-002 | TikTok: khớp theo liên kết đã ghép trước, nếu chưa có thì khớp theo SKU biến thể map ngược ra sản phẩm cha |
| BR-ghep-cap-03-003 | Lazada: khớp theo liên kết đã ghép trước; nếu chưa có và có nhiều hơn 1 sản phẩm POS trùng SKU biến thể thì **không** tự gợi ý khớp (tránh ghép nhầm khi SKU trùng ở nhiều sản phẩm) |
| BR-ghep-cap-03-004 | Biến thể bị coi là "đã thay đổi trên sàn" khi `variantNameInfo`/`modelName`/`modelSku` khác so với lần đồng bộ/ghép trước |
| BR-ghep-cap-03-005 | Tên hiển thị của cặp ghép theo cấu hình công ty: `productNameSourceType=1` ưu tiên tên sàn; ngược lại ưu tiên tên PPU đã lưu, sau đó mới đến tên sản phẩm POS |
| BR-ghep-cap-03-006 | Lọc `pairStatus=PAIRING` chỉ hiện cặp đã ghép; lọc rỗng hoặc `UN_PAIRING` (khi không chỉ định sản phẩm cụ thể) chỉ hiện cặp chưa ghép |

#### 4.3.4. Danh mục đầy đủ Toast/Popup — FR-03

Không phát sinh toast lỗi hiển thị cho người dùng — đây là API chỉ đọc/gợi ý, lỗi parse cấu hình (`getProductConfig`/`getWarehouseConfig`) chỉ ghi log, dùng cấu hình mặc định (BR-ghep-cap-03-007 — [ASSUMPTION cần xác nhận hành vi "âm thầm dùng mặc định" có đúng ý đồ không]).

---

### 4.4. FR-04 – Ghép cặp sản phẩm (API `pairing-v2` — luồng chính)

#### 4.4.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Nút hành động | Nút "Ghép cặp" (trên 1 hoặc nhiều dòng gợi ý của FR-03) | Gọi `POST /api/e-commerce/product/pairing-v2`, body là **danh sách** `PairingRequest` (ghép nhiều sản phẩm sàn trong 1 lần) |
| 2 | Chọn hình thức xử lý | `method`: 1 = Ghép cặp (PARING, với sản phẩm POS có sẵn) · 2 = Tạo mới (CREATE, tạo sản phẩm POS mới) | `ProductConstants.ParingMethod` |
| 3 | Khối dữ liệu (chung) | Mã công ty (lấy từ JWT, không theo giá trị client gửi), gian hàng, sàn, mã sản phẩm sàn (`itemId`), đơn vị tính mặc định | `PairingRequest` |
| 4 | Khối dữ liệu (từng dòng ghép — `pairings[]`) | Phía sàn: `syncVariantId, modelId, modelSku`; phía POS: chọn sản phẩm (method PARING)/chọn mã-tên tạo mới (method CREATE), có phải combo hay không, đơn vị tính, đơn vị tính quy đổi, theo dõi tồn kho, tồn kho theo từng kho, mã/tên sau ghép (`pairCode`/`pairName`) | `PairingRequest.Pairing` |
| 5 | Thông báo | Toast lỗi/thành công | Câu hiển thị = nguyên văn message trong exception (không có title cố định "Thông báo") |

#### 4.4.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Ghép một hoặc nhiều biến thể sàn với sản phẩm POS có sẵn, hoặc tạo mới sản phẩm POS (kể cả combo) ngay trong 1 request, trong **1 transaction duy nhất cho toàn bộ danh sách**. |
| Điều kiện kích hoạt | Người dùng đã chọn ít nhất 1 dòng gợi ý ở FR-03, chọn hình thức xử lý (Ghép cặp/Tạo mới), bấm "Ghép cặp". |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Chọn danh sách sản phẩm/biến thể cần xử lý, điền thông tin ghép, bấm "Ghép cặp" | Hệ thống ghi đè `comId` theo JWT, bỏ qua `comId` client gửi (BR-ghep-cap-04-001) |
| 2 | — | Chạy `validatePairingRequests` — kiểm tra tuần tự toàn bộ request, dừng ngay ở điều kiện đầu tiên không qua (xem bảng Exception flow §A) (BR-ghep-cap-04-002) |
| 3 | — | Điền đơn vị tính mặc định cho các dòng pairing chưa có (`applyDefaultUnits`) |
| 4 | — | Tách từng `PairingRequest` thành 2 nhóm theo `method`: CREATE và PARING |
| 5 | — | Xử lý tuần tự: toàn bộ request CREATE trước (`createProducts`), sau đó toàn bộ request PARING (`pairProducts`) — cùng 1 transaction |
| 6 | — | Cập nhật `sync_product.pair_status`: `PAIRING` nếu mọi model đã mapped, `PARTIAL_PAIRING` nếu còn model chưa ghép |
| 7 | — | Trả "Ghép cặp thành công: {số lượng}, thất bại: 0" |

**Alternative flow — Nhánh CREATE (tạo mới sản phẩm POS)**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A1 | Sản phẩm sàn **chưa** từng ghép | Tạo mới `BaseProduct` (sinh mã, `code2` ưu tiên theo SKU sàn), đơn vị tính chính + quy đổi, thuộc tính biến thể, biến thể POS, tồn kho đầu kỳ theo từng kho, bảng giá, rồi lưu mapping `ecommerce.product`/`ecommerce.variant`/`ecommerce.product_warehouse` (BR-ghep-cap-04-003) |
| A2 | Sản phẩm sàn **đã** có liên kết `ProductEcommerce` nhưng request CREATE chỉ nhắm vào biến thể/model mới chưa mapped | Dùng lại `BaseProduct` đã liên kết, chỉ tạo thêm biến thể POS mới cho model mới (BR-ghep-cap-04-003) |
| A3 | `isCombo=true` | Validate mọi nhóm thành phần bắt buộc (`isRequire=true`) đã có đủ lựa chọn và mọi thành phần combo đã có đơn vị tính (`validateComboPairing`) trước khi tạo (BR-ghep-cap-04-004) |

**Alternative flow — Nhánh PARING (ghép với sản phẩm POS có sẵn)**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| A4 | Sàn **không có model** (`hasModel=false`, ví dụ Shopee sản phẩm đơn giản) | Ghi 1 dòng `ProductEcommerce` theo (item, platform, shop) |
| A5 | Sàn **có model** (`hasModel=true`) | Ghi vào `VariantEcommerce` theo `modelId`; nếu model trước đó từng map vào biến thể khác, dòng mapping cũ bị **xoá** trước khi ghi mới (BR-ghep-cap-04-005) |
| A6 | — | Cập nhật một số field của sản phẩm/PPU POS theo dữ liệu ghép (`code2`, tên, thuế suất, theo dõi tồn kho, cờ thuốc, đơn vị) — cập nhật bằng dirty-checking JPA, không gọi `.save()` tường minh |

**Exception flow §A — `validatePairingRequests` (chạy tuần tự, dừng ở lỗi đầu tiên của cả danh sách)**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| A.1 | Danh sách request rỗng/null | "Danh sách ghép cặp không được để trống." | Chặn toàn bộ |
| A.2 | `comId` không hợp lệ | "Thông tin công ty không hợp lệ." | Chặn |
| A.3 | Một request con null | "Thông tin ghép cặp không hợp lệ." | Chặn |
| A.4 | `comId` của 1 request khác `comId` chung | "Các sản phẩm ghép cặp phải thuộc cùng một công ty." | Chặn |
| A.5 | `syncProductId` không hợp lệ | "Sản phẩm đã đồng bộ không hợp lệ." | Chặn |
| A.6 | `shopId` rỗng | "Thông tin gian hàng không hợp lệ." | Chặn |
| A.7 | `platform` rỗng | "Thông tin sàn không hợp lệ." | Chặn |
| A.8 | `itemId` rỗng | "Mã sản phẩm trên sàn không được để trống." | Chặn |
| A.9 | `pairings` rỗng/null | "Danh sách ghép cặp không được để trống." | Chặn |
| A.10 | Một dòng pairing null | "Thông tin ghép cặp không hợp lệ." | Chặn |
| A.11 | `method` không phải PARING/CREATE | "Hình thức xử lý không hợp lệ." | Chặn |
| A.12 | CREATE, có `syncVariantId` và `pairCode` dài hơn 50 ký tự | "Mã HH sau ghép không được vượt quá 50 ký tự." | Chặn |
| A.13 | `pairName` để trống (kể cả toàn khoảng trắng) | "Tên hàng hoá ở POS không được để trống." | Chặn |
| A.14 | `inventoryTracking` không được gửi (null) | "Thông tin theo dõi tồn kho không được để trống." | Chặn |
| A.15 | Thiếu cả `defaultUnitId` lẫn `unitId` riêng dòng | "Đơn vị tính chính không được để trống." | Chặn |
| A.16 | Thiếu cả `defaultUnitName` lẫn `unitName` riêng dòng | "Tên đơn vị tính chính không được để trống." | Chặn |
| A.17 | Mã sản phẩm (`code2`) trùng — giữa nhiều sản phẩm POS mới tạo trong cùng request, hoặc trùng với sản phẩm đang active trong hệ thống | "Mã sản phẩm đã tồn tại: {danh sách mã trùng}" | Chặn toàn bộ danh sách |

**Exception flow §B — trong lúc xử lý CREATE/PARING (sau khi qua §A)**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| B.1 | Không tìm thấy `syncProductId` thuộc đúng công ty | "Không tìm thấy sản phẩm đã đồng bộ của công ty để ghép cặp." | Chặn, rollback thủ công (xem Ghi chú transaction bên dưới) |
| B.2 | `shopId`/`platform` của request không khớp với dữ liệu sync đã lưu | "Gian hàng hoặc sàn không khớp với sản phẩm đã đồng bộ." | Chặn |
| B.3 | CREATE: model đã được mapped từ trước (ghép trùng) | "Biến thể này đã được ghép cặp, không thể tạo mới lại." | Chặn |
| B.4 | CREATE: `code2` dự kiến trùng sản phẩm POS khác đang active | "Mã sản phẩm đã tồn tại: {sku}" | Chặn |
| B.5 | CREATE: sản phẩm sàn đã ghép theo kiểu "từng biến thể riêng" (không phải sản phẩm cha dùng chung) | "Sản phẩm sàn này đã ghép biến thể với từng sản phẩm POS riêng, không dùng được hình thức Tạo mới. Hãy hủy ghép cặp trước." | Chặn |
| B.6 | CREATE: không tìm thấy sản phẩm POS đã liên kết trước đó (dữ liệu không nhất quán) | "Không tìm thấy sản phẩm POS đã liên kết." | Chặn |
| B.7 | PARING: không chọn `productId` POS | "Vui lòng chọn sản phẩm POS để ghép cặp." | Chặn |
| B.8 | PARING: `isCombo=true` nhưng combo không hợp lệ (thiếu lựa chọn nhóm bắt buộc hoặc thiếu đơn vị tính thành phần) | "Sản phẩm combo không hợp lệ hoặc thành phần combo chưa có đơn vị tính." | Chặn |
| B.9 | PARING: không tìm thấy sản phẩm POS theo `productId` đã chọn | "Không tìm thấy sản phẩm POS để ghép cặp." | Chặn |
| B.10 | PARING: sản phẩm sàn có model nhưng không tìm thấy biến thể sàn theo `syncVariantId` | "Không tìm thấy biến thể sàn để ghép cặp." | Chặn |
| B.11 | PARING: sản phẩm POS chưa có đơn vị tính chính để ghép biến thể vào | "Sản phẩm POS \"{tên sản phẩm}\" chưa có đơn vị tính chính để ghép biến thể." | Chặn |
| B.12 | PARING: đơn vị tính client chọn không thuộc đúng sản phẩm POS đang ghép | "Đơn vị tính đã chọn không thuộc sản phẩm POS \"{tên sản phẩm}\"." | Chặn |
| B.13 | Thiếu thông tin công ty trong JWT | "Company information is missing from token" (⚠️ tiếng Anh) | Chặn |
| B.14 | Lỗi parse JSON nội bộ (`parseVariantNameInfo`) | (không phải toast nghiệp vụ — `RuntimeException` nguyên văn message lỗi parse) | HTTP 500, rollback transaction toàn bộ (khác cơ chế B.1–B.13, xem Ghi chú transaction) |

**Ghi chú transaction (quan trọng cho Test):** `pairingProductV2` chỉ bắt (`catch`) đúng loại `BadRequestAlertException` (toàn bộ lỗi A.1–A.17, B.1–B.13) — khi bắt được, code **tự tay** đánh dấu transaction rollback (`setRollbackOnly()`) rồi trả `ResultDTO(status=false)` kèm message, HTTP vẫn là **200**. Riêng lỗi không phải `BadRequestAlertException` (ví dụ B.14, lỗi parse JSON, lỗi hạ tầng) sẽ **thoát thẳng ra ngoài**, Spring tự rollback theo cơ chế mặc định, và trả **HTTP 500** — khác hẳn cách hiển thị với nhóm lỗi A/B còn lại (BR-ghep-cap-04-006).

#### 4.4.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-ghep-cap-04-001 | `comId` luôn lấy từ JWT của người dùng đang đăng nhập, bỏ qua giá trị client gửi trong body |
| BR-ghep-cap-04-002 | Validate toàn bộ danh sách request tuần tự, dừng ngay ở điều kiện đầu tiên không qua — không xử lý phần nào của danh sách nếu có 1 lỗi |
| BR-ghep-cap-04-003 | Tạo mới sản phẩm POS (method CREATE) luôn sinh: mã sản phẩm, đơn vị tính (chính + quy đổi), thuộc tính biến thể, tồn kho đầu kỳ theo từng kho, bảng giá, và mapping ecommerce — trong cùng 1 giao dịch với việc ghép |
| BR-ghep-cap-04-004 | Ghép/tạo sản phẩm combo chỉ hợp lệ khi mọi nhóm thành phần bắt buộc (`isRequire=true`) đã được chọn đủ và mọi thành phần combo đã có đơn vị tính |
| BR-ghep-cap-04-005 | Khi ghép 1 model sàn vào biến thể POS mới, nếu model đó từng mapped vào biến thể khác trước đây thì bản ghi mapping cũ bị xoá (1 model chỉ map đúng 1 biến thể POS tại một thời điểm) |
| BR-ghep-cap-04-006 | Lỗi nghiệp vụ (validate request/dữ liệu) trả HTTP 200 kèm `status=false` và tự rollback thủ công; lỗi hệ thống/hạ tầng trả HTTP 500 và rollback theo cơ chế mặc định của Spring |

#### 4.4.4. Danh mục đầy đủ Toast/Popup — FR-04

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | Danh sách ghép cặp rỗng | "Danh sách ghép cặp không được để trống." | Chặn |
| 2 | Lỗi | `comId` không hợp lệ | "Thông tin công ty không hợp lệ." | Chặn |
| 3 | Lỗi | Request con null | "Thông tin ghép cặp không hợp lệ." | Chặn |
| 4 | Lỗi | `comId` lệch giữa các request | "Các sản phẩm ghép cặp phải thuộc cùng một công ty." | Chặn |
| 5 | Lỗi | `syncProductId` không hợp lệ | "Sản phẩm đã đồng bộ không hợp lệ." | Chặn |
| 6 | Lỗi | `shopId` rỗng | "Thông tin gian hàng không hợp lệ." | Chặn |
| 7 | Lỗi | `platform` rỗng | "Thông tin sàn không hợp lệ." | Chặn |
| 8 | Lỗi | `itemId` rỗng | "Mã sản phẩm trên sàn không được để trống." | Chặn |
| 9 | Lỗi | `pairings` rỗng | "Danh sách ghép cặp không được để trống." | Chặn |
| 10 | Lỗi | Dòng pairing null | "Thông tin ghép cặp không hợp lệ." | Chặn |
| 11 | Lỗi | `method` không hợp lệ | "Hình thức xử lý không hợp lệ." | Chặn |
| 12 | Lỗi | `pairCode` > 50 ký tự (CREATE) | "Mã HH sau ghép không được vượt quá 50 ký tự." | Chặn |
| 13 | Lỗi | `pairName` để trống | "Tên hàng hoá ở POS không được để trống." | Chặn |
| 14 | Lỗi | `inventoryTracking` để trống | "Thông tin theo dõi tồn kho không được để trống." | Chặn |
| 15 | Lỗi | Thiếu đơn vị tính chính (id) | "Đơn vị tính chính không được để trống." | Chặn |
| 16 | Lỗi | Thiếu tên đơn vị tính chính | "Tên đơn vị tính chính không được để trống." | Chặn |
| 17 | Lỗi | Mã sản phẩm trùng | "Mã sản phẩm đã tồn tại: {danh sách mã trùng}" | Chặn |
| 18 | Lỗi | Không tìm thấy sản phẩm đã đồng bộ | "Không tìm thấy sản phẩm đã đồng bộ của công ty để ghép cặp." | Chặn |
| 19 | Lỗi | Gian hàng/sàn không khớp dữ liệu sync | "Gian hàng hoặc sàn không khớp với sản phẩm đã đồng bộ." | Chặn |
| 20 | Lỗi | CREATE: model đã mapped trước đó | "Biến thể này đã được ghép cặp, không thể tạo mới lại." | Chặn |
| 21 | Lỗi | CREATE: mã sản phẩm trùng | "Mã sản phẩm đã tồn tại: {sku}" | Chặn |
| 22 | Lỗi | CREATE không dùng được do đã ghép kiểu từng biến thể riêng | "Sản phẩm sàn này đã ghép biến thể với từng sản phẩm POS riêng, không dùng được hình thức Tạo mới. Hãy hủy ghép cặp trước." | Chặn |
| 23 | Lỗi | CREATE: thiếu liên kết sản phẩm POS | "Không tìm thấy sản phẩm POS đã liên kết." | Chặn |
| 24 | Lỗi | PARING: chưa chọn sản phẩm POS | "Vui lòng chọn sản phẩm POS để ghép cặp." | Chặn |
| 25 | Lỗi | PARING: combo không hợp lệ | "Sản phẩm combo không hợp lệ hoặc thành phần combo chưa có đơn vị tính." | Chặn |
| 26 | Lỗi | PARING: không tìm thấy sản phẩm POS | "Không tìm thấy sản phẩm POS để ghép cặp." | Chặn |
| 27 | Lỗi | PARING: không tìm thấy biến thể sàn | "Không tìm thấy biến thể sàn để ghép cặp." | Chặn |
| 28 | Lỗi | PARING: thiếu đơn vị tính chính của sản phẩm POS | "Sản phẩm POS \"{tên}\" chưa có đơn vị tính chính để ghép biến thể." | Chặn |
| 29 | Lỗi | PARING: đơn vị tính không thuộc sản phẩm POS đã chọn | "Đơn vị tính đã chọn không thuộc sản phẩm POS \"{tên}\"." | Chặn |
| 30 | Lỗi | Thiếu `companyId` trong JWT | "Company information is missing from token" (⚠️ tiếng Anh) | Chặn |
| 31 | Lỗi hệ thống | Lỗi parse JSON tên biến thể | (message lỗi parse gốc, không chuẩn hoá) | HTTP 500, rollback tự động |
| 32 | Thông báo | Ghép cặp thành công | "Ghép cặp thành công: {số lượng}, thất bại: 0" | Thành công |

---

### 4.5. FR-05 – Ghép cặp sản phẩm (API `pairing` — v1, cũ)

#### 4.5.1. Luồng xử lý (chỉ phần đọc được ở tầng gọi, chưa đi sâu vào `ecommerce_handler`)

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | API ghép cặp cũ hơn `pairing-v2`, nhận danh sách `ParingProductRequest`, giao toàn bộ xử lý cho chain `EcommerceHandler` riêng từng sàn (`EcommerceShopee`/`EcommerceTiktok`/`EcommerceLazada`, package `service/impl/ecommerce_handler/`). |
| Điều kiện kích hoạt | Chưa xác nhận màn Ghép cặp hiện tại còn gọi API này hay đã chuyển hẳn sang `pairing-v2` — **[Câu hỏi mở, xem Phụ lục]**. |

**Main flow (phần đọc được)**

| Bước | Phản hồi hệ thống |
| :---- | :---- |
| 1 | `validatePairNames`: mọi `pairName` trong request không được rỗng/toàn khoảng trắng (BR-ghep-cap-05-001) |
| 2 | Lấy thông tin xác thực sàn theo `shopId`/`comId` của phần tử đầu tiên có giá trị |
| 3 | Giao cho `ecommerceHandler.paringProduct(...)` xử lý theo đúng sàn — **nghiệp vụ chi tiết bên trong 3 class `EcommerceShopee/Tiktok/Lazada` chưa được đọc trong lượt dựng tài liệu này** |
| 4 | Thành công → "Ghép cặp sản phẩm thành công" |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | `pairName` rỗng/toàn khoảng trắng | "Tên hàng hoá ở POS không được để trống." | Chặn |
| E2 | `ecommerceHandler.paringProduct` ném `BadRequestAlertException` | (message nguyên văn từ bên trong handler — **chưa đọc được nội dung cụ thể**) | Chặn, re-throw nguyên văn |
| E3 | `ecommerceHandler.paringProduct` ném lỗi khác | message gốc của exception, hoặc nếu rỗng thì "Lỗi khi ghép cặp sản phẩm" | Chặn |

Trong luồng tạo sản phẩm của API này (`prePairingProduct`/`createProduct`, gọi ngược lại từ handler) còn phát sinh thêm 2 toast đã xác nhận được: mã ghép (`pairCode`) trùng **trong cùng request** → "Mã sản phẩm bị trùng lặp trong yêu cầu: {danh sách mã}" (key `DUPLICATE_PAIR_CODE_IN_REQUEST`); mã ghép trùng **với dữ liệu đã có trong hệ thống** → "Mã sản phẩm đã tồn tại: {danh sách mã}" (key `DUPLICATE_PAIR_CODE_IN_DB`); biến thể trùng tên trong cùng sản phẩm → "Biến thể đã bị trùng. Vui lòng xóa biến thể bị trùng tại màn Ghép cặp sản phẩm trước khi tiếp tục." (key `DUPLICATE_VARIANT_NAME_IN_REQUEST`).

#### 4.5.2. Danh mục đầy đủ Toast/Popup — FR-05 (chỉ phần đã xác nhận)

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | `pairName` rỗng | "Tên hàng hoá ở POS không được để trống." | Chặn |
| 2 | Lỗi | Mã ghép trùng trong cùng request | "Mã sản phẩm bị trùng lặp trong yêu cầu: {danh sách mã}" | Chặn |
| 3 | Lỗi | Mã ghép trùng với dữ liệu đã có | "Mã sản phẩm đã tồn tại: {danh sách mã}" | Chặn |
| 4 | Lỗi | Biến thể trùng tên trong cùng sản phẩm | "Biến thể đã bị trùng. Vui lòng xóa biến thể bị trùng tại màn Ghép cặp sản phẩm trước khi tiếp tục." | Chặn |
| 5 | Lỗi | Lỗi từ bên trong `EcommerceHandler` theo sàn | (message nguyên văn từ handler — **chưa xác nhận đầy đủ, cần đọc thêm**) | Chặn |
| 6 | Lỗi | Lỗi khác không có message | "Lỗi khi ghép cặp sản phẩm" | Chặn |
| 7 | Thông báo | Thành công | "Ghép cặp sản phẩm thành công" | Thành công |

---

### 4.6. FR-06 – Huỷ ghép cặp sản phẩm

#### 4.6.1. Màn hình chức năng

| STT | Thành phần | Tên trường/nút | Ghi chú |
| :---- | :---- | :---- | :---- |
| 1 | Nút hành động | Nút "Huỷ ghép cặp" (cấp sản phẩm hoặc cấp biến thể) | `POST /api/e-commerce/product/unpairing`, body `List<UnpairProductRequest>` |
| 2 | Khối dữ liệu | Gian hàng (`shopId`), danh sách id sản phẩm sync cần huỷ cấp sản phẩm (`syncProductIds`), danh sách id biến thể sync cần huỷ cấp biến thể (`syncVariantIds`) | `UnpairProductRequest` |

#### 4.6.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Gỡ liên kết sản phẩm/biến thể sàn khỏi sản phẩm POS; sản phẩm POS gốc không bị xoá hay thay đổi. |
| Điều kiện kích hoạt | Sản phẩm/biến thể đang ở trạng thái đã ghép (toàn phần hoặc một phần). |

**Main flow – Luồng chính**

| Bước | Phản hồi hệ thống |
| :---- | :---- |
| 1 | Validate tuần tự từng item trong request (xem Exception flow) |
| 2 | **Xử lý biến thể trước (`syncVariantIds`)**, sau đó mới xử lý sản phẩm (`syncProductIds`) — cố ý để tránh trường hợp 1 request vừa có id cấp sản phẩm vừa có id cấp biến thể làm xoá nhầm nhau (BR-ghep-cap-06-001) |
| 3 | Với từng biến thể: xoá mapping `VariantEcommerce`; nếu sản phẩm cha (`ProductEcommerce`) không còn biến thể nào khác thì xoá luôn và set `pair_status=UN_PAIRING`; còn biến thể khác thì set `pair_status=PARTIAL_PAIRING` (chỉ cập nhật nếu trạng thái hiện tại chưa phải "sàn đã thay đổi") |
| 4 | Với từng sản phẩm (sau khi loại các id đã xử lý ở bước huỷ biến thể): xoá toàn bộ `VariantEcommerce`/`ProductEcommerce` liên quan, set `pair_status=UN_PAIRING` |
| 5 | Thành công → "Hủy ghép cặp sản phẩm thành công" |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | Danh sách request rỗng/null | "Invalid unpairing request" (⚠️ tiếng Anh) | Chặn |
| E2 | Thiếu `companyId` trong JWT | "Company information is missing from token" (⚠️ tiếng Anh) | Chặn |
| E3 | 1 item null hoặc `shopId` rỗng | "Invalid shop or sync product/variant IDs" (⚠️ tiếng Anh) | Chặn |
| E4 | 1 item không có cả `syncProductIds` lẫn `syncVariantIds` | "Invalid shop or sync product/variant IDs" (⚠️ tiếng Anh) | Chặn |
| E5 | `syncProductId` null hoặc trùng lặp trong request | "Duplicate or invalid sync product ID" (⚠️ tiếng Anh) | Chặn |
| E6 | `syncVariantId` null hoặc trùng lặp trong request | "Duplicate or invalid sync variant ID" (⚠️ tiếng Anh) | Chặn |
| E7 | (cấp biến thể) Số `SyncVariant` tìm được khác số id yêu cầu, hoặc không có `syncProduct` cha, hoặc `comId`/`shopId` không khớp | "Sync variant does not belong to the company or shop" (⚠️ tiếng Anh) | Chặn |
| E8 | (cấp biến thể) Không tìm thấy mapping `ProductEcommerce` cho biến thể | "E-commerce product mapping was not found for sync variant" (⚠️ tiếng Anh) | Chặn |
| E9 | (cấp biến thể) Tìm thấy **nhiều hơn 1** mapping `ProductEcommerce` khớp (dữ liệu nhập nhằng) | "E-commerce product mapping is ambiguous" (⚠️ tiếng Anh) | Chặn |
| E10 | (cấp biến thể) Không tìm thấy mapping `VariantEcommerce` theo model | "E-commerce variant mapping was not found" (⚠️ tiếng Anh) | Chặn |
| E11 | (cấp biến thể) Số bản ghi variant tìm được để xoá không khớp số dự kiến (lỗi dữ liệu không nhất quán) | "E-commerce variant mapping was not found" (⚠️ tiếng Anh) | Chặn |
| E12 | (cấp sản phẩm) Số `SyncProduct` tìm được khác số id yêu cầu, hoặc `shopId` khai báo khác `shopId` thực tế | "Sync product does not belong to the company or shop" (⚠️ tiếng Anh) | Chặn |
| E13 | (cấp sản phẩm) Sản phẩm **chưa ghép** (trạng thái không phải PAIRING/PARTIAL_PAIRING/đã-đổi-trên-sàn) mà vẫn gọi huỷ ghép | "Only paired products can be unpaired" (⚠️ tiếng Anh) | Chặn |

#### 4.6.3. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-ghep-cap-06-001 | Khi request có cả id cấp sản phẩm và id cấp biến thể, hệ thống xử lý huỷ biến thể trước, huỷ sản phẩm sau — tránh xoá nhầm lẫn nhau trong cùng 1 lần gọi |
| BR-ghep-cap-06-002 | Huỷ ghép cặp không xoá hay sửa sản phẩm POS gốc — chỉ xoá bảng mapping (`ProductEcommerce`/`VariantEcommerce`) và đổi `pair_status` của `sync_product` về `UN_PAIRING`/`PARTIAL_PAIRING` |

**⚠️ Ghi chú riêng cho FE/BA:** toàn bộ 12 toast lỗi của FR-06 (E1–E13 trừ thành công) đang **hardcode bằng tiếng Anh**, không qua resource bundle i18n — khác hẳn các toast tiếng Việt của FR-04. Cần PO/BA xác nhận đây có phải hành vi đã biết (chấp nhận được) hay là thiếu sót cần việt hoá trước khi phát hành rộng (xem Phụ lục — Câu hỏi mở #3).

#### 4.6.4. Danh mục đầy đủ Toast/Popup — FR-06

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | Request rỗng | "Invalid unpairing request" ⚠️ EN | Chặn |
| 2 | Lỗi | Thiếu companyId trong JWT | "Company information is missing from token" ⚠️ EN | Chặn |
| 3 | Lỗi | Item null/thiếu shopId | "Invalid shop or sync product/variant IDs" ⚠️ EN | Chặn |
| 4 | Lỗi | Thiếu cả 2 danh sách id | "Invalid shop or sync product/variant IDs" ⚠️ EN | Chặn |
| 5 | Lỗi | `syncProductId` null/trùng | "Duplicate or invalid sync product ID" ⚠️ EN | Chặn |
| 6 | Lỗi | `syncVariantId` null/trùng | "Duplicate or invalid sync variant ID" ⚠️ EN | Chặn |
| 7 | Lỗi | Biến thể không khớp công ty/gian hàng | "Sync variant does not belong to the company or shop" ⚠️ EN | Chặn |
| 8 | Lỗi | Thiếu mapping sản phẩm ecommerce | "E-commerce product mapping was not found for sync variant" ⚠️ EN | Chặn |
| 9 | Lỗi | Mapping sản phẩm ecommerce nhập nhằng (>1) | "E-commerce product mapping is ambiguous" ⚠️ EN | Chặn |
| 10 | Lỗi | Thiếu mapping biến thể ecommerce | "E-commerce variant mapping was not found" ⚠️ EN | Chặn |
| 11 | Lỗi | Sản phẩm không khớp công ty/gian hàng | "Sync product does not belong to the company or shop" ⚠️ EN | Chặn |
| 12 | Lỗi | Sản phẩm chưa từng ghép mà huỷ ghép | "Only paired products can be unpaired" ⚠️ EN | Chặn |
| 13 | Thông báo | Thành công | "Hủy ghép cặp sản phẩm thành công" | Thành công |

---

### 4.7. FR-07 – Xoá biến thể đồng bộ

#### 4.7.1. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Xoá cứng bản ghi `sync_variant` (dọn dữ liệu đồng bộ rác/lỗi), `POST /delete-sync-variants`, body là danh sách id. |
| Điều kiện kích hoạt | Người dùng chọn 1 hoặc nhiều biến thể trong danh sách sync, bấm "Xoá". |

**Main flow**

| Bước | Phản hồi hệ thống |
| :---- | :---- |
| 1 | `ids` không rỗng → xoá thẳng các bản ghi `sync_variant` theo id và `comId` của người dùng, **không kiểm tra trạng thái ghép cặp hiện tại** (BR-ghep-cap-07-001) |
| 2 | Thành công → "Xóa các biến thể đồng bộ thành công" |

**Exception flow**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| E1 | `ids` null/rỗng | "Invalid ids" (⚠️ tiếng Anh) | Chặn |

#### 4.7.2. Quy tắc nghiệp vụ (BR)

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-ghep-cap-07-001 | Xoá biến thể đồng bộ là xoá cứng, không kiểm tra biến thể có đang ở trạng thái đã ghép hay không — khác hẳn FR-06 (huỷ ghép cặp) vốn bắt buộc kiểm tra trạng thái trước khi xoá mapping. **[Cần PO/BA xác nhận: đây có phải API chỉ dành cho dọn rác (biến thể chưa từng ghép) hay có thể vô tình xoá luôn dữ liệu biến thể đã ghép mà không gỡ mapping trước — rủi ro để lại mapping "mồ côi".]** |

#### 4.7.3. Danh mục đầy đủ Toast/Popup — FR-07

| STT | Loại | Điều kiện kích hoạt | Nội dung hiển thị (nguyên văn) | Hành động hệ thống đi kèm |
| :---- | :---- | :---- | :---- | :---- |
| 1 | Lỗi | `ids` rỗng | "Invalid ids" ⚠️ EN | Chặn |
| 2 | Thông báo | Thành công | "Xóa các biến thể đồng bộ thành công" | Thành công |

## 5. Luồng ảnh hưởng

Chưa có tài liệu Phân tích ảnh hưởng (impact) cho nghiệp vụ Ghép cặp sản phẩm tại thời điểm viết tài liệu này. Theo quan sát sơ bộ từ code, các phân hệ có khả năng bị ảnh hưởng gồm: **Sản phẩm/Tồn kho POS** (tạo mới sản phẩm, đơn vị tính, tồn kho đầu kỳ khi ghép theo hình thức Tạo mới), **Bảng giá**, **Hoá đơn** (preview hoá đơn dùng `ComboModelCacheService` để biết model nào là combo — xem Phụ lục), **Đơn hàng/Hiển thị tên sản phẩm trên chi tiết đơn** (`posModelName`, `BillRepository.findPairedProductInfoByBillId`). Đề nghị chạy riêng `impact-analysis` trước khi bàn giao Dev triển khai thay đổi diện rộng lên luồng ghép cặp.

## 6. Phụ lục

### 6.1. Ghi chú kỹ thuật (không phải quy tắc nghiệp vụ chính thức, nhưng quan trọng khi test/sửa)

- **Package trùng lặp đã xác nhận bằng grep callers:** `service/impl/handler_matching_product/*` (MatchingProductMarker + MatchingProductShopee/Tiktok) là **dead code**, không có nơi nào gọi tới (`createHandler(...)` chỉ khớp định nghĩa, không khớp lời gọi). Code đang chạy thật nằm ở `service/matching_product/*`. Không nên dẫn chiếu package cũ khi mô tả nghiệp vụ, cũng không nên xoá mà chưa hỏi dev gốc (có thể là rollback plan).
- **Hàm không bao giờ được gọi và cũng không làm gì:** `ProductServiceImpl.replacePairedProductWarehouseMappings` (dòng 2267-2330) — không có call site, và 2 khối xử lý chính bên trong là `if` rỗng. Nghi là tính năng dở dang (có thể định dùng để cập nhật lại mapping kho khi ghép lại model đã từng gán PPU khác).
- **`deleteSyncVariants` (FR-07) không kiểm tra trạng thái ghép** trước khi xoá cứng — khác triết lý với `unpairProduct` (FR-06) luôn kiểm tra trạng thái trước khi gỡ mapping. Rủi ro: xoá 1 biến thể đang có mapping `VariantEcommerce` trỏ tới sẽ để lại mapping "mồ côi" (trỏ tới `sync_variant` không còn tồn tại).
- **`ComboModelCacheService`** không liên quan trực tiếp tới ghép cặp — chỉ phục vụ preview hoá đơn (biết model nào là combo), cache Redis TTL 1 phút, fallback query DB khi Redis lỗi (không throw ra ngoài). Việc validate combo khi ghép cặp thật sự nằm ở `ProductServiceImpl.validateComboPairing` (FR-04, mục B.8).
- **Cơ chế trả lỗi khác nhau giữa các FR:** FR-04 (`pairing-v2`) và phần lớn FR-05 dùng `BadRequestAlertException` (HTTP 400, title = message) qua `ExceptionTranslator`; FR-01/FR-06/FR-07 một số chỗ dùng cùng cơ chế, một số khác trả `ResultDTO` với HTTP 200 nhưng `status=false`. Test cần kiểm cả body lẫn HTTP status, không giả định tất cả lỗi đều trả 400.
- Hai key i18n `DUPLICATE_PAIR_CODE_IN_DB`/`DUPLICATE_PAIR_CODE_IN_REQUEST` trong `messages_vi.properties` **không khớp cơ chế dịch tự động** của `ExceptionTranslator` (tra theo tiền tố `error.`) — chưa xác nhận được việc "ráp" `{0}` vào 2 message này do backend hay do FE tự làm (xem câu hỏi mở #4).

### 6.2. Câu hỏi mở

1. Màn Ghép cặp sản phẩm hiện tại trên FE có còn gọi API `/pairing` (v1, FR-05) không, hay đã chuyển hẳn sang `/pairing-v2` (FR-04)? Nếu không còn dùng, đề xuất đọc sâu thêm 3 class `EcommerceShopee/Tiktok/Lazada` (package `ecommerce_handler`) để hoàn thiện FR-05, hoặc đánh dấu hẳn là legacy/không bảo trì.
2. Nhóm field `groupQtd/groupUnit/groupUnitValue/originalGroupPrice` (DTO `ParingProductRequest`, entity `SyncProduct`) chưa rõ ý nghĩa nghiệp vụ chính xác (nghi là "đơn vị nhóm/tổ hợp" của một sàn cụ thể) — cần PO xác nhận.
3. Toàn bộ 12 toast lỗi của FR-06 (Huỷ ghép cặp) đang hardcode tiếng Anh — xác nhận đây là hành vi tạm chấp nhận hay cần việt hoá trước khi phát hành rộng.
4. Cơ chế áp `{0}` vào 2 message i18n `DUPLICATE_PAIR_CODE_IN_DB`/`_IN_REQUEST` — backend hay FE xử lý? Cần làm rõ để test đúng câu hiển thị cuối.
5. `FR-07 (deleteSyncVariants)` có nên chặn xoá biến thể đang có mapping đã ghép (để tránh mapping mồ côi) hay giữ nguyên hành vi hiện tại (chỉ dùng cho biến thể rác)?
6. `replacePairedProductWarehouseMappings` (dead, no-op) — xác nhận với dev gốc có cần hoàn thiện lại hay xoá hẳn.
