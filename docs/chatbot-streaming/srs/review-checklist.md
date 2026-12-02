---
title: Review checklist — Chatbot Streaming SRS
type: review
feature: chatbot-streaming
reviewed_file: docs/chatbot-streaming/srs/srs.md
reviewed_date: 2026-11-27
reviewer: Claude (SRS reviewer)
---

# Review checklist — Chatbot Streaming (EasyPOS) SRS

Chấm theo `.claude/skills/srs/assets/srs-checklist.md`. Mục: Đạt / Chưa đạt / Không áp dụng (N/A), kèm trích dẫn khi Chưa đạt.

## A. Cấu trúc

| # | Nội dung | Kết quả | Ghi chú / trích dẫn |
| :-- | :-- | :-- | :-- |
| 1 | Đủ các mục Lịch sử thay đổi · Tài liệu liên quan · 1 (1.1–1.4) · 2 · 3 · 4 · 5 | Đạt | Đủ cấu trúc, đúng thứ tự. |
| 2 | Lịch sử thay đổi có dòng cho lần sửa hiện tại | Đạt | Dòng 27/11/2026, Thu Hồng (BA), mô tả rõ. |
| 3 | Tài liệu liên quan dẫn tới đầu vào thực tế, link mở được | Chưa đạt (một phần) | Dòng 23–29: 3/4 dòng có link Confluence mở được. Dòng 25 ("Hướng dẫn tích hợp Streaming qua Kafka") không có link và ghi "(xem câu hỏi mở OQ-01)" — **trích dẫn sai**: OQ-01 trong `open-questions.md` là về "chốt nguyên văn thông báo lỗi", không liên quan đến việc xác nhận trang Confluence cho tài liệu nguồn Kafka. Câu hỏi đúng về việc này nằm ở dòng ghi chú cuối `open-questions.md` ("Tài liệu nguồn... chưa xác nhận có trang Confluence...") nhưng **không được đánh số OQ** nên không có người chịu trách nhiệm theo dõi. |

## B. Tổng quan

| # | Nội dung | Kết quả | Ghi chú |
| :-- | :-- | :-- | :-- |
| 4 | 1.1 nêu đủ mục đích · đối tượng · kết quả mong muốn | Đạt | Dòng 37. |
| 5 | 1.3 nêu rõ loại hình kinh doanh và nền tảng | Đạt | Dòng 49–52: tất cả loại hình, nền tảng Web. |
| 6 | 1.4 là bức tranh tổng quan, không chứa field/button | Đạt | Sơ đồ mermaid dòng 56–71, chỉ mô tả bước nghiệp vụ. |

## C. Truy vết

| # | Nội dung | Kết quả | Ghi chú |
| :-- | :-- | :-- | :-- |
| 7 | Mỗi US đọc được "Là...tôi muốn...để..." | Đạt | Bảng mục 2 có đủ 3 cột Vai trò/Mong muốn/Mục đích, tương đương cấu trúc này cho cả US-01..05. |
| 8 | Mỗi US có ít nhất 1 FR phục vụ, không FR mồ côi | Đạt | Ánh xạ 1-1: US-01↔FR-01, US-02↔FR-02, US-03↔FR-03, US-04↔FR-04, US-05↔FR-05. Không có FR dư. |
| 9 | Mỗi FR có đúng 1 mục 4.x cùng mã và tên | Đạt | FR-01..FR-05 ở mục 3 khớp tên với 4.1..4.5; không thiếu, không dư mục 4.x. |
| 10 | Mã ổn định, không trùng (US-NN, FR-NN, BR-{feature}-NNN) | Đạt | US-01..05, FR-01..05 liên tục không trùng/nhảy số. BR-stream-001..013 liên tục, không trùng, không nhảy số (001-002 ở FR-01, 003-006 ở FR-02, 007 ở FR-03, 008-012 ở FR-04, 013 ở FR-05). |
| 11 | Độ ưu tiên chỉ dùng P1/P2/P3 | Đạt | Dòng 87–91 chỉ dùng P1/P2. |

## D. Mô tả màn hình (4.x.1)

| # | Nội dung | Kết quả | Ghi chú |
| :-- | :-- | :-- | :-- |
| 12 | Trường nhập liệu nêu đủ max length/format/kiểu dữ liệu/ký tự cho phép | Chưa đạt | Dòng 303 (FR-05, "Ô nhập câu hỏi", Textbox) là trường nhập liệu thật sự duy nhất trong tài liệu nhưng không ghi max length/format/ký tự cho phép (cũng không ghi "không giới hạn"). Các control còn lại (label/button/bong bóng) là hiển thị, không áp dụng tiêu chí này. |
| 13 | Dropdown/combobox nêu nguồn dữ liệu và giá trị mặc định | Không áp dụng | Tài liệu không có control dạng dropdown/combobox. |
| 14 | Trường bắt buộc/không bắt buộc được đánh dấu | Chưa đạt (một phần) | Cột "Bắt buộc" toàn bộ tài liệu chỉ ghi "—", kể cả cho "Ô nhập câu hỏi" (dòng 303) là trường nhập liệu thật — nên đánh dấu rõ Có/Không thay vì để trống đồng loạt. |
| 15 | Có link Figma hoặc ảnh màn hình | Chưa đạt (có lý do) | Không có Figma/ảnh cho bất kỳ FR nào (4.1.1–4.5.1), nhưng được đánh dấu nhất quán bằng `[ASSUMPTION — xem OQ-02]` và OQ-02 trong `open-questions.md` liệt kê đúng cả 5 vị trí (4.1.1, 4.2.1, 4.3.1, 4.4.1, 4.5.1), có người chịu trách nhiệm (UX Designer). Chấp nhận được ở trạng thái draft theo đúng quy ước đã thống nhất. |

## E. Luồng xử lý (4.x.2)

| # | Nội dung | Kết quả | Ghi chú |
| :-- | :-- | :-- | :-- |
| 16 | Có Mục đích UC và Điều kiện kích hoạt | Đạt | Đủ cho cả 5 FR. |
| 17 | Main flow là happy case, bước đánh số liên tục | Đạt | Tất cả Main flow bắt đầu bước 1, liên tục. |
| 18 | Main flow không lặp validate FE / liệt kê lại trường đã nhập | Đạt | Không thấy lặp lại chi tiết trường UI trong các Main flow. |
| 19 | BR chỉ tham chiếu bằng mã, không chép lại nội dung | Đạt | Tất cả tham chiếu dạng "(BR-stream-0NN)", không chép lại nội dung quy tắc. |
| 20 | Alternative flow đánh số theo bước gốc, là trường hợp hợp lệ | Chưa đạt (một phần) | Dòng 268–269 (FR-04, bước 1a/1b: im lặng >90s, tổng >180s) đánh số đúng theo bước gốc nhưng kết quả lại dẫn tới "hiển thị thông báo lỗi" — không phải trường hợp hợp lệ như tinh thần mục này, thực chất nên nằm ở Exception flow (giống 1d–1k) thay vì Alternative flow. |
| 21 | Exception flow có thông báo hiển thị nguyên văn và hành động hệ thống | Chưa đạt (một phần) | Bảng Exception flow (dòng 274–283) có nguyên văn cho 1d–1k, nhưng 2 trường hợp lỗi do client tự phát hiện timeout (1a/1b, dòng 268–269) chỉ ghi chung chung "hiển thị thông báo lỗi" mà không trỏ rõ dùng thông báo/`error_code` nào trong bảng Exception flow (vd có trùng với STREAM_TIMEOUT ở 1e không) — thiếu liên kết tường minh. |
| 22 | Phân biệt FE/BE khi phản hồi liên quan quyền/dữ liệu | Đạt | Toàn bộ các luồng đều ghi rõ "BE:"/"FE:". |

## F. Quy tắc nghiệp vụ (4.x.3)

| # | Nội dung | Kết quả | Ghi chú |
| :-- | :-- | :-- | :-- |
| 23 | Mỗi BR được tham chiếu ít nhất 1 lần trong luồng/UI; không có BR tham chiếu mà không định nghĩa | Chưa đạt | **BR-stream-012** (dòng 293, FR-04 — ràng buộc "định danh duy nhất của lượt hỏi") được định nghĩa ở 4.4.3 nhưng **không được tham chiếu ở bất kỳ đâu** trong bảng UI (4.4.1) hay luồng xử lý (4.4.2) của FR-04. Chiều ngược lại (BR tham chiếu mà không định nghĩa) không phát hiện lỗi nào. |
| 24 | BR viết thành quy tắc kiểm chứng được, không mơ hồ | Chưa đạt (một phần) | BR-stream-010 (dòng 291) dùng cụm "chờ thêm một khoảng thời gian hợp lý" — không định lượng ngay trong BR; giá trị cụ thể ("khoảng 30 giây") chỉ nằm ở luồng xử lý (dòng 270, trường hợp 1c) và **không được đánh dấu `[ASSUMPTION]`** dù đây cũng là giá trị gợi ý chưa chốt (xem thêm mục H bên dưới). Các BR còn lại (001–009, 011–013) đều có điều kiện/kết quả rõ ràng, kiểm chứng được. |

## G. Luồng ảnh hưởng (5)

| # | Nội dung | Kết quả | Ghi chú |
| :-- | :-- | :-- | :-- |
| 25 | Liệt kê chức năng bị ảnh hưởng, khớp Phân tích ảnh hưởng nếu có | Đạt | Mục 5 (dòng 339–343) liệt kê 3 tài liệu nghiệp vụ Chatbot có khả năng bị ảnh hưởng, nêu rõ ảnh hưởng thế nào; minh bạch nêu rõ chưa có `impact.md` chính thức và khuyến nghị chạy `impact-analysis`. |

## H. Nhất quán

| # | Nội dung | Kết quả | Ghi chú |
| :-- | :-- | :-- | :-- |
| 26 | Tên trường/màn hình/thông báo thống nhất giữa UI/luồng/BR trong cùng FR | Đạt | Kiểm tra từng FR (FR-01: "bước xử lý"; FR-02: "nội dung xem trước"/"nội dung chính thức"/"đang xử lý lại"; FR-03: "Dừng"/"Đã dừng"; FR-04: "thông báo lỗi"/"Thử lại"; FR-05: "Ô nhập câu hỏi") — thuật ngữ dùng nhất quán giữa 3 nơi trong cùng FR. |
| 27 | Không mâu thuẫn với giải pháp sơ bộ/SRS cũ đã chốt | Đạt (N/A thực chất) | Theo `.memlog.md` dòng 1: đã tra Confluence, không có SRS nghiệp vụ streaming nào trước đó để đối chiếu/mâu thuẫn. Việc thu hẹp phạm vi còn Web/PosBot đã được ghi nhận có chủ đích trong Lịch sử thay đổi và dòng 31 (lưu ý phạm vi). |
| 28 | Không còn `[ASSUMPTION]`/câu hỏi mở chưa có người chịu trách nhiệm khi `status: final` | Không áp dụng | `status: draft` (dòng 5), chưa yêu cầu tiêu chí này. Ghi nhận: OQ-01/OQ-02/OQ-03 trong `open-questions.md` đều đã có người chịu trách nhiệm (UX/Content, UX Designer, BA+Dev) — sẵn sàng để theo dõi tới khi final. Tuy nhiên xem phát hiện ở mục A.3 và F.24: có 1 câu hỏi liên quan (xác nhận link Confluence nguồn) chưa được gán số OQ/người chịu trách nhiệm, và giá trị "~30 giây" (BR-stream-010) chưa được gắn `[ASSUMPTION]` dù cùng bản chất với OQ-03. |

## Tổng hợp đối chiếu `[ASSUMPTION]` ↔ `open-questions.md`

| Vị trí trong srs.md | Gắn thẻ | OQ tương ứng | Khớp? |
| :-- | :-- | :-- | :-- |
| Dòng 25 (Tài liệu liên quan) | Không có `[ASSUMPTION]`, chỉ ghi "(xem câu hỏi mở OQ-01)" | Trích dẫn OQ-01 | **Không khớp** — nội dung thực tế thuộc ghi chú cuối `open-questions.md` (chưa có mã OQ), không phải OQ-01 (OQ-01 nói về nguyên văn thông báo lỗi). |
| 4.1.1, 4.2.1, 4.3.1, 4.4.1, 4.5.1 (dòng 105, 149, 197, 241, 299) | `[ASSUMPTION — xem OQ-02]` | OQ-02 | Khớp — đúng 5 vị trí OQ-02 liệt kê. |
| 4.4.2, dòng 268 (90 giây) | `[ASSUMPTION — ngưỡng cụ thể cần chốt, xem OQ-03]` | OQ-03 | Khớp. |
| 4.4.2, dòng 269 (180 giây) | `[ASSUMPTION — ngưỡng cụ thể cần chốt, xem OQ-03]` | OQ-03 | Khớp. |
| 4.4.2, dòng 270 (30 giây, liên quan BR-stream-010) | **Không gắn thẻ** | OQ-03 có đề cập rõ "~30 giây" và BR-stream-010 | **Sót** — nên gắn `[ASSUMPTION — xem OQ-03]` như 2 dòng trên. |
| 4.4.2 Exception flow, dòng 276–282 (1d–1j) | `[ASSUMPTION — xem OQ-01]` (dòng 276 kèm "cần chốt nguyên văn") | OQ-01 | Khớp. |

## Kết luận từng mục A–H

- A: Đạt phần lớn, 1 lỗi trích dẫn (A.3).
- B: Đạt toàn bộ.
- C (Truy vết): Đạt toàn bộ — không trùng/nhảy mã, ánh xạ US↔FR↔4.x 1-1 đầy đủ.
- D: 2 điểm chưa đạt (trường nhập liệu thiếu định dạng/bắt buộc), 1 điểm chưa đạt có lý do (thiếu Figma, đã track OQ-02).
- E: 2 điểm chưa đạt một phần (phân loại alt/exception flow lẫn nhau, thiếu liên kết thông báo lỗi cho nhánh timeout).
- F (BR): 1 lỗi rõ ràng — BR-stream-012 mồ côi (định nghĩa nhưng không tham chiếu); 1 điểm BR mơ hồ chưa định lượng (BR-stream-010).
- G: Đạt.
- H (Nhất quán): thuật ngữ nhất quán tốt; nhưng phát hiện sai lệch giữa `[ASSUMPTION]`/trích dẫn OQ và `open-questions.md` ở 2 điểm (dòng 25 trích sai OQ-01; dòng 270 thiếu thẻ OQ-03).
