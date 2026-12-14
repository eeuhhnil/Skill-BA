# Nguyên tắc ghi nội dung Toast / Popup

Dùng khi viết **thông báo hiển thị nguyên văn** trong SRS (Exception flow, bảng phản hồi hệ thống, bảng thông báo của FR) và khi rà soát nội dung toast/popup. Mục tiêu: mỗi thông báo trả lời ngắn gọn 3 câu hỏi — (1) chuyện gì vừa xảy ra, bằng ngôn ngữ người dùng, không phải mã lỗi; (2) vì sao, nêu đúng nguyên nhân nghiệp vụ; (3) giờ phải làm gì, hành động cụ thể.

## 1. Người đọc
Chủ hộ kinh doanh ngoài 40 tuổi, không quen máy tính, chỉ liếc toast 1–3 giây. Đọc lướt một lần phải hiểu ngay việc gì không làm được và cần làm gì. Không dùng thuật ngữ kỹ thuật (id, request, định dạng, đồng bộ, CSDL, batch, PPU…).

## 2. Chọn Toast hay Popup
| Dùng | Khi nào |
| --- | --- |
| **Toast** | Thông báo ngắn, người dùng không cần quyết định gì thêm (thành công, lỗi nhập liệu, lỗi chặn thao tác đơn giản). |
| **Popup** | Việc rủi ro cao / cần xác nhận; hoặc cần giải thích dài hơn giới hạn toast; hoặc **hệ thống đã có sẵn một tính năng khác giải quyết đúng nhu cầu thật** của người dùng → popup có nút hành động dẫn tới tính năng đó. |

**Nâng Toast → Popup có nút hành động:** chỉ khi tính năng đích đã có trong tài liệu nghiệp vụ; không bịa tính năng mới. Cấu trúc: tiêu đề "Thông báo" · lý do ngắn + gợi ý · nút hành động chính · nút phụ ("Đóng" hoặc lối thoát khác). Ghi rõ điều kiện hiện/ẩn nút (vd chỉ hiện khi có quyền; không có quyền thì đổi nội dung sang "Vui lòng liên hệ chủ cửa hàng…").

## 3. Giọng văn
- Trang trọng, lịch sự, dễ hiểu. Câu đầy đủ, có đối tượng rõ; không câu cụt, không khẩu ngữ.
- Dùng **"Vui lòng"**; **không** dùng "Hãy", "bạn", dấu chấm than, mẫu "Chưa … được".
- Không khẩu ngữ: "rồi", "lạ", "đi", "chưa xong", "không còn", "cái khác", "bị sai".
- Không đổ lỗi người dùng ("Bạn đã nhập sai" → "Số lượng không hợp lệ").
- Dùng từ chuẩn của phần mềm: "không thể", "không thành công", "không hợp lệ" (kèm lý do), "đã tồn tại", "bắt buộc", "vượt quá", "không đủ", "chưa hoàn thành", "đã bị xoá".
- Giữ đúng thuật ngữ như trên màn hình (vd "đơn vị tính chuyển đổi", "Kích hoạt lại"); một khái niệm một tên gọi trong cả tài liệu.

## 4. Mẫu câu chuẩn
| Tình huống | Mẫu |
| --- | --- |
| Lỗi chặn thao tác | "Không thể [làm việc] [đối tượng] do [nguyên nhân]." |
| Lỗi hệ thống | "[Việc] không thành công. Vui lòng thử lại hoặc liên hệ tổng đài." |
| Quy tắc dữ liệu | "[Trường] không được vượt quá N ký tự." · "[Đối tượng] đã tồn tại trên hệ thống." · "[Trường] phải lớn hơn 0." |
| Thiếu dữ liệu | "Vui lòng nhập/chọn [trường]." |
| Không tìm thấy | "[Đối tượng] không tồn tại hoặc đã bị xoá. Vui lòng tải lại trang." |
| Còn đơn chưa xử lý xong | "Không thể [việc] [đối tượng] do còn đơn hàng chưa hoàn thành." |
| Hết phiên | "Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại." |
| Thiếu quyền | "Tài khoản chưa có quyền thao tác này. Vui lòng liên hệ chủ cửa hàng." |
| Thành công | "[Việc] [đối tượng] thành công." |

## 5. Độ dài
| Loại | Mục tiêu | Tối đa |
| --- | --- | --- |
| Toast lỗi / cảnh báo | 8–12 chữ | 15 chữ |
| Toast thành công | 3–6 chữ | 8 chữ |
| Lỗi theo dòng khi import file | 4–10 chữ | 15 chữ |
| Nội dung popup | 15–20 chữ | 25 chữ |
| Nhãn nút | — | 5 chữ |

Cần giải thích dài hơn → nâng thành popup, không kéo dài toast.

## 6. In đậm
- In đậm **lý do** và **hướng dẫn** (việc người dùng cần làm) — phần người dùng cần nhất. **Không** in đậm vế báo sự việc ("Không thể…", "… không thành công") vì người dùng vừa thao tác nên đã biết.
- Hướng dẫn in đậm trọn cụm: "Vui lòng **tải lại trang và mở lại phiếu**".
- Câu quy tắc tự là hướng dẫn thì in đậm quy tắc: "**Giá bán phải lớn hơn 0**".
- Tối đa 2 cụm/câu; không in đậm cả câu.
- Ví dụ: "Không thể lưu kho do **hết phiên đăng nhập**. Vui lòng **đăng nhập lại**."
- **Ngoại lệ:** lỗi theo dòng trong file kết quả import (hiển thị ngay cạnh dòng dữ liệu) → giữ dạng nhãn ngắn, **không in đậm**, không thêm "Vui lòng".

## 7. Nội dung: đúng và cụ thể
- **Không bịa hoặc che nguyên nhân.** Lỗi kỹ thuật người dùng không tự gây ra vẫn nêu đúng việc không làm được, nguyên nhân thật bằng lời thường, và hành động khớp nguyên nhân (hết phiên → đăng nhập lại; không nhận ra đối tượng đang sửa → tải lại trang và mở lại).
- **Hướng dẫn cụ thể, không thừa.** Không "Vui lòng kiểm tra lại" chung chung; bỏ vế đuôi hiển nhiên ("rồi lưu lại", "rồi thử lại"); câu quy tắc đã tự nói cách sửa thì không thêm "Vui lòng".
- **Không thêm quy tắc/nguyên nhân không có trong SRS hoặc nguồn.** Chỗ cần thêm thì ghi `[cần Dev bổ sung …]` / `[cần Dev trả thêm dữ liệu]` / `[cần xác nhận …]`, không tự điền.
- **Ưu tiên giữ câu gốc**: câu đang dùng đã rõ nghĩa, đúng, đủ ngắn thì giữ nguyên, chỉ thêm in đậm. Chỉ viết lại khi câu gốc có lỗi thật: mã thô (`UNAUTHORIZED`), sai nghĩa, mơ hồ, thiếu hướng dẫn, sai chính tả, lộ thuật ngữ kỹ thuật.
- Giữ nguyên placeholder `{0}`, `{1}`…; dữ liệu mới cần hiển thị ghi rõ là cần BE trả thêm.

## 8. Câu dùng chung
- Tình huống lặp lại (hết phiên, không tìm thấy, trùng mã/tên, còn đơn chưa hoàn thành, thiếu quyền, lỗi hệ thống…) dùng **đúng một mẫu câu** ở mọi FR và mọi phân hệ.
- Mã lỗi khác nhau nhưng cùng nội dung → dùng chung 1 câu và ghi chú đề nghị Dev hợp nhất mã.
- Cùng một tình huống thì giữ cùng ý với các trang nghiệp vụ khác đã chốt.

## 9. Tự kiểm trước khi chốt
1. Đọc lướt một lần có hiểu ngay chuyện gì xảy ra và cần làm gì không?
2. Có đúng mẫu câu, đúng độ dài, không "Hãy/bạn/!/khẩu ngữ/thuật ngữ kỹ thuật/mã thô"?
3. In đậm đúng chỗ (lý do + hướng dẫn), tối đa 2 cụm?
4. Có thông tin nào tự bịa không? Chỗ thiếu đã gắn `[cần …]` chưa?
5. Có trùng với một câu dùng chung đã có không (nếu có thì dùng lại)?
6. Nếu đang là toast mà đã có tính năng khác giải quyết đúng nhu cầu → cân nhắc nâng thành popup có nút hành động.
