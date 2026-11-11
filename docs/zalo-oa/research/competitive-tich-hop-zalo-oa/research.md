---
title: 'competitive research: Tích hợp Zalo OA'
type: 'competitive'
topic: 'Tích hợp Zalo Official Account (OA) — tính năng đối thủ đang đáp ứng'
decision: 'Chuẩn bị brief tính năng tích hợp Zalo OA cho EasyPOS — xác định đối thủ (KiotViet, Sapo, Nhanh.vn, Haravan, POS365, MISA eShop) đã đáp ứng tính năng gì để EasyPOS quyết định nên làm gì'
source: 'run'
status: draft
preset: 'standard (subagents=high)'
validation: 'normal'
created: '2026-11-05'
updated: '2026-11-05'
---

# competitive research: Tích hợp Zalo OA

**Decision this research serves:** Chuẩn bị brief tính năng tích hợp Zalo OA cho EasyPOS — xác định đối thủ (KiotViet, Sapo, Nhanh.vn, Haravan, POS365, MISA eShop) đã đáp ứng tính năng gì để EasyPOS quyết định nên làm gì.

_Sections are appended per the approved research plan; the executive summary is written last and placed here, first._

## Tóm tắt nhanh — tính năng tích hợp Zalo OA theo từng đối thủ

> Dừng ở mức tóm tắt theo yêu cầu người dùng (2026-11-05) — chưa chạy pass verify/synthesis đầy đủ của deep-recon. Chi tiết từng claim + nguồn nằm trong `digests/*.md`.

| Tính năng | KiotViet | Sapo | Nhanh.vn | Haravan | POS365 | MISA eShop |
|---|---|---|---|---|---|---|
| ZNS tự động (xác nhận đơn/thanh toán/trả hàng) | ✅ Native | ⚠️ Qua app eSMS (marketplace), không hẳn native | ✅ Native, nhưng chỉ loại "thông báo" | ✅ Native + có OA dùng chung (không cần OA riêng) | ❓ Chỉ nhắc trong blog, chưa xác minh | ⚠️ Nhắc trên blog marketing, chưa thấy trên help-center chính thức |
| Chat/CSKH 2 chiều qua OA | ✅ "Tin nhắn Zalo OA" (thủ công + tự động chúc mừng sinh nhật) | ✅ Chat OmniAI (hợp nhất đa kênh) | ❓ Có thể qua Vpage (sản phẩm chị em), chưa rõ thuộc core | ✅ Harasocial | ❌ Không tìm thấy | ✅ OCM — tạo đơn ngay trong khung chat |
| Chatbot tự động trả lời | ❌ Không tìm thấy | ✅ "Chatbot AI bám đuổi khách hàng" | ⚠️ Có ở Vpage, chưa rõ tích hợp vào core POS | ❌ Không xác nhận | ❌ Không tìm thấy | ❌ Không tìm thấy |
| Đồng bộ đơn hàng/sản phẩm | ⚠️ Một chiều (menu KiotViet → Mini App) | ⚠️ Một chiều (Zalo → Sapo FnB, tạo KH mới) | ⚠️ Chỉ qua bên thứ 3 (Abaha) | ⚠️ Chỉ qua bên thứ 3 (Abaha) | ❌ Không xác nhận | ✅ Hai chiều, tự động mỗi 15 phút + đồng bộ tay (qua OCM) |
| Broadcast / remarketing | ⚠️ Gửi thủ công trong "Tin nhắn OA" | ✅ Sapo Hub (qua eSMS), phân khúc theo hạng/lịch sử mua | ❌ Không xác nhận ở core | ✅ Chiến dịch Broadcast ZNS (khung giờ 6:00–21:30) | ❌ Không xác nhận | ⚠️ Nhắc trên blog, chưa xác minh kỹ |
| Zalo Mini App | ✅ Native (F&B gọi món + chấm công nhân viên) | ⚠️ Chỉ qua đối tác (Abaha, CNV Loyalty) | ⚠️ Chỉ qua đối tác (Abaha) | ⚠️ Chỉ qua đối tác (Abaha) | ❌ Không tìm thấy | ❌ Không tìm thấy |
| Tích điểm / thành viên qua Zalo | ✅ Xem điểm qua Zalo OA/Mini App | ✅ Hiện hạng thẻ/điểm trên menu OA (Sapo FnB) | ⚠️ Chỉ là trigger gửi ZNS khi đổi hạng, không phải cơ chế tích/đổi điểm | ❌ Không xác nhận | ❌ Không tìm thấy | ⚠️ Chỉ nhắc trong nội dung tin ZNS mẫu ("đã tích 10 điểm") |
| Quản lý follower OA (danh sách, gắn tag) | ❌ Không xác nhận | ❌ Không xác nhận riêng biệt | ❌ Không xác nhận | ❌ Không xác nhận (chỉ danh sách hội thoại) | ❌ Không tìm thấy | ❌ Không xác nhận |

**Chú thích:** ✅ xác nhận rõ (nguồn chính thức/first-party) · ⚠️ có nhưng hạn chế, qua bên thứ 3, hoặc chưa xác minh chắc · ❓ tín hiệu yếu, cần kiểm lại · ❌ không tìm thấy bằng chứng

**Vài điểm đáng chú ý:**
- **KiotViet** và **MISA eShop** là hai bên có tích hợp "sâu" nhất về mặt kỹ thuật — KiotViet có Mini App native, MISA eShop có đồng bộ 2 chiều tự động (OCM, mỗi 15 phút).
- **Sapo** mạnh nhất về remarketing/chatbot (Chat OmniAI + Sapo Hub), nhưng phần ZNS lại phụ thuộc app bên thứ 3 (eSMS), không phải cổng native.
- **Haravan** có bước đi khác biệt: cho phép gửi ZNS qua **OA dùng chung** của Haravan — merchant nhỏ không cần tự đăng ký/xác thực OA riêng mới dùng được ZNS.
- **Nhanh.vn** và **POS365** có tài liệu công khai mỏng nhất; POS365 gần như không có trang hướng dẫn chính thức nào về Zalo OA — nhiều kết quả tìm được thực ra là bài blog so sánh các công cụ Zalo khác, không phải tính năng của chính POS365.
- **Không bên nào** được xác nhận có tính năng quản lý/gắn nhãn follower OA rõ ràng, hay chatbot bán hàng tự động thực sự mạnh (ngoại trừ Sapo) — đây có thể là khoảng trống để EasyPOS cân nhắc.
- Chưa tìm được phản hồi người dùng (review/cộng đồng) nói cụ thể về tính năng Zalo OA của bất kỳ bên nào — chỉ có đánh giá chung chung về sản phẩm.

## Tài liệu setup tham khảo (theo thứ tự thực hiện)

Nguồn do team cung cấp (2026-11-06), đã đối chiếu nội dung — thứ tự đúng là trình tự setup cần làm tuần tự:

1. **Đăng ký & xác thực OA** — https://oa.zalo.me/home/documents/guides/khoi-tao-zalo-official-account_61 — tạo OA, nộp giấy phép kinh doanh, chờ duyệt 2-3 ngày làm việc. Có 2 loại OA: "Hồ sơ quảng cáo" (không cần giấy phép, không nhắn tin/broadcast/chatbot/gọi thoại) và "OA xác thực" (đầy đủ tính năng).
2. **API OA** — https://developers.zalo.me/docs/official-account/bat-dau/kham-pha — tài liệu dev cho nhắn tin CSKH/giao dịch/broadcast, webhook, quản lý follower (trang này là SPA, agent chưa đọc được nội dung đầy đủ, chỉ có bản đồ route).
3. **Setup ZBS Template Message** — https://zalo.solutions/business-message/guidelines/lo-trinh-bat-dau — **bắt buộc đã có OA xác thực** mới liên kết được. Trình tự: tạo tài khoản ZBS (quản lý số dư/chi phí) → tạo App (AppID) & liên kết → liên kết OA + uỷ quyền App → tạo mẫu tin & chờ duyệt → nạp tiền & gửi (qua API hoặc chiến dịch không cần code).
4. **API tin nhắn ZBS** — https://developers.zalo.me/docs/zbs-template-message/bat-dau/gioi-thieu-zbs-template-message — chưa đọc được nội dung (SPA chặn fetch).

**ZBS là gì (tổng hợp từ nguồn #1 và #3, #2/#4 chưa đọc được nội dung đầy đủ):** ZBS Template Message là dịch vụ nhắn tin trả phí, gửi theo **mẫu tin đã được Zalo duyệt trước**, tách biệt với OA miễn phí — cần tài khoản ZBS riêng để quản lý số dư, và chỉ liên kết được với **OA đã xác thực**. Chưa xác nhận được ZBS là viết tắt của gì, và quan hệ/khác biệt cụ thể với ZNS (Zalo Notification Service) chưa có nguồn xác nhận (2 trang có khả năng giải thích rõ nhất — #2 và #4 — là SPA nên fetch tự động không đọc được nội dung).

## Đề xuất lộ trình tích hợp cho EasyPOS (theo phase)

**Tiêu chí dẫn dắt:** (1) đáp ứng các tính năng cốt lõi mà đối thủ đã có — tránh thua thiệt cạnh tranh; (2) **không được gây lỗi kho/tồn/đối soát** — nguyên tắc xuyên suốt là phase nào càng động vào dữ liệu đơn hàng/tồn kho thì càng phải kiểm soát chặt, nên xếp theo thứ tự rủi ro tăng dần.

### Phase 0 — Nền tảng kết nối (không có tính năng nghiệp vụ, chỉ setup)
- Màn hình trong EasyPOS để merchant đăng ký/liên kết OA (hướng dẫn theo tài liệu #1), tạo App trên Zalo for Developers, liên kết OA vào App.
- Nhận & lưu webhook cơ bản: follow/unfollow OA, tin nhắn đến (chưa xử lý nghiệp vụ, chỉ log để chuẩn bị cho phase sau).
- **Rủi ro kho/tồn:** không có — phase này chưa đụng dữ liệu đơn hàng/tồn kho.
- **Đầu ra:** merchant kết nối được OA vào EasyPOS; đây là điều kiện tiên quyết cho mọi phase sau.

### Phase 1 — Thông báo giao dịch, 1 chiều, rủi ro thấp nhất (tách theo chi phí)

> ⚠️ Lưu ý về phí: **cả ZNS lẫn ZBS đều là dịch vụ trả phí** (mỗi loại cần nạp số dư riêng — ZNS: "nạp tiền vào số dư ZNS" theo tài liệu Nhanh.vn; ZBS: trừ phí vào "tài khoản ZBS" theo tài liệu #3). Thứ **miễn phí duy nhất** là tin nhắn OA gốc ("tin tư vấn") gửi cho khách **đã follow và tương tác trong 48h gần nhất** — không cần tài khoản/nạp tiền riêng, nhưng có giới hạn phạm vi gửi (không gửi được cho khách im lặng lâu ngày hoặc chưa từng nhắn OA). Số tiền cụ thể của ZNS/ZBS chưa được nghiên cứu (nằm ngoài phạm vi deep-recon lần này) — cần tra giá chính thức nếu cần quyết định ngân sách.

**1a — Bản miễn phí (làm trước):**
- Gửi xác nhận đơn/thanh toán/trả hàng dưới dạng **tin tư vấn OA thường** (API OA chuẩn, không qua cổng ZNS), áp dụng cho khách đã follow OA và vừa tương tác/đặt hàng trong vòng 48h.
- Không cần tài khoản ZNS, không cần nạp tiền, không cần xin phê duyệt mẫu tin riêng như ZNS.
- Giới hạn: không gửi được nếu khách chưa follow OA, hoặc đã quá 48h không tương tác — cần có phương án fallback (ví dụ: vẫn gửi SMS/email như hiện tại cho các trường hợp này).

**1b — Nâng cấp lên ZNS (làm sau, khi chấp nhận chi phí):**
- Khi cần gửi cho khách ngoài cửa sổ 48h hoặc chưa follow OA, nâng cấp sang ZNS (cần nạp số dư ZNS, mẫu tin được Zalo duyệt trước).
- **Vì sao vẫn cần tính tới:** đây là tính năng mà KiotViet, Haravan, Nhanh.vn đều đã có native — nếu chỉ dừng ở 1a, EasyPOS vẫn thua thiệt về độ phủ gửi tin so với đối thủ; 1b là bước để bắt kịp, không phải bắt buộc ngay từ đầu.
- Quản lý mẫu tin trong EasyPOS, theo dõi trạng thái gửi/nhận.

**Rủi ro kho/tồn (cả 1a và 1b):** bằng 0 — chỉ đọc dữ liệu đơn đã ghi nhận xong, không có đường ghi ngược vào bảng tồn kho/đơn hàng.

### Phase 2 — CSKH & giữ chân khách hàng (ghi dữ liệu khách hàng, chưa đụng tồn kho)
- Đồng bộ người theo dõi OA vào **bảng khách hàng có sẵn trong EasyPOS** (từ webhook follow/unfollow ở Phase 0) — không phải tích hợp hệ thống CRM ngoài.
- Nhắn broadcast/remarketing theo phân khúc khách hàng có sẵn trong EasyPOS (sinh nhật, khuyến mãi, nhắc hạng thành viên) — đọc dữ liệu khách hàng/lịch sử mua đang có, gửi ra ngoài.
- Hiển thị điểm tích luỹ/hạng thành viên qua OA (đọc dữ liệu loyalty hiện có trong EasyPOS, 1 chiều ra ngoài).
- **Rủi ro kho/tồn:** thấp — có ghi dữ liệu nhưng chỉ vào bảng khách hàng của EasyPOS, không chạm bảng tồn kho hay đơn hàng.

### Phase 3 — Bán hàng qua kênh Zalo (rủi ro cao nhất — cần cơ chế chống lỗi kho/tồn/đối soát)
Đây là phase khách đặt hàng trực tiếp qua Zalo (menu OA, Zalo Mini App, hoặc nút đặt lại trong tin ZBS) và đơn hàng phải trừ tồn kho thật — nên tách riêng, làm sau cùng, với các nguyên tắc bắt buộc:
- **Coi Zalo là một kênh bán hàng** dùng chung engine đồng bộ tồn kho đa kênh sẵn có của EasyPOS (nếu có), không viết luồng trừ tồn riêng cho Zalo.
- **Validate tồn kho tại thời điểm đặt** (không chỉ dựa vào bản sao tồn kho đã đồng bộ trước đó) + cơ chế giữ/nhả tồn khi khách đang thanh toán.
- **Đồng bộ catalog/giá/tồn** EasyPOS → Zalo theo chu kỳ ngắn + đẩy ngay khi có thay đổi lớn (bài học từ MISA eShop: đồng bộ 15 phút vẫn có khoảng hở gây bán vượt tồn).
- **Chống trùng đơn (idempotency):** mỗi đơn từ Zalo có mã giao dịch duy nhất, xử lý qua cùng cơ chế chống trùng đơn EasyPOS đang có cho các kênh khác (đề phòng webhook gọi lại/retry tạo đơn 2 lần).
- **Log đối soát:** ghi lại đầy đủ mốc thời gian tạo đơn Zalo → trừ tồn → xác nhận thanh toán, để truy vết nhanh khi phát hiện lệch tồn.
- **Rollout:** bật thí điểm cho một nhóm nhỏ merchant, theo dõi báo cáo lệch tồn/đối soát ít nhất 1 chu kỳ trước khi mở rộng toàn bộ.

### Phase 4 — Mở rộng nâng cao (tuỳ nhu cầu, không bắt buộc để cạnh tranh ngay)
- Chatbot tự động trả lời theo kịch bản (như Sapo) — khoảng trống hiện tại ở hầu hết đối thủ.
- Đồng bộ lead từ Zalo Ads vào module khách hàng của EasyPOS.
- **Tin nhắn ZBS Template** (cần setup riêng theo tài liệu #3/#4 ở trên, và chấp nhận thêm chi phí/tài khoản riêng) — chỉ cần khi có nhu cầu gửi tin ngoài phạm vi ZNS (ví dụ: loại mẫu tin ZNS không hỗ trợ, hoặc khối lượng/mục đích khác). Không cần cho các phase trước.

> ⚠️ [ASSUMPTION] Lộ trình trên giả định EasyPOS **đã có** cơ chế đồng bộ tồn kho đa kênh (multi-channel inventory) có thể tái sử dụng cho Phase 3; nếu chưa có, Phase 3 cần thêm một hạng mục dựng cơ chế này trước, và nên tách thành brief/SRS riêng vì độ phức tạp kỹ thuật cao hơn hẳn Phase 0-2.
