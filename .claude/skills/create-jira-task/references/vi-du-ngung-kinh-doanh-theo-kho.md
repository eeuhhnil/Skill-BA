# Ví dụ: Ngừng kinh doanh sản phẩm theo từng kho

**Summary:** Ngừng kinh doanh / ẩn sản phẩm theo từng kho

## 1. Đặc điểm khách hàng
Cửa hàng quản lý hàng hoá ở nhiều kho, cùng một sản phẩm có thể có ở nhiều kho. Theo thời gian, cửa hàng thôi dùng một số kho hoặc thôi bán một số sản phẩm ở một kho.

## 2. Câu chuyện nghiệp vụ
Khi không còn dùng một kho, hoặc không còn bán một số sản phẩm ở một kho, cửa hàng muốn những sản phẩm đó không còn xuất hiện ở kho đó, trong khi các kho khác vẫn bán bình thường. Quy trình hiện tại:
1. Chuyển hết hàng còn lại sang kho khác (nếu có).
2. Vào danh sách sản phẩm, lọc theo kho cần thôi dùng, chọn các sản phẩm và ngừng kinh doanh.
3. Tiếp tục bán hàng ở các kho còn lại.

## 3. Phần mềm đáp ứng
- Ngừng kinh doanh sản phẩm làm được cho từng sản phẩm hoặc hàng loạt. Sản phẩm bị ngừng không còn bán được, dữ liệu cũ vẫn giữ.
- Ngừng hoạt động kho: màn Bán hàng không chọn được kho đó nữa. Kho mặc định không ngừng hoạt động được.
- Xoá kho khỏi sản phẩm: làm được với sản phẩm thường, kể cả đã phát sinh bán hàng, nhưng phải làm từng sản phẩm một. Sản phẩm theo dõi lô không xoá kho được.
- Kho đã hết tồn vẫn hiển thị trong thông tin tồn kho của sản phẩm với số lượng 0.

Tuy nhiên, ngừng kinh doanh luôn áp dụng cho sản phẩm ở tất cả các kho, chưa ngừng được riêng cho một kho.

## 4. Khó khăn
- Ngừng kinh doanh sản phẩm của một kho thì các kho khác cũng bị ngừng theo. Ví dụ thực tế: ngừng 565 sản phẩm của "Kho bán hàng" thì 565 sản phẩm này ở "KhoBH" cũng không bán được nữa, ảnh hưởng đến kho đang hoạt động.
- Kho mặc định không ngừng hoạt động được, nên khách không có cách nào thôi dùng kho này mà không ảnh hưởng kho khác.
- Kho đã chuyển hết hàng vẫn hiển thị trong thông tin sản phẩm với tồn 0. Muốn bỏ đi thì phải xoá kho cho từng sản phẩm, và sản phẩm theo lô thì không xoá được.

## 5. Mong muốn
- Ngừng kinh doanh hoặc ẩn sản phẩm theo từng kho, cho một sản phẩm hoặc nhiều sản phẩm cùng lúc.
- Sản phẩm bị ngừng ở kho nào thì chỉ không còn hiển thị và bán ở kho đó. Các kho khác vẫn hiển thị và bán hàng bình thường.
