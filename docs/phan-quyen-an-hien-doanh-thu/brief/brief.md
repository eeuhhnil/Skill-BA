---
type: preliminary-solution
stage: 1
feature: phan-quyen-an-hien-doanh-thu
status: draft
lang: vi
owner: "Thu Hồng"
created: 2026-10-23
updated: 2026-10-23
source: "Jira EPM-4596 — https://jira-sds.softdreams.vn:8080/browse/EPM-4596"
changelog:
  - 2026-10-23 | updated: chốt giải pháp cuối — dùng lại quyền "Xem báo cáo" đã có, ẩn/hiện Trang chủ Web + 3 khối Mobile; resolved OQ-1,3,4,6
  - 2026-10-23 | updated: clarified existing report permission (Báo cáo) does not cover Trang chủ revenue; added OQ-6 reuse-vs-new-permission
  - 2026-10-23 | created preliminary solution
---

# Phân quyền ẩn/hiện doanh thu đối với tài khoản nhân viên — Preliminary Solution

## 1. Requirement Clarification

### 1.1 Customer Profile
Cửa hàng dùng EasyPOS có nhiều nhân viên, mỗi nhân viên có một tài khoản đăng nhập App riêng để thực hiện công việc bán hàng hằng ngày.

### 1.2 Business Story
Hiện tại, khi nhân viên đăng nhập App bằng tài khoản riêng, Trang chủ hiển thị khối chỉ số Doanh thu, Đơn hàng, Hóa đơn (kèm link "Xem báo cáo chi tiết") giống nhau cho mọi tài khoản — không phân biệt vai trò hay chủ cửa hàng muốn giới hạn ai được xem.
Current process: Nhân viên đăng nhập App → Trang chủ tải khối chỉ số (Doanh thu/Đơn hàng/Hóa đơn) → Nhân viên thấy được số liệu doanh thu dù chủ cửa hàng không chủ ý cho xem.

### 1.3 Current Software Coverage
Đã có:
- Trang chủ App hiển thị khối Doanh thu, Đơn hàng, Hóa đơn và link "Xem báo cáo chi tiết" cho tài khoản nhân viên.
- Phân quyền xem / kết xuất PDF / kết xuất Excel báo cáo — nhưng chỉ áp dụng cho màn Báo cáo.

Chưa có: phân quyền báo cáo nói trên không áp dụng cho khối chỉ số doanh thu hiển thị ở Trang chủ App — tài khoản nào đăng nhập cũng xem được doanh thu tại Trang chủ dù đã bị giới hạn quyền xem báo cáo.

### 1.4 Pain Points
Chủ cửa hàng không kiểm soát được ai xem được doanh thu trên Trang chủ App. Dù đã giới hạn quyền xem báo cáo cho một số nhân viên (ví dụ thu ngân, phục vụ), những nhân viên đó vẫn thấy được số liệu doanh thu qua Trang chủ — phân quyền báo cáo hiện có bị vô hiệu ở điểm này.

### 1.5 Desired Outcome
Chủ cửa hàng muốn phần mềm cho phép bật/tắt hiển thị doanh thu theo tài khoản nhân viên trên Trang chủ App, để chủ động kiểm soát ai được xem thông tin kinh doanh nhạy cảm.

## 2. Business Requirements

Hệ thống cần hỗ trợ ẩn/hiện doanh thu theo phân quyền tài khoản nhân viên. Yêu cầu chia thành 2 nhóm:

### 2.1 Mở rộng phạm vi áp dụng của quyền "Xem báo cáo" đã có
- **Không tạo quyền mới:** dùng nguyên quyền "Xem báo cáo" (xem/kết xuất PDF/Excel) đã có sẵn trong Phân quyền tài khoản — chỉ mở rộng nơi quyền này được kiểm tra.

### 2.2 Ẩn/hiện theo nền tảng
- **Mobile (Trang chủ App):** tài khoản không có quyền Xem báo cáo → ẩn cả 3 khối chỉ số (Doanh thu, Đơn hàng, Hóa đơn) trên Trang chủ App.
- **Web (Trang chủ):** tài khoản không có quyền Xem báo cáo → ẩn màn Trang chủ bản Web.
- Có quyền → hiển thị như hiện tại ở cả hai nền tảng.

**Mục tiêu:** Tài khoản không có quyền Xem báo cáo sẽ không thấy số liệu báo cáo/doanh thu ở Trang chủ Web lẫn 3 khối báo cáo ở Trang chủ Mobile, đồng bộ với giới hạn đã áp dụng cho màn Báo cáo.

## 3. Business Solution

Mở rộng phạm vi áp dụng của quyền "Xem báo cáo" đã có — hiện chỉ gate màn Báo cáo — sang thêm Trang chủ Web và khối báo cáo ở Trang chủ Mobile. Không bổ sung quyền mới.

**Solution components:**
- **User interface (UI):**
  - Mobile (App): không có quyền Xem báo cáo → ẩn cả 3 khối chỉ số (Doanh thu, Đơn hàng, Hóa đơn) trên Trang chủ App.
  - Web: không có quyền Xem báo cáo → ẩn màn Trang chủ (Web).
  - Có quyền → hiển thị như hiện tại.
- **Processing logic:** Trang chủ Web và 3 khối Trang chủ Mobile kiểm tra quyền "Xem báo cáo" (quyền đã có sẵn, không tạo mới) của tài khoản đang đăng nhập trước khi render.
- **Process:** Chủ cửa hàng dùng màn Phân quyền tài khoản hiện có (không cần màn mới) → bật/tắt quyền "Xem báo cáo" cho nhân viên → Mobile: 3 khối báo cáo trên Trang chủ App ẩn/hiện theo quyền; Web: màn Trang chủ ẩn/hiện theo quyền.

**Impact scope:**
- Không phát sinh quyền mới → không ảnh hưởng tới cấu trúc Phân quyền tài khoản hiện có, rủi ro thấp hơn phương án tạo quyền riêng.
- Quản lý ca, Thu chi vẫn hiển thị doanh thu nhưng chưa xác nhận có nằm trong phạm vi áp dụng hay không (xem OQ-2).

## 4. Open Questions (for the Stage 2 sign-off meeting)

| # | Question | Answered by | Status |
|---|----------|-------------|--------|
| 1 | Phạm vi ẩn — **Resolved:** ẩn cả 3 khối (Doanh thu, Đơn hàng, Hóa đơn) trên Mobile khi không có quyền Xem báo cáo, không ẩn riêng Doanh thu. Link "Xem báo cáo chi tiết" chưa được nhắc rõ — xem lưu ý Mục 5. | customer | [x] |
| 2 | Các màn hình khác: Quản lý ca, Thu chi có áp dụng phân quyền này không? (Trang chủ Web **Resolved** — có áp dụng, ẩn cả màn Trang chủ Web khi không có quyền; Báo cáo đã có phân quyền sẵn.) | customer | [ ] |
| 3 | Cách phân quyền — **Resolved:** dùng lại nguyên cơ chế phân quyền "Xem báo cáo" đã có (theo tài khoản, qua màn Phân quyền tài khoản hiện hành), không thiết kế cơ chế mới. | customer | [x] |
| 4 | Hiển thị khi ẩn — **Resolved:** ẩn hẳn khối/màn hình, không che số liệu. | customer | [x] |
| 5 | Tình huống thực tế: khách muốn che doanh thu/báo cáo với những nhân viên nào, vì lý do gì (ví dụ thu ngân hay phục vụ)? | customer | [ ] |
| 6 | Tái sử dụng hay tạo mới — **Resolved:** tái sử dụng quyền "Xem báo cáo" đã có, không tạo quyền riêng cho Trang chủ. | engineering + customer | [x] |

## 5. Notes for Stage 5
> Parking lot cho chi tiết nhỏ, dùng lại ở Stage 5.
- Jira EPM-4596 có đính kèm ảnh chụp Trang chủ App khoanh đỏ khối chỉ số (`image-2026-10-23-09-39-16-863.png`) — dùng làm tham chiếu khi thiết kế UI ẩn.
- Ticket priority: Low.
- "Ẩn màn Trang chủ Web" đang hiểu là ẩn toàn bộ trang Trang chủ bản Web (không chỉ khối chỉ số) — khác với Mobile (chỉ ẩn 3 khối, các phần khác của Trang chủ App vẫn hiển thị). Cần xác nhận lại với PO/khách ở buổi chốt Stage 2 nếu cách hiểu này không đúng ý.
- Link "Xem báo cáo chi tiết" trên Trang chủ App: chưa được xác nhận có ẩn theo cùng điều kiện hay không — giả định tạm: ẩn theo cùng quyền Xem báo cáo (vì bản chất là lối vào màn Báo cáo, đã bị quyền này chặn ở đích đến), xác nhận lại ở Stage 2.
