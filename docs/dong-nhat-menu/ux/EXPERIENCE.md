---
name: EasyPOS Sidebar Menu — Đồng nhất thứ tự & nhóm
description: Information Architecture cho menu chính EasyPOS (Web sidebar + App mobile), áp dụng chung 1 thứ tự/cách nhóm cho mọi tài khoản.
status: draft
updated: 2026-12-01
sources:
  - EPB-25914 (Jira, nguồn tiếp nhận a.Phong)
  - file:.claude/skills/po-skill/base-knowledge.md (19 tab sidebar đã xác nhận)
---

## Foundation

- **Form-factor:** Đa nền tảng — Web (sidebar trái) và App mobile (menu chính). Cùng 1 thứ tự/cách nhóm logic, mỗi nền tảng tự quyết cách trình bày (sidebar vs bottom-nav/drawer) theo component đã có.
- **UI system:** Kế thừa 100% design system EasyPOS hiện có — xem {DESIGN.md}.
- **Phạm vi:** Chỉ đổi thứ tự + cách nhóm hiển thị menu. Không đổi tên tab, icon, hay nội dung bên trong từng module.

## Information Architecture

**Vấn đề hiện tại:** 19 tab hiển thị không theo thứ tự nhất quán giữa các tài khoản, không phân nhóm theo nghiệp vụ, khiến người dùng phải lướt tìm mỗi lần cần 1 module không nằm trong vài tab quen thuộc.

**Giải pháp:** 1 thứ tự + cách nhóm **cố định, áp dụng chung cho mọi tài khoản cùng cửa hàng** (không đổi theo người đăng nhập), nhóm theo luồng nghiệp vụ:

| # | Nhóm | Tab (giữ nguyên thứ tự trong nhóm) |
|---|---|---|
| — | *(ghim đầu, ngoài nhóm)* | Trang chủ |
| 1 | **Vận hành bán hàng** | Bán hàng · Đơn hàng · Hóa đơn · Đối soát giao dịch |
| 2 | **Hàng hóa** | Quản lý sản phẩm · Kho |
| 3 | **Khách hàng & Khuyến mãi** | Danh bạ · Quản lý Voucher · Quản lý thẻ |
| 4 | **Vận hành cửa hàng** | Chi nhánh · Quản lý ca · Quản lý khu vực · Bếp |
| 5 | **Tài chính & Báo cáo** | Quản lý thu chi · Báo cáo · Tờ khai thuế |
| 6 | **Khác** | Sàn TMĐT · Cài đặt |

`[ASSUMPTION]` Thứ tự tab *trong* mỗi nhóm giữ theo đúng thứ tự gốc ở base-knowledge.md (chưa có dữ liệu tần suất dùng thực tế để sắp lại) — nếu PM có số liệu tab nào được bấm nhiều nhất, nên ưu tiên tab đó lên đầu nhóm.

`[ASSUMPTION]` "Bếp" xếp vào nhóm Vận hành cửa hàng (không phải Vận hành bán hàng) vì đây là module vận hành nội bộ (quản lý khu bếp) chứ không phải bước trong luồng bán hàng trực tiếp — cần xác nhận lại với BA/PM nếu cách hiểu nghiệp vụ khác.

## Component Patterns

- **Group label** — 1 dòng tiêu đề nhỏ (vd "VẬN HÀNH BÁN HÀNG"), dùng text style phụ đã có trong design system, đặt ngay trên nhóm tab tương ứng. Không bấm được, chỉ là label phân vùng.
- **Separator** — đường kẻ mảnh hoặc khoảng trắng giữa các nhóm (tái dùng token spacing hiện có), không cần component mới.
- Mỗi tab giữ nguyên icon + label như hiện tại.

## State Patterns

- Nhóm hiển thị **luôn mở** (không collapse/accordion) — 19 tab chia 6 nhóm không quá dài để cần thu gọn, giữ đơn giản nhất. `[ASSUMPTION]` nếu sau này thêm tab mới khiến danh sách dài hơn, có thể cân nhắc accordion ở bản sau.
- Tab đang active vẫn theo đúng state highlight hiện có của hệ thống — không đổi.

## Interaction Primitives

- Bấm vào 1 tab → điều hướng như hành vi hiện tại, không đổi.
- Không có thao tác mới (không kéo-thả sắp xếp, không tùy biến theo cá nhân) trong phạm vi bản này.

## Accessibility Floor

- Group label dùng đúng tương phản màu đã đạt chuẩn của design system hiện tại (kế thừa, không cần kiểm tra lại từ đầu).
- Thứ tự đọc (screen reader / tab order trên web) đi theo đúng thứ tự hiển thị mới — nhóm nào hiện trước, đọc trước.

## Key Flows

**Chi — thu ngân ca sáng tại 1 cửa hàng F&B nhỏ.**

1. Chị Chi đăng nhập EasyPOS đầu ca, cần đối soát giao dịch tiền mặt ca trước.
2. Trước đây: menu hiển thị khác thứ tự mỗi lần chị đăng nhập ở các máy khác nhau trong quán — chị phải lướt mắt tìm "Đối soát giao dịch" nằm lẫn đâu đó giữa các tab không liên quan.
3. Sau khi đồng nhất: chị thấy ngay nhóm **"Vận hành bán hàng"** ở gần đầu menu (sau Trang chủ), trong đó có Bán hàng, Đơn hàng, Hóa đơn, Đối soát giao dịch đứng cạnh nhau — đúng các bước chị làm liên tục mỗi ca.
4. Chị bấm thẳng vào "Đối soát giao dịch", không cần dò tìm — đúng climax: tiết kiệm vài giây mỗi lần nhưng lặp lại hàng chục lần/ngày, hàng trăm tài khoản.

## Open Questions

- Số liệu tần suất bấm từng tab (nếu Analytics có) để tinh chỉnh thứ tự trong từng nhóm, thay vì giữ nguyên thứ tự gốc.
- Xác nhận lại cách xếp nhóm "Bếp" (xem assumption ở Information Architecture).
- App mobile có cần hiển thị group label dạng section-header trong drawer/bottom-sheet hay chỉ cần đúng thứ tự tab (không cần label nhóm) do màn hình nhỏ hơn Web?
