# Câu hỏi mở — SRS Nghiệp vụ Bán hàng

Tổng hợp từ 6 tài liệu nguồn (`docs/ban-hang/*.html`). Phần lớn là các điểm chính tài liệu nguồn tự đánh dấu "chưa xác nhận" hoặc lỗ hổng/hành vi bất thường phát hiện khi rà code — **chưa phải bug đã xác nhận**, cần PO/Dev/QA rà lại trước khi quyết định sửa hay giữ nguyên.

## FR-01 — Tạo đơn hàng (CORE)

1. Liệu trình (các buổi trong gói liệu trình) hiện KHÔNG được đưa vào bước kiểm tồn kho khi tạo đơn — nếu buổi đó có tiêu hao vật tư thì phần tiêu hao hiện không bị chặn khi hết hàng. Cần xác nhận có phải chủ ý. **Người trả lời:** PO/BA nghiệp vụ ngành liên quan (spa/phòng khám/gym).
2. Cửa hàng dùng máy tính tiền kết nối CQT mà chưa khai mã máy: theo code, hệ thống không hiển thị toast nào, người bán chỉ thấy nút "Thanh toán" nhả ra. Suy luận từ code, cần tái hiện thực tế để chốt. **Người trả lời:** QA/Test.
3. Danh sách "bảy kịch bản nghiệp vụ" có thể thiếu một đường vào từ thư viện dùng chung. **Người trả lời:** Dev (easyposbase).

## FR-02 — Tạo đơn theo loại hình đặc thù

4. Xăng dầu: khi sửa đơn, cột bơm bị ghi đè theo giá trị mới trong khi giờ bơm/số lượt giữ nguyên theo lần bơm gốc — có phải chủ ý? **Người trả lời:** PO ngành xăng dầu.
5. Lưu trú: luồng tạo đơn trực tiếp (không qua phiếu đặt) không kiểm tra "giờ trả phải sau giờ nhận" như luồng phiếu đặt — có thể lọt qua cả kiểm tra chống trùng phòng. **Người trả lời:** PO/Dev.
6. Ăn uống: ranh giới CORE/Ăn uống không kiểm tra loại hình — bất kỳ loại hình nào bật đúng cấu hình bàn/bếp đều chạy như nhà hàng. Có cần chặn thêm? **Người trả lời:** PO.
7. Vận tải và xe: có một chỗ kiểm tra riêng cho taxi nhưng không thực hiện hành động gì — bổ sung luật hay bỏ? **Người trả lời:** PO/Dev.
8. Vàng bạc: công thức tính tiền công hỗ trợ cộng/trừ/nhân/chia nhưng thứ tự tính không đảm bảo khi trộn nhiều phép toán; lỗi tính toán bị bỏ qua lặng lẽ. Công thức thực tế có dùng nhân/chia/trừ không? **Người trả lời:** PO ngành vàng bạc.
9. Spa: khi không tìm được dòng cha khớp cho gói liệu trình, hệ thống bỏ qua toàn bộ dòng con mà không báo gì — có cần cảnh báo cho người dùng? **Người trả lời:** PO/UX.
10. Chưa xác nhận được nguyên văn các thông báo lỗi/cảnh báo hiển thị cho người dùng (trùng log bơm, trùng phòng, bắt buộc chọn bàn, bắt buộc giờ nhận phòng...) — nguồn chỉ có mã lỗi nội bộ. **Người trả lời:** UX/Dev.

## FR-03 — Vòng đời đơn giao hàng

11. Chưa có nguyên văn thông báo khi hãng vận chuyển từ chối cấp mã vận đơn. **Người trả lời:** UX/Dev.
12. Cấu hình thời điểm trừ kho (ngay khi hoàn thành hay chờ hãng báo giao thành công) — nguồn chưa nêu giá trị mặc định và màn hình cấu hình. **Người trả lời:** PO/Dev.

## FR-04 — Thay thế đơn hàng

13. Điểm tích luỹ/tiền thẻ của đơn cũ đang được hoàn **hai lần** (Chặng 1 và Chặng 3), không có cờ chống lặp. **Người trả lời:** Dev + PO.
14. Thay thế đơn **chưa có hoá đơn**: Chặng 1 báo thành công nhưng Chặng 2 lỗi và quy trình kẹt vĩnh viễn (điểm đơn cũ đã hoàn ở Chặng 1). Có nên chặn ngay ở Chặng 1? **Người trả lời:** PO + Dev.
15. Chặng 1 không có cơ chế chống bấm trùng — có thể tạo nhiều đơn mới cùng trỏ về một đơn cũ. **Người trả lời:** Dev.
16. Điều kiện cũ "chỉ EasyInvoice/NGP mới được thay thế" đã không còn trong code — có chủ đích không? **Người trả lời:** PO.
17. Liệu trình (xoá ở bước đầu) và vận đơn GoShip (huỷ trước khi tạo mới) bị thay đổi ngoài transaction chính — nếu bước sau lỗi thì không khôi phục được. Mức độ chấp nhận rủi ro? **Người trả lời:** PO.
18. Phiếu chi "thay thế" ở Chặng 3 luôn bằng tổng tiền đơn cũ, không trừ phần đã thanh toán bằng điểm/thẻ/nợ. **Người trả lời:** PO + kế toán.
19. Kiểm tồn kho của đơn mới cộng bù theo sản phẩm, không phân biệt kho/lô — đơn cũ xuất kho A, đơn mới xuất kho B vẫn có thể qua kiểm tồn. **Người trả lời:** PO/Dev.
20. Phân bổ lô người dùng chọn ở Chặng 1 có thực sự được dùng để hoàn kho ở Chặng 3 không, hay Chặng 3 hoàn theo lô đã gắn sẵn trên dòng hàng cũ? **Người trả lời:** Dev.
21. IMEI: Chặng 1 không kiểm tra IMEI có thuộc đơn cũ hay không; "Thay thế về 0" không xoá IMEI/lô/liệu trình đi kèm dù số lượng đã về 0. **Người trả lời:** PO/Dev.
22. Điều kiện hoá đơn ở Chặng 1 chỉ xét lần thay thế/trả hàng gần nhất, dùng chung truy vấn cho cả trả hàng lẫn thay thế — có thể xét nhầm. **Người trả lời:** Dev.
23. Đơn cũ bị huỷ trong khoảng chờ (giữa Chặng 1–3) khiến Chặng 3 bỏ qua, đơn mới trỏ tới đơn đã huỷ — có nên chặn huỷ đơn khi đang có lượt thay thế chờ xử lý? **Người trả lời:** PO.
24. Chặng 3 có thể lỗi kỹ thuật với đơn không có dòng thanh toán nào. **Người trả lời:** Dev/QA.
25. Chặng 3 có cập nhật lại số dư công nợ khách hàng hay không — chưa xác nhận được. **Người trả lời:** Dev.

## FR-05 — Huỷ đơn hàng

26. API huỷ theo danh sách id (cancel-by-ids) hiện không huỷ được đơn nào (tự chặn chính nó) — FE có còn dùng API này không? **Người trả lời:** Dev + PO.
27. Phiếu chi hoàn tiền khi huỷ đơn ghi nhầm số tiền mặt thay vì số tiền thẻ tương ứng — ảnh hưởng báo cáo dòng tiền theo phương thức thanh toán. **Người trả lời:** Dev + PO/kế toán.
28. Khi giao dịch hoàn tác huỷ đơn lỗi, lỗi gốc bị nuốt (chỉ báo lỗi chung chung), vận đơn có thể đã huỷ bên đối tác, khoá chống bấm trùng không được nhả. **Người trả lời:** Dev.
29. Huỷ đơn chưa hoàn thành & huỷ hàng loạt không chặn rõ các trạng thái "Trả hàng"/"Bị thay thế"/"Thay thế"/"Đã gộp" như huỷ đơn đã hoàn thành — có chủ ý? **Người trả lời:** PO.
30. Huỷ hàng loạt bỏ qua hoàn toàn kiểm tra/hoàn tác bảo hành, phân bổ lô, liệu trình, IMEI, lịch đặt phòng, vận đơn — chủ ý hay thiếu sót? **Người trả lời:** PO.
31. Huỷ đơn còn nợ toàn bộ: công nợ khách giảm nhưng không sinh phiếu trả nợ chứng minh, có thể lệch báo cáo công nợ. **Người trả lời:** Dev + PO/kế toán.
32. Dòng lịch sử chi khi huỷ ghi tổng tiền đã thu (gồm thẻ/điểm) trong khi phiếu chi chỉ ghi phần tiền thực hoàn — có thể lệch báo cáo dòng tiền. **Người trả lời:** Dev + PO/kế toán.
33. Huỷ đơn lẻ cho phép huỷ khi hoá đơn nháp/không hợp lệ về thuế, huỷ hàng loạt lại chặn hai trường hợp này — cần luật thống nhất. **Người trả lời:** PO.
34. Đơn chưa hoàn thành đã có đặt cọc (ví dụ đặt bàn/phòng) rồi bị huỷ — chưa có cơ chế hoàn cọc. **Người trả lời:** PO.
35. Giao diện (Figma) cho các màn/nút/popup huỷ đơn chưa có — mục 4.5.1 là suy luận, cần xác nhận thiết kế thật. **Người trả lời:** PO + UX.
36. Phân quyền huỷ đơn đang tắt ở cả 6 API — tạm thời hay cần bật lại theo vai trò? **Người trả lời:** PO + Dev.

## FR-06 — Xoá đơn hàng

37. Chế độ "chọn từng đơn" với danh sách id rỗng sẽ xoá **toàn bộ** đơn Đã huỷ của công ty — cần chặn khi danh sách rỗng? **Người trả lời:** Dev (ưu tiên cao).
38. Phiếu trả nợ sinh lúc Huỷ đơn lưu id phiếu chi, nhưng lúc Xoá đơn lại tra nhầm trong bảng phiếu thu, không lọc theo công ty — rủi ro trừ/xoá nhầm phiếu thu công ty khác. **Người trả lời:** Dev (ưu tiên cao).
39. Đơn có hoá đơn nháp được dịch vụ hoá đơn xác nhận "không còn tồn tại": hoá đơn bị xoá nhưng đơn không xoá và không có lý do — phải bấm Xoá lần hai. **Người trả lời:** Dev.
40. Bộ lọc "Khu vực" ở chế độ "chọn tất cả" so sai id bàn/phòng với id khu vực. **Người trả lời:** Dev.
41. Bộ lọc "Nhóm hàng" ở chế độ "chọn tất cả" dùng cột không tồn tại trên bảng đơn — có thể lỗi 500. **Người trả lời:** Dev.
42. Điều kiện chặn của nhà thuốc (phiếu kho đã đồng bộ dược) chạy sau khi mọi đơn đã được lệnh xoá, khiến 1 đơn vi phạm chặn cả lô không rõ đơn nào. **Người trả lời:** Dev.
43. Đơn có hoá đơn đã phát hành không hợp lệ/đã bị dịch vụ hoá đơn huỷ — không bao giờ xoá được. Chủ ý (giữ làm chứng cứ) hay thiếu sót? **Người trả lời:** PO.
44. Khi "đơn trả"/"đơn thay thế" bị xoá, dòng đối chiếu của đơn gốc không bị xoá theo — có thể gây lỗi khi đơn gốc tra lại. **Người trả lời:** Dev.
45. Địa chỉ gọi dịch vụ kiểm tra hoá đơn (xử lý hoá đơn nháp khi xoá) viết cứng một IP nội bộ — rủi ro triển khai đa môi trường. **Người trả lời:** Dev.
46. API trả `status` luôn `true` dù không xoá được đơn nào; không validate input; không giới hạn số lượng xoá/lần. **Người trả lời:** Dev + PO.
47. Đơn đã huỷ hàng loạt rồi mới Xoá: IMEI/liệu trình/bảo hành có thể mồ côi (vì huỷ hàng loạt không xử lý các dữ liệu này) và không còn tham chiếu để xử lý lại. **Người trả lời:** PO/Dev.
48. Chưa rõ có popup xác nhận trước khi xoá hay không — nguồn không mô tả UI. **Người trả lời:** PO + UX.

## FR-07 — Gộp / Tách đơn hàng

49. **[Nghiêm trọng]** Ghép phòng có huỷ nguồn: API huỷ đơn trả `status = true` dù mã đơn (`billCode`) không khớp → đơn nguồn không bị huỷ nhưng ghép phòng vẫn chạy tiếp, tiền cọc vẫn chuyển. Cần chặn cứng khi mã đơn không khớp? **Người trả lời:** PO + Dev (ưu tiên cao).
50. Huỷ gộp/huỷ tách không chặn khi đơn đã thêm món mới/đã thu tiền một phần trước khi huỷ — món thêm mất, tiền không hoàn. Có phải hành vi mong muốn? **Người trả lời:** PO.
51. Tách đơn không đối chiếu tổng món đơn con với đơn gốc, không kiểm tra kết quả tạo từng đơn con — rủi ro rollback không đầy đủ. **Người trả lời:** Dev.
52. Gộp đơn không kiểm tra id đơn không tồn tại/khác công ty — lọt qua, vẫn ghi dòng nối, gây bẩn dữ liệu. **Người trả lời:** Dev.
53. Nếu FE gộp vào một đơn có sẵn (đơn đích cũng nằm trong `mergeBillIds`) rồi huỷ gộp, đơn đích gốc có thể bị huỷ theo. **Người trả lời:** Dev (xác nhận FE có gửi id đích trong danh sách gộp không).
54. Lỗi cập nhật trạng thái "Đã gộp" cho đơn cũ bị nuốt (try-catch chỉ log) — có thể khiến món bị tính hai lần. **Người trả lời:** Dev.
55. Bếp sau gộp/tách: cần chạy thử xem lần cập nhật đầu của đơn mới có vô tình gửi lại toàn bộ món xuống bếp (trùng món) hay không. **Người trả lời:** QA/Dev.
56. Gộp đơn thật sự không kiểm tra quyền `Bill.MERGE`; Ghép phòng không kiểm tra quyền nào — chủ ý hay thiếu sót? **Người trả lời:** PO.
57. Huỷ tách khi không có dòng nối nào trả về "thành công giả" nhưng đơn gốc kẹt vĩnh viễn ở Đã tách; tương tự `isCancelMerge` rỗng trả `SUCCESS` giả; Ghép phòng thiếu `sourceBill` gây lỗi 500 không rõ nguyên nhân. **Người trả lời:** Dev.

## FR-08 — Trả hàng

58. **[Chắc chắn/Bug]** Từ lần trả thứ hai trở đi, dòng hàng chưa từng được trả ở các lần trước không bị kiểm theo "Luật số lượng được trả" — có thể trả vượt số đã bán. **Người trả lời:** Dev (ưu tiên cao).
59. **[Chắc chắn/Bug]** Đổi hàng vẫn tạo đơn mới dù huỷ đơn cũ thất bại — hai đơn cùng hiệu lực, kho bị trừ hai lần. **Người trả lời:** Dev (ưu tiên cao).
60. Huỷ vận đơn GoShip chạy trước các điều kiện kiểm tra còn lại của trả hàng — nếu các điều kiện đó thất bại, vận đơn đã huỷ không được khôi phục. Chấp nhận rủi ro này không? **Người trả lời:** PO.
61. Huỷ phiếu trả không khôi phục hạng thẻ/điểm, IMEI, bảo hành, dòng lịch sử chi "trả hàng". Có cần bổ sung hoàn tác đầy đủ? **Người trả lời:** PO.
62. Trả hàng không đụng công nợ khách — đơn mua nợ, trả hết hàng vẫn sinh phiếu chi tiền mặt, nợ cũ giữ nguyên. **Người trả lời:** PO/kế toán.
63. Liệu trình của hàng đã trả qua API Trả hàng không bị xoá — khách được hoàn tiền nhưng vẫn dùng tiếp được liệu trình. Có phải hành vi mong muốn? **Người trả lời:** PO.
64. Số tiền hoàn (phiếu chi, lịch sử chi, hạng thẻ) lấy thẳng từ yêu cầu trả hàng, không đối chiếu tổng tiền dòng hàng trả — có kiểm tra ở tầng khác (validator/FE) không? **Người trả lời:** Dev.
65. Kho/lô/IMEI nhập lại lấy từ yêu cầu trả hàng, không đối chiếu với dòng hàng đơn gốc — rủi ro nhập nhầm kho/lô hoặc đổi trạng thái IMEI không thuộc đơn. **Người trả lời:** Dev.
66. Bắt buộc đơn gốc có hoá đơn mới trả được hàng, nhưng không kiểm tra trạng thái hoá đơn gốc (nháp vẫn lập được hoá đơn điều chỉnh tham chiếu). **Người trả lời:** PO.
67. Không có khoá chống bấm trùng ở API Trả hàng — hai yêu cầu song song có thể tạo hai phiếu trả vượt số lượng cho phép. Cần kiểm thử bấm nhanh 2 lần. **Người trả lời:** QA.
68. Đơn gốc không có dòng lịch sử thanh toán → lỗi 500; trạng thái "Bị trả" không ghi nhận nơi nào khác; huỷ phiếu trả bấm trùng trả body rỗng không thông báo. **Người trả lời:** Dev.
