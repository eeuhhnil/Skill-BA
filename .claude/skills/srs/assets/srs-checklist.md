# Checklist chất lượng SRS

Dùng cho Validate và cho Reviewer Gate lúc Finalize. Mỗi mục: **Đạt / Chưa đạt / Không áp dụng**, kèm dòng trích dẫn khi chưa đạt.

## A. Cấu trúc
1. Đủ các mục: Lịch sử thay đổi · Tài liệu liên quan · 1. Tổng quan (1.1–1.4) · 2. Yêu cầu người dùng · 3. Danh sách chức năng · 4. Chi tiết chức năng · 5. Luồng ảnh hưởng.
2. Lịch sử thay đổi có dòng cho lần sửa hiện tại (ngày, vị trí, người viết, mô tả).
3. Tài liệu liên quan dẫn tới đầu vào thực tế (giải pháp sơ bộ, phân tích ảnh hưởng, wireframe, Figma) — link mở được.

## B. Tổng quan
4. 1.1 nêu **Vấn đề hiện tại** (nỗi đau của khách hàng) **trước**, rồi mới đến **Mục đích**; mục đích đủ ba vế: mục đích · đối tượng · kết quả mong muốn, và mỗi vấn đề có ít nhất một dòng mục đích giải quyết nó.
5. 1.3 nêu rõ loại hình kinh doanh và nền tảng (Web / App / Cả hai).
6. 1.4 là bức tranh tổng quan — **không** chứa field/button.

## C. Truy vết
7. Mỗi US ở mục 2 đọc được thành "Là… tôi muốn… để…".
8. Mỗi US được ít nhất một FR ở mục 3 phục vụ; không có FR "mồ côi" không phục vụ US nào (hoặc có lý do).
9. **Mỗi FR ở mục 3 có đúng một mục 4.x** cùng mã và tên; không có mục 4.x thiếu FR ở mục 3.
10. Mã ổn định, không trùng: US-NN, FR-NN, BR-{feature}-NNN.
11. Mục 3 không có cột Độ ưu tiên; mã đã bỏ ghi vào Lịch sử thay đổi, không tái sử dụng.

## D. Mô tả màn hình (4.x.1)
12. Mọi trường nhập liệu nêu đủ: **max length · format · kiểu dữ liệu · ký tự cho phép** (hoặc ghi rõ "không giới hạn").
13. Dropdown/combobox nêu nguồn dữ liệu và giá trị mặc định.
14. Trường bắt buộc/không bắt buộc được đánh dấu.
15. Có link Figma hoặc ảnh màn hình.

## E. Luồng xử lý (4.x.2)
16. Có Mục đích UC và Điều kiện kích hoạt.
17. Main flow là happy case, bước đánh số liên tục.
18. Main flow **không** lặp lại validate đã có trong bảng UI, **không** liệt kê lại các trường người dùng nhập.
19. BR chỉ được **tham chiếu bằng mã** trong luồng (vd "(BR-kiemke-003)"), không chép lại nội dung.
20. Alternative flow đánh số theo bước gốc (3a, 3b…) và là trường hợp hợp lệ.
21. Exception flow có thông báo hiển thị nguyên văn và hành động hệ thống (lưu / không lưu / rollback).
22. Phản hồi hệ thống ghi chung là "Hệ thống …", viết liền bằng lời nghiệp vụ: không tách FE / BE, không URL/đường dẫn (chỉ ghi "mở màn Danh bạ › Khách hàng"), không tên bảng/cột, không mã enum số, không "job", không "Dev rà theo…".
22a. Thông báo toast/popup tuân thủ `toast-popup-guidelines.md`: nêu được chuyện gì xảy ra · vì sao · làm gì tiếp; dùng "Vui lòng", không "Hãy/bạn/dấu !/khẩu ngữ/mã thô/thuật ngữ kỹ thuật"; đúng độ dài (toast lỗi ≤ 15 chữ, thành công ≤ 8, popup ≤ 25, nhãn nút ≤ 5); in đậm lý do + hướng dẫn (≤ 2 cụm); câu tình huống lặp lại thống nhất; không bịa nguyên nhân (chỗ thiếu có `[cần …]`).

## F. Quy tắc nghiệp vụ (4.0, 4.x.3)
23. Mỗi BR được tham chiếu ít nhất một lần trong luồng hoặc UI; không có mã BR được tham chiếu mà không định nghĩa.
24. Mỗi BR chỉ thể hiện một ý nghĩa nghiệp vụ; không gộp nhiều quy tắc độc lập.
24a. Không dùng từ mơ hồ ("hợp lý", "phù hợp", "thông thường", "nhanh chóng", "nếu cần"…) khi không kèm tiêu chí cụ thể.
24b. BR mô tả quy tắc nghiệp vụ, không mô tả giao diện (ẩn/hiện nút, checkbox…) và không phụ thuộc cách triển khai kỹ thuật (tên bảng, trường DB, biến, endpoint API).
24c. BR kiểm chứng được: xác định được tình huống tuân thủ/vi phạm; công thức ghi rõ toán hạng.
24d. BR nêu rõ phạm vi áp dụng (đối tượng, module, trạng thái hoặc loại nghiệp vụ).
24e. BR không mâu thuẫn với BR khác về trạng thái, dữ liệu, phân quyền, module liên quan; các đường sửa khác (hàng loạt, import, API) cũng tuân thủ, ngoại lệ có BR riêng.
24f. BR dùng chung từ 2 FR trở lên chỉ định nghĩa một lần ở mục 4.0 và được tham chiếu mã; không có BR trùng hoặc gần giống nhau.
24g. BR có cấu trúc điều kiện → quy tắc → kết quả; điều kiện cụ thể, đã xét ngoại lệ; mô tả quy tắc chứ không chỉ mô tả chức năng.
24h. Thuật ngữ nhất quán; BR dựa trên BR khác thì dẫn chiếu mã, không chép lại.
24i. Không có BR do tự suy diễn — quy tắc chưa được xác nhận phải hỏi lại người dùng.

## G. Luồng ảnh hưởng (5)
25. Liệt kê chức năng bị ảnh hưởng và ảnh hưởng thế nào; khớp với tài liệu Phân tích ảnh hưởng nếu có.
25a. Đã đi hết danh mục điểm chạm (`.claude/skills/impact-analysis/references/diem-cham-easypos.md`): mỗi nhóm có dòng ảnh hưởng hoặc ghi rõ "Không đổi" kèm lý do.
25b. Chức năng sẵn có gần giống (vd Phụ thu với khoản thu không xuất hóa đơn) được nêu ở mục 5 kèm lý do dùng lại hay không.

## H. Nhất quán
26. Tên trường, tên màn hình, thông báo lỗi dùng thống nhất giữa bảng UI, luồng, BR.
27. Không mâu thuẫn với giải pháp sơ bộ / SRS cũ đã chốt — nếu có khác, ghi rõ trong Lịch sử thay đổi.
28. Không còn `[ASSUMPTION]` / câu hỏi mở chưa có người chịu trách nhiệm khi `status: final`. Câu hỏi mở (nếu còn) nằm ngay trong SRS, không tách file; chỉ giữ câu thật sự không tra được.
29. Trường/luồng giống chức năng sẵn có chỉ ghi "Đáp ứng như sản phẩm thường hiện tại" / "Như đơn hàng thường hiện tại", không chép lại ràng buộc cũ.
30. Thông báo ≤15 chữ, trang trọng, không bịa nguyên nhân; cùng một khái niệm dùng đúng một cụm từ đầy đủ ở mọi câu.
