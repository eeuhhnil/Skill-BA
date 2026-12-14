---
name: create-jira-task
description: Tạo task Jira từ mô tả vấn đề/nhu cầu của khách hàng theo khung 5 phần (Đặc điểm khách hàng, Câu chuyện nghiệp vụ, Phần mềm đáp ứng, Khó khăn, Mong muốn). Dùng khi người dùng nói "tạo task jira", "tạo ticket", "tạo yêu cầu trên jira", "đẩy yêu cầu lên jira", hoặc dán nội dung mô tả nhu cầu khách hàng và muốn chuyển thành task Jira.
---

# Tạo task Jira từ mô tả nghiệp vụ

Mục tiêu: từ nội dung người dùng dán vào (hoặc từ tài liệu nghiệp vụ), soạn một task Jira rõ ràng theo **khung 5 phần** chuẩn, rồi tạo lên Jira (hoặc xuất bản nháp để dán tay).

- Khung mô tả chuẩn: [references/mo-ta-task.md](references/mo-ta-task.md)
- Ví dụ hoàn chỉnh (Ngừng kinh doanh sản phẩm theo từng kho): [references/vi-du-ngung-kinh-doanh-theo-kho.md](references/vi-du-ngung-kinh-doanh-theo-kho.md)

Đọc cả hai file trên trước khi soạn.

## Bước 1 — Thu thập đầu vào

Đầu vào có thể là: nội dung dán trực tiếp, link Confluence, hoặc đường dẫn file. Nếu chưa đủ, hỏi gọn (một lần) những mục còn thiếu:

1. **Project key** Jira (vd. `EP`) — bắt buộc để tạo thật.
2. **Loại issue** (mặc định: `Task`; có thể `Story`/`Improvement`/`Bug`).
3. **Assignee, Priority, Labels, Component, Epic/Parent, Sprint** — tùy chọn; không hỏi nếu người dùng không nhắc, để trống.

Không tự bịa số liệu, tên khách hàng, ví dụ thực tế. Chỉ dùng dữ kiện có trong đầu vào.

## Bước 2 — Soạn nội dung

1. **Summary** (tiêu đề): ≤ 100 ký tự, động từ + đối tượng + phạm vi, không chứa tên khách hàng. Vd: `Ngừng kinh doanh sản phẩm theo từng kho`.
2. **Description**: đúng 5 mục đánh số, giữ nguyên tên mục:
   1. Đặc điểm khách hàng
   2. Câu chuyện nghiệp vụ
   3. Phần mềm đáp ứng
   4. Khó khăn
   5. Mong muốn
3. Giữ nguyên câu chữ gốc của người dùng; chỉ chỉnh bố cục (xuống dòng, gạch đầu dòng, đánh số bước), sửa lỗi dính chữ/chính tả. Không rút gọn bỏ ý, không thêm ý mới.
4. Văn phong: tiếng Việt, ngắn gọn, mục "Mong muốn" nêu **kết quả mong đợi**, không áp đặt giải pháp giao diện.
5. Định dạng theo cú pháp Jira: ghi dưới dạng Markdown đơn giản (tiêu đề `##`, gạch đầu dòng `-`, đánh số `1.`) — công cụ MCP sẽ tự chuyển; nếu xuất nháp cho người dùng dán tay vào Jira Cloud/Server cũ thì dùng wiki markup (`h2.`, `*`, `#`) khi người dùng yêu cầu.

## Bước 3 — Duyệt trước khi tạo

Tạo issue là hành động hiển thị với cả team, **luôn đưa bản nháp cho người dùng duyệt** (Summary, loại issue, project, Description) và chỉ tạo khi họ đồng ý. Sửa theo góp ý rồi trình lại.

## Bước 4 — Tạo trên Jira

Thứ tự ưu tiên:
1. Công cụ MCP Jira/Atlassian đã kết nối (tìm bằng ToolSearch từ khóa `jira`, `atlassian`; ví dụ `createJiraIssue`, `jira_create_issue`). Nếu chưa có hoặc cần xác thực → báo người dùng kết nối Atlassian (claude.ai Connectors hoặc `/mcp`; với Jira nội bộ thì thêm `JIRA_URL` + token cá nhân vào `.mcp.json` cho server `mcp-atlassian`), **không xin token/mã xác thực trong chat**.
2. Nếu không dùng được MCP → xuất bản nháp ra file `jira-<slug-tieu-de>.md` (Summary + Description) trong thư mục làm việc để người dùng dán tay.

Sau khi tạo: trả về **issue key + link**; nếu tạo thất bại, nêu nguyên văn lỗi và đề xuất cách xử lý (sai project key, thiếu field bắt buộc, thiếu quyền...).

## Lưu ý

- Mỗi vấn đề một task. Nếu đầu vào chứa nhiều nhu cầu độc lập → đề xuất tách và hỏi người dùng.
- Không đính kèm dữ liệu nhạy cảm (mật khẩu, token, thông tin cá nhân khách hàng) vào task.
- Nếu người dùng sửa câu chữ trong bản nháp, giữ nguyên bản sửa ở các lần trình sau.
