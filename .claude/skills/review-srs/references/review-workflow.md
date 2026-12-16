# Quy trình Review SRS

## 1. Tiếp nhận và xác định phạm vi

Xác định:
- Tài liệu cần review và phiên bản/trạng thái.
- Review toàn bộ hay theo phần.
- Mục đích: review nội bộ, review trước bàn giao, review edge case hay re-review.
- Tài liệu nguồn hiện có: brief, impact, wireframe, Figma, biên bản họp, SRS liên quan, quyết định đã chốt.

Nếu người dùng chỉ cung cấp SRS, vẫn review được phần nội tại; ghi rõ các phần không thể đối chiếu với nguồn ngoài.

## 2. Đọc tài liệu và dựng bản đồ nghiệp vụ

Trước khi bắt lỗi, xác định:
- Vấn đề/mục đích và phạm vi.
- Actor/role và nền tảng áp dụng.
- Các US, FR và quan hệ giữa chúng.
- Đối tượng nghiệp vụ chính (đơn hàng, sản phẩm, phiếu, ca, kho...).
- Trạng thái và chuyển trạng thái.
- Các thao tác làm thay đổi dữ liệu.
- Các cấu hình/điều kiện ảnh hưởng.
- Chức năng/module bị tác động.

Không suy diễn đối tượng hoặc trạng thái không xuất hiện trong nguồn.

## 3. Đối chiếu nguồn và phạm vi

- So sánh SRS với brief/impact/Figma/biên bản/SRS liên quan khi có. Đối chiếu chi tiết bảng UI với Figma làm ở bước 6.
- Tìm yêu cầu bị bỏ sót, nội dung thêm không có nguồn, khác biệt giữa các nguồn.
- Với SRS cải tiến, phân biệt rõ phần thay đổi và phần giữ nguyên.
- Nếu thiếu nguồn, ghi `Không đủ căn cứ đối chiếu`, không mặc định SRS sai.

## 4. Review cấu trúc và truy vết

- Mục đích có phản ánh đúng vấn đề và phạm vi không?
- US có đúng vai trò, mong muốn, mục đích không?
- Mỗi US có FR đáp ứng?
- FR ở danh sách có phần chi tiết tương ứng?
- BR có mã, được tham chiếu và không bị bỏ rơi?
- Luồng ảnh hưởng có nguồn và có phản ánh đủ thay đổi không?

Với chuẩn SRS Easypos:
- Giữ thứ tự các mục chính 1–5.
- Mỗi FR ở mục 3 có một mục 4.x tương ứng.
- Mã `US-NN`, `FR-NN`, `BR-{feature}-NNN` nhất quán, không tái sử dụng mã đã bỏ.
- Mỗi US truy vết được tới FR; BR được tham chiếu tại nơi áp dụng.

## 5. Review sâu từng FR

Với mỗi FR, review theo thứ tự:
1. Mục đích và điều kiện kích hoạt.
2. Actor và quyền thực hiện.
3. Dữ liệu đầu vào/đầu ra và ràng buộc.
4. Main flow.
5. Alternative flow.
6. Exception flow.
7. Business Rule.
8. Trạng thái trước/sau và ảnh hưởng dữ liệu.
9. Edge case.
10. Liên kết với FR/module khác.

Không chỉ đọc riêng từng FR. Kiểm tra quy tắc chung có bị mô tả khác nhau giữa các FR hay không.

## 6. Đối chiếu mô tả giao diện với Figma

Bắt buộc với mọi FR có bảng UI. Làm theo `ui-figma-check.md`:
1. Xác định màn chuẩn (bản Web) cho từng FR: link trong yêu cầu, link trong SRS, hoặc `figma-log.md`. Ảnh màn cũ chỉ là minh hoạ.
2. Đọc màn bằng Reqwise Figma MCP (`figma_status` → `figma_read` op `get_design_context` / `scan_text_nodes` / `screenshot`).
3. So hai chiều từng trường, nút, cột, trạng thái màn và câu thông báo theo bảng tiêu chí.
4. Áp quy ước SRS dự án để không báo nhầm.
5. Ghi các điểm không khớp vào bảng "Đối chiếu giao diện với Figma" của báo cáo; lệch về hành vi thì thêm câu hỏi xác nhận.

Không có Figma hoặc không kết nối được plugin → ghi FR vào "Phần chưa thể đánh giá", không kết luận bảng UI đúng hay sai.

## 7. Rà soát Edge Case bắt buộc

Với từng FR, lập danh sách tình huống phù hợp từ `edge-case-catalog.md`.

Tối thiểu phải tự hỏi:
- Dữ liệu rỗng, thiếu, sai định dạng, trùng hoặc vượt giới hạn thì sao?
- Đối tượng ở trạng thái khác dự kiến thì sao?
- Người dùng không có quyền hoặc quyền thay đổi giữa chừng thì sao?
- Cấu hình bật/tắt hoặc thay đổi thì ảnh hưởng thế nào?
- Thao tác lặp lại, thao tác đồng thời hoặc gián đoạn giữa chừng thì sao?
- Xử lý nhiều bản ghi có thể thành công một phần không?
- Dữ liệu lịch sử/đã phát sinh giao dịch có bị ảnh hưởng không?
- Có thao tác đảo ngược: hủy, hoàn, trả, khôi phục, sửa lại không?
- Các module liên quan có nhận cùng một kết quả không?

Phân loại kết quả:
- Đã được đặc tả.
- Chưa được đặc tả nhưng cần thiết.
- Cần xác nhận nghiệp vụ.
- Không áp dụng (nêu lý do).

Không tự quyết định kết quả của tình huống chưa có căn cứ.

## 8. Kiểm tra nhất quán xuyên tài liệu

So sánh:
- Tên gọi và định nghĩa đối tượng.
- Trạng thái và điều kiện chuyển trạng thái.
- Quyền theo vai trò.
- Quy tắc cấu hình.
- Công thức, số liệu và cách làm tròn.
- Điều kiện lưu/cập nhật/xóa.
- Hành vi ở thao tác đơn lẻ, hàng loạt, import và các đường thay đổi dữ liệu khác nếu nằm trong phạm vi.
- Web/App nếu cùng áp dụng.
- Các module có phụ thuộc.

## 9. Tổng hợp và phân loại finding

Mỗi finding phải:
- Có vị trí cụ thể.
- Nêu rõ bằng chứng.
- Mô tả rủi ro nếu không xử lý.
- Đề xuất câu hỏi hoặc hướng sửa.
- Có mức độ nghiêm trọng.
- Không gộp nhiều vấn đề độc lập thành một finding.

Nếu chỉ là câu hỏi chưa có câu trả lời, phân loại `Cần xác nhận`, không khẳng định là lỗi.

## 10. Kết luận

Chọn một:
- `Sẵn sàng bàn giao`: không còn blocker; các nội dung trọng yếu rõ và kiểm chứng được.
- `Cần sửa trước khi bàn giao`: có lỗi/thiếu sót có thể khiến triển khai hoặc kiểm thử sai.
- `Chưa đủ căn cứ đánh giá`: thiếu tài liệu/ quyết định quan trọng để kết luận.

Không lấy số lượng finding làm tiêu chí duy nhất. Một mâu thuẫn về trạng thái hoặc dữ liệu có thể nghiêm trọng hơn nhiều lỗi trình bày.

## 11. Re-review

Với từng finding cũ:
- Đã xử lý: nội dung mới giải quyết đúng vấn đề.
- Xử lý một phần: đã sửa nhưng còn thiếu điều kiện/kết quả/ngoại lệ.
- Chưa xử lý: nội dung cũ vẫn còn.
- Không còn áp dụng: phạm vi hoặc quyết định đã thay đổi, cần nêu căn cứ.

Sau đó chạy lại các checklist liên quan, đặc biệt là edge case, consistency và đối chiếu Figma ở các màn đã sửa.
