---
name: ba-elicit-requirements
description: Soan phan "BA lam ro yeu cau" (5 muc: Dac diem nguoi dung / Cau chuyen nghiep vu / Phan mem dap ung / Kho khan / Mong muon) de chen vao dau mo ta ticket Jira, dua tren yeu cau tho (Thong tin khach hang + Noi dung yeu cau) do Sale/KD gui vao. Dung khi user gui link/ma ticket Jira can "lam ro yeu cau", hoac chain tu jira-fetch khi ticket con tho/mo ho.
allowed-tools: Bash, PowerShell, Read, Write
user-invocable: true
argument-hint: "<jira-url-hoac-issue-key> [...nhieu ma cach nhau bang dau cach]"
---

# /ba-elicit-requirements — Soạn "BA làm rõ yêu cầu" (5 mục)

## Khi dùng

- User gửi 1 (hoặc nhiều) ticket Jira (link hoặc mã, vd `EPB-25079`) có nội dung yêu cầu còn thô — do Sale/KD/CSKH nhập dạng **"Thông tin khách hàng" + "Nội dung yêu cầu"** — và muốn diễn giải lại thành yêu cầu nghiệp vụ rõ ràng kiểu BA.
- Được chain từ `jira-fetch` (bước 5 trong SKILL.md của nó) khi ticket "dùng cho elicitation/làm rõ yêu cầu mơ hồ".
- User đưa một danh sách mã lấy từ JQL (vd `assignee = currentUser() AND resolution = Unresolved order by updated DESC`) và muốn làm rõ lần lượt từng mã.

## Mẫu thực tế (rút ra từ ticket thật của team — EPB-25079, EPB-22603, EPM-4156 — không tự bịa cấu trúc)

Ticket đã được BA làm rõ có `description` dạng (giữ nguyên Jira wiki markup: `*đậm*`, `_nghiêng_`):

```
BA làm rõ yêu cầu

*1. Đặc điểm người dùng:*

<Ai dùng phần mềm/ngành nghề gì, bối cảnh, hay gặp vấn đề ở đâu — ví dụ: "Người dùng sử dụng phần mềm EasyPOS, có nhu cầu ..., thường xuyên tại [màn hình/chức năng] ...">

*2. Câu chuyện nghiệp vụ:*

<Mô tả tình huống hiện tại dẫn đến yêu cầu, bằng ngôn ngữ nghiệp vụ thuần túy>

_Quy trình hiện tại:_

<Bước 1> -> <Bước 2> -> <Bước 3> -> ...

*3. Phần mềm đáp ứng:*

<Phần mềm hiện đã hỗ trợ gì>

Tuy nhiên, phần mềm chưa hỗ trợ <đúng khoảng trống đang gây ra yêu cầu — không rộng hơn, không hẹp hơn>.

*4. Khó khăn:*

<Hệ quả/chi phí nghiệp vụ cụ thể của khoảng trống trên: mất thời gian, dễ sai sót, phiền hà, rủi ro vận hành/thất thoát...>

*5. Mong muốn:*

<Kết quả nghiệp vụ người dùng muốn đạt được, nói theo góc nhìn người dùng — KHÔNG mô tả giải pháp/thiết kế kỹ thuật, đó là việc của bước sau>

==================================

{giữ nguyên văn phần gốc: "Thông tin khách hàng:", "Nội dung yêu cầu:", "Thông tin bổ sung:" (nếu có) — không sửa}
```

Với yêu cầu phức tạp hơn, nhiều vai trò liên quan (đã thấy trong ticket thật EPM-4156), có thể mở rộng mẫu trên — nhưng chỉ khi thực sự cần, không thêm cho đủ hình thức:
- Dùng `h2. 1. ...` thay cho `*1. ...*` làm tiêu đề mục.
- Thêm gạch đầu dòng liệt kê "Người dùng mục tiêu" nếu có nhiều vai trò (vd chủ cửa hàng / nhân viên / khách hàng).
- Thêm một câu `*Mục tiêu:*` ở cuối mục 5 tóm tắt giá trị nghiệp vụ đạt được.
- Thêm mục cuối `h2. BA cần làm rõ` liệt kê câu hỏi mở — **chỉ khi dữ kiện gốc thực sự chưa đủ để viết chắc một trong 5 mục**, mỗi câu hỏi phải nêu rõ cần ai trả lời (khách hàng/sale/kỹ thuật nội bộ).

**5 mục là khung tối thiểu, không phải khuôn cứng phải tách rời.** Ưu tiên ngắn gọn, đúng trọng tâm:
- Nếu mục 3 (Phần mềm đáp ứng) và mục 4 (Khó khăn) nói cùng một ý (đã có gì → thiếu gì → hệ quả gì), **gộp thành 1 mục** (vd "3. Phần mềm đáp ứng & Khó khăn") thay vì kéo dài thành 2 mục với nhiều gạch đầu dòng lặp ý nhau — khi gộp thì đánh lại số, mục Mong muốn trở thành mục cuối theo đúng thứ tự mới.
- Mỗi mục chỉ viết **ý chính**, không liệt kê hết mọi chi tiết/mọi tính năng liên quan nếu không phục vụ trực tiếp cho việc hiểu khoảng trống đang bàn.
- Nếu còn điểm chưa chốt được (vd phạm vi áp dụng "toàn bộ" là gì), mục 5 **không được khẳng định như đã chốt** — viết đúng phần đã rõ, phần chưa rõ đẩy sang `BA cần làm rõ` thành câu hỏi, không lấp liếm bằng câu chung chung.

## Processing steps

1. **Nhận input** — có thể là:
   - Link/mã ticket Jira (một hoặc nhiều, cách nhau bằng khoảng trắng/xuống dòng).
   - Nội dung "Thông tin khách hàng"/"Nội dung yêu cầu" user paste thẳng (chưa có ticket).
2. **Lấy dữ kiện gốc:**
   - Nếu là ticket Jira: chạy `powershell -ExecutionPolicy Bypass -File ../jira-fetch/scripts/fetch.ps1 -Url "<url>"` (dùng lại script của `jira-fetch`, cùng `JIRA_PAT`), rồi `Read` file JSON trả về, lấy `fields.description`.
   - Nếu `description` đã bắt đầu bằng dòng `BA làm rõ yêu cầu` → ticket này **đã được làm rõ rồi**. Báo cho user, hỏi có muốn viết lại từ đầu không (KHÔNG tự ý ghi đè nội dung đã có).
   - Trích đúng phần **"Thông tin khách hàng:"**, **"Nội dung yêu cầu:"**, **"Thông tin bổ sung:"** (nếu có) — đây là **nguồn dữ kiện duy nhất**, không lấy thêm từ đâu khác (comment, title...) trừ khi user chỉ định.
3. **Soạn 5 mục** theo mẫu ở trên, với nguyên tắc:
   - Mục 1–2: mô tả hiện trạng — ai, bối cảnh, quy trình hiện tại từng bước rõ ràng (`A -> B -> C`).
   - Mục 3: tách rõ "phần mềm đã hỗ trợ" và "chưa hỗ trợ" — phần "chưa hỗ trợ" phải khớp đúng khoảng trống đang gây ra yêu cầu. Đối chiếu với `docs/easypos-tong-quan-he-thong.md` (bản đồ 13 phân hệ + quy tắc quan trọng thật của hệ thống) để không viết sai/ngược quy tắc nghiệp vụ đã biết (vd nhầm chiều "Combo trừ tồn thành phần", "bật quản lý lô thì tắt IMEI", nguồn số liệu từng loại báo cáo...).
   - Mục 4: hệ quả nghiệp vụ **cụ thể** (không viết chung chung "bất tiện", "không tiện lợi").
   - Mục 5: mong muốn theo góc nhìn người dùng, không phải giải pháp kỹ thuật/thiết kế màn hình.
   - **Không tự bịa thêm dữ kiện** (số liệu, lý do, vai trò, ngành nghề...) không có trong "Nội dung yêu cầu"/"Thông tin bổ sung" gốc. Nếu thiếu dữ kiện để viết chắc một mục, để `<!-- cần hỏi lại KD/khách hàng: ... -->` ngay tại mục đó thay vì đoán — không âm thầm lấp đầy bằng suy diễn.
4. **Ghép kết quả:** `BA làm rõ yêu cầu` + 5 mục + dòng `==================================` + nguyên văn phần gốc (copy chính xác, không sửa một ký tự nào của "Thông tin khách hàng"/"Nội dung yêu cầu"/"Thông tin bổ sung").
5. **In toàn văn bản nháp ra cho user xem trước** — KHÔNG tự động ghi lên Jira.
6. Chỉ khi user xác nhận (Y) cho **đúng ticket đó**, lưu bản nháp ra file tạm rồi gọi:
   `powershell -ExecutionPolicy Bypass -File scripts/update-description.ps1 -Url "<url>" -DescriptionFile "<path-file-tam>"`
   để PUT mô tả mới lên Jira (dùng chung `JIRA_PAT`).
7. **Nhiều ticket (vd kết quả JQL):** lặp lại bước 1–6 cho từng mã, xác nhận **riêng từng ticket** trước khi ghi — không gộp xác nhận một lần rồi ghi hàng loạt.

## Bảo mật

- Dùng chung biến môi trường `JIRA_PAT` với `jira-fetch` — không bao giờ in token ra chat/log.
- Không tự động ghi đè mô tả ticket trên Jira khi chưa có xác nhận rõ ràng của user cho từng ticket cụ thể.
- Không xoá/ghi đè nội dung gốc ("Thông tin khách hàng"/"Nội dung yêu cầu") — luôn giữ nguyên bên dưới dòng phân cách.

## References

- `.claude/skills/jira-fetch/SKILL.md` — nơi fetch nội dung ticket gốc (script `fetch.ps1`, biến `JIRA_PAT`).
- `docs/easypos-tong-quan-he-thong.md` — bản đồ 13 phân hệ + quy tắc nghiệp vụ quan trọng của EasyPOS (nạp từ slide nội bộ 09/12/2026), dùng để đối chiếu khi viết/review mục 3 "Phần mềm đáp ứng" và mục "Khó khăn", tránh suy diễn sai nghiệp vụ thật.
