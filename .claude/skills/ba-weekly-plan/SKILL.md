---
name: ba-weekly-plan
description: Len ke hoach tuan/thang cho team BA tren trang Confluence bao cao tuan EasyPos — fetch dung nguon, ra soat trung lap voi Jira that, giu dinh dang rowspan hien co, doi chieu voi roadmap san pham. Dung khi user noi "len ke hoach tuan nay/tuan toi cho BA", "ra soat ke hoach thang", hoac dua link trang bao cao tuan/thang.
allowed-tools: Bash, PowerShell, Read
user-invocable: true
argument-hint: "<tuan/thang can len ke hoach> [link confluence nếu có]"
---

# /ba-weekly-plan — Lên kế hoạch tuần/tháng cho team BA

## Cấu trúc nguồn dữ liệu (quan trọng, dễ nhầm)

- Không gian Confluence: "Báo cáo tuần EasyPos" (trang gốc 55871471) → thư mục theo tháng (vd "2026/12" = trang kế hoạch tháng) → các trang báo cáo tuần con.
- Mỗi trang báo cáo tuần có bảng "1. Team BA" với cột: Người | Công việc tuần này | Ghi chú | **Kế hoạch tuần tới** | Dự kiến | Ghi chú.
- **Kế hoạch THẬT của 1 tuần nằm ở cột "Kế hoạch tuần tới" của báo cáo TUẦN TRƯỚC**, không phải ở báo cáo của chính tuần đó (báo cáo tuần đang diễn ra thường để trống, chưa ai điền). Luôn hỏi/xác nhận đang cần kế hoạch của tuần nào rồi lấy đúng báo cáo tuần liền trước nó — lỗi hay gặp: lấy nhầm báo cáo rỗng của tuần hiện tại.
- Trang kế hoạch tháng (vd "2026/12") là nơi mình tổng hợp lại thành bảng theo tuần (Người | Task), tách biệt với báo cáo tuần ở trên — đây là bản mình chủ động xây, không phải do team tự điền.

## Trước khi sửa bất kỳ trang nào

1. **Luôn fetch lại bản mới nhất ngay trước khi sửa** (`confluence-fetch`), kể cả khi mới đọc cách đó vài phút — người khác (đặc biệt Huệ Linh, BA Lead) có thể đã sửa trực tiếp trên Confluence.
2. **Tôn trọng định dạng/đổi tên mà người khác đã sửa thủ công** — không revert về bản cache cũ của mình. Ví dụ thực tế: ai đó đã đổi từ bảng có cột "Cần PO chốt giải pháp?" sang bảng rút gọn chỉ còn Người|Task, đổi tên mục "Backlog..." thành "Mã tồn được trong tháng...", gộp roadmap task thật (vd EPB-24916) thay cho ô tự do. Khi sửa tiếp, giữ nguyên style hiện tại, chỉ thêm đúng phần được yêu cầu.
3. Nếu phải chèn dòng mới vào bảng có `rowspan` (nhóm theo người), tăng đúng số `rowspan` và chèn `<tr>` đúng vị trí trong nhóm — không phá nhóm khác.

## Phân bổ người — nguyên tắc

- BA có kinh nghiệm: tải theo **độ phức tạp thật**, không theo số lượng ticket. Đọc mô tả đầy đủ (không chỉ tên ticket) để ước lượng — tên ticket ngắn có thể là việc tốn công (vd viết nội dung tooltip cho nhiều mục) hoặc việc nhỏ xíu.
- BA mới onboarding (<1 tháng): tối đa 1 task lớn HOẶC 2-3 task nhỏ/tuần. Giới hạn này **chỉ áp dụng cho BA mới**, không áp cho BA đã quen việc.
- Việc lớn/chiến lược (BA Lead đang chuyển vai trò, task cần tự nghiên cứu/chia phase): để tên người cụ thể (vd "Huệ Linh"), không gộp vào nhóm "BA" chung.
- Việc còn lại chia đều cho nhóm: có thể để nhãn gộp "BA" (rowspan) nếu muốn để BA Lead tự chia trong tuần, kèm gợi ý trong mô tả task — không bắt buộc phải gán cứng từng người nếu BA Lead đã nhận vai trò tự phân việc.
- Mỗi dòng task thêm cột "Cần PO chốt giải pháp?" (✅ Đã chốt / ⏳ Cần) nếu plan đang dùng định dạng đó — áp dụng cho MỌI ticket cần PO duyệt hướng giải pháp trước khi viết SRS chi tiết, không chỉ ticket lớn.

## Rà soát trùng lặp trước khi chốt 1 tuần (bắt buộc nếu user yêu cầu "rà lại")

1. Bulk JQL `key in (...)` lấy `status, assignee, updated` thật của MỌI ticket định đưa vào tuần đó.
2. So với báo cáo tuần trước ("Kế hoạch tuần tới" + "Công việc tuần này") xem ticket nào **đã có người thật sự đang làm** (không phải tên placeholder PM/PO mặc định) — nếu trùng, đổi sang ticket khác cùng độ ưu tiên, note rõ lý do thay thế ngay trong ô Task.
3. Nếu 1 ticket trong kế hoạch có **assignee thật khác** với người ghi trong báo cáo (ví dụ đang gán cho người A nhưng báo cáo ghi cho người B) → sửa đúng theo Jira thật, không theo trí nhớ/báo cáo cũ.

## Đối chiếu với Roadmap sản phẩm (khi có roadmap)

- Khi user đưa roadmap (vd roadmap năm), việc đầu tiên là liệt kê đúng các hạng mục **thuộc phạm vi BA** trong quý/tháng đang lên kế hoạch (không tự ý nhận luôn phần việc dev/squad khác).
- Soi backlog hiện có xem ticket nào đã khớp sẵn với hạng mục roadmap (dùng để ưu tiên kéo vào tuần/tháng gần nhất) — tìm theo từ khóa nội dung, không chỉ theo tên ticket (có ticket tên ngắn nhưng mô tả khớp đúng yêu cầu roadmap).
- Hạng mục roadmap chưa có ticket nào tương ứng → tạo mới (qua `jira-fetch` skill), gắn rõ nguồn gốc "theo roadmap <năm>, mục <tên>" trong mô tả.
- Hạng mục roadmap có nói rõ **loại trừ** (vd "F&B đã xong, không nằm trong lịch", "chỉ 5 loại hình: X, Y, Z...") → ticket nào rơi ngoài phạm vi đó thì to tag rõ "không thuộc phạm vi roadmap <năm>" khi để lại trong backlog, tránh nhầm là vẫn ưu tiên.

## Lấy đúng backlog để lên kế hoạch

Dùng JQL: `assignee = currentUser() AND status not in ("Done Test",Reject) and Approved = "Đã duyệt" AND resolution = Unresolved order by updated DESC` — field `Approved` (`customfield_11302` = "Đã duyệt") là nguồn sự thật cho "đã qua gate PO, sẵn sàng lên kế hoạch", **không dùng `summary ~ "mong muốn"` để lọc backlog kế hoạch** (xem chi tiết ở `ba-elicit-requirements/SKILL.md`) — đó chỉ là tín hiệu BA đã làm rõ xong, chưa chắc đã được PO duyệt.

## References

- `.claude/skills/confluence-fetch/SKILL.md` — fetch/ghi trang Confluence, bao gồm lưu ý port `:8090`.
- `.claude/skills/jira-fetch/SKILL.md` — fetch/tạo/sửa ticket Jira, 5 quy tắc bắt buộc khi tạo ticket mới.
- `docs/bao-cao-tuan-easypos/tong-hop-bao-cao-tuan-09-11-2026.md` — dữ liệu velocity lịch sử từng BA (nếu cần ước lượng khối lượng).
