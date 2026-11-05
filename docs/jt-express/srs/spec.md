---
type: srs
feature: jt-express
status: draft
created: 2026-10-27
updated: 2026-10-27
owner: "@thuhong"
links: [docs/jt-express/flow-mau/flow.md, docs/ghn-express/srs/spec.md, docs/ahamove/srs/spec.md, docs/vnpost/srs/spec.md]
tags: []
changelog:
  - 2026-10-27 | /ba-write-srs | bổ sung FR-06 (Hoàn trả hàng) — từ docs/jt-express/flow-mau/flow.md, kèm thiết kế Figma
  - 2026-10-27 | /ba-write-srs | bổ sung FR-05 (Hủy đơn), FR-07 (Đối soát COD) — từ docs/jt-express/flow-mau/flow.md
  - 2026-10-27 | /ba-write-srs | bổ sung FR-04 (Xem chi tiết & hành trình) — từ docs/jt-express/flow-mau/flow.md
  - 2026-10-27 | /ba-write-srs | bổ sung FR-03 (In vận đơn) — từ docs/jt-express/flow-mau/flow.md
  - 2026-10-27 | /ba-write-srs | initial draft FR-01 (Kết nối), FR-02 (Tạo đơn) — từ docs/jt-express/flow-mau/flow.md
---

# SRS — Tích hợp J&T Express: Kết nối tài khoản, Tạo đơn vận chuyển, In vận đơn, Xem chi tiết vận đơn, Hủy đơn, Đối soát COD

> Phạm vi tài liệu này: **FR-01 đến FR-07** (trừ số thứ tự, đủ cả 7 FR) — theo đánh số tại `docs/jt-express/flow-mau/flow.md` (viết dựa trên tài liệu API J&T Open Platform do anh Thu Hồng cung cấp trực tiếp, ngày 2026-10-27, cộng với xác nhận trực tiếp từ J&T cho phần Hoàn trả hàng).

## 1. Mục đích

Cho phép chủ shop kết nối trực tiếp tài khoản J&T Express ngay trong EasyPOS (không cần thao tác ngoài hệ thống), và cho phép nhân viên bán hàng tạo đơn giao hàng qua J&T Express ngay tại màn Bán hàng — so sánh phí với Goship/SPX/GHN/Ahamove/VNPost đang có, theo dõi vận chuyển tập trung trong EasyPOS thay vì phải tra cứu chéo trên hệ thống J&T.

## 2. Câu chuyện nghiệp vụ

*(Bỏ qua Mục 2.1 "Đặc điểm khách hàng" — đây là cải tiến chung cho mọi khách hàng dùng EasyPOS, không xuất phát từ yêu cầu của 1 khách hàng cụ thể.)*

### 2.2 Bối cảnh — khách hàng đang làm gì, vướng ở đâu

EasyPOS hiện đã tích hợp trực tiếp 5 đơn vị vận chuyển tại màn Bán hàng/Đơn hàng: **Goship** (đa hãng), **SPX Express**, **GHN**, **Ahamove** và **VNPost** — seller chọn đơn vị, hệ thống so sánh phí, tạo vận đơn, theo dõi trạng thái ngay trong EasyPOS (nguồn: `docs/_shared/easypos-base-knowledge.md` Mục 2.15/2.17; GHN tại `docs/ghn-express/srs/spec.md`; Ahamove tại `docs/ahamove/srs/spec.md`; VNPost tại `docs/vnpost/srs/spec.md`).

Với **J&T Express**, EasyPOS hiện **chưa có kênh tích hợp trực tiếp** nào. Seller muốn gửi hàng qua J&T phải thao tác hoàn toàn bên ngoài EasyPOS: tự tạo đơn trên hệ thống J&T, tự nhập lại địa chỉ/kiện hàng đã có sẵn trong đơn bán, và không có cách nào theo dõi trạng thái giao hàng J&T ngay trong EasyPOS.

### 2.3 Phần mềm đã/chưa đáp ứng

- **Đã đáp ứng:** Tạo đơn, so sánh phí, theo dõi trạng thái cho Goship, SPX Express, GHN, Ahamove và VNPost ngay trong màn Bán hàng/Đơn hàng.
- **Chưa đáp ứng:** Không có cách kết nối tài khoản J&T, tạo đơn J&T, hay xem trạng thái vận chuyển J&T trong EasyPOS.
- **Cấu trúc nghiệp vụ liên quan:** Cơ chế xác thực của J&T gồm **2 lớp tách biệt**, khác cả 5 đối tác đã có:
  - **Lớp ứng dụng** (cấu hình hệ thống, không thuộc phạm vi thao tác của 1 shop cụ thể): EasyPOS đăng ký 1 ứng dụng với J&T **một lần duy nhất**, dùng chung cho mọi shop — không có OTP (như GHN), không có mã kích hoạt SMS (như Ahamove), không có cổng tự đăng ký tự phục vụ theo từng shop (như VNPost).
  - **Lớp tài khoản shop:** mỗi shop có 1 bộ Mã khách hàng + Mật khẩu riêng do J&T cấp khi ký hợp đồng gửi hàng — đây là phần duy nhất chủ shop phải tự nhập ở màn "Kết nối" trong EasyPOS.
  - **Địa chỉ hành chính:** J&T hỗ trợ khai báo **song song cả 2 cấp (Tỉnh/Phường, theo danh mục hành chính quốc gia mới) và 3 cấp (Tỉnh/Huyện/Phường, theo danh mục riêng của J&T)** ngay trên từng đơn hàng — khác VNPost phải chọn chết 1 mô hình địa chỉ cho toàn hệ thống.

### 2.4 Khó khăn đang gặp phải

Giống Ahamove/VNPost: coi như chưa có khách hàng EasyPOS nào dùng J&T trước đó — không có số liệu đo lường được (thời gian tốn thêm mỗi đơn, tần suất sai lệch dữ liệu) để trích dẫn. Lý do triển khai là **mở rộng danh mục đơn vị vận chuyển tích hợp sẵn** (đã có Goship/SPX/GHN/Ahamove/VNPost, nay thêm J&T Express) để đáp ứng nhu cầu shop muốn dùng J&T mà không phải thao tác tay trên 2 hệ thống, không cần chờ số liệu định lượng mới triển khai.

### 2.5 Mong muốn

- Chủ shop muốn kết nối trực tiếp tài khoản J&T ngay trong EasyPOS để không phải thao tác thủ công bên ngoài.
- Nhân viên bán hàng muốn tạo đơn giao J&T ngay tại màn bán hàng, so sánh phí với Goship/SPX/GHN/Ahamove/VNPost, để chọn phương án tối ưu cho khách.
- Nhân viên bán hàng và chủ shop muốn theo dõi trạng thái vận chuyển J&T tập trung trong EasyPOS, không phải tra cứu chéo trên hệ thống J&T.

*(Mục 3.A User Story — bỏ qua: mong muốn từng actor đã rõ ở Mục 2.5, luồng ở Mục 3 đã ghi rõ tác nhân từng bước.)*

*(Mục 3.B Giải pháp sơ bộ:)* Giải pháp gồm 2 phần liên kết theo trình tự sử dụng: (1) cấu hình ứng dụng J&T ở cấp hệ thống (1 lần, không phải việc của shop) + chủ shop kết nối tài khoản J&T của riêng mình (chỉ cần Mã khách hàng + Mật khẩu); (2) nhân viên bán hàng dùng kết nối đó để tạo đơn vận chuyển J&T ngay trong luồng bán hàng, có so sánh phí với Goship/SPX/GHN/Ahamove/VNPost — hệ thống tự xử lý việc khai báo địa chỉ 2 cấp/3 cấp phía sau, nhân viên bán hàng chỉ cần nhập địa chỉ như bình thường.

## 3. Giải pháp & ảnh hưởng

> **Phạm vi áp dụng:** Áp dụng mọi loại hình kinh doanh, trừ **Xăng dầu** và **Taxi** — giống quy tắc đang áp dụng cho SPX Express/GHN/Ahamove/VNPost.

Figma: https://www.figma.com/design/7yOQ1RJx3slIOkZeT2j7sY/EasyPos---KhanhBui---Design?node-id=11137-159877&p=f&t=HOp0kSc2dYhJbjNL-0

### 3.C.1 — FR-01: Kết nối tài khoản J&T Express

**Màn hình:** Thẻ "J&T Express" tại màn Cấu hình vận chuyển (Cài đặt) hiện khối giới thiệu, nút "Kết nối" mở modal "Kết nối tài khoản J&T Express".

> **Lưu ý thiết kế quan trọng:** màn này chỉ thu thập đúng thông tin riêng của shop (Mã khách hàng + Mật khẩu). Phần cấu hình ứng dụng dùng để J&T xác thực nguồn gốc yêu cầu (tương đương 1 "giấy phép" cho cả hệ thống EasyPOS) được khai báo sẵn **một lần ở cấp hệ thống**, dùng chung cho mọi shop — không hiện trên màn hình này, không phải việc chủ shop tự làm.

| # | Tên trường | Định dạng | Bắt buộc? | Validate | Ghi chú |
|---|---|---|---|---|---|
| 1 | Mã khách hàng | Freetext | Có | Trống → "Vui lòng nhập Mã khách hàng.", khóa nút | Trường API: `customerCode`. Do J&T cấp khi shop ký hợp đồng gửi hàng |
| 2 | Mật khẩu | Freetext (ẩn ký tự) | Có | Trống → "Vui lòng nhập Mật khẩu.", khóa nút | Trường API: `password`. Do J&T cấp cùng lúc với Mã khách hàng; EasyPOS tự mã hóa trước khi lưu/gửi đi, không hiển thị lại mật khẩu gốc sau khi nhập |

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép chủ shop tự kết nối tài khoản J&T ngay trong EasyPOS, không cần thao tác ngoài hệ thống (giải quyết khó khăn ở Mục 2.4) |
| Tác nhân | Người có quyền cấu hình vận chuyển (thường là chủ shop) |
| Điều kiện tiên quyết | Đã đăng nhập; có quyền cấu hình vận chuyển; J&T Express đang ở trạng thái "Chưa kết nối"; shop đã ký hợp đồng với J&T và được cấp Mã khách hàng/Mật khẩu |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Vào Cấu hình vận chuyển, bấm "Kết nối" ở thẻ J&T Express | Mở modal "Kết nối tài khoản J&T Express", hiện đúng 2 ô nhập (Mã khách hàng, Mật khẩu) |
| 2 | Modal đang mở | Nhập đủ 2 trường, bấm "Kết nối" | Thiếu 1 trong 2 trường → khóa nút, báo lỗi tại trường tương ứng. Đủ dữ liệu → hệ thống mã hóa mật khẩu rồi gửi yêu cầu xác thực thử (dùng dịch vụ Check phí với bộ dữ liệu mẫu tối thiểu, không tạo đơn thật) để xác nhận Mã khách hàng/Mật khẩu vừa nhập hợp lệ |
| 3 | Trước khi kết nối thành công | Bấm ✕/"Hủy" | Đóng modal, không lưu kết nối |
| 4 (tự động) | Kết nối thành công | (Hệ thống tự động) | Lưu Mã khách hàng + Mật khẩu đã mã hóa theo shop; thẻ J&T chuyển "Đã kết nối"; báo "Kết nối J&T Express thành công!", đóng modal; toàn bộ thiết lập địa chỉ lấy hàng và cấu hình vận chuyển mặc định đang dùng chung cho Goship/SPX/GHN/Ahamove/VNPost cũng tự động áp dụng cho J&T — không cần cấu hình lại riêng |

**Lỗi/ngoại lệ (kết quả bước 2):**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| Mã khách hàng hoặc Mật khẩu không đúng | "Mã khách hàng hoặc mật khẩu không đúng. Vui lòng kiểm tra lại." | Giữ modal và dữ liệu đã nhập — lỗi của shop, sửa được ngay |
| Tài khoản J&T của shop không tồn tại / đã bị vô hiệu hóa / đã bị khóa | "Tài khoản J&T không tồn tại hoặc đã bị khóa. Vui lòng liên hệ J&T để kiểm tra lại." | Giữ modal — đây là tình trạng của chính tài khoản J&T shop đang dùng, không phải lỗi thao tác trong EasyPOS |
| Lỗi cấu hình ứng dụng ở cấp hệ thống (không liên quan tới Mã khách hàng/Mật khẩu vừa nhập) | "Không thể kết nối lúc này. Vui lòng thử lại sau." | **Không yêu cầu shop kiểm tra lại thông tin** — đây là sự cố hệ thống ảnh hưởng đồng loạt mọi shop đang dùng J&T, không phải vấn đề riêng của 1 shop. Ghi nhận để đội vận hành xử lý |
| Lỗi hệ thống/timeout khác | "Không thể kết nối lúc này. Vui lòng thử lại sau." | Giữ modal và dữ liệu đã nhập |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-jtexpress-001 | Kết nối J&T Express **không có khái niệm hết hạn theo thời gian** (khác GHN OTP 10 phút, Ahamove mã kích hoạt 10 phút, VNPost token 7 ngày) — một khi kết nối thành công, chỉ mất hiệu lực nếu J&T thu hồi/khóa tài khoản phía shop. |
| BR-jtexpress-002 | Không có bước xác thực tức thời (OTP/SMS) như GHN/Ahamove, cũng không có cổng tự đăng ký tự phục vụ như VNPost — EasyPOS không tự tạo tài khoản hộ shop, không dẫn link đăng ký (J&T cấp tài khoản qua Sale/hợp đồng). |
| BR-jtexpress-003 | Không có dịch vụ "kiểm tra tài khoản"/"lấy phiên đăng nhập" riêng để xác nhận kết nối ngay — EasyPOS xác nhận gián tiếp bằng cách gọi thử dịch vụ Check phí (ít tác dụng phụ nhất, không tạo đơn thật). |

---

### 3.C.2 — FR-02: Tạo đơn vận chuyển J&T Express từ đơn bán hàng

**Màn hình:** Tại màn **Bán hàng**, tab "Chi tiết đơn hàng" + tab "ĐVVC" (màn hiện có cho Goship/SPX/GHN/Ahamove/VNPost, bổ sung J&T vào danh sách đơn vị) — không phải màn/popup riêng.

**Ngoài phạm vi v1** (không đưa vào thiết kế lần này, giống cách VNPost/Ahamove cũng không mở hết mọi tính năng nâng cao ở vòng đầu):
- Gửi nhiều kiện hàng tách rời tới cùng 1 người nhận trong 1 lần bán (J&T gọi là "Đơn nhiều kiện").
- Đơn đổi trả hàng (giao thành công và thu về hàng đổi trả cùng lúc).
- Hình thức thanh toán cước "cuối tháng" (thuộc hợp đồng công nợ riêng với J&T, ngoài phạm vi 1 đơn bán lẻ) — v1 chỉ hỗ trợ người gửi hoặc người nhận trả cước ngay.

| # | Tên trường | Định dạng | Bắt buộc? | Validate | Ghi chú |
|---|---|---|---|---|---|
| 1 | Tên, SĐT người nhận | Freetext | Có | Giống quy tắc chung đang áp dụng cho Goship/SPX/GHN/Ahamove/VNPost | Trường API: `name`, `mobile` |
| 2 | Địa chỉ chi tiết | Freetext | Có | Độ dài 4–250 ký tự | Trường API: `address` |
| 3 | Tỉnh/Thành phố, Quận/Huyện, Phường/Xã | 3 Dropdown | Có | Nhập đủ 3 cấp như bình thường — **không có lựa chọn "2 cấp/3 cấp" nào hiển thị trên form này** (xem cơ chế ở Luồng xử lý bước 3) | Trường API: `prov`, `city`, `area` |
| 4 | Cân nặng | Số (kg) | Có | 0,01 – 999kg | Trường API: `weight` |
| 5 | Kích thước (dài, rộng, cao) | Số (cm) | Không | Dài tối đa 320cm, rộng tối đa 100cm, cao tối đa 180cm — vượt báo lỗi tại trường, chặn tiếp tục | Trường API: `length`, `width`, `height` |
| 6 | Loại dịch vụ | — (không hiển thị trên form) | — | Cố định "Chuyển phát tiêu chuẩn" — J&T xác nhận trực tiếp (2026-10-27) tài khoản EasyPOS/shop chỉ áp dụng dịch vụ này, không dùng "Chuyển phát Nhanh"/"Chuyển phát Siêu tốc" | Trường API: `productType = "EXPRESS"` (cố định) |
| 7 | Loại hàng hóa | Dropdown: "Tài liệu" / "Hàng hóa" (mặc định) / "Đồ tươi sống" | Có | | Trường API: `goodsType` |
| 8 | Hình thức gửi | Radio: "J&T đến lấy hàng" (mặc định) / "Mang ra bưu cục" | Có | | Trường API: `serviceType` |
| 9 | Hình thức phát | Radio: "Phát bình thường" (mặc định) / "Khách tự đến bưu cục lấy" | Có | | Trường API: `deliveryType` |
| 10 | Người trả cước | Radio: "Người gửi thanh toán" (mặc định) / "Người nhận thanh toán" | Có | | Trường API: `payType` (`PP_CASH`/`CC_CASH`) |
| 11 | Thu hộ (COD) | Radio "Thu hộ (COD)" / "Không COD" (mặc định) + số tiền | Không | Số tiền tối đa **30.000.000đ** — vượt báo lỗi, chặn tạo vận đơn | Trường API: `codMoney` |
| 12 | Bảo hiểm hàng hóa (khai giá) | Radio "Có khai giá" / "Không khai giá" (mặc định) + giá trị khai báo | Không | Giá trị tối đa **30.000.000đ**; phí khai giá phát sinh thêm theo tỷ lệ phần trăm trên giá trị khai báo (J&T tự tính, hiển thị lại) | Trường API: `isInsured`, `goodsValue` |
| 13 | Gọi báo trước khi hoàn | Switch, mặc định tắt | Không | Bật thì J&T gọi điện cho người gửi trước khi chuyển hoàn khi giao thất bại (không liên lạc được thì gửi SMS) | Trường API: `isCallBeforeReturn` |
| 14 | Số ngày lưu kho thêm trước khi chuyển hoàn | Số, mặc định 0 | Không | Tối đa 7 ngày; mỗi ngày lưu kho thực tế phát sinh phí (J&T tự tính) | Trường API: `stayWarehouseDays` |
| 15 | Ghi chú đơn hàng | Freetext | Không | | Trường API: `remark` |

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép nhân viên bán hàng tạo vận đơn J&T ngay trong luồng bán hàng, so sánh phí với Goship/SPX/GHN/Ahamove/VNPost trước khi chọn (giải quyết khó khăn ở Mục 2.4) |
| Tác nhân | Nhân viên bán hàng |
| Điều kiện tiên quyết | J&T đã kết nối (FR-01); đơn hàng chưa hủy và chưa có vận đơn J&T |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Tại màn Bán hàng, nhân viên bán hàng chọn vận chuyển cho đơn đang tạo | Đơn đã hủy hoặc đã có vận đơn J&T → không cho tạo vận đơn mới |
| 2 | Đơn đủ điều kiện | Nhập địa chỉ người nhận (đủ Tỉnh/Huyện/Xã như bình thường) + thông tin kiện hàng tại "Chi tiết đơn hàng", mở tab "ĐVVC" | Cân nặng/kích thước vượt giới hạn → báo lỗi tại trường, chặn tiếp tục |
| 3 | Đã đủ địa chỉ + kiện hàng | (Hệ thống tự động) | Gọi dịch vụ tính phí để hiện phí so sánh ban đầu, dùng đúng dữ liệu địa chỉ 3 cấp vừa nhập. J&T phục vụ địa chỉ → hiện phí. J&T báo không khớp danh mục địa chỉ → hệ thống **tự động thử lại 1 lần theo cách khai báo địa chỉ còn lại (2 cấp)**, không cần nhân viên thao tác gì thêm; cả 2 cách đều không khớp mới hiện "Không khả dụng". Lỗi dịch vụ khác → "Không khả dụng" kèm lý do. Chưa có kết quả → báo chưa tính được phí, cho thử lại |
| 4 | Phí J&T đã hiển thị hợp lệ | Chọn "J&T Express" trong danh sách | Hiện khối field riêng của J&T (bảng field ở trên) |
| 5 | Đang ở khối field riêng J&T | Chọn dịch vụ, thay đổi COD/khai giá, các lựa chọn khác | Gọi lại dịch vụ tính phí, cập nhật phí dự kiến. Phí không tính được → khóa thao tác tiếp tục tới khi có phí hợp lệ |
| 6 | Phí J&T hợp lệ | Kiểm tra lại thông tin, bấm "Thanh toán" | Chuẩn bị gửi yêu cầu tạo vận đơn J&T cùng lúc hoàn tất thanh toán đơn bán |
| 7 | Đã bấm "Thanh toán" | (Hệ thống tự động) | Gửi yêu cầu tạo đơn tới J&T — nội dung gửi đi xem bảng dưới; kết quả xem bảng Lỗi/ngoại lệ bên dưới |

**Nội dung gửi sang J&T khi tạo đơn (bước 7):**

| Nhóm | Thông tin gửi đi | Trường API | Nguồn/ghi chú |
|---|---|---|---|
| Chung | Mã khách hàng, Mật khẩu | `customerCode`, `password` | Theo tài khoản J&T đã kết nối (FR-01) |
| Người gửi | Tên, SĐT, địa chỉ, Tỉnh/Huyện/Xã | `sender.name/mobile/prov/city/area/address` | Mặc định theo địa chỉ lấy hàng dùng chung (FR-01 bước 4) |
| Người nhận | Tên, SĐT, địa chỉ, Tỉnh/Huyện/Xã | `receiver.name/mobile/prov/city/area/address` | Đã nhập ở bước 2 |
| Cách khai báo địa chỉ | 2 cấp hoặc 3 cấp | `selfAddress` | Hệ thống tự chọn theo kết quả bước 3 — không phải lựa chọn của nhân viên bán hàng |
| Kiện hàng | Cân nặng, kích thước, danh sách sản phẩm | `packageInfo.weight/length/width/height`, `items[]` | Đã nhập ở bước 2 + sản phẩm trong đơn bán gốc |
| Dịch vụ | Loại dịch vụ, loại hàng hóa, hình thức gửi, hình thức phát | `productType`, `goodsType`, `serviceType`, `deliveryType` | Theo lựa chọn ở bước 4 |
| Thanh toán | Người trả cước, COD, khai giá | `payType`, `codMoney`, `goodsValue`, `isInsured` | Theo lựa chọn ở bước 4 |
| Tùy chọn hoàn | Gọi báo trước khi hoàn, số ngày lưu kho thêm | `isCallBeforeReturn`, `stayWarehouseDays` | Theo lựa chọn ở bước 4 |
| Đối chiếu | Mã đơn nội bộ | `txlogisticId` | EasyPOS tự sinh, duy nhất — chống tạo vận đơn trùng khi retry |

**Lỗi/ngoại lệ (kết quả bước 7):**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| J&T xác nhận tạo thành công | "Tạo vận đơn J&T thành công. Mã vận đơn: {mã vận đơn}." | Lưu mã vận đơn và phí thực tế J&T trả về, đơn chuyển trạng thái "Chờ lấy hàng" |
| Địa chỉ người gửi/người nhận không khớp danh mục J&T ở cả 2 cách khai báo | "Không tìm thấy địa chỉ {người gửi/người nhận} trong danh mục J&T. Vui lòng kiểm tra lại tên Tỉnh/Huyện/Xã." | Giữ dữ liệu trên form — hệ thống đã tự thử cả 2 cách khai báo địa chỉ ở bước 3, không còn cách thử thêm |
| Đơn trùng (mã đơn nội bộ chưa duy nhất) | — | Lỗi hệ thống (không phải lỗi dữ liệu người dùng nhập): tự sinh lại mã đơn nội bộ mới và thử lại 1 lần trước khi báo lỗi cho người dùng |
| Thông tin không hợp lệ | "Thông tin chưa hợp lệ, vui lòng kiểm tra lại thông tin đơn hàng." | Giữ dữ liệu trên form để sửa |
| J&T tạm ngưng phục vụ khu vực giao hàng | "J&T tạm ngưng phục vụ khu vực này. Vui lòng chọn đơn vị vận chuyển khác." | Giữ nguyên đơn bán, không tạo vận đơn |
| Lỗi hệ thống phía J&T khi cấp mã vận đơn | "Không tạo được vận đơn lúc này. Vui lòng thử lại." | Cho thử lại |
| Mất kết nối/timeout, hoặc EasyPOS không lưu được kết quả sau khi J&T đã tạo đơn | "Đang xác minh kết quả với J&T, vui lòng đợi trong giây lát." | Giữ đơn ở "Đang xác minh", KHÔNG gọi tạo đơn lần nữa; đối chiếu bằng mã đơn nội bộ với J&T trước khi cho thử lại, tránh tạo vận đơn trùng |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-jtexpress-004 | Cách khai báo địa chỉ (2 cấp hoặc 3 cấp) do hệ thống tự quyết định cho từng đơn hàng, áp dụng chung cho cả người gửi và người nhận của đơn đó — không phải lựa chọn hiển thị cho nhân viên bán hàng. Mặc định dùng đúng dữ liệu 3 cấp đã nhập; J&T báo không khớp thì hệ thống tự động thử lại với 2 cấp (lược bớt Quận/Huyện) trước khi báo lỗi cho người dùng. |
| BR-jtexpress-005 | Tên Tỉnh/Huyện/Xã khi gửi J&T được so khớp theo tên, không theo mã — hệ thống không có danh mục riêng để kiểm tra trước; lỗi tên không khớp chỉ phát hiện được khi gọi dịch vụ thật (xem bảng Lỗi/ngoại lệ). |
| BR-jtexpress-006 | Thu hộ (COD) tối đa 30.000.000đ/đơn; Khai giá (bảo hiểm) tối đa 30.000.000đ/đơn. |
| BR-jtexpress-007 | v1 chỉ hỗ trợ "Người gửi thanh toán"/"Người nhận thanh toán" — không hỗ trợ hình thức thanh toán cước cuối tháng (thuộc phạm vi hợp đồng công nợ riêng với J&T, ngoài phạm vi 1 đơn bán lẻ qua EasyPOS). |
| BR-jtexpress-008 | Mỗi đơn J&T dùng 1 mã đơn nội bộ riêng (duy nhất) để đối chiếu khi cần thử lại sau lỗi/timeout, tránh tạo vận đơn trùng. |
| BR-jtexpress-009 | Kiện hàng: cân nặng 0,01–999kg; kích thước dài ≤320cm/rộng ≤100cm/cao ≤180cm. |
| BR-jtexpress-021 | Loại dịch vụ cố định "Chuyển phát tiêu chuẩn" (`productType = EXPRESS`) cho mọi đơn — tài khoản J&T của EasyPOS/shop không áp dụng "Chuyển phát Nhanh"/"Chuyển phát Siêu tốc" (xác nhận trực tiếp J&T, 2026-10-27). |

---

### 3.C.3 — FR-03: In vận đơn J&T Express

**Màn hình:** Popup "In vận đơn J&T" — 3 điểm vào: icon "In vận đơn" ở cột Thao tác (màn Quản lý vận đơn, tab J&T), footer popup Chi tiết vận đơn, footer popup Chi tiết hóa đơn (chỉ hiện khi chính lần Thanh toán đó vừa tạo vận đơn J&T thành công) — dùng chung khung màn hình với GHN/VNPost.

**Ngoài phạm vi v1:** tính năng in hàng loạt (nhiều vận đơn trong 1 lần) — J&T có hỗ trợ nhưng EasyPOS chỉ in từng vận đơn một, giống cách đang làm với GHN/VNPost.

| # | Tên trường | Định dạng | Bắt buộc? | Validate | Ghi chú |
|---|---|---|---|---|---|
| 1 | Khổ in | Dropdown: A7 (75×100mm) / A6 (100×150mm) / A5 (148×210mm) / A4 (210×297mm) / K80 (74×80mm) | Có | Luôn có đúng 1 giá trị được chọn | Trường API: `templateSize`. Mặc định K80 (mặc định của chính J&T) |

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép in nhãn vận đơn J&T ngay trong EasyPOS để dán lên kiện hàng, không cần đăng nhập hệ thống J&T |
| Tác nhân | Nhân viên bán hàng |
| Điều kiện tiên quyết | Đơn đã có vận đơn J&T (FR-02); vận đơn chưa ở nhóm trạng thái "Kết thúc"/"Hủy" |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Vận đơn chưa ở nhóm "Kết thúc"/"Hủy" | Bấm "In vận đơn" ở 1 trong 3 điểm vào | Mở popup "In vận đơn J&T" với khổ in chọn sẵn (mặc định khổ đã dùng lần trước, lần đầu là K80). Chưa gọi J&T |
| 2 | Popup đang mở | Chọn khổ in (nếu muốn đổi), bấm "In" | Gọi dịch vụ in với đúng 1 mã vận đơn và khổ in đã chọn |
| 3 | J&T trả PDF thành công | (Hệ thống tự động) | Nhận nội dung PDF, mở tab mới hiển thị/in trực tiếp trong trình duyệt — không điều hướng sang hệ thống J&T; lưu khổ in vừa dùng làm mặc định cho lần sau |
| 4 | Đang xử lý | Bấm "Hủy"/"✕" | Đóng popup, giữ nguyên màn nguồn, bỏ qua kết quả J&T trả về sau đó |

**Lỗi/ngoại lệ:**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| Vận đơn không tồn tại hoặc không hợp lệ | "Vận đơn không tồn tại hoặc không hợp lệ." | Không tạo link in |
| Lỗi hệ thống/timeout khác | "Không tạo được lệnh in. Vui lòng thử lại." | Không tự động gọi lại |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-jtexpress-010 | v1 chỉ in từng vận đơn một, không dùng tính năng in hàng loạt — ngoài phạm vi v1. |
| BR-jtexpress-015 | Khổ in: A7/A6/A5/A4/K80 (K80 là mặc định của J&T). Lần đầu mặc định K80, từ lần 2 mặc định khổ đã dùng gần nhất. |

---

### 3.C.4 — FR-04: Xem chi tiết & hành trình vận đơn J&T Express

**Màn hình:** Popup "Chi tiết vận đơn", gồm 2 tab: "Thông tin vận đơn" và "Lịch sử giao hàng" — dùng chung khung màn hình với GHN/Ahamove/VNPost. Mở từ màn Danh sách đơn hàng/Chi tiết đơn hàng/Quản lý vận đơn.

**Nội dung hiển thị — tab "Thông tin vận đơn":**

| Nhóm | Thông tin hiển thị | Trường API | Nguồn/ghi chú |
|---|---|---|---|
| Đơn hàng gốc | Danh sách sản phẩm, tổng tiền thu | — | Lấy từ đơn bán hàng gốc |
| Chung | Mã vận đơn | `billCode` | Do J&T cấp khi tạo đơn thành công (FR-02) |
| Chung | Đơn vị vận chuyển | — | Cố định "J&T Express" |
| Chung | Dịch vụ | `productType` | Theo lựa chọn ở FR-02 |
| Chung | Trạng thái | `scanTypeCode` | Gom theo bảng ánh xạ 4 nhóm bên dưới |
| Chung | Mã đơn nội bộ | `txlogisticId` | Theo BR-jtexpress-008 |
| Người gửi/nhận | Tên, SĐT, địa chỉ | `sender`/`receiver` | Người gửi theo hồ sơ shop; người nhận theo FR-02 |
| Chi phí | Tổng phí | `inquiryFee` | J&T trả về lúc tạo đơn (FR-02) |
| Kiện hàng | Cân nặng, kích thước | `packageInfo` | Theo thông tin đã nhập ở FR-02 |

> Gọi lại dịch vụ tra cứu hành trình khi mở popup để làm mới dữ liệu, không chỉ dựa vào dữ liệu đã lưu lúc tạo đơn (giống GHN/Ahamove/VNPost).

**Nội dung hiển thị — tab "Lịch sử giao hàng":**

Hiển thị timeline các lần J&T cập nhật trạng thái, kèm thời điểm tương ứng — dựng từ chuỗi cập nhật đã nhận qua webhook, kết hợp làm mới qua dịch vụ tra cứu hành trình khi mở popup (không phải 1 trường trạng thái tĩnh). Hành trình chỉ bắt đầu ghi nhận từ lúc J&T lấy hàng thành công — mở popup trước thời điểm đó sẽ thấy lịch sử rỗng (không phải lỗi).

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép nhân viên bán hàng/chủ shop theo dõi trạng thái vận chuyển J&T tập trung trong EasyPOS (giải quyết khó khăn ở Mục 2.4) |
| Tác nhân | Hệ thống (nhận webhook, chạy ngầm; tự đồng bộ định kỳ); Nhân viên bán hàng/chủ shop (xem) |
| Điều kiện tiên quyết | Đơn đã có vận đơn J&T (FR-02) |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Mở "Chi tiết vận đơn" từ danh sách/chi tiết đơn hàng | Hiện popup, mặc định ở tab "Thông tin vận đơn", gọi lại dịch vụ tra cứu để làm mới dữ liệu |
| 2 | Popup đang mở | Chuyển sang tab "Lịch sử giao hàng" | Hiện timeline các lần cập nhật trạng thái đã nhận; chưa có cập nhật nào (đơn chưa được lấy hàng) → hiện rỗng |
| 3 (ngầm) | Không có | (Không cần người dùng mở popup) | J&T gửi cập nhật mỗi khi trạng thái đơn thay đổi; hệ thống đối chiếu theo mã vận đơn/mã đơn nội bộ, tự cập nhật |
| 4 (ngầm, định kỳ) | Vận đơn chưa ở trạng thái kết thúc | (Không cần người dùng thao tác) | EasyPOS tự động gọi lại dịch vụ tra cứu trạng thái cho các vận đơn chưa kết thúc, bù lại các lần cập nhật chủ động bị rớt (BR-jtexpress-013) |

**Lỗi/ngoại lệ (xử lý cập nhật trạng thái):**

| Tình huống | Hành động hệ thống |
|---|---|
| Cập nhật khớp đúng mã vận đơn/đơn nội bộ | Cập nhật trạng thái hiện tại và thêm vào lịch sử |
| Cập nhật trùng lặp (J&T gửi lại) | Không tạo thêm dòng lịch sử trùng |
| Cập nhật không khớp đơn nào hoặc không hợp lệ | Không cập nhật nhầm đơn khác; ghi nhận riêng để kiểm tra |
| Cập nhật đến sai thứ tự hoặc cũ hơn trạng thái hiện tại | Không làm lùi trạng thái đang hiển thị; vẫn lưu vào lịch sử |
| Cập nhật không đến hoặc đến trễ | Giữ nguyên trạng thái gần nhất, hiển thị đúng thời điểm cập nhật cuối cùng; không tự suy đoán trạng thái mới |
| Trạng thái trả về chưa có trong bảng ánh xạ nhóm | Hiển thị đúng trạng thái J&T trả về; không tự xếp nhầm vào nhóm Ngoại lệ, Hoàn trả hoặc Hủy — đã có bằng chứng thực tế phát sinh mã lạ ngoài danh mục đã biết |
| Không lấy được hành trình (lỗi dịch vụ) | "Không lấy được hành trình vận đơn.", cho thử lại |

**Bảng ánh xạ trạng thái (dùng chung 4 nhóm với Goship/SPX/GHN/Ahamove/VNPost):**

| Trạng thái J&T | Nhóm hiển thị EasyPOS |
|---|---|
| Đặt hàng · Nhận hàng · Quét mã gửi hàng · Quét hàng đến · Quét phát hàng | Giao đi |
| Giao thành công / Ký nhận | Kết thúc |
| Lấy hàng thất bại · Kiện vấn đề phát hàng · Kiện vấn đề chuyển hoàn | Ngoại lệ |
| Đang chuyển hoàn · Đã ký nhận hoàn trả | Hoàn trả |
| Hủy đơn | Hủy |
| "Kết thúc" (ý nghĩa chưa rõ — bản thân J&T cũng ghi chú đây là trường hợp cần CSKH xử lý thủ công) | Hiển thị nguyên văn, không tự xếp nhóm |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-jtexpress-011 | Dịch vụ tra cứu hành trình bắt buộc truyền đúng cặp mã vận đơn + mã đơn nội bộ khớp nhau của cùng 1 đơn — lệch 1 trong 2 thì nhận hành trình rỗng (không phải lỗi, không hiểu nhầm là "chưa có hành trình"). |
| BR-jtexpress-012 | Trạng thái vận đơn J&T gom theo bảng ánh xạ ở trên; mã lạ hoặc trạng thái "Kết thúc" (ý nghĩa không rõ) → hiển thị nguyên văn, không tự xếp nhóm, không tự suy diễn ý nghĩa ngoài những gì nguồn đã nói rõ. |
| BR-jtexpress-013 | Không coi cơ chế đẩy chủ động (webhook) là nguồn duy nhất cập nhật trạng thái — luôn đồng bộ thêm bằng cách gọi lại dịch vụ tra cứu khi mở popup, cộng thêm tác vụ đồng bộ định kỳ cho vận đơn chưa kết thúc. |
| BR-jtexpress-022 | So sánh theo thời điểm thao tác (field `scanTime`, có thật trong dữ liệu trả về) để phát hiện cập nhật sai thứ tự/cũ hơn trạng thái hiện tại → không làm lùi trạng thái đang hiển thị, vẫn lưu vào lịch sử. Cập nhật không đến/đến trễ → giữ nguyên trạng thái gần nhất, không tự suy đoán trạng thái mới. |

---

### 3.C.5 — FR-05: Hủy đơn hàng có vận đơn J&T Express

**Màn hình:** Popup xác nhận hủy, mở từ menu thao tác trên đơn có vận đơn J&T — dùng chung khung màn hình với GHN/Ahamove/VNPost.

| # | Tên trường | Định dạng | Bắt buộc? | Validate | Ghi chú |
|---|---|---|---|---|---|
| 1 | Lý do hủy | Freetext | Có | Trống → báo lỗi tại trường, khóa nút | Trường API: `reason`. Luôn bắt buộc — khác GHN/Ahamove/VNPost chỉ bắt buộc ở một số trạng thái |

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép hủy đơn hàng đã tạo vận đơn J&T ngay trong EasyPOS, hủy đơn hàng kéo theo hủy luôn vận đơn trong 1 thao tác |
| Tác nhân | Nhân viên bán hàng |
| Điều kiện tiên quyết | Đơn có vận đơn J&T; vận đơn chưa được J&T lấy hàng |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Vận đơn chưa được J&T lấy hàng | Chọn "Hủy" trên đơn có vận đơn J&T | Mở popup xác nhận, yêu cầu nhập lý do hủy |
| 2 | Popup đang mở, đã nhập lý do | Bấm "Xác nhận hủy" | Khóa nút, gửi yêu cầu hủy tới J&T |
| 3 | J&T xác nhận hủy thành công | (Hệ thống tự động) | Chuyển cả đơn hàng và vận đơn sang "Đã hủy", ghi lịch sử đơn hàng, báo "Hủy đơn hàng thành công." |
| 4 | Trước khi xác nhận | Bấm "Hủy bỏ"/đóng popup | Giữ nguyên đơn hàng và vận đơn, không gọi J&T |

**Lỗi/ngoại lệ:**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| Vận đơn đã được lấy hàng hoặc không còn ở trạng thái cho phép hủy | "Huỷ đơn hàng thất bại: vận đơn đã được lấy hàng hoặc không còn ở trạng thái cho phép hủy." | Giữ nguyên đơn hàng và vận đơn |
| Không tìm thấy đơn hoặc lỗi hệ thống/timeout khác | "Huỷ đơn hàng thất bại." | Cho thử lại |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-jtexpress-014 | Điều kiện cho phép hủy: vận đơn chưa được J&T lấy hàng. Lý do hủy luôn bắt buộc, không phân biệt trạng thái (khác GHN/Ahamove/VNPost chỉ bắt buộc ở một số trạng thái). Hủy đơn hàng và hủy vận đơn J&T là một thao tác duy nhất, không tách rời. |

---

### 3.C.6 — FR-06: Hoàn trả hàng

**Luồng xử lý (đã xác nhận trực tiếp với J&T, 2026-10-27):**

1. J&T giao hàng thất bại cho người nhận, ghi nhận trạng thái tương ứng — tính từ ngày giao thất bại đầu tiên, nếu đủ **3 ngày liên tiếp có giao thất bại** thì J&T **tự động chuyển hoàn** đơn hàng về người gửi. Riêng giao dịch lấy hàng thất bại (chưa lấy được hàng từ shop) không tính vào ngưỡng này.
2. **2 ngoại lệ** thay đổi mốc 3 ngày mặc định:
   - **Hoàn ngay lập tức** nếu lý do ghi nhận là "Người gửi yêu cầu chuyển hoàn" (do J&T/shipper liên hệ thực tế ngoài EasyPOS, không phải thao tác chủ động từ EasyPOS).
   - **Lưu kho lâu hơn 3 ngày** nếu shop đã khai số ngày lưu kho thêm lúc tạo đơn (tối đa 7 ngày, xem FR-02) — kéo dài mốc trước khi J&T tự động chuyển hoàn.
3. Việc chuyển hoàn **hoàn toàn tự động phía J&T** — EasyPOS không cần thao tác hay gọi dịch vụ nào để chủ động yêu cầu hoàn; chỉ cần nhận và hiển thị đúng trạng thái J&T trả về.

> **Khác GHN:** GHN bắt buộc shop chủ động xác nhận (banner "giao không thành công" → chọn "Giao lại" hoặc "Chuyển hoàn" → EasyPOS mới gọi API yêu cầu hoàn). **J&T không có bước xác nhận/lựa chọn nào** — không banner, không nút "Giao lại"/"Chuyển hoàn". Chuyển hoàn là quyết định một chiều của J&T, EasyPOS chỉ quan sát qua webhook.
4. Khi J&T giao hàng hoàn về tới người gửi và được ký nhận, EasyPOS nhận được tín hiệu qua webhook (cơ chế đã có ở FR-04) — đây chính là xác nhận "đã nhận lại hàng hoàn", hiện nút "Xác nhận hàng hoàn" trên màn "Đơn hoàn vận chuyển". **Không có bước gọi riêng để "xác nhận nhận hàng" với J&T** — tái sử dụng đúng cơ chế đồng bộ trạng thái đã thiết kế ở FR-04.
5. Sau khi nhân viên bấm "Xác nhận hàng hoàn": kiểm hàng, nhập số lượng nhập kho, tạo đơn Trả hàng, sinh hóa đơn điều chỉnh — theo đúng logic đã dùng cho SPX/GHN/Ahamove/VNPost.

**Ngoài phạm vi v1:** nghiệp vụ "giao một phần" (nhận biết nhưng không xử lý UI riêng — EasyPOS v1 không hỗ trợ giao một phần, xem FR-02); nơi giao phiếu ký nhận giấy riêng biệt với người gửi (không có nhu cầu tương ứng hiện tại).

**Quy tắc nghiệp vụ:** xem BR-jtexpress-019 và BR-jtexpress-020 tại `docs/jt-express/flow-mau/flow.md` FR-06.

---

### 3.C.7 — FR-07: Đối soát COD vận đơn J&T Express

**Màn hình:** Màn "Danh sách phiếu đối soát" + hộp thoại "Tạo phiếu đối soát" (2 bước: Chọn vận đơn → Số liệu đối soát) — dùng chung khung màn hình với Goship/SPX/GHN/Ahamove/VNPost, bổ sung J&T vào danh sách đơn vị vận chuyển có thể chọn.

> **Khác biệt quan trọng, giống tình trạng Ahamove/VNPost:** J&T không công bố field/dịch vụ riêng nào để xác nhận "đã thu COD"/"đã chuyển khoản" (khác GHN có field tường minh cho việc này) — vì vậy EasyPOS **không tự động kết luận Khớp/Lệch** cho vận đơn J&T như đang làm với GHN, tránh kết luận sai khi thiếu dữ liệu nguồn.

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép chủ shop/kế toán đối chiếu COD và phí vận chuyển của các vận đơn J&T đã kết thúc, lưu thành phiếu đối soát |
| Tác nhân | Người có quyền đối soát (thường là chủ shop/kế toán) |
| Điều kiện tiên quyết | Có vận đơn J&T đã kết thúc, có COD > 0, chưa thuộc phiếu đối soát nào |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Có quyền đối soát | Mở "Danh sách phiếu đối soát" | Hiển thị các phiếu trong khoảng ngày mặc định (7 ngày gần nhất) |
| 2 | Không có | Bấm "Tạo phiếu đối soát", chọn Đơn vị vận chuyển "J&T Express" và khoảng ngày | Hiển thị (Bước 1 của hộp thoại) các vận đơn J&T thỏa điều kiện đối soát, kèm dữ liệu đã lưu lúc tạo vận đơn (COD, phí) |
| 3 | Đã chọn vận đơn | Tick chọn vận đơn, bấm "Tiếp tục" | Lấy lại trạng thái/dữ liệu hiện có của từng vận đơn đã chọn từ J&T, hiển thị Bước 2 với bảng so sánh |
| 4 | Đang ở Bước 2 | Kiểm tra số liệu, nhập ghi chú (nếu cần), bấm "Tạo phiếu" | Lưu phiếu + chi tiết, đánh dấu các vận đơn đó đã đối soát, báo "Tạo phiếu đối soát thành công." |

**Kết quả từng dòng:** cố định **"Cần đối chiếu thủ công"** cho mọi vận đơn J&T — nhân viên tự xác nhận khớp hay không dựa trên sao kê/thông báo thực tế từ J&T trước khi đưa vào phiếu, EasyPOS không tự tính "Khớp"/"Lệch" như đang làm với GHN.

**Dữ liệu hiển thị để đối chiếu:**

| Nhóm | Thông tin hiển thị | Trường API | Nguồn/ghi chú |
|---|---|---|---|
| Dữ liệu đầu (lúc tạo đơn) | COD đã khai, Tổng phí | `codMoney`, `inquiryFee` | Lấy từ kết quả tạo vận đơn (FR-02), không cập nhật lại sau đó |
| Dữ liệu cuối (lúc đối soát) | Trạng thái, thông tin hành trình hiện có | theo dữ liệu tra cứu hành trình (FR-04) | J&T không có field COD riêng trong dữ liệu hành trình — chỉ có thông tin trạng thái, không có số tiền đã thu/đã chuyển |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-jtexpress-017 | Chỉ liệt kê vận đơn J&T đã kết thúc, có COD > 0, chưa thuộc phiếu đối soát nào. |
| BR-jtexpress-018 | Không tự động tính "Khớp"/"Lệch" cho vận đơn J&T do thiếu field xác nhận "đã thu COD"/"đã chuyển khoản" từ nguồn — kết quả mỗi dòng cố định "Cần đối chiếu thủ công", nhân viên tự xác nhận trước khi đưa vào phiếu. |

### 3.D Ảnh hưởng

| Phạm vi | Tên nghiệp vụ/tab bị ảnh hưởng | Mức độ | Mô tả ảnh hưởng cụ thể |
|---|---|---|---|
| Nội bộ | Cài đặt > Cấu hình vận chuyển (Tích hợp bên thứ 3) | Cao | Bổ sung thẻ/khối "J&T Express" cạnh Goship/SPX/GHN/Ahamove/VNPost đã có — thêm trạng thái Đã/Chưa kết nối và thao tác Kết nối |
| Nội bộ | Bán hàng > tab "ĐVVC" | Cao | Bổ sung J&T vào danh sách đơn vị vận chuyển để so sánh phí khi tạo đơn, cùng khối field riêng của J&T |
| Nội bộ | Bán hàng > Thanh toán | Trung bình | Hành động "Thanh toán" khi đơn đã chọn J&T ở tab ĐVVC sẽ kiêm luôn gửi yêu cầu tạo vận đơn J&T — cần đảm bảo luồng thanh toán hiện có xử lý thêm bước này mà không chặn các trường hợp không dùng J&T |
| Nội bộ | Đơn hàng > Quản lý vận đơn, popup Chi tiết vận đơn, popup Chi tiết hóa đơn | Trung bình | Bổ sung icon/nút "In vận đơn" cho vận đơn J&T tại 3 điểm vào đã có sẵn cho GHN/VNPost (FR-03) |
| Nội bộ | Đơn hàng > Danh sách đơn hàng, Quản lý vận đơn | Trung bình | Bổ sung hiển thị trạng thái/mã vận đơn J&T và popup "Chi tiết vận đơn" dùng chung khung với GHN/Ahamove/VNPost (FR-04) |
| Nội bộ | Đơn hàng > Danh sách đơn hàng (menu thao tác "Hủy") | Trung bình | Bổ sung điều kiện/thao tác hủy riêng cho đơn có vận đơn J&T (FR-05) |
| Nội bộ | Đơn hàng > Đơn hoàn vận chuyển | Cao | Bổ sung J&T vào khung màn hình "Đơn hoàn vận chuyển" dùng chung với GHN/Ahamove/VNPost, tái sử dụng logic kho/hóa đơn điều chỉnh của SPX mục 3.12 (FR-06) |
| Nội bộ | Đối soát giao dịch > Danh sách phiếu đối soát, Tạo phiếu đối soát | Trung bình | Bổ sung J&T vào danh sách đơn vị vận chuyển có thể chọn khi tạo phiếu đối soát (FR-07) |
| Nội bộ | Cài đặt > Phân quyền | Thấp | Chưa phát hiện cần quyền mới riêng cho J&T — giả định dùng chung quyền "Cấu hình vận chuyển" đã có cho Goship/SPX/GHN/Ahamove/VNPost; cần xác nhận lại với BA/PM phụ trách phân quyền |
| Nội bộ | Cài đặt > cấu hình hệ thống (ngoài phạm vi 1 shop) | Cao | Cần nơi khai báo thông tin ứng dụng dùng chung cho mọi shop (lớp xác thực ở cấp hệ thống, xem Mục 2.3) — đây là cấu hình vận hành/kỹ thuật, không phải màn hình nghiệp vụ cho shop, nêu ở đây để PM/Dev không bỏ sót khi lên kế hoạch triển khai |

## 4. Yêu cầu phi chức năng

> Theo file đảm bảo yêu cầu hiệu năng, bảo mật chung của dự án.

## Open Questions

Phạm vi FR-01, FR-02, FR-03, FR-04, FR-05, FR-07 **không còn Open Question nào chặn tiến độ** — các điểm sau không ảnh hưởng tới thiết kế đã chốt trong tài liệu này, chỉ cần xác nhận thêm trước khi code để tránh phát sinh lỗi lúc tích hợp thật:

- [ ] Khai giá (bảo hiểm) và thông tin khai giá có bắt buộc gửi cho **mọi** đơn J&T hay chỉ khi shop chọn mua khai giá — 2 nguồn tài liệu J&T đang ghi khác nhau, cần xác nhận khi tích hợp thật trên UAT.
- [ ] Vì sao đối thủ (MISA eShop) chỉ hiện đúng 1 trường "Mã khách hàng" khi kết nối J&T mà không có ô Mật khẩu — xác nhận J&T có cho phép bỏ qua Mật khẩu trong một số trường hợp không, hay MISA chỉ lược bớt trên giao diện hiển thị.
- [ ] Tài liệu J&T không nêu rõ vận đơn phải ở trạng thái nào mới cho phép in (khác GHN giới hạn đúng 1 trạng thái) — v1 áp dụng tạm điều kiện "chưa ở nhóm Kết thúc/Hủy" cho an toàn (in lại nhiều lần không gây hậu quả), không chặn tiến độ.
