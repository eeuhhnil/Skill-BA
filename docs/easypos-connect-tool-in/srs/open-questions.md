# Câu hỏi mở — EasyPos Connect (Tool In)

| # | Câu hỏi | Người chịu trách nhiệm | Liên quan |
| :---- | :---- | :---- | :---- |
| OQ-01 | Khi tải bộ cài update (FR-08) vượt quá timeout 30 phút, hệ thống xử lý thế nào (huỷ, báo lỗi, giữ nguyên bản cũ)? Code hiện không mô tả rõ hành vi này. | Dev phụ trách nhánh `vtuan/feat/tool-in-v3` | FR-08, srs.md §4.8.2 Exception flow |
| OQ-02 | `API_BASE_URL` hiện trỏ về địa chỉ LAN nội bộ (`http://192.168.1.54:3088/api`) — đã có kế hoạch/commit đổi về URL production (`https://api.easyposs.vn/api…`) trước khi phát hành bản build tiếp theo chưa? | Dev phụ trách nhánh `vtuan/feat/tool-in-v3`, cần anh Hoàng (CTO) duyệt trước khi release | Phụ lục C.2 #1 |
| OQ-03 | Mật khẩu người dùng đang lưu dạng văn bản thường trong DB cục bộ (`ep_user`) — có cần mã hoá (DPAPI) hoặc chuyển sang chỉ lưu refresh token không? Đây là quyết định ảnh hưởng bảo mật, nên xin ý kiến anh Hoàng (CTO). | Anh Hoàng (CTO) + Dev phụ trách | Phụ lục C.2 #2 |
