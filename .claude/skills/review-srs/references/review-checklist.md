# Checklist Review SRS nghiệp vụ

Dùng các trạng thái `Đạt / Chưa đạt / Cần xác nhận / Không áp dụng`. Mỗi mục `Chưa đạt` phải có vị trí và bằng chứng.

## A. Tổng quan và phạm vi

- [ ] Mục đích mô tả đúng vấn đề hiện tại và kết quả mong muốn.
- [ ] Phạm vi bao gồm và ngoài phạm vi được phân định.
- [ ] Đối tượng sử dụng/Actor được xác định rõ.
- [ ] Loại hình kinh doanh, nền tảng, chi nhánh/kho hoặc phạm vi dữ liệu áp dụng được nêu nếu có liên quan.
- [ ] Phân biệt phần mới, phần thay đổi và phần giữ nguyên.
- [ ] Luồng nghiệp vụ tổng quan phản ánh đúng quy trình, không sa vào chi tiết UI.

## B. User Story và truy vết

- [ ] US thể hiện đúng vai trò, mong muốn, mục đích.
- [ ] US không phải mô tả giải pháp hoặc thao tác UI thuần túy.
- [ ] Mỗi US có ít nhất một FR đáp ứng.
- [ ] FR không nằm ngoài phạm vi US hoặc yêu cầu đã xác nhận.
- [ ] Mã US/FR/BR nhất quán, không trùng hoặc tái sử dụng sai.
- [ ] Mỗi FR trong danh sách có phần chi tiết tương ứng.
- [ ] Mỗi BR được tham chiếu tại FR áp dụng.
- [ ] Không có yêu cầu quan trọng bị rơi giữa brief, US, FR, flow và BR.

## C. Danh sách chức năng và UI

- [ ] Actor và màn hình được xác định.
- [ ] Tên chức năng và mô tả phản ánh đúng hành vi nghiệp vụ.
- [ ] Độ ưu tiên có cơ sở.
- [ ] Trường dữ liệu có kiểu dữ liệu, format, giới hạn, ký tự cho phép khi cần.
- [ ] Trường bắt buộc/không bắt buộc rõ.
- [ ] Dropdown/lookup có nguồn dữ liệu, giá trị mặc định và cách chọn rõ.
- [ ] Giá trị mặc định và dữ liệu đã có được xử lý nhất quán.
- [ ] Bảng UI và thông báo đã được đối chiếu với màn Figma (bản Web) theo `ui-figma-check.md`: đủ trường hai chiều, nhãn đúng nguyên văn, thứ tự, loại control, bắt buộc, placeholder/mặc định, giá trị lựa chọn, nút, cột bảng, trạng thái màn, câu thông báo. Không có Figma → `Cần xác nhận`, không đánh `Đạt`.
- [ ] Không đưa chi tiết UI vào BR thay cho quy tắc nghiệp vụ.

## D. Luồng xử lý

- [ ] Mục đích UC và điều kiện kích hoạt rõ.
- [ ] Main flow mô tả đủ luồng thành công từ điểm bắt đầu đến kết quả.
- [ ] Alternative flow là nhánh hợp lệ, gắn đúng bước gốc.
- [ ] Exception flow mô tả điều kiện lỗi, thông báo nguyên văn và hành động hệ thống.
- [ ] Nêu rõ khi lỗi thì lưu, không lưu, giữ dữ liệu cũ hay rollback.
- [ ] Các bước không mâu thuẫn với bảng UI và BR.
- [ ] Không lặp validate UI hoặc nhập lại trường dữ liệu trong Main flow nếu không cần.
- [ ] Luồng không bỏ qua điểm xác nhận, điều kiện hoặc quyết định làm thay đổi kết quả.

## E. Business Rule

- [ ] Mỗi BR có một ý nghĩa nghiệp vụ chính.
- [ ] Có điều kiện áp dụng và phạm vi rõ.
- [ ] Có quy tắc và kết quả kiểm chứng được.
- [ ] Không dùng từ mơ hồ nếu không có tiêu chí.
- [ ] Công thức có đủ toán hạng, phép tính, đơn vị và cách xử lý làm tròn khi cần.
- [ ] Không mô tả nút bấm/UI/cách triển khai kỹ thuật.
- [ ] Không trùng BR dùng chung; BR dùng chung được định nghĩa một lần và tham chiếu.
- [ ] Nhất quán giữa thao tác đơn lẻ, hàng loạt, import và các đường thay đổi dữ liệu liên quan.
- [ ] Có xem xét ngoại lệ làm thay đổi quy tắc.
- [ ] Không tự tạo quy tắc chưa được xác nhận.

## F. Trạng thái, dữ liệu và quyền

- [ ] Đối tượng nghiệp vụ và dữ liệu liên quan được định nghĩa nhất quán.
- [ ] Trạng thái hiện tại và trạng thái sau thao tác rõ.
- [ ] Điều kiện cho phép/chặn chuyển trạng thái rõ.
- [ ] Các trạng thái kết thúc, hủy, hoàn, trả, thay thế hoặc khôi phục được phân biệt nếu có.
- [ ] Vai trò nào được xem/thêm/sửa/xóa/xác nhận/hủy được xác định.
- [ ] Hành vi khi không có quyền được mô tả.
- [ ] Quyền bị thay đổi hoặc dữ liệu thay đổi sau khi mở màn hình được cân nhắc.
- [ ] Quy tắc cấu hình bật/tắt và ảnh hưởng của cấu hình được làm rõ.
- [ ] Dữ liệu đã phát sinh giao dịch/lịch sử có được sửa/xóa không, và điều kiện cụ thể là gì.
- [ ] Số liệu, công thức, đơn vị, làm tròn, thời điểm ghi nhận và cách tính nhất quán.

## G. Edge Case và ngoại lệ

Với từng FR, rà soát danh mục phù hợp tại `edge-case-catalog.md`.

- [ ] Dữ liệu rỗng/thiếu/null.
- [ ] Dữ liệu sai định dạng/không hợp lệ.
- [ ] Dữ liệu trùng lặp.
- [ ] Giá trị biên: 0, âm, tối thiểu, tối đa, vượt giới hạn.
- [ ] Đối tượng không tồn tại/đã bị xóa/không còn khả dụng.
- [ ] Đối tượng ở trạng thái khác dự kiến.
- [ ] Người dùng không có quyền.
- [ ] Cấu hình thiếu hoặc thay đổi.
- [ ] Thao tác lặp lại hoặc gửi lại.
- [ ] Hai người dùng/thiết bị thao tác cùng đối tượng.
- [ ] Mất kết nối/timeout/đóng màn hình/gián đoạn giữa chừng.
- [ ] Thành công một phần trong xử lý hàng loạt/import.
- [ ] Dữ liệu lịch sử hoặc giao dịch đã liên kết.
- [ ] Thao tác đảo ngược: hủy, trả, hoàn, sửa, khôi phục.
- [ ] Ảnh hưởng ngày giờ, ca, kỳ, múi giờ hoặc thời điểm chốt nếu có.
- [ ] Tích hợp bên ngoài lỗi, chậm hoặc trả kết quả không đồng bộ nếu có.
- [ ] Sau lỗi, dữ liệu và trạng thái có nhất quán, không phát sinh trùng/lệch không?
- [ ] Các edge case quan trọng có kết quả hoặc câu hỏi mở rõ ràng?

## H. Luồng ảnh hưởng và tính nhất quán

- [ ] Luồng ảnh hưởng có nguồn, không tự suy diễn.
- [ ] Các module/chức năng bị ảnh hưởng được liệt kê.
- [ ] Không mâu thuẫn giữa các FR trong cùng SRS.
- [ ] Không mâu thuẫn với SRS liên quan hoặc quy định hiện hành đã cung cấp.
- [ ] Thuật ngữ dùng thống nhất.
- [ ] Trạng thái, quyền, cấu hình, công thức và thông báo không bị định nghĩa khác nhau.
- [ ] Web/App có khác biệt được nêu rõ; không mặc định giống nhau nếu chưa có căn cứ.
- [ ] Các đường thay đổi dữ liệu liên quan tuân thủ cùng quy tắc hoặc nêu rõ ngoại lệ.

## I. Khả năng bàn giao và kiểm thử

- [ ] Dev có thể xác định điều kiện đầu vào và kết quả mong đợi.
- [ ] QA có thể viết test case từ flow, BR và edge case.
- [ ] Thông báo lỗi quan trọng có nội dung cụ thể.
- [ ] Không có câu kiểu “xử lý phù hợp”, “tự động xử lý”, “theo quy định” mà không dẫn chiếu quy tắc.
- [ ] Các câu hỏi có thể làm thay đổi hành vi hệ thống được đưa vào open questions.
- [ ] Các giả định được gắn nhãn và không bị trình bày như quyết định đã chốt.

## Quy tắc kết luận checklist

- Không đánh dấu `Đạt` chỉ vì có tiêu đề/mục.
- Nếu thiếu nguồn để đối chiếu, dùng `Cần xác nhận` hoặc `Không đủ căn cứ`, không dùng `Chưa đạt` theo suy đoán.
- Edge case không áp dụng phải có lý do ngắn.
- Mỗi finding phải truy về vị trí cụ thể.
