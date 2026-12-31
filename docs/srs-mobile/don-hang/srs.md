---
feature: don-hang-mobile-app
title: Nghiệp vụ Đơn hàng — EasyPOS Mobile App
nguồn: docs/SRS-EasyPOS-review (bản reverse-engineer từ mã nguồn app Flutter, 26/12/2026) — viết lại đúng template SRS công ty + đề xuất lại Toast/Popup
status: draft
updated: 2026-12-31
version: 1
ghi_chú: >
  FR-01, FR-02, FR-03, FR-09 (Tạo đơn, Thanh toán, loại hình đặc thù) nằm ở SRS Bán hàng Mobile
  (docs/srs-mobile/ban-hang/srs.md) — mã FR giữ nguyên số gốc để đối chiếu giữa 2 tài liệu.
---

# SRS — Nghiệp vụ Đơn hàng (EasyPOS Mobile App)

## 1. Tổng quan

### 1.1 Mục đích

Đặc tả nghiệp vụ xử lý **hậu bán hàng** trên ứng dụng EasyPOS Mobile & Tablet: Thay thế đơn, Huỷ đơn, Xoá đơn, Gộp/Tách đơn (kèm Chuyển bàn, Gộp bàn, Ghép đơn cho F&B), Trả hàng, và Danh sách/Chi tiết đơn hàng. Tài liệu để PO/BA/QA/CSKH tra cứu đúng điều kiện từng thao tác, phân quyền, và nội dung Toast/Popup hiển thị cho người dùng.

### 1.2 Luồng chính trên App

```mermaid
flowchart LR
    A[Đơn đã tạo] --> B{Trạng thái đơn}
    B -->|Chưa hoàn thành| C[Gộp / Tách đơn - FR-07]
    B -->|Chưa hoàn thành| D[Huỷ đơn - FR-05]
    B -->|Đã hoàn thành / Thay thế| E[Thay thế đơn - FR-04]
    B -->|Đã hoàn thành| F[Trả hàng - FR-08]
    B -->|Đã huỷ| G[Xoá đơn - FR-06]
    B -->|Offline chưa đồng bộ| G
    D --> G
    F --> H[Huỷ phiếu trả - FR-08]
    C --> I[Huỷ gộp / Huỷ tách - FR-07]
    J[Danh sách & Chi tiết đơn - FR-10] --> C
    J --> D
    J --> E
    J --> F
    J --> G
```

### 1.3 Đối tượng sử dụng

| Vai trò | Mục đích sử dụng |
|---|---|
| Thu ngân / Nhân viên bán hàng | Thực hiện thao tác hậu bán hàng trực tiếp trên điện thoại/máy POS cầm tay/tablet, kể cả khi mất mạng (chế độ Offline cho các trường hợp được phép). |
| Quản lý cửa hàng | Phân quyền nhân viên cho từng thao tác (Huỷ, Xoá, Gộp, Tách), giám sát và duyệt mã PIN khi huỷ món đã gửi bếp. |
| QA / Tester / CSKH | Tra cứu điều kiện kích hoạt và nội dung Toast/Popup để xử lý yêu cầu hỗ trợ. |

### 1.4 Phạm vi áp dụng

- Nền tảng: ứng dụng Flutter trên Mobile (điều hướng tuần tự giữa các màn) và Tablet (danh sách + chi tiết hiển thị song song, có màn hình phụ Dual Screen).
- Hỗ trợ cả **Online** và **Offline** cho các thao tác được phép (Xoá đơn offline, tạo đơn offline ở SRS Bán hàng).
- **Khoảng trống so với Web/Backend** (ghi nhận để PO quyết định có bổ sung hay không, không tự suy diễn thêm):
  - Huỷ/Xoá đơn trên App chỉ làm được **từng đơn một**, Web hỗ trợ hàng loạt (Huỷ tối đa 50 đơn, Xoá không giới hạn).
  - Màn **Thông báo sai sót hoá đơn điện tử** đã có sẵn trong code nhưng theo rà soát 26/12/2026 **hiện không mở được** từ luồng huỷ đơn (xem ghi chú ở FR-05) — `[cần Dev/PO xác nhận đây là chủ đích hay lỗi]`.
  - Loại hình Spa/Liệu trình chưa có luồng riêng trên App (dùng chung luồng F&B mặc định) — khác với Web (có sinh buổi liệu trình, chặn huỷ/trả/thay thế khi đã dùng buổi).
  - Ghép phòng lưu trú: Web có API ghép phòng chuyển tiền cọc riêng; App chưa hỗ trợ ghép phòng lưu trú (chỉ có Chuyển bàn/Gộp bàn/Ghép đơn cho F&B ở FR-07).

## 2. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích |
|---|---|---|---|
| US-04 | Thu ngân / Quản lý | Thay thế đơn (kể cả "Thay thế về 0"), Huỷ đơn (kèm hoàn tiền, phân bổ lô) và Xoá đơn đã huỷ/offline đúng phân quyền. | Xử lý sai sót đúng quy định và giữ sạch dữ liệu đơn. |
| US-05 | Thu ngân F&B | Gộp nhiều đơn bàn, tách đơn thành nhiều đơn con theo số lượng/lô/IMEI, huỷ gộp/huỷ tách khi khách đổi ý; Chuyển bàn, Gộp bàn, Ghép đơn. | Đáp ứng nhu cầu thanh toán linh hoạt tại nhà hàng/cafe. |
| US-06 | Thu ngân | Trả một phần hoặc toàn bộ hàng (tự động xử lý hàng tặng/khuyến mại, lô, IMEI, hoàn tiền theo thứ tự Điểm → Thẻ → Tiền) hoặc huỷ phiếu trả nhập sai. | Đảm bảo chính xác tiền hoàn, khuyến mại và tồn kho. |
| US-07 | Thu ngân / Quản lý | Tra cứu danh sách đơn theo nhiều tiêu chí lọc, xem chi tiết đơn, thao tác nhanh (thanh toán, sao chép, in lại) ngay từ danh sách hoặc chi tiết. | Tìm và xử lý đúng đơn hàng nhanh chóng. |

## 3. Danh sách các chức năng

| FR-ID | Tên chức năng | Mức hỗ trợ trên Mobile |
|---|---|---|
| FR-04 | Thay thế đơn hàng (kể cả "Thay thế về 0") | Đầy đủ |
| FR-05 | Huỷ đơn hàng | Đơn lẻ (chưa có huỷ hàng loạt); nhánh Thông báo sai sót hiện không truy cập được |
| FR-06 | Xoá đơn hàng (đơn đã huỷ & đơn Offline) | Đơn lẻ (chưa có xoá hàng loạt) |
| FR-07 | Gộp / Tách đơn, Huỷ gộp / Huỷ tách, Chuyển bàn, Gộp bàn, Ghép đơn | Đầy đủ cho F&B; chưa có Ghép phòng lưu trú |
| FR-08 | Trả hàng, Huỷ phiếu trả, Huỷ & Tạo lại (trả một phần) | Đầy đủ |
| FR-10 | Danh sách đơn hàng & Chi tiết đơn hàng | Đầy đủ |

*(FR-01 Tạo đơn hàng, FR-02 Loại hình đặc thù, FR-03 Đơn giao hàng, FR-09 Thanh toán — xem SRS Bán hàng Mobile.)*

## 4. Chi tiết các chức năng

### 4.4. FR-04 — Thay thế đơn hàng

#### 4.4.1. Bảng UI

| Trường | Loại control | Bắt buộc | Ghi chú |
|---|---|---|---|
| Thay thế về 0 | Checkbox | Không | Khi tick: xoá sạch giỏ hàng, tự chèn 1 dòng ghi chú "Thay thế cho đơn hàng {mã đơn}" (số lượng = 0, giá = 0), khoá chọn ngày hoá đơn, ẩn giảm giá/khuyến mại/phụ thu/giảm trừ thuế. Bỏ tick thì khôi phục lại toàn bộ dữ liệu trước đó. |
| Lý do thay thế | Dropdown | Có, khi nhà cung cấp hoá đơn điện tử hỗ trợ | Nguồn dữ liệu: danh mục lý do thay thế/điều chỉnh do hệ thống cấu hình. |
| Sản phẩm, lô, IMEI, voucher | Kế thừa từ đơn gốc | — | Màn tạo đơn thay thế mở với toàn bộ sản phẩm/lô/voucher của đơn gốc; người dùng chỉnh sửa như một đơn hàng thường (xem bảng UI ở SRS Bán hàng, FR-01). |

#### 4.4.2. Luồng xử lý

**Điều kiện hiển thị nút "Thay thế"** (ở Chi tiết đơn hàng): đơn đang ở trạng thái **Đã hoàn thành** hoặc **Đã thay thế**, hoá đơn điện tử hợp lệ, đơn dùng hoá đơn bán hàng hoặc hoá đơn GTGT, không phải đơn ShopeeFood, và đơn không đang xử lý đồng bộ.

1. Người dùng bấm "Thay thế" ở Chi tiết đơn hàng.
2. **3a — Đơn đã có đơn vị vận chuyển**: hệ thống chặn, hiển thị thông báo và dừng lại (BR-donhang-006).
3. **3b — Đơn còn công nợ**: hệ thống chặn, yêu cầu thanh toán hết nợ trước (BR-donhang-007).
4. Hệ thống mở màn tạo đơn thay thế với dữ liệu sao chép từ đơn gốc; hiển thị thêm checkbox "Thay thế về 0" và ô chọn "Lý do thay thế" (nếu có).
5. Người dùng chỉnh sửa đơn như bình thường (hoặc tick "Thay thế về 0").
6. Người dùng bấm "Thay thế" → hệ thống hiển thị popup xác nhận (4.4.4 STT 1).
7. Người dùng xác nhận → hệ thống chạy kiểm tra dữ liệu đơn (giỏ hàng, bàn, lô, IMEI, voucher hết hạn, thông tin hoá đơn) → mở màn xác nhận thanh toán (ẩn Ghi nợ, Thẻ khách hàng, Điểm thưởng; không hỗ trợ thanh toán đa phương thức).
8. Người dùng hoàn tất thanh toán → hệ thống tạo đơn thay thế, không tự động in ngay, cập nhật tồn kho local và quay về Chi tiết đơn hàng.

Riêng nhánh "Thay thế về 0": khi bấm "Thay thế", hệ thống bỏ qua các bước kiểm tra giỏ hàng và mở thẳng màn thanh toán với tổng tiền = 0 (ô phương thức thanh toán vẫn hiển thị nhưng bị khoá).

#### 4.4.3. Quy tắc nghiệp vụ (BR)

| Mã BR | Quy tắc |
|---|---|
| BR-donhang-001 | Đơn đã thay thế có thể tiếp tục được thay thế (áp dụng cho cả đơn Đã hoàn thành và Đã thay thế), miễn hoá đơn điện tử hợp lệ. |
| BR-donhang-002 | Màn thanh toán thay thế **ẩn hoàn toàn** Ghi nợ, Thẻ khách hàng và Điểm thưởng; không hỗ trợ thanh toán đa phương thức. |
| BR-donhang-003 | Đơn thay thế chỉ được **giữ lại khuyến mại/voucher thuộc đơn gốc**, không được áp khuyến mại mới. |
| BR-donhang-004 | Sản phẩm quản lý lô: tồn hiệu dụng để chọn = tồn hiện có + số lượng đang nằm trong đơn gốc. Sản phẩm không quản lý lô không bị chặn vượt tồn ở bước này. IMEI/Serial vẫn kiểm tra đầy đủ như đơn thường. |
| BR-donhang-005 | Đơn thay thế là một đơn mới hoàn toàn (không dùng lại mã đơn gốc), có liên kết về đơn gốc để truy vết. |
| BR-donhang-006 | Không cho thay thế đơn đã có đơn vị vận chuyển. |
| BR-donhang-007 | Không cho thay thế đơn còn công nợ; phải thanh toán hết nợ trước. |

#### 4.4.4. Đề xuất nội dung Toast/Popup

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|---|
| 1 | Popup xác nhận | Bấm "Thay thế" trên màn tạo đơn thay thế | "Bạn có muốn tiếp tục Thay thế đơn hàng @idOrder? ... Lưu ý: Đơn hàng Thay thế có thể tiếp tục Thay thế." | Tiêu đề "Xác nhận thay thế". Nội dung: "Xác nhận thay thế đơn hàng {mã đơn}? Đơn thay thế có thể tiếp tục được thay thế." Nút: "Huỷ" / "Thay thế". |
| 2 | UI (không phải toast) | Tick checkbox "Thay thế về 0" | Nhãn checkbox + dòng ghi chú tự sinh | Giữ nguyên, đây là nhãn UI không phải thông báo lỗi. |
| 3 | Toast lỗi | Không có quyền thực hiện | "Bạn không có quyền truy cập chức năng này" | "Không có quyền truy cập chức năng này." (câu dùng chung toàn hệ thống) |
| 4 | Toast lỗi | Mất kết nối / lỗi nghiệp vụ từ hệ thống | "Không thể kết nối tới máy chủ..." hoặc lý do động từ hệ thống | "Không thể kết nối máy chủ. Vui lòng **kiểm tra kết nối mạng và thử lại**." (lỗi nghiệp vụ cụ thể từ hệ thống giữ nguyên, không che) |
| 5 | Popup cảnh báo | Bấm "Thay thế" khi đơn đã có đơn vị vận chuyển | "Đơn này đã có đơn vị vận chuyển nên không thể thay thế đơn hàng" | "Không thể thay thế đơn do **đã có đơn vị vận chuyển**." |
| 6 | Toast lỗi | Bấm "Thay thế" khi đơn còn công nợ | "Đơn hàng của bạn còn dư nợ, vui lòng thanh toán trước khi thay thế!" | "Không thể thay thế đơn do **còn công nợ**. Vui lòng **thanh toán hết nợ trước**." |
| 7 | Popup có nút hành động | Ngành Xăng dầu thiếu cấu hình địa điểm/địa chỉ kinh doanh khi thanh toán | "Khách hàng cần cấu hình Mã địa điểm kinh doanh và Địa chỉ kinh doanh" | Tiêu đề "Thông báo". Nội dung: "Chưa cấu hình **mã địa điểm và địa chỉ kinh doanh**." Nút: "Cấu hình ngay" / "Đóng". |

*Không có case nào thuộc diện "validate 1 ô trên form → Inline FE" ở FR-04 — toàn bộ là xác nhận/chặn hành động theo trạng thái đơn, không phải lỗi nhập liệu trên form đang mở.*

### 4.5. FR-05 — Huỷ đơn hàng

> **Ghi chú rà soát 26/12/2026** `[cần Dev/PO xác nhận]`: màn "Thông báo sai sót" hiện **không mở được** từ luồng huỷ đơn do điều kiện ẩn nút "Huỷ đơn hàng" (khi hoá đơn Hợp lệ/Đang kiểm tra) chặn trước khi tới được nhánh mở màn này (chỉ mở khi hoá đơn vừa Hợp lệ vừa đã phát hành thành công). Mục dưới đây vẫn đặc tả đầy đủ theo code hiện có để PO quyết định: kích hoạt lại nhánh này, hay bỏ hẳn khỏi phạm vi App.

#### 4.5.1. Bảng UI

| Màn hình | Trường | Loại control | Bắt buộc | Ghi chú |
|---|---|---|---|---|
| Sheet nhập mã PIN quản lý (huỷ đơn chưa hoàn thành, chi nhánh bật yêu cầu PIN) | Mã PIN | Ô nhập số, 6 ký tự | Có | Sai 5 lần liên tiếp thì khoá tạm thời. |
| Thông báo sai sót hoá đơn (`[cần Dev/PO xác nhận]` — xem ghi chú trên) | Tỉnh/Thành | Dropdown | Có | Nguồn: danh mục Tỉnh/Thành phố. |
| | Ngày lập | Date picker | Có | Mặc định ngày hiện tại. |
| | Lý do | Ô nhập văn bản | Không | |

#### 4.5.2. Luồng xử lý

Phân quyền: cần quyền Huỷ đơn hàng. Chỉ hỗ trợ huỷ **từng đơn lẻ**.

**Tại Danh sách đơn:** menu thao tác chỉ hiện "Huỷ" cho đơn online đang **Chưa hoàn thành**, không phải đơn ShopeeFood (đơn Offline hiện "Xoá đơn hàng" — xem FR-06). Xác nhận → hệ thống huỷ đơn (hỏi mã PIN quản lý nếu chi nhánh yêu cầu) → nếu là loại hình nhà hàng và không bật in nhanh thì mở in phiếu huỷ món.

**Tại Chi tiết đơn hàng:**
1. **3a — Đơn đang xử lý đồng bộ hoặc đơn offline đồng bộ lỗi**: hệ thống chặn thao tác huỷ (nếu là đơn offline chưa đồng bộ thì tự chuyển sang luồng Xoá đơn — FR-06).
2. Nếu đơn có sản phẩm quản lý lô: hệ thống yêu cầu chọn lô để nhập lại vào kho trước khi huỷ.
3. **Đơn chưa hoàn thành**: người dùng xác nhận → hệ thống huỷ đơn. Nếu chi nhánh yêu cầu mã PIN quản lý (món đã gửi bếp): hệ thống gửi yêu cầu mã PIN và mở sheet nhập mã; người dùng nhập đúng mã → huỷ thành công; đóng sheet thì đơn không bị huỷ.
4. **Đơn đã hoàn thành / đã thay thế**: hệ thống mở màn hoàn tiền (tự tính phân bổ hoàn theo Điểm/Thẻ; riêng ngành Xăng dầu có thêm nguồn tiền từ cấu hình công ty) → người dùng chọn nguồn hoàn → xác nhận → hệ thống huỷ đơn.
5. **Đơn trả hàng** (đã lập phiếu trả, hoá đơn chưa phát hành thành công): người dùng xác nhận → hệ thống huỷ phiếu trả.
6. **Hậu xử lý**: nếu đơn vừa huỷ là đơn Đã hoàn thành, hệ thống làm mới tồn kho và khu vực local, tải lại chi tiết và danh sách.

#### 4.5.3. Quy tắc nghiệp vụ (BR)

| Mã BR | Quy tắc |
|---|---|
| BR-donhang-008 | Nút "Huỷ" chỉ hiện khi: đơn không phải ShopeeFood, không phải đơn offline chưa đồng bộ, đơn không ở trạng thái Đã huỷ/Đã trả/Đã gộp/Đã tách, hoá đơn điện tử không ở trạng thái Hợp lệ/Đang kiểm tra, đơn không đang ở điều kiện cho phép Trả hàng hoặc Thay thế, hoá đơn chưa phát hành thành công; nếu đơn có vận đơn thì vận đơn phải còn huỷ được. |
| BR-donhang-009 | Huỷ đơn đã hoàn thành bắt buộc hoàn tất phân bổ lô (nếu có sản phẩm quản lý lô) và chọn nguồn hoàn tiền trước khi xác nhận. |
| BR-donhang-010 | `[cần Dev/PO xác nhận]` Hoá đơn đã phát hành và hợp lệ thì theo thiết kế phải chuyển sang lập Thông báo sai sót thay vì huỷ trực tiếp — nhánh này hiện không tới được (xem ghi chú đầu mục). |
| BR-donhang-011 | Đơn online bị chặn huỷ khi mất mạng; đơn offline chưa đồng bộ được chuyển sang chức năng Xoá đơn (FR-06). |
| BR-donhang-012 | Huỷ đơn chưa hoàn thành khi hệ thống yêu cầu mã PIN quản lý (món đã gửi bếp, chi nhánh bật yêu cầu PIN) bắt buộc nhập đúng mã; áp dụng ở cả Danh sách và Chi tiết đơn. Đơn Đã hoàn thành/Đã thay thế không qua bước này. |

#### 4.5.4. Đề xuất nội dung Toast/Popup

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|---|
| 1 | Popup xác nhận | Xác nhận huỷ đơn (thường/trả hàng) | "Bạn có chắc chắn huỷ đơn hàng này?" | "Xác nhận huỷ đơn hàng này?" |
| 2 | Popup xác nhận | Huỷ đơn đã phát hành hoá đơn `[cần Dev/PO xác nhận — hiện không tới được]` | "...Huỷ đơn hàng đồng thời huỷ hoá đơn đã phát hành. Bạn vui lòng làm thông báo sai sót..." | "Huỷ đơn đồng thời **huỷ hoá đơn đã phát hành**. Vui lòng **lập thông báo sai sót** trên hệ thống hoá đơn điện tử." |
| 3 | **Inline FE** | Gửi Thông báo sai sót để trống Tỉnh/Thành `[cần Dev/PO xác nhận — hiện không tới được]` | "Tỉnh thành không được để trống!" | Inline FE — báo lỗi dưới ô Tỉnh/Thành, bỏ toast. |
| 4 | Popup xác nhận | Xác nhận gửi Thông báo sai sót `[cần Dev/PO xác nhận]` | "...Hệ thống sẽ tự động huỷ hoá đơn sau khi thông báo sai sót được CQT chấp thuận" | "Xác nhận huỷ đơn hàng này? Hệ thống tự huỷ hoá đơn sau khi **thông báo sai sót được cơ quan thuế chấp thuận**." |
| 5 | Toast cảnh báo | Đơn đang đồng bộ/xử lý | "Đang xử lý" | "Đơn đang được xử lý. Vui lòng **đợi trong giây lát**." |
| 6 | Toast cảnh báo | Chặn huỷ đơn online/đồng bộ lỗi khi offline | "Chức năng không khả dụng trong chế độ ngoại tuyến" | "Không thể huỷ đơn khi **đang ở chế độ ngoại tuyến**. Vui lòng **kết nối mạng**." |
| 7 | Toast lỗi | Không có quyền thực hiện | "Bạn không có quyền truy cập chức năng này" | "Không có quyền truy cập chức năng này." |
| 8 | Thông báo động | Kết quả huỷ/thông báo sai sót trả về từ hệ thống | Hiển thị trực tiếp lý do từ hệ thống | Giữ cơ chế hiển thị động; `[cần Dev đảm bảo các câu trả về cũng theo đúng văn phong chuẩn ở mục "Câu dùng chung"]`. |
| 9 | UI (không phải toast) | Sheet nhập mã PIN quản lý | "Huỷ món" / yêu cầu nhập mã PIN | Giữ nguyên, đây là tiêu đề màn hình. |
| 10 | **Inline FE** | Nhập sai mã PIN / bị khoá | "Mã PIN không đúng. Còn @count lần thử." / "Đã nhập sai mã PIN 5 lần. Vui lòng thử lại sau @time." | Inline FE — báo lỗi (kèm số lần thử còn lại) ngay dưới ô nhập mã PIN, bỏ toast. |
| 11 | Popup có nút hành động | Ngành Xăng dầu thiếu cấu hình (dùng chung FR-04 STT 7) | — | Dùng chung nội dung với FR-04 STT 7. |

### 4.6. FR-06 — Xoá đơn hàng

#### 4.6.1. Bảng UI

Không có trường nhập liệu — toàn bộ thao tác qua popup xác nhận.

#### 4.6.2. Luồng xử lý

Hỗ trợ xoá **đơn lẻ** cho 2 nhóm: đơn Đã huỷ trên hệ thống, và đơn Offline/chưa đồng bộ.

1. **Xoá đơn Đã huỷ** (chỉ tại Chi tiết đơn, cần quyền Xoá đơn đã huỷ, bắt buộc Online): người dùng bấm "Xoá đơn hàng" → popup xác nhận (4.6.4 STT 1) → xác nhận → hệ thống xoá đơn.
2. **Xoá đơn Offline/chưa đồng bộ** (tại Chi tiết đơn, Danh sách đơn, hoặc màn Đồng bộ đơn offline): người dùng bấm "Xoá đơn hàng" → popup xác nhận → xác nhận → hệ thống xoá đơn khỏi thiết bị; nếu đơn đã từng đồng bộ lên hệ thống thì hệ thống xoá cả bản ghi phía máy chủ khi có mạng, hoặc xếp vào hàng đợi xoá khi mất mạng.
3. **3a — Đơn đang đồng bộ, hoặc đơn đồng bộ lỗi đang offline**: hệ thống chặn xoá, hiển thị cảnh báo tương ứng.
4. **Hậu xử lý**: xoá thành công thì hệ thống sao lưu dữ liệu và làm mới danh sách; màn Đồng bộ đơn offline cũng được làm mới.

#### 4.6.3. Quy tắc nghiệp vụ (BR)

| Mã BR | Quy tắc |
|---|---|
| BR-donhang-013 | Nút "Xoá đơn hàng" ở Chi tiết đơn chỉ hiện khi đơn không phải ShopeeFood và (đơn đã huỷ hoặc đơn offline chưa đồng bộ). |
| BR-donhang-014 | Mọi thao tác xoá đều bắt buộc qua popup xác nhận, hiển thị rõ mã đơn (riêng màn Đồng bộ đơn offline dùng câu chung cho đơn chưa đồng bộ). |
| BR-donhang-015 | Màn Đồng bộ đơn offline không cho xoá đơn đã đồng bộ; đơn đồng bộ lỗi không được xoá khi đang offline (áp dụng ở mọi màn). |

#### 4.6.4. Đề xuất nội dung Toast/Popup

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|---|
| 1 | Popup xác nhận | Bấm "Xoá đơn hàng" ở Chi tiết đơn/Danh sách đơn | "Bạn có chắc muốn xoá đơn hàng @code này không?" | Tiêu đề "Xoá đơn hàng?". Nội dung: "Xác nhận xoá đơn hàng {mã đơn}?" Nút: "Huỷ" / "Xoá đơn". |
| 2 | Toast thành công | Xoá đơn thành công (online/chi tiết/đồng bộ) | "Xoá đơn hàng thành công" | "Xoá đơn hàng thành công." |
| 3 | Toast thành công | Xoá đơn offline khi đang mất mạng | "Đã xoá đơn. Sẽ đồng bộ lên server khi có mạng" | "Đã xoá đơn. Sẽ đồng bộ khi có mạng." |
| 4 | Toast lỗi | Xoá đơn offline thất bại | "Xoá đơn hàng thất bại" · "Xoá đơn hàng thất bại: @error" | "Xoá đơn không thành công. Vui lòng **thử lại hoặc liên hệ tổng đài**." (giữ nguyên lý do cụ thể nếu hệ thống trả về, không che) |
| 5 | Toast lỗi | Thiếu dữ liệu định danh đơn/công ty (dữ liệu ẩn bị mất) | "Không tìm thấy đơn hàng" | "Không tìm thấy đơn hàng. Vui lòng **tải lại trang**." |
| 6 | Toast cảnh báo | Đơn đang đồng bộ / chặn xoá khi offline | "Đang xử lý" · "Chức năng này không khả dụng trong chế độ offline" | Tách 2 câu riêng: "Đơn đang được xử lý. Vui lòng **đợi trong giây lát**." / "Không thể xoá đơn khi **đang ở chế độ ngoại tuyến**." |
| 7 | Toast lỗi | Không đủ quyền xoá / lỗi từ hệ thống | "Bạn không có quyền truy cập chức năng này" hoặc lý do động | "Không có quyền truy cập chức năng này." / giữ nguyên lý do cụ thể nếu hệ thống trả về. |
| 8 | Popup xác nhận | Xoá đơn tại màn Đồng bộ đơn offline | "Đơn hàng này chưa được đồng bộ. Bạn có chắc chắn muốn xoá không?" | "Đơn chưa được đồng bộ. Xác nhận xoá đơn này?" |

*Không có case "validate 1 ô trên form" ở FR-06.*

### 4.7. FR-07 — Gộp / Tách đơn, Huỷ gộp / Huỷ tách, Chuyển bàn, Gộp bàn, Ghép đơn

#### 4.7.1. Bảng UI (màn Tách đơn)

| Trường | Loại control | Bắt buộc | Ghi chú |
|---|---|---|---|
| Bàn của từng đơn con | Dropdown chọn bàn | Không | Đơn con ăn tại bàn giữ nguyên hình thức "Tại bàn" (mặc định bàn đơn gốc); các đơn con còn lại chuyển "Mang về". |
| Khách hàng của từng đơn con | Chọn khách hàng | Không | Mặc định để trống/khách lẻ. |
| Ngày của từng đơn con | Date picker | Có | Giới hạn trong 1 năm gần nhất. |
| Phân bổ số lượng từng sản phẩm vào các đơn con | Ô nhập số lượng theo từng đơn con (và theo lô nếu sản phẩm có nhiều lô) | Có | Tổng số lượng phân bổ của một sản phẩm qua tất cả đơn con phải **đúng bằng 100%** số lượng ban đầu. |

#### 4.7.2. Luồng xử lý

**Gộp đơn (từ Danh sách đơn):** người dùng chọn từ 2 đơn **Chưa hoàn thành** trở lên, cùng chưa gộp/tách (có tuỳ chọn "Chọn tất cả") → bấm "Gộp đơn" → popup xác nhận (4.7.4 STT 2) → xác nhận → hệ thống gộp các đơn thành 1 đơn mới: bỏ các dòng giảm giá/khuyến mại/phụ thu/phí vận chuyển của từng đơn gốc; giữ chung 1 khách hàng nếu tất cả đơn cùng một khách; giữ bàn nếu tất cả đơn cùng khu vực (nếu khác khu vực thì chuyển "Ăn tại bàn, chưa chọn bàn").

**Tách đơn:** người dùng bấm "Tách đơn" → popup xác nhận (4.7.4 STT 3) → mở màn Tách đơn, mặc định tạo 2 đơn con → người dùng phân bổ sản phẩm, chọn bàn/khách hàng/ngày cho từng đơn con → bấm "Tách đơn" → hệ thống kiểm tra: mỗi đơn con có ít nhất 1 sản phẩm, tổng số lượng phân bổ đúng 100% (3a), không xoá nếu chỉ còn 2 đơn tách, không thêm đơn tách mới nếu không còn sản phẩm dư → popup xác nhận cuối (STT 8) → hệ thống tạo các đơn con, báo bếp/thiết bị khác cập nhật.

**Huỷ gộp/Huỷ tách:** tại Menu Chi tiết đơn, người dùng xác nhận (STT 10) → hệ thống hoàn tác thao tác gộp/tách.

**Ghép đơn (từ màn sửa đơn):** người dùng chọn thêm ít nhất 1 đơn khác (đơn hiện tại luôn được chọn sẵn) → đồng ý cảnh báo mất giảm giá/phụ thu/khuyến mại → hệ thống gom sản phẩm vào màn sửa đơn (chưa gửi hệ thống ngay) → người dùng lưu/thanh toán → hệ thống tạo đơn ghép.

**Chuyển bàn:** người dùng chọn đúng 1 bàn đích (không chọn lại bàn hiện tại) → nếu bàn đích trống thì hệ thống chuyển ngay; nếu bàn đích đang có đơn khác thì popup xác nhận gộp đơn (STT 13) → "Xác nhận gộp" gom món vào đơn mới (chờ lưu/thanh toán) hoặc "Không gộp" thì chuyển bàn, bàn đích có từ 2 đơn trở lên.

**Gộp bàn:** người dùng chọn nhiều bàn trống → xác nhận → hệ thống lưu ngay đơn đang sửa kèm các bàn đã chọn.

#### 4.7.3. Quy tắc nghiệp vụ (BR)

| Mã BR | Quy tắc |
|---|---|
| BR-donhang-016 | Gộp đơn chỉ áp dụng cho loại hình F&B, đơn Chưa hoàn thành, chưa gộp/tách, chưa chọn đơn vị vận chuyển, không phải đơn ShopeeFood. |
| BR-donhang-017 | Tách đơn: mỗi đơn con phải có ít nhất 1 sản phẩm; tổng số lượng phân bổ một sản phẩm qua các đơn con phải đúng 100% số lượng gốc; không xoá nếu chỉ còn 2 đơn tách; không thêm đơn tách mới khi không còn sản phẩm dư. |
| BR-donhang-018 | Sản phẩm có nhiều lô khi tách phải tách riêng theo từng lô; IMEI/Serial đã chọn ở đơn con này bị ẩn khỏi lựa chọn ở đơn con khác. |
| BR-donhang-019 | Đơn đã chọn đơn vị vận chuyển không gộp/tách được từ Danh sách đơn. |
| BR-donhang-020 | Đơn đang sửa có thay đổi chưa lưu: trước khi thực hiện Ghép đơn/Chuyển bàn/Gộp bàn/Tách đơn, hệ thống hỏi lưu đơn trước; đóng popup thì ở lại màn hiện tại. |
| BR-donhang-021 | Ghép đơn chỉ gom được dòng hàng thường (không gom dòng chiết khấu/phụ thu riêng của từng đơn); giữ chung khách hàng nếu các đơn cùng một khách. |
| BR-donhang-022 | Chuyển bàn vào bàn đang có đơn sẽ chuyển thành thao tác gộp đơn (có xác nhận riêng); Gộp bàn không yêu cầu xác nhận gộp đơn vì chỉ gộp bàn trống. |

#### 4.7.4. Đề xuất nội dung Toast/Popup

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|---|
| 1 | Toast cảnh báo | Gộp từ danh sách khi chọn dưới 2 đơn; màn Ghép đơn chưa chọn thêm đơn | "Vui lòng chọn ít nhất hai đơn hàng để gộp đơn." | "Vui lòng **chọn ít nhất 2 đơn hàng** để gộp đơn." |
| 2 | Popup xác nhận | Bấm "Gộp đơn" sau khi chọn đủ đơn, hoặc đồng ý ở màn Ghép đơn | "Gộp đơn hàng đồng thời sẽ huỷ tất cả giảm giá đơn hàng, phụ thu và các chương trình khuyến mại" | "Gộp đơn sẽ **huỷ toàn bộ giảm giá, phụ thu và khuyến mại** của các đơn. Tiếp tục?" |
| 3 | Popup xác nhận | Bấm "Tách đơn" ở danh sách đơn | "Tách đơn hàng đồng thời sẽ huỷ tất cả giảm giá đơn hàng, phụ thu và các chương trình khuyến mại" | "Tách đơn sẽ **huỷ toàn bộ giảm giá, phụ thu và khuyến mại** của đơn. Tiếp tục?" |
| 4 | Toast lỗi | Bấm thêm đơn tách khi không còn sản phẩm dư | "Đơn hàng không còn sản phẩm để tách." | "Đơn hàng không còn sản phẩm để tách." (giữ nguyên câu gốc) |
| 5 | Toast lỗi | Bấm xoá khi chỉ còn 2 đơn tách | "Tách đơn cần có ít nhất 2 đơn hàng." | "Tách đơn cần có ít nhất 2 đơn hàng." (giữ nguyên) |
| 6 | Toast lỗi | Có đơn tách chưa chọn sản phẩm nào | "Cần chọn ít nhất một sản phẩm để thực hiện tách đơn" | "Vui lòng **chọn ít nhất 1 sản phẩm** cho đơn tách này." |
| 7 | **Inline FE** | Sản phẩm gốc chưa được phân bổ đủ 100% số lượng | "Sản phẩm @productName chưa phân bổ đủ số lượng" | Inline FE — báo lỗi ngay dòng sản phẩm {tên sản phẩm} trong bảng phân bổ, bỏ toast. |
| 8 | Popup xác nhận | Xác nhận gửi yêu cầu tách đơn | "Bạn muốn tách đơn @code thành @count đơn chứ?" | "Xác nhận tách đơn {mã đơn} thành {số đơn} đơn?" |
| 9 | Toast thành công | Tách đơn thành công | "Tách đơn hàng @code thành công" | "Tách đơn {mã đơn} thành công." |
| 10 | Popup xác nhận | Bấm "Huỷ gộp đơn"/"Huỷ tách đơn" | "Bạn có muốn huỷ gộp đơn hàng @code?" · "Bạn có muốn huỷ tách đơn hàng @code?" | "Xác nhận huỷ gộp đơn {mã đơn}?" / "Xác nhận huỷ tách đơn {mã đơn}?" |
| 11 | Toast cảnh báo | Gộp/tách đơn đã chọn đơn vị vận chuyển | "Đơn hàng đã chọn đơn vị vận chuyển, không thể gộp/tách đơn" | "Không thể gộp/tách đơn do **đã chọn đơn vị vận chuyển**." |
| 12 | Popup xác nhận | Đơn đang sửa có thay đổi chưa lưu | "Đơn hàng có thay đổi chưa được lưu. Vui lòng lưu đơn hàng trước khi ghép đơn, chuyển bàn, gộp bàn hoặc tách đơn." | "Đơn có thay đổi chưa lưu. Vui lòng **lưu đơn** trước khi tiếp tục." Nút: "Lưu và tiếp tục" / "Không lưu". |
| 13 | Popup xác nhận | Chuyển bàn vào bàn đang có đơn khác | "@table hiện đang có đơn hàng: @orders. Bạn có muốn gộp đơn hàng hiện tại vào các đơn hàng của bàn này không?" | "{Bàn} đang có đơn {mã đơn}. Gộp đơn hiện tại vào bàn này?" Nút: "Xác nhận gộp" / "Không gộp". |
| 14 | Toast thành công | Chuyển bàn thành công | "Chuyển bàn thành công" | "Chuyển bàn thành công." |
| 15 | Toast lỗi | Chuyển bàn thất bại | "Chuyển bàn không thành công. Vui lòng thử lại." | "Chuyển bàn không thành công. Vui lòng **thử lại**." |
| 16 | Toast thành công | Gộp bàn thành công | "Gộp bàn thành công" | "Gộp bàn thành công." |

### 4.8. FR-08 — Trả hàng, Huỷ phiếu trả & Huỷ & Tạo lại

#### 4.8.1. Bảng UI (màn Trả hàng)

| Trường | Loại control | Bắt buộc | Ghi chú |
|---|---|---|---|
| Số lượng trả từng dòng sản phẩm | Ô nhập số (nút tăng/giảm) | Có | Giới hạn tối đa = số lượng đã mua trừ số đã trả trước đó. Sửa số lượng dòng cha tự kéo theo topping/quà tặng đi kèm theo tỷ lệ. |
| Lô (sản phẩm quản lý lô) | Bottom sheet chọn lô | Có | Mở khi chạm tăng/giảm số lượng dòng sản phẩm có lô. |
| IMEI/Serial | Chọn mã muốn trả | Có, với sản phẩm quản lý IMEI | |
| Nguồn hoàn tiền | Màn hoàn tiền riêng | Có | Thứ tự phân bổ hoàn cố định: Điểm → Thẻ → Tiền mặt/Chuyển khoản. |

#### 4.8.2. Luồng xử lý

**Điều kiện hiển thị "Trả hàng":** không phải đơn ShopeeFood, không phải ngành Xăng dầu; đơn Đã hoàn thành/Đã trả có hoá đơn hợp lệ, hoặc đơn Đã hoàn thành không dùng mẫu hoá đơn điện tử.

1. Người dùng bấm "Trả hàng".
2. **2a — Đơn đã có đơn vị vận chuyển**: hệ thống chặn, hướng người dùng sang mục "Đơn hoàn vận chuyển" (4.8.4 STT 14).
3. **2b — Đơn đã trả hết hàng**: hệ thống chặn (STT 1).
4. **2c — Đơn còn công nợ**: hệ thống chặn, yêu cầu thanh toán hết nợ trước (STT 2).
5. Hệ thống mở màn Trả hàng; người dùng chọn số lượng/lô/IMEI cho từng dòng cần trả.
6. **5a — Sản phẩm khuyến mại/quà tặng/topping**: hệ thống tự ràng buộc theo sản phẩm chính — không cho trả quà khi chưa trả đủ sản phẩm chính tương ứng (STT 9); nếu trả sản phẩm chính làm tụt mốc khuyến mại, bắt buộc trả kèm đủ số lượng quà tối thiểu theo mốc mới (STT 8); nếu mất hoàn toàn điều kiện khuyến mại, hệ thống tự thu hồi toàn bộ quà (STT 10).
7. Người dùng bấm "Trả hàng" → popup xác nhận (STT 3/4/5/6 tuỳ trạng thái hoá đơn) → hệ thống mở màn chọn nguồn hoàn tiền → người dùng xác nhận → hệ thống lập phiếu trả.
8. Tuỳ trạng thái hoá đơn, hệ thống xử lý theo 1 trong 3 nhánh: **Trả hàng thường** (hoá đơn hợp lệ, sinh phiếu trả); **Trả một phần — Huỷ & Tạo lại** (hoá đơn chưa hợp lệ/chưa phát hành/mới tạo: huỷ đơn gốc và tạo đơn mới chỉ gồm phần hàng còn lại, có hoàn tác nếu lỗi giữa chừng); **Trả hết khi hoá đơn chưa hợp lệ** (trả 100% sản phẩm đã mua, chuyển thẳng sang huỷ đơn đã hoàn thành kèm hoàn tiền).
9. **Huỷ phiếu trả** (tại Chi tiết phiếu trả, hoá đơn chưa phát hành thành công, cần Online): người dùng xác nhận (dùng chung câu huỷ đơn) → hệ thống huỷ phiếu trả.

#### 4.8.3. Quy tắc nghiệp vụ (BR)

| Mã BR | Quy tắc |
|---|---|
| BR-donhang-023 | Trả hàng chặn theo thứ tự: đã có đơn vị vận chuyển → đã trả hết → còn công nợ. |
| BR-donhang-024 | Sửa số lượng dòng sản phẩm chính tự kéo topping/quà tặng đi kèm theo đúng tỷ lệ; không được trả topping/quà khi sản phẩm chính chưa được trả. |
| BR-donhang-025 | Trả sản phẩm chính làm tụt mốc khuyến mại thì tổng số lượng quà cùng nhóm phải trả tối thiểu theo mốc mới; mất hoàn toàn điều kiện khuyến mại thì thu hồi toàn bộ quà. |
| BR-donhang-026 | Đơn còn tiền thừa do trả hàng phá vỡ mốc khuyến mại cấp đơn thì thu hồi/tính lại toàn bộ quà và chiết khấu voucher cấp đơn. |
| BR-donhang-027 | Sản phẩm quản lý lô bắt buộc chọn lô nhập lại khi trả; IMEI chọn đúng các mã muốn trả. |
| BR-donhang-028 | Thứ tự phân bổ hoàn tiền cố định: Điểm → Thẻ → Tiền mặt/Chuyển khoản, có trừ phần đã hoàn ở các lần trả trước. |

#### 4.8.4. Đề xuất nội dung Toast/Popup

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|---|
| 1 | Toast lỗi | Đơn đã trả hết hàng trước đó | "Không thể trả hàng do sản phẩm của đơn hàng đã được trả hết trước đó!" | "Không thể trả hàng do **sản phẩm đã được trả hết**." |
| 2 | Toast lỗi | Đơn còn công nợ | "Đơn hàng của bạn còn dư nợ, vui lòng thanh toán trước khi trả hàng!" | "Không thể trả hàng do **còn công nợ**. Vui lòng **thanh toán hết nợ trước**." |
| 3 | Popup xác nhận | Hoá đơn đã phát hành nhưng trạng thái thuế không hợp lệ/đang kiểm tra | "Đơn hàng này có trạng thái hoá đơn là không hợp lệ. Trả đơn hàng thì sinh ra đơn hàng mới?..." | "Hoá đơn đang **ở trạng thái không hợp lệ**. Trả hàng sẽ **tạo đơn hàng mới**. Tiếp tục?" |
| 4 | Popup xác nhận | Đơn chưa đẩy lên hoá đơn điện tử | "Đơn hàng này chưa được đẩy lên hoá đơn. Nếu bạn trả hàng thì đơn hàng này bị huỷ đi..." | "Đơn chưa phát hành hoá đơn. Trả hàng sẽ **huỷ đơn này**. Tiếp tục?" |
| 5 | Popup xác nhận | Đơn có hoá đơn mới tạo lập trên hệ thống hoá đơn điện tử | "Đơn hàng đã tồn tại hoá đơn mới tạo lập trên hệ thống HĐĐT EasyInvoice..." | "Đơn đã có hoá đơn mới trên hệ thống hoá đơn điện tử. Trả hàng sẽ **huỷ đơn này**. Tiếp tục?" |
| 6 | Popup xác nhận | Xác nhận trả hàng trước khi mở màn hoàn tiền | "Bạn chắc chắn muốn trả hàng. Đơn hàng trả hàng sẽ thành công khi hoá đơn điều chỉnh hợp lệ" | "Xác nhận trả hàng? Đơn trả thành công khi **hoá đơn điều chỉnh hợp lệ**." |
| 7 | Toast thành công | Trả hàng thành công | "Trả hàng thành công" | "Trả hàng thành công." |
| 8 | **Inline FE** | Chưa trả đủ số lượng tối thiểu sản phẩm khuyến mại | "Do hàng trả không đủ điều kiện khuyến mại, phải trả tối thiểu @quantity sản phẩm khuyến mại" | Inline FE — báo lỗi ngay dòng sản phẩm khuyến mại đó, bỏ toast. |
| 9 | **Inline FE** | Trả sản phẩm khuyến mại/topping khi chưa trả sản phẩm chính | "Phải trả sản phẩm \"@product\" trước khi trả sản phẩm khuyến mại của nó" | Inline FE — báo lỗi ngay dòng sản phẩm khuyến mại đó, bỏ toast. |
| 10 | Toast thông báo | Đơn không còn đủ điều kiện khuyến mại, thu hồi toàn bộ quà | "Đơn hàng không còn đủ điều kiện áp dụng CTKM, toàn bộ sản phẩm khuyến mại sẽ được thu hồi" | "Đơn **không còn đủ điều kiện khuyến mại**. Toàn bộ quà tặng sẽ được thu hồi." |
| 11 | Toast lỗi | Chưa chọn sản phẩm nào để trả | "Vui lòng chọn ít nhất một sản phẩm để trả hàng" | "Vui lòng **chọn ít nhất 1 sản phẩm** để trả hàng." |
| 12 | **Inline FE** | Sản phẩm quản lý lô chưa chọn lô nhập lại | "Sản phẩm \"@productName\" chưa chọn lô" | Inline FE — báo lỗi ngay ô chọn lô của dòng sản phẩm đó, bỏ toast. |
| 13 | Popup xác nhận | Bấm "Huỷ đơn hàng" trên phiếu trả (dùng chung FR-05 STT 1) | "Bạn có chắc chắn huỷ đơn hàng này?" | Dùng chung nội dung với FR-05 STT 1. |
| 14 | Popup có nút hành động | Đơn đã có đơn vị vận chuyển | "Đơn này đã có đơn vị vận chuyển nên không thể trả hàng tại đây. Vui lòng thực hiện hoàn hàng ở mục \"Đơn hoàn vận chuyển\"." | Tiêu đề "Thông báo". Nội dung: "Không thể trả hàng tại đây do **đơn đã có đơn vị vận chuyển**." Nút: "Đơn hoàn vận chuyển" / "Đóng". |

### 4.10. FR-10 — Danh sách đơn hàng & Chi tiết đơn hàng

#### 4.10.1. Bảng UI (bộ lọc Danh sách đơn hàng)

| Trường | Loại control | Mặc định | Ghi chú |
|---|---|---|---|
| Khoảng thời gian | Date range picker | Hôm nay | |
| Nhóm sản phẩm | Dropdown đa chọn | Trống | |
| Sản phẩm | Dropdown đa chọn, có "Chọn tất cả" | Trống | |
| Khu vực | Dropdown | Trống | Đổi nhãn theo ngành: "Trụ bơm/Vòi bơm" (Xăng dầu), "Hạng phòng/Phòng" (Lưu trú/Karaoke/Bi-a), mặc định "Khu vực/Bàn". |
| Bàn/Phòng | Dropdown | Trống | Chỉ hiện sau khi đã chọn Khu vực. |
| Nguồn đơn hàng | Dropdown đơn chọn | Tất cả | Giá trị: Tất cả, Đơn từ POS, Đơn từ hoá đơn bán ra, ShopeeFood. |

Đóng bộ lọc mà không bấm "Áp dụng" thì khôi phục lại bộ lọc trước đó; bấm "Đặt lại" xoá sạch toàn bộ bộ lọc bổ sung (giữ khoảng thời gian).

#### 4.10.2. Luồng xử lý

**Danh sách đơn hàng:** hiển thị theo 7 tab trạng thái (Tất cả, Đang xử lý, Hoàn thành, Huỷ, Thay thế, Đơn bị gộp, Đơn bị tách), mỗi tab hiện số lượng đơn. Có banner cảnh báo khi có hoá đơn lỗi hôm nay/hôm qua, bấm "Xem chi tiết" sang danh sách hoá đơn lỗi. Người dùng bấm vào thẻ đơn để mở Chi tiết đơn hàng.

**Chi tiết đơn hàng** gồm 3 khối: thông tin đơn (mã đơn, khách hàng, trạng thái, mã cơ quan thuế, hình thức thanh toán...), danh sách sản phẩm, và tổng kết (tổng tiền, các khoản giảm trừ, lịch sử trả hàng, lịch sử thanh toán).

**Nút hành động cuối màn** thay đổi theo trạng thái đơn: đơn chưa thanh toán hiện "Thanh toán"; đơn offline chưa đồng bộ hiện "Đồng bộ đơn hàng"/"Đồng bộ lại"; đơn đã huỷ hiện "Thêm đơn mới"; đơn ShopeeFood ẩn toàn bộ (thanh toán do đối tác xử lý).

**Menu thao tác** (góc trên phải Chi tiết đơn) gồm các mục điều hướng sang chức năng tương ứng tuỳ điều kiện và phân quyền: Đồng bộ đơn hàng, Sửa đơn hàng/Sửa khách hàng, Thay thế (FR-04), Thêm đơn mới, Thanh toán, Trả hàng (FR-08), Sao chép đơn hàng, Xoá đơn hàng (FR-06), Hoàn thành (đơn vận chuyển), Xem hoá đơn, In lại, Đồng bộ trạng thái (đơn ShopeeFood), Huỷ đơn hàng (FR-05), Huỷ gộp/Huỷ tách (FR-07). Đơn ShopeeFood chỉ còn: Đồng bộ offline, Sao chép, Xem hoá đơn, In lại, Đồng bộ trạng thái.

**Sao chép đơn hàng:** tạo đơn mới từ toàn bộ sản phẩm/lô/combo của đơn đang xem, không giữ lại mã đơn, giảm giá, khuyến mại, voucher của đơn gốc (ngành Lưu trú chỉ cho sao chép khi đơn Đã hoàn thành).

#### 4.10.3. Quy tắc nghiệp vụ (BR)

| Mã BR | Quy tắc |
|---|---|
| BR-donhang-029 | Xem Danh sách đơn cần quyền xem đơn hàng; xem Chi tiết đơn cần thêm quyền xem chi tiết đơn hàng. |
| BR-donhang-030 | Thanh toán đơn từ Chi tiết đơn: hệ thống kiểm tra lại hiệu lực khuyến mại trước khi cho thanh toán, có khuyến mại hết hạn/thay đổi thì chặn và báo (4.10.4 STT 3). Đơn còn công nợ không phải khách lẻ thì vào luồng thu nợ; còn lại vào luồng hoàn tất thanh toán. |
| BR-donhang-031 | Sao chép đơn tạo một đơn hoàn toàn mới, không giữ lại bất kỳ định danh nào của đơn gốc (để tránh dính dữ liệu đơn cũ). |
| BR-donhang-032 | Đơn offline có lỗi liên quan khách hàng (thiếu thông tin khách/số điện thoại/mã số thuế) hiện mục "Sửa khách hàng" riêng; sửa xong và có mạng thì hệ thống tự đẩy lại đơn. |

#### 4.10.4. Đề xuất nội dung Toast/Popup

| STT | Loại | Điều kiện kích hoạt | Nội dung hiện tại | Đề xuất nội dung mới |
|---|---|---|---|---|
| 1 | Banner | Có hoá đơn lỗi hôm qua/hôm nay trên Danh sách đơn | "Ngày @yesterday và ngày @today có @count hoá đơn lỗi" · "Ngày @today có @count hoá đơn lỗi" | "Có {count} hoá đơn lỗi ngày {ngày}." kèm liên kết "Xem chi tiết". |
| 2 | Toast lỗi | Bấm "Xem hoá đơn nháp" khi chưa kết nối hệ thống hoá đơn điện tử | "Bạn không thể xem trước hoá đơn" | "Không thể xem trước hoá đơn do **chưa kết nối hoá đơn điện tử**." |
| 3 | Toast lỗi | Thanh toán đơn chưa hoàn thành có khuyến mại hết hạn/thay đổi | "Khuyến mại đã thay đổi, một số ưu đãi không còn hợp lệ" | "Một số khuyến mại **đã thay đổi, không còn hợp lệ**. Vui lòng **kiểm tra lại giỏ hàng**." |
| 4 | Toast thành công | Thanh toán/Trả nợ thành công | "Thanh toán thành công" | "Thanh toán thành công." |
| 5 | Toast lỗi | Lỗi kết nối máy chủ khi đồng bộ 1 đơn | "Lỗi kết nối máy chủ" | "Không thể kết nối máy chủ. Vui lòng **thử lại**." |
| 6 | Empty state | Danh sách đơn trống / các tab Đồng bộ offline trống | "Không có đơn hàng nào" · "Không có đơn hàng chờ đồng bộ" · "Không có đơn hàng đang đồng bộ" · "Không có đơn hàng lỗi đồng bộ" | Giữ nguyên — đây là trạng thái rỗng, không phải lỗi. |
| 7 | Popup có nút hành động | Thay thế đơn đã có đơn vị vận chuyển (dùng chung FR-04 STT 5) | — | Dùng chung nội dung với FR-04 STT 5. |
| 8 | Toast lỗi | Thay thế đơn còn dư nợ (dùng chung FR-04 STT 6) | — | Dùng chung nội dung với FR-04 STT 6. |
| 9 | Popup xác nhận | Bấm "Hoàn thành" đơn vận chuyển | "Bạn muốn hoàn thành đơn hàng này? Hệ thống sẽ tạo hóa đơn ngay." | "Xác nhận hoàn thành đơn này? Hệ thống sẽ **tạo hoá đơn ngay**." |
| 10 | Toast thành công | Đồng bộ trạng thái đơn ShopeeFood thành công | "Đồng bộ trạng thái thành công" | "Đồng bộ trạng thái thành công." |

## 5. Luồng ảnh hưởng (Mobile App)

| Phân hệ bị ảnh hưởng | Tác động |
|---|---|
| Tồn kho (cache tại máy) | Thay thế/Huỷ đơn làm thay đổi tồn kho local; cần làm mới ngay sau khi hoàn tất để các màn khác (bán hàng, báo cáo) hiển thị đúng. |
| Dữ liệu Offline & đồng bộ | Xoá/Huỷ đơn offline phải đi qua cơ chế đồng bộ 2 chiều (đơn, khách hàng) và hàng đợi xoá, tránh mất dữ liệu khi mất mạng giữa chừng. |
| Bếp & In ấn | Huỷ món/huỷ đơn, tách đơn cần in phiếu huỷ/báo bếp đúng phần thay đổi, tránh bếp làm nhầm món đã huỷ. |
| Màn hình phụ (Dual Screen) | Giỏ hàng, khách hàng, mã thanh toán cần đồng bộ realtime khi đơn bị thay thế/gộp/tách. |
| Thống kê doanh thu | Mọi thao tác thay đổi đơn hàng (thay thế, huỷ, trả) cần báo lại hệ thống thống kê để số liệu doanh thu cập nhật đúng. |

*(Giữ ở mức khái quát theo đúng nguồn gốc nghiệp vụ; chưa có `impact.md` riêng cho tài liệu này — nếu cần phân tích ảnh hưởng chi tiết hơn tới các phân hệ khác, chạy `impact-analysis`.)*

## Câu hỏi mở

| Câu hỏi | Người trả lời |
|---|---|
| Nhánh "Thông báo sai sót" khi huỷ đơn đã phát hành hoá đơn hợp lệ hiện không truy cập được từ menu (do điều kiện ẩn nút xung đột) — đây là chủ đích (bỏ hẳn tính năng này trên Mobile) hay lỗi cần Dev vá lại luồng? | PO / Dev Mobile |
| Có cần đưa Toast "Khoảng trống so với Web" ở mục 1.4 (hàng loạt, Spa/Liệu trình, Ghép phòng lưu trú) vào roadmap bổ sung cho Mobile không? | PO |

## Lịch sử thay đổi

| Ngày | Người viết | Mô tả |
|---|---|---|
| 2026-12-31 | BA (viết lại từ tài liệu reverse-engineer) | Viết lại SRS đúng template công ty từ bản khảo sát mã nguồn gốc (26/12/2026); bỏ toàn bộ chi tiết kỹ thuật (API, file path, tên bảng/cột); đề xuất lại toàn bộ nội dung Toast/Popup theo đúng bộ quy tắc đã áp dụng cho Kho/Sản phẩm/Bán hàng/Đơn hàng/Hóa đơn (Web) — không gộp nhiều lỗi khác nhau thành 1 câu chung chung; áp dụng "Inline FE" cho lỗi validate 1 ô trên form đang mở. |
