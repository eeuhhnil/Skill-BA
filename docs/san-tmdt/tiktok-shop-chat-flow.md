# TikTok Shop – Tin nhắn, hội thoại với khách (draft luồng xử lý)

> Nháp phần luồng xử lý, viết tương tự cấu trúc Confluence "Phase 1a - Tin nhắn, hội thoại thông thường Zalo OA" (space EP, page 60569572), dựa trên TikTok Shop Partner API (Customer Service). Chưa có phần Tổng quan / User story / Danh sách chức năng / Màn hình — chỉ phần luồng để đọc trước.

## 4.1'. FR-01 (TikTok) – Đồng bộ tin nhắn TikTok Shop

| Hạng mục | Mô tả |
|---|---|
| Mục đích UC | Đưa tin nhắn giữa khách (buyer) và shop TikTok về EasyPOS |
| Điều kiện kích hoạt | Kết nối shop TikTok thành công; TikTok gửi sự kiện tới webhook của EasyPOS |

### Main flow

| Bước | Tác nhân | Phản hồi hệ thống |
|---|---|---|
| 1 | Hệ thống | Kết nối shop thành công thì lấy danh sách hội thoại hiện có: `GET /customer_service/202309/conversations` (`page_size` ≤ 20, lọc theo `conversation_status`: ALL/UNREAD/UNREPLIED...; API này không có tham số giới hạn theo số ngày như Zalo). Với mỗi `conversation_id` gọi `GET /customer_service/202309/conversations/{conversation_id}/messages` (`page_size` ≤ 10, `sort_field=create_time`) để lấy tin |
| 2 | Khách nhắn tin cho shop | TikTok gửi webhook **(14) New message** (`message_id`, `index`, `conversation_id`, `type`, `content`, `create_time`, `is_visible`, `sender.im_user_id`, `sender.role`) |
| 3 | Hệ thống | Xác định hội thoại theo `conversation_id`; hội thoại mới (chưa từng nhận) thì nhận thêm webhook **(13) New conversation**; lưu tin, đưa hội thoại lên đầu danh sách, tăng số tin chưa đọc |

### Alternative flow

| Bước | Điều kiện | Phản hồi hệ thống |
|---|---|---|
| 2a | Nhân viên trả lời từ TikTok Seller Center | Hệ thống lưu như tin shop gửi (`sender.role = SHOP` hoặc `CUSTOMER_SERVICE`), hiển thị như tin gửi từ EasyPOS |
| 2b | Tin tự động/chatbot của TikTok | `sender.role = SYSTEM` (tin hệ thống) hoặc `ROBOT` (Auto-Reply/FAQ do TikTok chạy) — hiển thị khác tin người thật, không coi là tin nhân viên gửi |
| 2c | Khách gửi card (ORDER_CARD, PRODUCT_CARD, LOGISTICS_CARD, COUPON_CARD, RETURN_REFUND_CARD) | Hệ thống nhận `content` dạng JSON (vd `{"order_id":"..."}`); gọi lại kèm `need_data=true` và/hoặc `need_plaintext=true` ở Get Conversation Messages nếu cần hiển thị đầy đủ (field `data`/`plaintext` không có sẵn trong webhook, phải gọi thêm API) |
| 2d | Hội thoại tự đóng do không ai phản hồi | Không có sự kiện riêng báo đóng — suy ra qua trạng thái hội thoại khi gọi lại Get Conversations |

### Exception flow

| Bước | Điều kiện | Phản hồi hệ thống |
|---|---|---|
| 1b | Lấy danh sách hội thoại/tin lỗi giữa chừng | Hệ thống giữ hội thoại đã lấy, vẫn nhận tin mới qua webhook |
| 3b | Vượt quota | Get Conversations/Get Conversation Messages giới hạn **10.000 request/ngày** (lỗi `45101004`) — cần cache, không poll dồn dập |

### Quy tắc nghiệp vụ

- **BR-tt1a-001**: Hội thoại tự đóng nếu khách không trả lời sau **6 giờ**; nhân viên (shop) không trả lời trong **7 ngày** thì hội thoại cũng tự đóng do không phản hồi.
- **BR-tt1a-002**: 3 vai trong hội thoại — `BUYER`, `SHOP`, `CUSTOMER_SERVICE` (nhân viên); 4 vai gửi tin — thêm `SYSTEM` (tin hệ thống) và `ROBOT` (chatbot TikTok). `im_user_id` chỉ để định danh trong chat, **không dùng tra đơn hàng** — phải dùng `buyer_user_id` (lấy qua Create Conversation hoặc Get Order Detail) để liên kết khách/đơn.
- **BR-tt1a-003**: API Customer Service **cần TikTok duyệt riêng** (ngoài việc xin scope `seller.customer_service`) — ISV phải có ≥1.000 seller ủy quyền hoặc ≥1 triệu call/ngày, và phải có sẵn màn Chat thật (không phải prototype) cùng màn Đơn hàng/Vận chuyển/Đổi trả tích hợp sẵn mới được duyệt. Khác Zalo OA (chỉ cần seller tự kết nối OA, không cần TikTok duyệt app riêng cho tính năng chat).

## 4.2'. FR-02 (TikTok) – Hội thoại TikTok Shop

### Main flow

| Bước | Hành động người dùng | Phản hồi hệ thống |
|---|---|---|
| 1 | Mở hội thoại | Gọi `GET .../messages` lấy tin (không tự đánh dấu đã đọc) |
| 2 | Hệ thống | Gọi `POST .../conversations/{conversation_id}/messages/read` (Mark Buyer Messages as Read) — tài liệu khuyến nghị gọi **trước khi** trả lời |
| 3 | Nhập tin, bấm Gửi | `POST /customer_service/202606/conversations/{conversation_id}/messages` (`type=TEXT`, `content`, `sender_role=CUSTOMER_SERVICE`) |

### Alternative flow

| Bước | Điều kiện | Phản hồi hệ thống |
|---|---|---|
| 3a | Gửi ảnh | Upload qua `POST Upload Image for Buyer Messages` lấy `url`, rồi gửi `type=IMAGE`, `content={url,width,height}` (giới hạn 10MB) |
| 3b | Gửi video | `type=VIDEO`, `content={vid}` (giới hạn 100MB; `vid` lấy từ đâu tài liệu chưa nêu rõ API upload riêng — cần hỏi TikTok support) |
| 3c | Gửi card (đơn hàng/sản phẩm/vận chuyển/coupon/đổi trả) | `type=ORDER_CARD/PRODUCT_CARD/LOGISTICS_CARD/COUPON_CARD/RETURN_REFUND_CARD`, `content` chỉ cần id tương ứng; riêng COUPON_CARD và RETURN_REFUND_CARD phải thỏa điều kiện nghiệp vụ (coupon đang chạy, đơn đủ điều kiện đổi trả) |
| 3d | Mở hội thoại mới với khách chưa từng chat | `POST Create Conversation` (`buyer_user_id`) — chỉ thành công nếu thỏa 1 trong 3 điều kiện: có hội thoại trong 30 ngày, khách có đơn trong 60 ngày, hoặc khách có lịch sử đổi trả |

### Exception flow

| Bước | Điều kiện | Thông báo | Phản hồi hệ thống |
|---|---|---|---|
| 3e | Lỗi `45109001` (vi phạm quy tắc hội thoại — hội thoại đã đóng/quá điều kiện) | Tương tự "quá hạn gửi tin" của Zalo | Khóa gửi, gợi ý mở lại qua Create Conversation nếu đủ điều kiện |
| 3f | Lỗi `45101006` | "Không gửi được: nội dung vi phạm chính sách" | Không gửi |
| 3g | Lỗi `45109003` (tạo hội thoại không đủ điều kiện) | — | Không tạo được hội thoại mới |

### Quy tắc nghiệp vụ

- **BR-tt2a-001**: Giới hạn nội dung — TEXT tối đa 2.000 ký tự; IMAGE tối đa 10MB; VIDEO tối đa 100MB; coupon card giới hạn QPS 0.5 req/s.
- **BR-tt2a-002**: Khác Zalo (free 48h / phí 48h–7 ngày / khóa sau 7 ngày) — TikTok không có khái niệm "tin có phí", chỉ có **đóng hội thoại** sau 6h khách im lặng hoặc 7 ngày shop im lặng; gửi lại thì phải qua Create Conversation nếu hội thoại đã đóng và hết điều kiện mở lại.

## Nguồn

- TikTok Shop Partner Center — API Reference > Customer service: [Customer Service API overview](https://partner.tiktokshop.com/docv2/page/customer-service-api-overview), [Get Conversations](https://partner.tiktokshop.com/docv2/page/get-conversations-202309), [Get Conversation Messages](https://partner.tiktokshop.com/docv2/page/get-conversation-messages-202309), [Send Message](https://partner.tiktokshop.com/docv2/page/send-message-202606), [Create Conversation](https://partner.tiktokshop.com/docv2/page/create-conversation-202309), [Mark Buyer Messages as Read](https://partner.tiktokshop.com/docv2/page/mark-buyer-messages-as-read-202309), [Message Types](https://partner.tiktokshop.com/docv2/page/6y23rc6a)
- Webhooks: [(13) New conversation](https://partner.tiktokshop.com/docv2/page/13-new-conversation), [(14) New message](https://partner.tiktokshop.com/docv2/page/14-new-message)
- Đối chiếu với Confluence EP page 60569572 (Phase 1a - Tin nhắn, hội thoại thông thường Zalo OA)
