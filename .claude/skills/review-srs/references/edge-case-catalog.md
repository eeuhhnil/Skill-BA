# Danh mục Edge Case cho BA Review

Danh mục này là bộ câu hỏi gợi mở, không phải danh sách bắt buộc áp dụng toàn bộ. Chọn theo bản chất nghiệp vụ, rủi ro và phạm vi FR.

## 1. Dữ liệu đầu vào

- Không nhập dữ liệu; để trống trường bắt buộc.
- Giá trị null, rỗng, chỉ có dấu cách.
- Sai định dạng, sai kiểu dữ liệu, sai ký tự.
- Chuỗi quá dài/quá ngắn; ký tự tiếng Việt, dấu, ký tự đặc biệt.
- Giá trị nhỏ nhất/lớn nhất; bằng 0; âm; vượt giới hạn.
- Số thập phân, nhiều chữ số sau dấu phẩy, làm tròn.
- Ngày không hợp lệ, ngày nhuận, đầu/cuối tháng, cuối năm.
- Giá trị không tồn tại trong danh mục hoặc đã ngừng sử dụng.
- Mã/tên trùng; trùng sau khi chuẩn hóa hoa-thường, khoảng trắng hoặc dấu nếu nghiệp vụ có quy định.
- Tổ hợp thuộc tính không đầy đủ hoặc không hợp lệ.

## 2. Dữ liệu và đối tượng liên quan

- Đối tượng được tham chiếu đã bị xóa/ngừng hoạt động.
- Đối tượng đã phát sinh giao dịch hoặc đã được liên kết với chứng từ khác.
- Dữ liệu lịch sử có cấu trúc cũ, thiếu trường hoặc khác quy tắc mới.
- Dữ liệu cùng tên nhưng khác mã/đơn vị/phân loại.
- Một đối tượng được nhiều bản ghi cùng tham chiếu.
- Dữ liệu cha/con bị thiếu hoặc được tạo không đúng thứ tự.
- Thay đổi thông tin gốc có ảnh hưởng dữ liệu đã phát sinh không?
- Xóa mềm, xóa thật, ngừng sử dụng và khôi phục có ý nghĩa khác nhau không?

## 3. Trạng thái và vòng đời

- Thao tác khi đối tượng ở trạng thái Nháp.
- Thao tác khi đang xử lý/chờ xác nhận.
- Thao tác khi đã hoàn tất/đã chốt/đã phát hành.
- Thao tác khi đã hủy/từ chối/thất bại.
- Thao tác lặp lại sau khi thành công.
- Thao tác sau khi trạng thái thay đổi bởi người dùng khác hoặc chức năng khác.
- Chuyển trạng thái không theo thứ tự thông thường.
- Có cho phép quay lui trạng thái không? Ai được phép?
- Hủy một phần hay toàn bộ; trả một phần hay toàn bộ; thay thế/điều chỉnh sau hoàn tất.
- Trạng thái cha và trạng thái chi tiết có thể khác nhau không?

## 4. Phân quyền và người thao tác

- Người dùng chỉ có quyền xem, không có quyền thao tác.
- Người dùng có quyền lúc mở màn hình nhưng bị thu hồi trước khi lưu.
- Người dùng thuộc chi nhánh/kho khác phạm vi dữ liệu.
- Người tạo và người duyệt là cùng một người.
- Người quản lý thao tác thay nhân viên hoặc thao tác sau ca.
- Tài khoản bị khóa/ngừng hoạt động trong lúc xử lý.
- Cần xác nhận/PIN của quản lý ở điều kiện nào?
- Có phân biệt người tạo, người sửa, người xác nhận, người hủy không?

## 5. Cấu hình và điều kiện áp dụng

- Cấu hình chưa được thiết lập.
- Cấu hình bật/tắt.
- Cấu hình thay đổi sau khi dữ liệu đã được tạo.
- Cấu hình cấp cửa hàng và cấp chi nhánh khác nhau.
- Nhiều cấu hình cùng ảnh hưởng một hành vi.
- Cấu hình mặc định khác cấu hình hiện tại.
- Tính năng chỉ áp dụng cho một loại hình kinh doanh/nền tảng/gói dịch vụ.
- Cấu hình hết hiệu lực hoặc bị thay đổi bởi người có quyền khác.

## 6. Thao tác lặp lại, đồng thời và nhiều thiết bị

- Người dùng bấm xác nhận nhiều lần.
- Mạng chậm khiến người dùng gửi lại thao tác.
- Hai người dùng cùng sửa một bản ghi.
- Hai thiết bị cùng nhận/xử lý một yêu cầu.
- Một người hủy trong khi người khác đang xác nhận.
- Dữ liệu thay đổi giữa lúc xem và lúc lưu.
- Một thao tác được thực hiện ở Web và App gần như đồng thời.
- Kết quả xử lý đến muộn hoặc thứ tự phản hồi khác thứ tự thao tác.
- Quy tắc chống trùng hoặc xử lý xung đột đã được xác định chưa?

## 7. Gián đoạn và lỗi xử lý

- Mất mạng trước khi gửi yêu cầu.
- Mất mạng sau khi gửi nhưng chưa nhận kết quả.
- Người dùng đóng màn hình/thoát ứng dụng giữa chừng.
- Hệ thống timeout hoặc phản hồi chậm.
- Một bước thành công, bước sau thất bại.
- Người dùng thử lại sau lỗi.
- Có cần tiếp tục từ bước dở dang hay làm lại từ đầu?
- Dữ liệu đã lưu một phần hay chưa lưu phần nào?
- Có thể tạo dữ liệu trùng khi retry không?
- Thông báo lỗi có hướng dẫn người dùng xử lý tiếp không?

## 8. Xử lý hàng loạt, import/export

- Danh sách không có bản ghi.
- Một phần bản ghi hợp lệ, một phần không hợp lệ.
- Tất cả bản ghi không hợp lệ.
- Trùng dữ liệu trong cùng file hoặc trùng với dữ liệu hiện có.
- Dòng con xuất hiện trước dòng cha.
- File sai định dạng, thiếu cột, thừa cột, sai kiểu dữ liệu.
- Số lượng bản ghi vượt giới hạn.
- Người dùng hủy khi import/export đang chạy.
- Xử lý theo kiểu tất cả thành công hoặc thất bại toàn bộ, hay cho phép thành công một phần?
- Cách xác định dòng lỗi và cách tải/xem lại kết quả.
- Import có tuân thủ cùng BR với thao tác tạo/sửa đơn lẻ không?

## 9. Số liệu, thời gian và tiền

- Số lượng bằng 0, âm, thập phân, vượt tồn.
- Giá bằng 0, chiết khấu 100%, thuế suất khác nhau.
- Làm tròn ở từng dòng hay tổng chứng từ.
- Tổng dòng và tổng chứng từ có lệch do làm tròn không?
- Đổi đơn vị tính/hệ số quy đổi.
- Thời điểm tạo, cập nhật, xác nhận, phát hành, ghi nhận doanh thu khác nhau.
- Giao dịch sát thời điểm mở/đóng ca.
- Giao dịch qua ngày, qua tháng, qua năm.
- Ngày giờ thiết bị khác ngày giờ hệ thống.
- Khoảng lọc có bao gồm ngày bắt đầu/kết thúc không?
- Hủy/trả/hoàn có điều chỉnh số liệu kỳ đã chốt không?

## 10. Nghiệp vụ POS, đơn hàng và thanh toán (chỉ dùng khi phù hợp)

- Đơn chưa thanh toán, thanh toán một phần, thanh toán đủ.
- Nhiều phương thức thanh toán; một phương thức thất bại.
- Đã thu tiền nhưng thao tác hoàn tất đơn thất bại.
- Hủy đơn trước/sau thanh toán.
- Đổi phương thức thanh toán khi sửa/hủy/hoàn.
- Trả hàng một phần/nhiều lần/toàn bộ.
- Đơn đã trả hàng, đã thay thế hoặc bị thay thế.
- Sản phẩm khuyến mãi/combo có quy tắc trả/hủy riêng.
- Đơn có nhiều nguồn tạo: tại quầy, QR, online, tích hợp.
- Hóa đơn/chứng từ đã phát hành hoặc đã đồng bộ có thể bị thay đổi không?
- Đơn gắn với ca đã đóng thì điều chỉnh doanh thu/tiền ca thế nào?

## 11. Kho, sản phẩm và tồn kho (chỉ dùng khi phù hợp)

- Tồn bằng 0, tồn âm, không đủ tồn.
- Một sản phẩm ở nhiều kho.
- Chuyển kho đang thực hiện, một đầu thành công đầu kia thất bại.
- Kiểm kê khi có phát sinh nhập/xuất đồng thời.
- Phiếu kiểm kê đã cân bằng có được sửa không?
- Lô/hạn sử dụng không có, hết hạn hoặc trùng mã lô.
- Sản phẩm có nhiều đơn vị tính/quy đổi.
- Sản phẩm có biến thể thiếu tổ hợp thuộc tính.
- Sản phẩm đã ngừng kinh doanh nhưng còn tồn/giao dịch lịch sử.
- Điều chỉnh tồn ảnh hưởng báo cáo, đơn hàng, giá vốn hoặc chứng từ nào?

## 12. Tích hợp và đồng bộ (chỉ dùng khi phù hợp)

- Hệ thống ngoài không phản hồi hoặc phản hồi chậm.
- Dữ liệu gửi đi thành công nhưng không nhận xác nhận.
- Nhận cùng một sự kiện nhiều lần.
- Sự kiện đến sai thứ tự.
- Tài khoản/token hết hạn.
- Dữ liệu ngoài thiếu trường hoặc sai định dạng.
- Một phần dữ liệu đồng bộ thành công.
- Người dùng đồng bộ lại sau lỗi.
- Dữ liệu hai hệ thống khác nhau; nguồn nào là nguồn chuẩn?
- Đã đồng bộ rồi có cho sửa/xóa dữ liệu gốc không?
- Có cơ chế xem lịch sử, retry, đối soát hoặc xử lý thủ công không?

## 13. Phân biệt Edge Case với lỗi thông thường

- **Alternative flow:** một nhánh hợp lệ khác của nghiệp vụ.
- **Exception flow:** tình huống lỗi/không thể tiếp tục theo luồng chính.
- **Edge case:** tình huống biên/hiếm/đặc biệt có thể rơi vào main, alternative hoặc exception flow; không phải cứ edge case là lỗi.
- **Business Rule:** quy định nghiệp vụ chi phối kết quả ở một hay nhiều luồng.

Một tình huống có thể cần được mô tả ở flow và được ràng buộc bởi BR. Tránh tạo BR chỉ để ghi lại thông báo lỗi hoặc thao tác UI.

## 14. Cách ghi nhận một Edge Case trong SRS

Dùng cấu trúc:

| Thành phần | Nội dung cần ghi |
|---|---|
| Mã/tình huống | Tên ngắn, dễ truy vết |
| Điều kiện phát sinh | Trạng thái, dữ liệu, quyền, cấu hình hoặc sự kiện |
| Kết quả nghiệp vụ | Được phép/không được phép/được xử lý một phần |
| Phản hồi hệ thống | Thông báo và hành động cần có |
| Dữ liệu sau xử lý | Lưu/không lưu/rollback/trạng thái |
| Nguồn xác nhận | Brief, quyết định, biên bản hoặc người xác nhận |
| Trạng thái làm rõ | Đã chốt / Cần xác nhận / Không áp dụng |

Nếu chưa biết kết quả nghiệp vụ, ghi câu hỏi mở thay vì tự chọn một phương án.
