---
title: Chatbot Streaming (EasyPOS) — SRS
type: srs
feature: chatbot-streaming
status: draft
version: 1
created: 2026-11-27
updated: 2026-11-27
inputs: ["Hướng dẫn tích hợp Streaming (qua Kafka) — nội dung kỹ thuật do người dùng dán trực tiếp trong hội thoại (chưa có link Confluence tại thời điểm viết)", "Tài liệu mô tả truyền dữ liệu vào Ticket trong Chatbot (Confluence pageId 50698004)", "Tài liệu mô tả nghiệp vụ phần Chuyển tiếp lỗi từ Toast message sang Chatbot xử lý (Confluence pageId 50698097)", "Tài liệu kĩ thuật hướng dẫn tích hợp ChatBot (Confluence pageId 50698041)"]
confluence_page_id: 64531101
---

# Chatbot Streaming (EasyPOS)

## Lịch sử thay đổi tài liệu

| Ngày thay đổi | Vị trí thay đổi | Người viết | Mô tả thay đổi |
| :---- | :---- | :---- | :---- |
| 27/11/2026 | Toàn bộ | Thu Hồng (BA) | Tạo mới — chuyển hướng dẫn kỹ thuật tích hợp Streaming (Kafka) thành SRS nghiệp vụ áp dụng cho Widget Chatbot (PosBot) trên EasyPOS Web, tham chiếu các tài liệu nghiệp vụ Chatbot đã có trên Confluence. |
| 27/11/2026 | Mục 4 (toàn bộ luồng xử lý), Tài liệu liên quan, open-questions.md | Thu Hồng (BA) | Theo phản hồi người dùng: bỏ nhãn "FE:"/"BE:" trong các bảng luồng xử lý (chủ ngữ là Widget / Hệ thống AI thay vì nhãn kỹ thuật); bỏ câu hỏi mở về link Confluence của tài liệu nguồn (không cần thiết); đổi người chịu trách nhiệm của OQ-02, OQ-03 thành Dev (phối hợp cùng UX Design). |
| 27/11/2026 | Mục 1.2, 1.4, toàn bộ mục 4 | Thu Hồng (BA) | Theo phản hồi người dùng: gộp 2 actor hệ thống "Widget Chatbot (PosBot)" và "Hệ thống AI (DXT)" thành một actor duy nhất "Hệ thống Chatbot (PosBot)" ở mục 1.2; mọi "Phản hồi hệ thống" trong luồng xử lý và quy tắc nghiệp vụ chỉ còn nói "Hệ thống" làm gì, không tách theo Widget/Hệ thống AI — việc phân chia cụ thể phần nào do FE (widget) xử lý, phần nào do BE xử lý là quyết định kỹ thuật của đội Dev, không thuộc phạm vi quyết định của BA/SRS. |

## Tài liệu liên quan

| Tên tài liệu | Nguồn/Link |
| :---- | :---- |
| Hướng dẫn tích hợp Streaming (qua Kafka) | Nội dung kỹ thuật do người dùng cung cấp trực tiếp trong hội thoại |
| Tài liệu mô tả truyền dữ liệu vào Ticket trong Chatbot | https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698004 |
| Tài liệu mô tả nghiệp vụ phần Chuyển tiếp lỗi từ Toast message sang Chatbot xử lý | https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698097 |
| Tài liệu kĩ thuật hướng dẫn tích hợp ChatBot | https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698041 |
| Chatbot: Tài liệu tích hợp chung các bên (trang mục lục cha) | https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50697925 |

> Lưu ý phạm vi: giao thức Kafka (`chat.bot.{agent_id}.request` / `.response`) là hạ tầng dùng chung cho mọi bên tích hợp Chatbot (EasyPOS, EasyBook, EasyInvoice, Mobile). Tài liệu này chỉ mô tả **hành vi nghiệp vụ hiển thị cho người dùng trên Widget Chatbot (PosBot) của EasyPOS Web** khi bật chế độ streaming — không mô tả lại toàn bộ chi tiết giao thức Kafka (đã có ở tài liệu kỹ thuật nguồn), chỉ trích dẫn phần cần thiết để dev/QA kiểm chứng được hành vi.

## 1. Tổng Quan

### 1.1 Mục đích

Chức năng **Chatbot Streaming** được xây dựng nhằm cho phép Widget Chatbot (PosBot) hiển thị tiến trình xử lý và nội dung câu trả lời **theo từng phần ngay khi có**, thay vì bắt người dùng chờ im lặng tới khi toàn bộ câu trả lời xử lý xong mới hiển thị, giúp **người dùng EasyPOS Web** biết chatbot đang hoạt động, nhận được thông tin sớm hơn, chủ động dừng câu hỏi khi không còn cần, và luôn có hướng xử lý rõ ràng khi chatbot gặp lỗi hoặc xử lý quá lâu.

### 1.2 Đối tượng sử dụng

| Role | Mô tả |
| :---- | :---- |
| Người dùng EasyPOS Web | Thu ngân, nhân viên kho, quản lý cửa hàng... — đặt câu hỏi cho Chatbot (PosBot) trên EasyPOS Web, xem tiến trình xử lý và câu trả lời xuất hiện dần, có thể dừng câu hỏi đang xử lý. |
| Hệ thống Chatbot (PosBot) | Actor hệ thống — nhận câu hỏi, xử lý và trả về/hiển thị các sự kiện tiến trình, chữ xem trước, kết quả chính thức hoặc lỗi cho người dùng. Việc phân chia phần nào do widget hiển thị, phần nào do backend xử lý là quyết định kỹ thuật của đội Dev, không thuộc phạm vi SRS này. |

### 1.3 Phạm vi áp dụng

Áp dụng cho loại hình kinh doanh:
* Tất cả loại hình kinh doanh đang sử dụng EasyPOS (kế thừa phạm vi chung của Chatbot hiện có, không giới hạn theo ngành).

Áp dụng cho nền tảng: **Web** (EasyPOS Web — Widget Chatbot PosBot). Không mô tả hành vi trên EasyBook/EasyInvoice/Mobile dù dùng chung hạ tầng Kafka — các bên đó nằm ngoài phạm vi tài liệu này.

### 1.4 Tổng quan luồng nghiệp vụ (Business process)

```mermaid
flowchart TD
    A[Nguoi dung nhap cau hoi trong khung chat] --> B[Gui yeu cau voi che do streaming]
    B --> C[He thong xu ly]
    C --> D[Hien thi cac buoc tien trinh xu ly]
    D --> E[Hien thi cau tra loi dan tung doan]
    E --> F{Ket thuc luot hoi}
    F -- Co ket qua --> G[Hien thi cau tra loi chinh thuc]
    F -- Loi hoac het thoi gian cho --> H[Hien thi thong bao loi, cho thu lai]
    D -. Nguoi dung bam Dung .-> I[Gui lenh dung]
    E -. Nguoi dung bam Dung .-> I
    I --> J[Hien thi phan tra loi da sinh duoc, danh dau da dung]
    G --> K[Ket thuc luot hoi, mo lai o nhap de hoi tiep]
    H --> K
    J --> K
```

## 2. Yêu cầu người dùng

| US-ID | Vai trò | Mong muốn | Mục đích |
| :---- | :---- | :---- | :---- |
| US-01 | Người dùng EasyPOS Web | Thấy chatbot đang xử lý câu hỏi của mình theo từng bước (đang phân tích, đang tra cứu tài liệu, đang tổng hợp câu trả lời...) | Biết hệ thống chưa bị treo và biết chatbot đang làm gì trong lúc chờ |
| US-02 | Người dùng EasyPOS Web | Thấy câu trả lời của chatbot xuất hiện dần ngay khi có, thay vì phải chờ đến khi toàn bộ câu trả lời xử lý xong | Nhận được thông tin sớm hơn, giảm cảm giác chờ đợi |
| US-03 | Người dùng EasyPOS Web | Chủ động dừng một câu hỏi đang xử lý khi không còn cần câu trả lời đó nữa | Không phải chờ một câu trả lời mình không còn quan tâm, tránh tốn thời gian |
| US-04 | Người dùng EasyPOS Web | Nhận được thông báo rõ ràng, dễ hiểu khi chatbot gặp lỗi hoặc xử lý quá lâu, và có thể thử lại ngay | Biết hướng xử lý tiếp theo thay vì chờ không biết đến bao giờ |
| US-05 | Người dùng EasyPOS Web | Các câu hỏi mình gửi trong cùng một cuộc trò chuyện được trả lời đúng theo thứ tự đã hỏi | Không bị lẫn lộn câu trả lời giữa các câu hỏi liên tiếp |

## 3. Danh sách các chức năng

| FR-ID | Actor | Màn hình | Tên chức năng | Mô tả chức năng | Độ ưu tiên |
| :---- | :---- | :---- | :---- | :---- | :---- |
| FR-01 | Người dùng EasyPOS Web | Widget Chatbot (PosBot) | Hiển thị tiến trình xử lý | Hiển thị các bước xử lý hiện tại của chatbot (phân tích câu hỏi, tra cứu tài liệu, tổng hợp câu trả lời...) trong lúc chờ | P1 |
| FR-02 | Người dùng EasyPOS Web | Widget Chatbot (PosBot) | Hiển thị câu trả lời dạng streaming | Hiển thị chữ trả lời xuất hiện dần (xem trước), sau đó thay bằng câu trả lời chính thức khi hoàn tất | P1 |
| FR-03 | Người dùng EasyPOS Web | Widget Chatbot (PosBot) | Dừng câu hỏi đang xử lý | Cho phép người dùng chủ động dừng một lượt hỏi đang được xử lý | P2 |
| FR-04 | Người dùng EasyPOS Web | Widget Chatbot (PosBot) | Xử lý lỗi và hết thời gian chờ | Hiển thị thông báo thân thiện và cho phép thử lại khi lượt hỏi gặp lỗi hoặc quá hạn xử lý | P1 |
| FR-05 | Người dùng EasyPOS Web | Widget Chatbot (PosBot) | Xử lý tuần tự nhiều câu hỏi trong cùng phiên chat | Khoá không cho gửi câu hỏi mới cho tới khi câu hỏi trước (cùng phiên) đã có kết quả | P1 |

| Priority | Ý nghĩa |
| :---- | :---- |
| P1 | Bắt buộc, ảnh hưởng trực tiếp đến nghiệp vụ chính |
| P2 | Quan trọng nhưng có thể triển khai sau P1 |
| P3 | Có thể thực hiện ở phase sau |

## 4. Chi tiết các chức năng

### 4.1. FR-01 – Hiển thị tiến trình xử lý

#### 4.1.1. Màn hình chức năng

Khung hội thoại của Widget Chatbot (PosBot) — không có Figma riêng cho các trạng thái streaming tại thời điểm viết tài liệu `[ASSUMPTION — xem OQ-02]`.

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Khung hội thoại | Bong bóng tiến trình | Label/Icon động | Ẩn | — | Hiển thị nội dung `message` tương ứng bước xử lý hiện tại (vd "Đang phân tích câu hỏi...", "Đang tra cứu tài liệu...", "Đang tổng hợp câu trả lời..."); chỉ hiện bước mới nhất nhận được |
| 2 | Khung hội thoại | Bong bóng tiến trình — bước lạ | Label | Ẩn | — | Khi nhận bước xử lý ngoài danh sách đã biết hiện tại, vẫn hiển thị đúng nội dung `message` đi kèm, không báo lỗi/không chặn luồng (BR-stream-001) |

#### 4.1.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Giúp người dùng biết chatbot đang xử lý câu hỏi và đang ở bước nào trong lúc chờ câu trả lời |
| Điều kiện kích hoạt | Người dùng gửi câu hỏi ở chế độ streaming |
| Điều kiện tiên quyết | Yêu cầu đã được gửi thành công tới hệ thống, lượt hỏi chưa kết thúc |
| Điều kiện sau | Người dùng thấy được bước xử lý mới nhất cho tới khi có chữ trả lời đầu tiên hoặc lượt hỏi kết thúc |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Gửi câu hỏi cho chatbot | Hệ thống lần lượt hiển thị các bước xử lý (0–5 lần) theo tiến trình thực tế (phân tích câu hỏi → tra cứu tài liệu → tổng hợp câu trả lời...), luôn hiển thị bước mới nhất |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Câu hỏi không cần tra cứu tài liệu (vd câu chào hỏi) | Hệ thống có thể không hiển thị bước "tra cứu tài liệu"; một lượt hỏi có thể không có bước xử lý nào trước khi có chữ trả lời đầu tiên (BR-stream-002) |
| 1b | Hệ thống phát sinh một bước xử lý mới chưa có trong danh sách đã biết | Hệ thống vẫn hiển thị đúng nội dung `message` đi kèm (BR-stream-001) |

**Exception flow – Luồng lỗi**

Không có luồng lỗi riêng ở mức hiển thị tiến trình — lỗi chung của lượt hỏi xử lý ở FR-04.

#### 4.1.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-stream-001 | Danh sách bước xử lý (progress step) có thể mở rộng theo thời gian; Hệ thống phải hiển thị được nội dung `message` đi kèm một bước lạ (chưa có trong danh sách đã biết), không được báo lỗi hay dừng luồng. |
| BR-stream-002 | Không phải lượt hỏi nào cũng có đủ các loại sự kiện: câu hỏi đơn giản có thể không có bước tra cứu tài liệu; câu hỏi cần tra cứu thường chưa có chữ trả lời nào cho tới khi bước tra cứu hoàn tất. |

### 4.2. FR-02 – Hiển thị câu trả lời dạng streaming

#### 4.2.1. Màn hình chức năng

Khung hội thoại của Widget Chatbot (PosBot) — không có Figma riêng tại thời điểm viết tài liệu `[ASSUMPTION — xem OQ-02]`.

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Khung hội thoại | Bong bóng trả lời (xem trước) | Text, hiệu ứng hiển thị dần | Rỗng | — | Nối dần các đoạn chữ nhận được theo đúng thứ tự phát sinh; không chứa marker trích dẫn và không chứa ảnh (BR-stream-006) |
| 2 | Khung hội thoại | Bong bóng trả lời chính thức | Text (Markdown) + ảnh | — | — | Thay thế toàn bộ nội dung xem trước khi lượt hỏi có kết quả; có thể chứa ảnh dạng URL đã ký, mỗi ảnh một dòng riêng (BR-stream-003, BR-stream-006) |
| 3 | Khung hội thoại | Thông báo "Đang xử lý lại" | Label/Toast nhỏ trong khung chat | Ẩn | — | Hiện khi hệ thống phải xử lý lại lượt hỏi từ đầu, đồng thời nội dung xem trước đang hiển thị bị xoá (BR-stream-005) |

#### 4.2.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Hiển thị câu trả lời của chatbot ngay khi có, theo từng đoạn, rồi thay bằng câu trả lời chính thức duy nhất khi xử lý xong |
| Điều kiện kích hoạt | Lượt hỏi đang ở chế độ streaming và chưa kết thúc |
| Điều kiện tiên quyết | Yêu cầu đã gửi thành công; chưa nhận được kết quả chính thức hoặc lỗi |
| Điều kiện sau | Mỗi lượt hỏi kết thúc với đúng một nội dung trả lời chính thức hiển thị cho người dùng |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | — | Hệ thống hiển thị dần các đoạn chữ xem trước theo đúng thứ tự phát sinh, nối tiếp vào nội dung đang hiển thị, bỏ qua đoạn đến trùng hoặc đến sau thứ tự đã nhận (BR-stream-004) |
| 2 | — | Hệ thống thay thế toàn bộ nội dung xem trước bằng nội dung trả lời chính thức (gồm ảnh nếu có), đánh dấu lượt hỏi đã kết thúc (BR-stream-003) |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 2a | Hệ thống phải xử lý lại lượt hỏi từ đầu (vd sự cố kỹ thuật phía xử lý giữa chừng) | Hệ thống xoá nội dung xem trước đang hiển thị, hiển thị thông báo "đang xử lý lại", tiếp tục hiển thị chữ xem trước mới cho tới khi có kết quả chính thức (BR-stream-005); người dùng vẫn chỉ nhận đúng một kết quả chính thức cuối cùng |
| 2b | Một đoạn chữ xem trước bị gửi trùng hoặc đến muộn hơn thứ tự đã nhận | Hệ thống bỏ qua, không hiển thị lại và không làm sai thứ tự nội dung đã ghép (BR-stream-004) |

**Exception flow – Luồng lỗi**

Nếu lượt hỏi nhận được sự kiện lỗi thay vì kết quả chính thức, chuyển sang xử lý theo FR-04 (không hiển thị nội dung xem trước còn dang dở như kết quả).

#### 4.2.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-stream-003 | Nội dung trả lời chính thức luôn **thay thế toàn bộ** nội dung xem trước đã hiển thị cho lượt hỏi đó — không được nối/ghép nội dung chính thức vào sau nội dung xem trước. Mỗi lượt hỏi có đúng một nội dung trả lời chính thức. |
| BR-stream-004 | Các đoạn chữ xem trước và sự kiện tiến trình có thể đến trùng lặp; Hệ thống chỉ nhận đoạn mới (theo đúng thứ tự phát sinh), bỏ qua đoạn đã nhận hoặc đến sau thứ tự đã xử lý. Thứ tự phát sinh có thể bị nhảy cóc (thiếu một vài đoạn ở giữa) nhưng vẫn phải nhận các đoạn còn lại — không ảnh hưởng tới kết quả chính thức vì nội dung chính thức luôn là toàn văn. |
| BR-stream-005 | Khi hệ thống phải xử lý lại một lượt hỏi từ đầu (do sự cố kỹ thuật phía xử lý), Hệ thống phải xoá nội dung xem trước cũ đang hiển thị và không dùng lại — chỉ hiển thị nội dung xem trước mới phát sinh sau đó. Lượt hỏi vẫn chỉ kết thúc với đúng một kết quả chính thức. |
| BR-stream-006 | Nội dung xem trước không chứa ảnh và không chứa marker trích dẫn; chỉ nội dung trả lời chính thức mới có ảnh (dạng URL đã ký, có hạn sử dụng). Hệ thống không lưu các URL ảnh này lâu dài. |

### 4.3. FR-03 – Dừng câu hỏi đang xử lý

#### 4.3.1. Màn hình chức năng

Khung hội thoại của Widget Chatbot (PosBot) — không có Figma riêng tại thời điểm viết tài liệu `[ASSUMPTION — xem OQ-02]`.

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Khung hội thoại | Nút "Dừng" | Button/Icon | Hiện trong lúc lượt hỏi đang chờ hoặc đang nhận chữ xem trước | — | Bấm để gửi lệnh dừng lượt hỏi hiện tại; tự ẩn sau khi lượt hỏi kết thúc |
| 2 | Khung hội thoại | Nhãn "Đã dừng" | Label gắn vào bong bóng trả lời | Ẩn | — | Hiện khi lượt hỏi kết thúc do đã được dừng |

#### 4.3.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Cho phép người dùng chủ động dừng một câu hỏi đang xử lý khi không còn cần câu trả lời đó |
| Điều kiện kích hoạt | Người dùng bấm nút "Dừng" trong lúc lượt hỏi đang ở trạng thái tiến trình hoặc đang nhận chữ xem trước |
| Điều kiện tiên quyết | Lượt hỏi hiện tại chưa kết thúc |
| Điều kiện sau | Lượt hỏi kết thúc với nội dung là phần trả lời đã sinh được tính tới thời điểm dừng |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Bấm nút "Dừng" | Hệ thống gửi lệnh dừng cho lượt hỏi đang xử lý; ẩn nút "Dừng", chờ phản hồi kết thúc |
| 2 | — | Hệ thống trả kết quả chính thức kèm cờ đã dừng, nội dung là phần chữ đã sinh được tới lúc dừng, hiển thị kèm nhãn "Đã dừng" (BR-stream-007) |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Người dùng rời khỏi màn hình hoặc đóng khung chat trong khi lượt hỏi đang xử lý | Hệ thống tự động gửi lệnh dừng thay người dùng, theo cùng cơ chế nút "Dừng" |
| 1b | Lệnh dừng được gửi nhưng lượt hỏi đã xử lý xong trước đó | Hệ thống bỏ qua lệnh dừng (cố gắng tối đa, không đảm bảo), vẫn hiển thị kết quả chính thức bình thường, không gắn nhãn "Đã dừng" (BR-stream-007) |

**Exception flow – Luồng lỗi**

Không có luồng lỗi riêng.

#### 4.3.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-stream-007 | Lệnh dừng là cố gắng tối đa (best-effort): nếu lượt hỏi đã hoàn tất trước khi lệnh dừng tới nơi, lệnh dừng bị bỏ qua và người dùng vẫn nhận kết quả chính thức bình thường. Nếu dừng thành công, kết quả chính thức có cờ đã dừng và nội dung là phần chữ đã sinh được tới thời điểm dừng. |

### 4.4. FR-04 – Xử lý lỗi và hết thời gian chờ

#### 4.4.1. Màn hình chức năng

Khung hội thoại của Widget Chatbot (PosBot) — không có Figma riêng tại thời điểm viết tài liệu `[ASSUMPTION — xem OQ-02]`.

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Khung hội thoại | Thông báo lỗi | Text/Banner trong khung chat | Ẩn | — | Hiển thị thông điệp thân thiện tương ứng nguyên nhân (bảng exception flow bên dưới); không hiển thị mã lỗi/thông tin kỹ thuật thô cho người dùng |
| 2 | Khung hội thoại | Nút "Thử lại" | Button | Hiện kèm thông báo lỗi | — | Gửi lại câu hỏi vừa rồi với một lượt hỏi mới |

#### 4.4.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Đảm bảo người dùng luôn nhận được phản hồi rõ ràng khi lượt hỏi không thể hoàn tất, thay vì chờ vô thời hạn |
| Điều kiện kích hoạt | Hệ thống trả về sự kiện lỗi, hoặc không có bất kỳ sự kiện nào đến trong thời gian quy định |
| Điều kiện tiên quyết | Lượt hỏi đang ở trạng thái chờ (chưa kết thúc) |
| Điều kiện sau | Lượt hỏi kết thúc với thông báo lỗi thân thiện; người dùng có thể thử lại ngay |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | — | Hệ thống dừng chờ khi phát sinh lỗi, hiển thị thông báo thân thiện tương ứng nguyên nhân, hiện nút "Thử lại" (BR-stream-008) |
| 2 | Bấm "Thử lại" | Hệ thống gửi lại câu hỏi với một lượt hỏi mới (BR-stream-012), quy trình bắt đầu lại bình thường từ FR-01 |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Hệ thống phát hiện phần xử lý phía sau gặp sự cố và đang chuyển cho một tiến trình khác xử lý lại từ đầu | Hệ thống không báo lỗi trong khoảng thời gian chờ thêm (BR-stream-010), tiếp tục hiển thị trạng thái đang xử lý |

**Exception flow – Luồng lỗi**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
| :---- | :---- | :---- | :---- |
| 1b | Không có bất kỳ sự kiện nào đến trong khoảng 90 giây kể từ sự kiện gần nhất `[ASSUMPTION — ngưỡng cụ thể cần chốt, xem OQ-03]` | Thông điệp thân thiện chung `[ASSUMPTION — xem OQ-01]` | Hệ thống coi lượt hỏi như đã treo, tự gửi lệnh dừng (FR-03), hiện nút "Thử lại" (BR-stream-009) |
| 1c | Một lượt hỏi kéo dài quá tổng khoảng 180 giây mà vẫn chưa kết thúc `[ASSUMPTION — ngưỡng cụ thể cần chốt, xem OQ-03]` | Thông điệp thân thiện chung `[ASSUMPTION — xem OQ-01]` | Hệ thống coi lượt hỏi như đã treo, tự gửi lệnh dừng (FR-03), hiện nút "Thử lại" (BR-stream-009) |
| 1d | Lỗi do chatbot xử lý thất bại (`PROCESSING_FAILED`) | "Xin lỗi, đã có lỗi xảy ra khi xử lý câu hỏi của bạn. Bạn vui lòng thử lại nhé." `[ASSUMPTION — cần chốt nguyên văn, xem OQ-01]` | Hệ thống cho phép thử lại |
| 1e | Lượt hỏi vượt quá thời gian xử lý tối đa (`STREAM_TIMEOUT`) | "Câu hỏi này mất nhiều thời gian xử lý hơn dự kiến. Bạn thử hỏi lại hoặc rút gọn câu hỏi giúp mình nhé." `[ASSUMPTION — xem OQ-01]` | Hệ thống cho phép thử lại |
| 1f | Hệ thống kết thúc lượt hỏi mà không có kết quả chính thức (`NO_FINAL`) | "Xin lỗi, mình chưa đưa ra được câu trả lời cho câu hỏi này. Bạn thử lại giúp mình nhé." `[ASSUMPTION — xem OQ-01]` | Hệ thống cho phép thử lại |
| 1g | Hệ thống phía chatbot đang tắt/triển khai lại (`WORKER_CANCELLED`) | "Hệ thống đang được cập nhật, bạn vui lòng thử lại sau ít phút." `[ASSUMPTION — xem OQ-01]` | Hệ thống cho phép thử lại |
| 1h | Yêu cầu quá cũ hoặc hệ thống đang quá tải (`REQUEST_EXPIRED`) | "Hệ thống đang xử lý chậm hơn bình thường, bạn vui lòng thử lại sau." `[ASSUMPTION — xem OQ-01]` | Hệ thống cho phép thử lại sau |
| 1i | Hệ thống phía sau (mô hình ngôn ngữ, tra cứu) đang lỗi liên tục (`CIRCUIT_OPEN`) | "Hệ thống trợ lý đang gặp sự cố, bạn vui lòng thử lại sau ít phút." `[ASSUMPTION — xem OQ-01]` | Hệ thống cho phép thử lại sau |
| 1j | Lỗi chung của luồng xử lý (`STREAM_FAILED`, `STREAM_ABORTED`) | "Xin lỗi, đã có lỗi xảy ra. Bạn vui lòng thử lại nhé." `[ASSUMPTION — xem OQ-01]` | Hệ thống cho phép thử lại |
| 1k | Không có bất kỳ sự kiện nào từ Kafka (gửi yêu cầu thất bại, hoặc mất kết nối phía nhận) dù không có sự kiện lỗi nào | Thông điệp thân thiện chung, không hiển thị lỗi kỹ thuật thô `[ASSUMPTION — xem OQ-01]` (BR-stream-011) | Hệ thống hiển thị như một lượt hỏi lỗi, cho phép thử lại |

#### 4.4.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-stream-008 | Mọi sự kiện báo lỗi đều là sự kiện kết thúc của lượt hỏi, kể cả khi sự kiện đó không đi kèm các thông tin kỹ thuật thường có (vd đến trước khi lượt hỏi thật sự bắt đầu xử lý). Sau sự kiện lỗi, mọi sự kiện đến sau của lượt hỏi đó đều bị bỏ qua. |
| BR-stream-009 | Hệ thống phải tự giới hạn thời gian chờ ở hai mức: im lặng quá lâu giữa hai sự kiện liên tiếp, và tổng thời gian một lượt hỏi quá lâu — hết hạn ở mức nào cũng coi lượt hỏi là treo, tự gửi lệnh dừng và báo lỗi cho người dùng. |
| BR-stream-010 | Khi hệ thống xử lý lại một lượt hỏi từ đầu do sự cố kỹ thuật phía sau, phải cộng thêm khoảng 30 giây vào thời gian chờ trước khi coi lượt hỏi là treo thật sự (thời gian hệ thống cần để phát hiện sự cố và giao lại cho một tiến trình khác xử lý), cộng thêm thời gian xử lý lại thực tế — không được báo lỗi ngay khi vừa hết ngưỡng chờ thông thường (BR-stream-009) `[ASSUMPTION — khoảng 30 giây là giá trị gợi ý từ tài liệu nguồn, cần chốt chính thức, xem OQ-03]`. |
| BR-stream-011 | Ba tình huống không có bất kỳ sự kiện nào trên Kafka (hết thời gian chờ, gửi yêu cầu thất bại, mất kết nối phía nhận) đều phải hiển thị một thông điệp thân thiện cho người dùng, không hiển thị lỗi kỹ thuật thô. |
| BR-stream-012 | Mỗi lượt hỏi gửi đi phải có một định danh duy nhất; gửi lại cùng định danh của một lượt đã gửi có thể không được xử lý lại — muốn hỏi lại nội dung cũ phải tạo một lượt hỏi mới với định danh mới (áp dụng khi bấm "Thử lại" ở bước 2, mục 4.4.2 Main flow, và khi gửi câu hỏi tiếp theo ở FR-05). |

### 4.5. FR-05 – Xử lý tuần tự nhiều câu hỏi trong cùng phiên chat

#### 4.5.1. Màn hình chức năng

Khung hội thoại của Widget Chatbot (PosBot) — không có Figma riêng tại thời điểm viết tài liệu `[ASSUMPTION — xem OQ-02]`.

| STT | Thành phần | Tên trường | Loại control | Giá trị mặc định | Bắt buộc | Mô tả |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | Khung hội thoại | Ô nhập câu hỏi | Textbox | Rỗng | Có | Kiểu dữ liệu text tự do, không giới hạn ký tự đặc biệt; tối đa 500 ký tự theo cấu hình hội thoại chatbot hiện có (nguồn: mục "GIỚI HẠN KÝ TỰ", Confluence pageId 50698004 — áp dụng chung, không riêng cho streaming); bị khoá (vô hiệu hoá gửi) trong lúc lượt hỏi trước (cùng phiên chat) chưa kết thúc |

#### 4.5.2. Luồng xử lý

| Hạng mục | Mô tả |
| :---- | :---- |
| Mục đích UC | Đảm bảo các câu hỏi trong cùng một cuộc trò chuyện được xử lý đúng thứ tự, không chồng chéo |
| Điều kiện kích hoạt | Người dùng gửi câu hỏi mới trong khi câu hỏi trước (cùng phiên chat) chưa kết thúc |
| Điều kiện tiên quyết | Đang trong một phiên chat đã có lượt hỏi trước chưa hoàn tất |
| Điều kiện sau | Câu hỏi mới chỉ bắt đầu xử lý sau khi câu hỏi trước đã có kết quả chính thức hoặc lỗi |

**Main flow – Luồng chính**

| Bước | Hành động người dùng | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1 | Nhập và gửi câu hỏi trong khi câu hỏi trước (cùng phiên chat) chưa kết thúc | Hệ thống khoá ô nhập câu hỏi cho tới khi lượt trước kết thúc, xử lý tuần tự đúng thứ tự đã gửi (BR-stream-013) |
| 2 | — | Hệ thống mở lại ô nhập khi lượt trước kết thúc (kết quả chính thức hoặc lỗi), bắt đầu xử lý câu hỏi tiếp theo |

**Alternative flow – Luồng rẽ nhánh**

| Bước | Điều kiện | Phản hồi hệ thống |
| :---- | :---- | :---- |
| 1a | Người dùng có nhiều phiên chat khác nhau đang mở | Hệ thống xử lý các phiên chat khác nhau song song, không phải chờ nhau (BR-stream-013) |

**Exception flow – Luồng lỗi**

Không có luồng lỗi riêng.

#### 4.5.3. Quy tắc nghiệp vụ

| BR-ID | Quy tắc nghiệp vụ |
| :---- | :---- |
| BR-stream-013 | Các câu hỏi trong cùng một phiên chat được xử lý tuần tự, đúng thứ tự gửi — câu hỏi sau phải chờ câu hỏi trước kết thúc mới bắt đầu xử lý. Các phiên chat khác nhau được xử lý song song, độc lập với nhau. |

## 5. Luồng ảnh hưởng

Chưa có tài liệu Phân tích ảnh hưởng (`impact.md`) riêng cho nghiệp vụ này tại thời điểm viết tài liệu — khuyến nghị chạy `impact-analysis` trước khi triển khai. Theo các tài liệu nghiệp vụ Chatbot hiện có đã tham chiếu ở trên, streaming có khả năng ảnh hưởng tới:

* **Truyền dữ liệu vào Ticket trong Chatbot** (pageId 50698004) — hiện mô tả hợp đồng `chat_request`/`chat_response` ở chế độ không streaming (1 request → 1 response); khi bật streaming, nội dung dùng để tạo Ticket (`is_unanswered`, `ticket_title`, `ticket_description`) chỉ lấy từ sự kiện kết quả chính thức, không lấy từ nội dung xem trước.
* **Chuyển tiếp lỗi từ Toast message sang Chatbot xử lý** (pageId 50698097) — bảng mô tả `chat_request` ở tài liệu này đã có sẵn trường `is_streaming`; cần xác nhận lại luồng hiển thị hướng dẫn xử lý lỗi (bước 7–8 của tài liệu đó) có áp dụng hiển thị tiến trình/streaming hay không.
* **Tài liệu kĩ thuật hướng dẫn tích hợp ChatBot** (pageId 50698041) — phần tích hợp Toast lỗi gửi đến Widget cũng đi qua cùng kênh `chat_request`/`chat_response`, cần rà soát khi áp dụng đồng thời với streaming.
