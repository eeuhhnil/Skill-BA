# Đề 2: Khai thác yêu cầu tính năng mới cho kiểm kê vật chứng

> Bối cảnh giả lập, dùng để phỏng vấn BA fresher. Quy trình và số liệu trong đề là giả định, không phải quy định thật của Bộ Công an.

**Thời lượng:** 30–40 phút
- 5 phút đọc đề
- 15–20 phút ứng viên hỏi, người phỏng vấn đóng vai khách hàng
- 10 phút ứng viên tóm tắt và đề xuất
- 5 phút hỏi xoáy

**Đánh giá:** khả năng đặt câu hỏi khai thác, tách được mong muốn với giải pháp, nhìn ra ràng buộc đặc thù của ngành, chốt được phạm vi.

---

## Phần A. Đề giao cho ứng viên

Công ty đang triển khai **phần mềm quản lý kho vật chứng** cho Công an tỉnh X. Phần mềm hiện có các chức năng:
- Nhập kho vật chứng theo vụ án
- Xuất kho vật chứng (trả lại, chuyển cho Tòa án, tiêu hủy)
- Tra cứu vật chứng
- Màn **Kiểm kê vật chứng**: tạo phiếu kiểm kê, nhập tay số lượng thực tế của từng vật chứng, hệ thống tự tính chênh lệch so với sổ

Trưởng kho vật chứng gửi yêu cầu qua email:

> "Anh em kiểm kê vất vả quá. Đề nghị bên em làm thêm chức năng **quét mã QR bằng điện thoại** để kiểm kê cho nhanh, quét đến đâu tự tích đến đó. Cần gấp trước đợt kiểm kê cuối năm."

**Nhiệm vụ của em:**
1. Em có 15–20 phút gặp anh Trưởng kho. Hãy đặt câu hỏi để hiểu rõ yêu cầu.
2. Sau buổi gặp, trình bày:
   - Vấn đề thật mà khách hàng cần giải quyết
   - Những rủi ro và ràng buộc em phát hiện được
   - Giải pháp đề xuất và phạm vi đợt 1, tức phần làm kịp trước đợt kiểm kê cuối năm
   - Những câu hỏi còn bỏ ngỏ và cần hỏi ai

---

## Phần B. Thông tin ẩn (chỉ người phỏng vấn giữ)

Chỉ tiết lộ thông tin **khi ứng viên hỏi đúng ý**. Ứng viên hỏi chung chung thì trả lời chung chung. Ứng viên hỏi về giải pháp (màu nút, quét bằng camera hay máy quét) thì trả lời "em cứ làm sao cho tiện là được".

| # | Chủ đề ứng viên cần hỏi tới | Câu trả lời của "Trưởng kho" |
|---|---|---|
| H1 | Hiện tại kiểm kê thế nào, mất bao lâu | Kiểm kê định kỳ 6 tháng/lần, có thêm kiểm kê đột xuất khi có thanh tra. Kho có khoảng 4.000 vật chứng của 900 vụ án. Mỗi đợt mất **5 ngày, 4 người**: in danh sách, đi đếm, ghi giấy, về nhập lại vào phần mềm. |
| H2 | Vất vả nhất ở bước nào | Đếm thì không lâu. Lâu nhất là **tìm vật chứng**: sổ ghi "Kho 2", nhưng không biết nằm kệ nào. Thứ hai là nhập lại từ giấy vào máy, hay gõ sai. |
| H3 | Chênh lệch thường do đâu | Phần lớn **không phải mất**, mà là vật chứng đã được điều tra viên mượn ra để giám định hoặc thực nghiệm điều tra nhưng phiếu chưa cập nhật. Hoặc đã chuyển sang Tòa mà kho chưa làm thủ tục xuất. |
| H4 | Vật chứng đã có mã, tem chưa | **Chưa.** Hiện chỉ ghi mã bằng bút lên bao niêm phong. Muốn dùng QR phải dán tem cho khoảng 4.000 vật chứng tồn. |
| H5 | Có được mở niêm phong khi kiểm kê không | **Không.** Vật chứng niêm phong chỉ kiểm tra **niêm phong còn nguyên** (chữ ký, dấu) và đối chiếu số niêm phong. Không đếm bên trong. Tiền, vàng, ma túy, vũ khí đều niêm phong. |
| H6 | Các loại vật chứng đặc biệt | Xe máy, ô tô để ở **bãi ngoài trời**, khoảng 300 xe, tem dễ bong vì mưa nắng. Hàng lậu số lượng lớn (gỗ, thuốc lá) đếm theo kiện. Vật chứng dễ hỏng có thể đã bị bán hoặc tiêu hủy theo quyết định. |
| H7 | Thiết bị, mạng trong kho | **Kho không có wifi.** Quy định **không mang điện thoại cá nhân có kết nối mạng** vào khu vực kho. Đơn vị có thể mua máy quét cầm tay chuyên dụng nếu được duyệt kinh phí. |
| H8 | Ai tham gia kiểm kê, ai ký | Có **Hội đồng kiểm kê** gồm Trưởng kho, đại diện Hậu cần, đại diện Thanh tra. Kết quả phải ra **biên bản kiểm kê** có đủ chữ ký, theo mẫu của ngành. |
| H9 | Phát hiện chênh lệch thì làm gì | Phải lập biên bản, báo cáo lãnh đạo, xác minh từng trường hợp. Hiện việc theo dõi xử lý chênh lệch làm trên Excel riêng. |
| H10 | Ai được xem dữ liệu kiểm kê | Dữ liệu vật chứng là **thông tin mật** của vụ án. Chỉ cán bộ kho và người được phân công mới được xem. Mọi thao tác phải lưu vết. |
| H11 | "Gấp" là bao giờ | Đợt kiểm kê cuối năm bắt đầu **15/12**. Nhưng điều anh Trưởng kho thật sự lo là đợt **thanh tra tháng 3** năm sau: năm ngoái bị nhắc vì có 37 vật chứng không khớp sổ. |

**Nhu cầu thật (ứng viên cần tự rút ra):**
- Vấn đề lớn nhất không nằm ở bước quét. Nó nằm ở **vị trí lưu kho** (H2) và **dữ liệu sổ sách không theo kịp thực tế** (H3).
- Đích đến thật là **qua thanh tra với số chênh lệch thấp** (H11), chứ không chỉ là kiểm kê nhanh hơn.

---

## Phần C. Đáp án tham khảo

### C1. Câu hỏi tốt mà ứng viên nên hỏi
- Hiện quy trình kiểm kê diễn ra thế nào, bao nhiêu người, mất bao lâu, khâu nào mất thời gian nhất?
- Kết quả kiểm kê dùng để làm gì tiếp, ai đọc?
- Chênh lệch thường do nguyên nhân gì?
- Vật chứng đã có mã hoặc tem chưa?
- Trong kho có mạng không, có được mang điện thoại không?
- Những loại vật chứng nào không đếm được bình thường (niêm phong, xe, hàng số lượng lớn)?
- Ai phải ký, kết quả cần theo mẫu nào?
- Nếu đợt này chỉ làm được một việc thì anh muốn việc gì?

### C2. Rủi ro nếu làm đúng như email
| Làm y yêu cầu | Hậu quả |
|---|---|
| App quét QR trên điện thoại | Vi phạm quy định cấm điện thoại có mạng trong kho (H7), không dùng được |
| Quét online, tích ngay lên server | Kho không có mạng (H7) |
| Giả định vật chứng đã có QR | Phải dán tem cho 4.000 vật chứng trước 15/12, khối lượng lớn (H4) |
| Quét xong là coi như "có" | Không phản ánh tình trạng niêm phong, mà niêm phong mới là điều thanh tra kiểm tra (H5) |
| Chỉ tăng tốc bước quét | Không giải quyết được việc tìm vật chứng và chênh lệch do mượn, chuyển chưa cập nhật (H2, H3) |

### C3. Hướng đề xuất (để khách hàng quyết)

**Đợt 1, trước 15/12:**
1. **Thêm trường Vị trí lưu kho** (kho, dãy, kệ, ô) và cho phép **in danh sách kiểm kê sắp theo vị trí**. Tốn ít công làm, giải quyết đúng điểm đau lớn nhất.
2. **Bổ sung kết quả kiểm kê theo từng vật chứng**: Đủ / Thiếu / Thừa / Niêm phong không nguyên vẹn / Đang mượn ra. Kèm ảnh chụp niêm phong.
3. **Xuất biên bản kiểm kê theo mẫu ngành**, có danh sách thành viên hội đồng.
4. **Đối chiếu trước kiểm kê**: liệt kê vật chứng đang có phiếu mượn chưa trả hoặc có quyết định chuyển, tiêu hủy chưa xuất kho. Kho xử lý danh sách này trước khi đi đếm.

**Đợt 2, trước thanh tra tháng 3:**
5. In tem mã vạch hoặc QR cho vật chứng, dùng **máy quét cầm tay chuyên dụng hoạt động offline**, đồng bộ dữ liệu khi cắm vào máy tính. Cần đơn vị duyệt kinh phí mua thiết bị.
6. Với xe ở bãi ngoài trời: dùng tem chống nước, hoặc kiểm kê theo biển số, số khung, số máy.
7. **Theo dõi xử lý chênh lệch** ngay trong phần mềm, thay cho file Excel (H9).

**Áp dụng cho mọi đợt:** phân quyền xem theo người được phân công, ghi nhật ký mọi thao tác (H10).

### C4. Câu hỏi còn bỏ ngỏ
| Câu hỏi | Hỏi ai |
|---|---|
| Mẫu biên bản kiểm kê chính thức là mẫu nào | Phòng Hậu cần / Thanh tra |
| Có kinh phí mua máy quét chuyên dụng không | Lãnh đạo đơn vị |
| Có được dán tem lên bao niêm phong không, hay phải dán thẻ treo | Trưởng kho + cán bộ pháp chế |
| Phiếu mượn vật chứng hiện có trên phần mềm chưa, hay vẫn ghi sổ giấy | Trưởng kho |
| Dữ liệu từ máy quét được phép đưa lên máy tính nào | Bộ phận an ninh mạng |

---

## Phần D. Chấm điểm

| Tiêu chí | Điểm | Đạt khi |
|---|---|---|
| Hỏi quy trình hiện tại trước khi bàn giải pháp | 2 | Hỏi ra ít nhất H1 + H2 |
| Tìm ra nguyên nhân gốc | 2 | Nêu được vấn đề nằm ở vị trí lưu kho hoặc dữ liệu chưa cập nhật (H2, H3) |
| Phát hiện ràng buộc đặc thù | 2 | Hỏi ra ít nhất 2 trong số H5, H7, H10 |
| Hỏi mục tiêu thật và mốc thời gian | 1 | Hỏi ra H11 |
| Đề xuất có chia đợt, phù hợp thời hạn | 2 | Đợt 1 làm được trước 15/12, không phụ thuộc tem hoặc thiết bị mới |
| Biết điều gì cần người khác quyết | 1 | Có danh sách câu hỏi mở và người chịu trách nhiệm |
| **Tổng** | **10** | Fresher đạt từ 6/10 |

**Cờ đỏ:**
- Mở đầu bằng câu hỏi giải pháp: "Quét bằng camera hay máy quét? App iOS hay Android?"
- Nhận yêu cầu rồi ước lượng ngay, không hỏi thêm.
- Không hỏi về bảo mật, dù đây là dữ liệu của ngành công an.
- Đề xuất dán QR cho 4.000 vật chứng trong 2 tuần mà không nhận ra khối lượng.

**Hỏi xoáy:**
1. "Anh vẫn muốn app điện thoại, sếp anh đã hứa với lãnh đạo rồi. Em xử lý sao?"
   → Kiểm tra ứng viên có giữ được quan điểm bằng dữ kiện (quy định cấm điện thoại) và đưa phương án để khách hàng chọn, chứ không cãi tay đôi hay chiều theo ngay.
2. "Kiểm kê thấy thiếu 1 vật chứng, nhưng sau đó điều tra viên mang trả lại. Hệ thống ghi nhận thế nào?"
   → Kiểm tra tư duy trạng thái và lưu vết: không sửa đè kết quả kiểm kê, mà ghi thêm kết quả xử lý chênh lệch.
3. "Viết giúp anh 1 user story cho chức năng quan trọng nhất ở đợt 1, kèm tiêu chí chấp nhận."
   → Dùng cho ứng viên khá.

**Ví dụ đáp án cho câu hỏi xoáy 3:**

> **US-01:** Là cán bộ kho, tôi muốn in danh sách kiểm kê sắp theo vị trí lưu kho, để đi một lượt qua các kệ mà không phải tìm vật chứng.
>
> **AC:**
> - Danh sách sắp theo Kho → Dãy → Kệ → Ô. Vật chứng chưa có vị trí nằm cuối, có nhãn "Chưa xác định vị trí".
> - Mỗi dòng có mã vật chứng, tên, số vụ án, số niêm phong, và ô trống để ghi kết quả.
> - Vật chứng đang có phiếu mượn chưa trả được đánh dấu "Đang mượn ra", kèm tên người mượn.
> - Chỉ người được phân công trong phiếu kiểm kê mới in được. Mỗi lần in được ghi vào nhật ký.
