---
title: 'competitive research: KiotViet — deep-dive'
type: 'competitive'
topic: 'KiotViet — đối thủ dẫn đầu thị trường POS Việt Nam (300.000+ khách hàng), trùng đúng phân khúc hộ kinh doanh nhỏ lẻ mà EasyPOS mạnh nhất'
decision: 'KiotViet thống trị đúng phân khúc "Khác" (hộ kinh doanh nhỏ, <10 cửa hàng) mà EasyPOS đang mạnh nhất — cần hiểu sâu lý do tăng trưởng, điểm yếu thật, độ phủ ngành hàng và hướng AI để biết nên né/đánh/học gì'
source: 'run (standard, inline sequential — không có subagent/uv khả dụng, chạy tuần tự ~23 lượt search/fetch)'
status: draft
preset: 'standard'
validation: 'normal'
created: '2026-11-16'
updated: '2026-11-16'
---

# Competitive research: KiotViet

**Decision này phục vụ:** KiotViet là đối thủ dẫn đầu thị trường POS Việt Nam theo số khách hàng tự công bố (300.000+ năm 2025, tăng liên tục từ 10.000 năm 2016), với 43% khách hàng thuộc bán lẻ/thời trang/tạp hóa/siêu thị mini và 99% vận hành dưới 10 cửa hàng — gần như trùng khít với phân khúc "Khác" (hộ kinh doanh nhỏ lẻ) mà EasyPOS đang mạnh nhất (30.964 khách hàng, phân khúc lớn nhất của EasyPOS). Hiểu sâu KiotViet là bắt buộc để biết EasyPOS nên định vị thế nào khi đối đầu trực tiếp đúng vào "sân nhà" của mình.

**Lưu ý phạm vi:** không nghiên cứu giá/gói/phí theo yêu cầu. Mọi claim dưới đây có nguồn lấy trong phiên này (search/fetch), kèm publisher + ngày truy cập; chỗ nào không tìm được bằng chứng, ghi rõ "không tìm thấy bằng chứng".

---

## 1. Lịch sử công ty và vốn đầu tư

- KiotViet **thành lập năm 2014** tại Hà Nội bởi hai đồng sáng lập **Trần Nguyên Hạo và Nguyễn Tiến Trung** (sinh năm 1981, bạn học từ tiểu học). Công ty mẹ là **Citigo** (Citigo Software Việt Nam), thành lập năm 2010, ban đầu làm gia công phần mềm (outsourcing) cho thị trường nước ngoài trước khi chuyển sang xây KiotViet phục vụ SME/hộ kinh doanh trong nước [about.kiotviet.vn, truy cập 16/11/2026].
- **Mốc tăng trưởng khách hàng (tự công bố)**: 2016: 10.000 → 2019: 50.000 → 2021: 150.000 → 2022: 200.000 → mục tiêu 2025: 500.000; thực tế 2025 công bố **300.000+** khách hàng, 10.000+ khách hàng mới mỗi tháng [about.kiotviet.vn; kiotviet.vn trang chủ, truy cập 16/11/2026].
- **Vốn đầu tư**: Series A ~6 triệu USD từ **Jungle Ventures** (Singapore) và **Traveloka** (kỳ lân du lịch Indonesia). Series B **45 triệu USD năm 2021** do **KKR** dẫn đầu, nâng tổng vốn huy động lên **~53 triệu USD** [dantri.com.vn 02/09/2021; vnexpress.net; forbes.vn "KKR tham gia vòng rót vốn 45 triệu USD vào KiotViet"; businesswire.com 01/09/2021; truy cập 16/11/2026].
- **Định giá**: được báo chí ước tính **200-300 triệu USD**, đưa KiotViet vào nhóm **"soonicorn"/"cận kỳ lân"** của Việt Nam (chưa phải kỳ lân tỷ đô, nhưng gần nhất trong mảng SaaS SME) [forbes.vn "Hành trình từ 'nước kiệu sang nước đại' của cận kì lân KiotViet", theleader.vn "Thế hệ những startup Kỳ lân tiếp theo của Việt Nam", truy cập 16/11/2026].
- KiotViet lọt **Top 100 Forbes Asia 2023** (hạng mục "Best Over A Billion"/startup công nghệ tiêu dùng) — doanh nghiệp công nghệ Việt Nam duy nhất ở hạng mục này năm đó [diendandoanhnghiep.vn 31/08/2023, cafef.vn, truy cập 16/11/2026].
- **Kết luận**: KiotViet không thuộc tập đoàn kế toán/ERP lớn (như MISA) mà là startup độc lập do quỹ ngoại (KKR, Jungle Ventures, Traveloka) rót vốn — mô hình tăng trưởng kiểu VC-backed, ưu tiên market share trước, khác hẳn MISA (công ty kế toán tự có lãi từ 1994, không cần gọi vốn ngoài).

## 2. Vì sao KiotViet tăng trưởng nhanh hơn đối thủ (10k→300k trong 9 năm)

Tổng hợp từ phỏng vấn lãnh đạo và phân tích báo chí:

- **Chiến lược giá rẻ + không thu phí cài đặt**: ngay từ đầu KiotViet định giá "rẻ hơn đối thủ như Sapo.vn, Nhanh.vn ít nhất một nửa", kèm hỗ trợ điện thoại miễn phí — hạ rào cản dùng thử cho hộ kinh doanh nhỏ vốn ít, ngại rủi ro [baodautu.vn "Ẩn số KiotViet và bàn đạp từ cửa hàng nhỏ", truy cập 16/11/2026].
- **Đội ngũ bán hàng/chăm sóc khách hàng quy mô lớn, phủ khắp tỉnh thành**: theo forbes.vn, KiotViet có **~1.200 nhân viên bán hàng trực tiếp tại 28 tỉnh thành** và **150 nhân viên CSKH 24/7** — mô hình "bao vây" từng tỉnh (đi từ các tỉnh lân cận tăng trưởng tốt ở phía Bắc như Thái Nguyên, Hưng Yên, Hải Dương, song song giữ vững Hà Nội) chứ không chỉ bán online/tự助 như nhiều SaaS khác [forbes.vn; baodautu.vn, truy cập 16/11/2026].
- **Tốc độ tăng trưởng giai đoạn đầu rất cao**: từ cuối 2014 đến cuối 2015 tăng trưởng khách hàng trả phí đạt **450%**; giai đoạn sau đó duy trì **200-300%/năm** trong nhiều năm liền — một phần nhờ thị trường ngách (1,3-1,9 triệu cửa hàng bán lẻ nhỏ tại VN, theo Nielsen 2015) gần như chưa ai khai thác bài bản bằng công nghệ [genk.vn "Nữ tướng KiotViet..."; cafef.vn, truy cập 16/11/2026].
- **Hợp tác hệ sinh thái/công nghệ**: nhận chuyển giao công nghệ và tận dụng quan hệ với các công ty trong hệ sinh thái Seedcom (Haravan, Giao Hàng Nhanh, iPOS) và các tên tuổi công nghệ (Intel, Nestlé) giai đoạn đầu để mở rộng phân phối [baodautu.vn, truy cập 16/11/2026].
- **Nhận định của chính lãnh đạo KiotViet (Citigo) về rào cản tăng trưởng**: Phó TGĐ Citigo **Cao Trọng Kim Trí** cho rằng "rào cản tăng trưởng chính là thói quen quản lý truyền thống bằng sổ sách của hộ kinh doanh quy mô gia đình — thay đổi thói quen này tốn thời gian và chi phí", và KiotViet vượt qua bằng cách "lấy khách hàng làm trung tâm, tạo cơ hội dùng thử qua mô hình giá rẻ và dịch vụ chăm sóc tốt" [cafef.vn 09/06/2020, truy cập 16/11/2026].
- **Chiến lược gần đây (2025-2026)**: lãnh đạo hiện tại (Phó TGĐ **Đỗ Tuấn Anh**) nhấn mạnh **"hộ kinh doanh cần được thấu hiểu và đồng hành"** — trên 70% khách hàng KiotViet là hộ kinh doanh, và công ty tiếp tục dùng chiến lược miễn phí (hóa đơn điện tử, chữ ký số, và mới nhất là phần mềm kế toán) để giữ chân/mở rộng nhóm này khi quy định thuế thay đổi (bỏ thuế khoán từ 2026) [cafef.vn 13/01/2026, cafebiz.vn, truy cập 16/11/2026].
- **Kết luận**: tăng trưởng của KiotViet không đến từ một "phép màu" sản phẩm, mà từ tổ hợp (a) giá rẻ + không phí cài đặt ngay từ 2014-2015, (b) đội sales/CSKH vật lý rất lớn phủ tỉnh thành (mô hình tốn nhân lực nhưng hiệu quả với khách hàng ít hiểu biết công nghệ), (c) vốn ngoại (KKR, Jungle Ventures) bơm tiền để duy trì tốc độ "đốt tiền giành thị phần" mà các đối thủ bootstrapped khó theo kịp.

## 3. Pricing/gói dịch vụ — SKIP theo yêu cầu, không nghiên cứu.

## 4. Điểm yếu thực tế theo người dùng/reviewer

Tổng hợp từ App Store (id1146695068, **2.9/5 sao, ~1.400 đánh giá** — lưu ý: khác hẳn Google Play của cùng app chính "KiotViet Quản lý" có **4.4/5, ~2.170 đánh giá**, trong khi bản "KiotViet Café Nhà hàng" trên Google Play chỉ **3.6/5, ~1.180 đánh giá** — chênh lệch lớn giữa các nền tảng và các app con, nguồn: apple.com, play.google.com/appbrain, truy cập 16/11/2026), voz.vn, webtretho.vn, 1900.com.vn:

- **Hiệu năng/ổn định app**: "App cực kỳ chậm và lag" sau khi gộp app quản lý + app bán hàng FnB làm một; "app FnB lỗi liên tục"; lỗi đồng bộ thực đơn với Grab dẫn đến lên món sai [App Store reviews id1146695068, truy cập 16/11/2026].
- **UI/UX**: "giao diện cực khó nhìn"; "nút mã vạch quá bé, dễ bấm nhầm"; việc gộp 2 app gây rối thay vì tiện; khó chỉnh sửa ảnh sản phẩm sau khi tải lên; màn hình "quá nhiều chữ, khó đọc" khi mới dùng [App Store reviews; voz.vn "Kiot việt" thread id428682, truy cập 16/11/2026].
- **Hỗ trợ khách hàng**: "nhân viên CSKH quá thiếu chuyên nghiệp"; báo giá không nhất quán giữa các tư vấn viên; thời gian phản hồi lâu, tổng đài quá tải vì lượng khách lớn [App Store reviews; voz.vn, truy cập 16/11/2026]. (Một số nguồn khác lại khen KiotViet "hỗ trợ tốt nhất trong các sản phẩm cùng loại" — tín hiệu trái chiều, có thể do khác biệt vùng/thời điểm/gói dịch vụ.)
- **Spam/thông báo**: "gửi thông báo quảng cáo loạn cả lên" dù đã trả phí — complaint lặp lại nhiều lần trên App Store [truy cập 16/11/2026].
- **Thiếu tính năng**: chưa có theo dõi tuổi nợ (debt aging) rõ ràng; báo cáo tồn kho theo lô/hạn sử dụng còn thiếu; tùy chọn topping/combo trong F&B còn hạn chế (chỉ chọn 1 topping); theo các bài so sánh với Sapo (tino.vn, phanmemmkt.vn, software-listing.com): **KiotViet kém hơn Sapo về đồng bộ đơn hàng từ Shopee/Lazada/TikTok Shop, chưa tích hợp vận chuyển tự động, báo cáo/analytics nâng cao ít hơn, và gộp chung 1 màn hình cho cả kênh offline/online nên khó tách báo cáo riêng từng kênh** [tino.vn, phanmemmkt.vn, truy cập 16/11/2026] — đây là các claim từ bài so sánh dạng SEO/affiliate, độ tin cậy trung bình, nhưng khớp với complaint độc lập trên App Store về thiếu tính năng báo cáo tách kênh.
- **Kết luận**: điểm yếu lặp lại nhiều nguồn độc lập nhất là **hiệu năng app chưa ổn định sau các đợt gộp/cập nhật lớn** và **UI còn rối/khó dùng cho người mới**, dù KiotViet được đánh giá là "dễ dùng" trong các bài marketing. Khoảng cách này — giữa "dễ dùng" trên giấy và "app lag, giao diện khó nhìn" trong review thật — là một khe hở đáng chú ý.

## 5. Ecosystem/moat kế toán — KiotViet không có công ty kế toán sở hữu, xử lý thế nào?

- **Vay vốn/tài chính**: KiotViet hợp tác với **VietCredit** (gói vay tín chấp "Tin Vay Biz" 10-300 triệu, riêng Hà Nội/TP.HCM tới 500 triệu) và **MBBank** (vay tín chấp lãi suất từ 17%/năm, miễn phí trả nợ trước hạn, giải ngân online qua app MBBank, tối đa 300 triệu/12 tháng). KiotViet cũng có cổng riêng **"KiotViet Finance"** (finance.kiotviet.vn) tổng hợp các đối tác cho vay/thanh toán; một nguồn khác liệt kê thêm VPBank, Vega, KBank là đối tác [tinvay.com.vn, vnexpress.net "KiotViet hợp tác MB giải ngân gói vay 1.000 tỷ đồng", kiotviet.vn, truy cập 16/11/2026].
- **Kế toán — phát hiện quan trọng, cập nhật so với nhận định ban đầu trong đề bài**: KiotViet **vẫn có tích hợp/kết nối với MISA AMIS và MISA meInvoice** (đồng bộ hóa đơn, danh mục hàng hóa, công nợ theo thời gian thực — theo dichvudoanhnghiepssa.vn, helpeshop liên quan, truy cập 16/11/2026) — đúng như nhận định "không có công ty kế toán riêng, dựa vào MISA". **Nhưng** từ **25/09/2025**, KiotViet đã **tự phát triển và ra mắt phần mềm kế toán của riêng mình, miễn phí, tích hợp ngay trong phần mềm bán hàng** — tự động ghi vào **7 loại sổ sách theo Thông tư 88/2021/TT-BTC** và **tờ khai thuế theo Thông tư 40/2021/TT-BTC**, nhắm vào hơn 5 triệu hộ kinh doanh đang phải chuyển từ thuế khoán sang kê khai (lộ trình bỏ thuế khoán từ 2026) [vnexpress.net "Nền tảng KiotViet có thêm phần mềm kế toán miễn phí", kiotviet.vn, truy cập 16/11/2026].
  - Theo phỏng vấn Phó TGĐ Đỗ Tuấn Anh (cafebiz.vn, 07/10/2025): động cơ là **"nghĩa vụ san sẻ chi phí" cho hộ kinh doanh trước thay đổi chính sách thuế**, không phải cơ hội kinh doanh mới; lợi thế triển khai nhanh (3 tháng) nhờ dữ liệu từ 300.000+ khách hàng, "15 năm công nghệ tích lũy", và đội ngũ 1.000+ tư vấn viên toàn quốc. Bài phỏng vấn **không hề nhắc đến MISA hay đối thủ**, cũng không thảo luận hạn chế kỹ thuật [cafebiz.vn, truy cập 16/11/2026].
  - **Diễn giải**: đây có vẻ là một **lớp kế toán/tờ khai thuế "mỏng", tuân thủ tối thiểu** dành riêng cho hộ kinh doanh (sổ sách đơn giản + tờ khai, không phải ERP kế toán đầy đủ như MISA AMIS cho doanh nghiệp), ra đời **vì áp lực chính sách thuế** (bỏ khoán) chứ không phải chiến lược ecosystem dài hạn như MISA. KiotViet vẫn **không sở hữu một công ty kế toán/ERP riêng** theo đúng nghĩa MISA, nhưng đã **thu hẹp phần nào khoảng trống "không có accounting" bằng một sản phẩm tự làm, miễn phí, hẹp phạm vi** — đây là diễn biến mới (09/2025) mà bản brief ban đầu (dựa trên nghiên cứu trước) chưa cập nhật.
  - Thêm một hợp tác liên quan thuế: **Thuế TP.HCM hợp tác với KiotViet** để hướng dẫn chính sách thuế cho gần 346.000 hộ kinh doanh — cho thấy KiotViet đang chủ động xây quan hệ với cơ quan thuế để lấp khoảng trống tuân thủ, không chỉ dựa vào đối tác kế toán tư nhân [thuonggiaonline.vn, vnexpress.net, truy cập 16/11/2026].
- **Không tìm thấy bằng chứng** complaint cụ thể nào của người dùng về việc "phải dùng thêm phần mềm kế toán riêng gây bất tiện" — khác với MISA (nơi review ghi nhận complaint về upsell gói kế toán/thuế), KiotViet dường như tránh được điểm yếu này một phần nhờ bước đi mới (phần mềm kế toán miễn phí tự làm) dù ra đời muộn và có vẻ mang tính đối phó chính sách hơn là chiến lược ecosystem từ đầu.

## 6. Định hướng AI/sản phẩm 2025-2026

- **Knote — ứng dụng AI bán hàng bằng giọng nói**: ra mắt dành riêng cho hộ kinh doanh nhỏ/siêu nhỏ (tiểu thương chợ, xe đẩy cà phê...) — điểm nhấn là tính năng **"Voice-to-Order"**: chủ quán ra lệnh bằng giọng nói hoặc chat để tạo đơn hàng, giải phóng đôi tay trong giờ cao điểm. Có 4 cách lên đơn: giọng nói, gõ tên sản phẩm, copy tin nhắn, chụp ảnh. Công nghệ kết hợp xử lý giọng nói trên thiết bị với **mô hình AI do KiotViet tự tinh chỉnh (fine-tune riêng)**, tập trung vào xử lý ngôn ngữ tự nhiên tiếng Việt địa phương hóa. Ngoài lên đơn, Knote còn dùng AI để **tự động phân loại/ghi nhận chi phí** khi chủ quán nói, chụp hóa đơn, hoặc nhập tên [vneconomy.vn "Ra mắt ứng dụng bán hàng bằng giọng nói cho hộ kinh doanh nhỏ và siêu nhỏ", diendandoanhnghiep.vn, knoteapp.com, truy cập 16/11/2026].
- **Giải thưởng**: KiotViet (qua Knote) giành **"Vietnam Technology Excellence Award for AI – Technology" tại Asian Technology Excellence Awards 2026**, do Asian Business Review (Hồng Kông) tổ chức — mô tả Knote là "AI-first mobile app" nhắm vào nhóm tiểu thương/hộ kinh doanh "trước đây bị bỏ lại phía sau trong chuyển đổi số" [kết quả tổng hợp search, nguồn gốc Asian Business Review — chưa fetch được trang gốc thông báo giải thưởng, độ tin cậy trung bình-cao vì nhiều bài báo độc lập nhắc cùng nội dung, truy cập 16/11/2026].
- **So với MISA AVA eShop / CukCuk "Trợ thủ AI"** (theo nghiên cứu MISA trước đó): AVA eShop tập trung vào nhập đơn bằng giọng nói (tương tự Knote), rà soát thuế suất tự động, tìm kiếm ngôn ngữ tự nhiên; CukCuk có "Trợ thủ AI" tích hợp trong app bán hàng. **Điểm giống nhau rõ rệt**: cả KiotViet (Knote) và MISA (AVA eShop) đều chọn **"nhập đơn bằng giọng nói cho người lớn tuổi/không rành công nghệ"** làm tính năng AI đầu tiên tung ra thị trường hộ kinh doanh Việt Nam gần như cùng thời điểm (2025) — cho thấy đây là "điểm nóng" cạnh tranh AI mà cả 2 ông lớn đều nhắm tới, không phải lợi thế riêng của bên nào.
- KiotViet cũng được nhắc có **AI hỗ trợ ra quyết định trong KiotViet Hotel** (dự báo công suất phòng, theo mô tả sản phẩm) nhưng không tìm thấy chi tiết kỹ thuật cụ thể để đánh giá độ sâu — độ tin cậy thấp, chỉ là mô tả marketing [cafef.vn "KiotViet Hotel - Công nghệ tiên phong...2025", truy cập 16/11/2026].

## 7. Vertical coverage — KiotViet phủ những ngành nào

| Ngành hàng | KiotViet có phủ không? | Chi tiết/nguồn |
|---|---|---|
| Khách sạn/nhà nghỉ/homestay | **CÓ — sản phẩm riêng "KiotViet Hotel"** | Quản lý phòng/đặt phòng theo thời gian thực, tính tiền tự động theo giờ lưu trú, **quét CCCD/hộ chiếu tự động**, thanh toán QR động, báo cáo công suất phòng/tồn kho, quản lý đa chi nhánh trên 1 tài khoản, có ứng dụng AI hỗ trợ ra quyết định (mô tả marketing, chưa kiểm chứng độ sâu). Ra mắt 2024, có app Android riêng (download.com.vn) [vnexpress.net "KiotViet ra mắt phần mềm quản lý khách sạn", kiotviet.vn/kiotviet-hotel, cafef.vn, truy cập 16/11/2026]. Đây là sản phẩm **thật, có web/app riêng**, không chỉ PR — khác hẳn MISA (MISA chưa có sản phẩm PMS khách sạn tương đương). |
| Dược phẩm/nhà thuốc | **CÓ** | Kết nối **Cơ sở dữ liệu Dược Quốc gia theo chuẩn Bộ Y tế** (chứng nhận tích hợp thành công từ 25/03/2019 — sớm hơn MISA), hỗ trợ đa đơn vị tính phù hợp đặc thù dược, đạt chuẩn GPP [kiotviet.vn, truy cập 16/11/2026]. |
| Trang sức/vàng bạc | **CÓ** | In tem vàng, quản lý tồn kho theo mã vạch, xuất hóa đơn điện tử từ máy tính tiền có mã của cơ quan thuế, tổng hợp doanh thu/lợi nhuận [kiotviet.vn/phan-mem-quan-ly-tiem-vang, truy cập 16/11/2026]. |
| Karaoke/billiard | **CÓ (qua KiotViet F&B)** | Trang riêng "Bí quyết quản lý quán Karaoke hiệu quả", tính năng tính giá theo khung giờ linh hoạt (ví dụ tăng giá 20% giờ cao điểm 19h-24h), giá riêng ngày lễ/đặc biệt, quản lý nguyên liệu [kiotviet.vn, truy cập 16/11/2026]. |
| Sân Pickleball/tennis/cầu lông | **CÓ — sản phẩm riêng "Phần mềm quản lý sân Pickleball - Tennis - Cầu lông"** | Lưu lịch sử đặt sân + dịch vụ kèm theo, chống thất thoát tiền cọc, tính phí tự động theo khung giờ, gửi hóa đơn online qua Zalo, báo cáo doanh thu/lợi nhuận theo ngày/tháng/năm, chạy trên máy tính/điện thoại/máy POS [kiotviet.vn/phan-mem-quan-ly-san-pickleball-tennis-cau-long, truy cập 16/11/2026]. Xác nhận đúng như brief đề cập — đây là sản phẩm có trang riêng, không chỉ bài blog chung chung. |
| Spa/salon/nail/massage | **CÓ — sản phẩm riêng "KiotViet Salon", hơn 6.000 chủ salon & spa đang dùng** | Quản lý lịch hẹn, thông tin khách hàng, gói liệu trình/dịch vụ, nhân viên theo chi nhánh, tài chính, tồn kho nhập hàng [kiotviet.vn/kiotviet-salon, truy cập 16/11/2026]. |
| Cây xăng/xăng dầu | **KHÔNG tìm thấy sản phẩm chuyên biệt** | Search trực tiếp không ra bất kỳ trang sản phẩm/tính năng nào của KiotViet cho ngành xăng dầu; các kết quả chỉ ra phần mềm của các hãng khác (Accnet, Lạc Việt...). Đây là khoảng trống rõ ràng — giống MISA, KiotViet cũng chưa có giải pháp POS cho trạm xăng. |
| Bể bơi/cơ sở thể thao dưới nước | **KHÔNG tìm thấy bằng chứng** | Dù KiotViet đã làm rất kỹ mảng sân thể thao trên cạn (pickleball/tennis/cầu lông), search trực tiếp "KiotViet bể bơi" không ra bất kỳ sản phẩm/trang nào — chỉ ra các phần mềm kiểm soát ra/vào bể bơi của hãng khác (vhb.vn, kztek.net...). Đây là khe hở cụ thể, nhất quán với phát hiện tương tự ở MISA, và trùng với tên thư mục nghiên cứu nội bộ "quan-ly-san-tap-ve-boi" đã có sẵn — gợi ý mảng này **chưa ai trong nhóm đối thủ lớn làm**, là cơ hội thật cho EasyPOS. |

**Kết luận về vertical**: KiotViet đã mở rộng rất sâu và có sản phẩm riêng (web/app độc lập, không chỉ landing page SEO) cho: bán lẻ, F&B, khách sạn, dược phẩm, vàng bạc, karaoke/billiard, salon/spa, và **cả sân thể thao trên cạn (pickleball/tennis/cầu lông)**. Hai khoảng trống nhất quán, có bằng chứng rõ (search trực tiếp không ra kết quả): **cây xăng** và **bể bơi/thể thao dưới nước** — đây là 2 trong số rất ít ngách còn chưa bị KiotViet (hay MISA) động tới.

---

## Notable findings — EasyPOS nên học gì, nên đánh vào đâu

1. **KiotViet thắng bằng mô hình "đốt vốn + người" chứ không chỉ bằng sản phẩm tốt hơn**: 1.200 nhân viên sales phủ 28 tỉnh + 150 CSKH 24/7 + vốn ngoại (KKR 45 triệu USD) là động cơ tăng trưởng chính, không phải một tính năng đột phá nào. EasyPOS khó/không cần đua theo quy mô nhân sự này — nên tìm lợi thế cạnh tranh khác (chiều sâu ngành dọc, chất lượng hỗ trợ tại chỗ, tích hợp địa phương) thay vì đua số lượng sales.
2. **Khoảng cách "dễ dùng" trên marketing vs. trải nghiệm thật là điểm yếu rõ nhất của KiotViet**: rating App Store chỉ 2.9/5 (so với 4.4/5 trên Google Play cho cùng app chính) — chênh lệch lớn giữa 2 nền tảng là tín hiệu đáng ngờ. Complaint lặp lại: app lag sau khi gộp các app con, giao diện "khó nhìn", nút bấm nhỏ dễ nhầm, CSKH thiếu chuyên nghiệp/báo giá không nhất quán. EasyPOS có cơ hội cạnh tranh bằng **sự ổn định và UI đơn giản thực sự** — không chỉ nói "dễ dùng" mà phải đo bằng rating thật.
3. **KiotViet đã phủ gần hết các ngành dọc "dễ" (bán lẻ, F&B, khách sạn, dược, vàng bạc, karaoke, salon/spa, cả sân thể thao trên cạn)** với sản phẩm riêng có web/app thật, không chỉ landing page — EasyPOS cần coi đây là bản đồ cạnh tranh đã gần kín, không nên giả định các ngách này còn "trống" để vào dễ dàng.
4. **Hai khoảng trống còn lại, có bằng chứng rõ cho cả KiotViet lẫn MISA**: **cây xăng/trạm xăng** và **bể bơi/cơ sở thể thao dưới nước** — không ông lớn nào trong 2 đối thủ hàng đầu có sản phẩm POS chuyên biệt. Đây là 2 ngách EasyPOS nên cân nhắc giữ/mở rộng làm lợi thế khác biệt rõ ràng ("KiotViet/MISA không làm, EasyPOS làm"), đặc biệt khi EasyPOS đã có sẵn nghiên cứu nội bộ về mảng "quản lý sân tập/bể bơi".
5. **Phát hiện quan trọng nhất, cần cập nhật lại giả định ban đầu**: KiotViet **không còn hoàn toàn "không có accounting"** như brief mô tả. Từ 25/09/2025, KiotViet đã tự ra mắt **phần mềm kế toán/kê khai thuế miễn phí do chính họ phát triển** (tích hợp trong app bán hàng, tự động ghi 7 sổ sách theo TT88 + tờ khai theo TT40), nhắm vào làn sóng bỏ thuế khoán 2026 — dù vẫn song song giữ kết nối MISA AMIS cho nhu cầu kế toán đầy đủ hơn. Đây là một bước đi **phản ứng với chính sách thuế**, phạm vi hẹp (chỉ hộ kinh doanh, sổ sách đơn giản), không phải một ERP kế toán đầy đủ — nhưng nó cho thấy **"lợi thế không có accounting của MISA so với KiotViet" đang thu hẹp dần**, EasyPOS nên theo dõi sát diễn biến này khi định vị lợi thế tích hợp kế toán/hóa đơn của Softdreams.
6. **Cả KiotViet (Knote) và MISA (AVA eShop) đều chọn cùng một nước đi AI đầu tiên: nhập đơn bằng giọng nói cho hộ kinh doanh lớn tuổi/không rành công nghệ**, ra mắt gần như cùng lúc (2025). Đây là tín hiệu rõ ràng rằng "voice-to-order bằng AI cho tiểu thương" đang là chuẩn mực tối thiểu mới của thị trường POS Việt Nam, không phải lợi thế riêng — EasyPOS nên coi tính năng này là "bắt kịp để không tụt lại" chứ không phải cơ hội khác biệt hóa.
7. **KiotViet thắng ở đúng phân khúc hộ kinh doanh nhờ "thấu hiểu + đồng hành" (theo lời PTGĐ hiện tại) và chiến lược miễn phí liên tục (hóa đơn điện tử, chữ ký số, nay thêm kế toán)** — đây là mô thức giữ chân khách hàng nhỏ lẻ bằng cách giảm gánh nặng tuân thủ pháp lý (thuế) hộ họ, chứ không chỉ bằng tính năng bán hàng. EasyPOS nên cân nhắc mô thức tương tự: biến các yêu cầu tuân thủ (hóa đơn điện tử, thuế) thành dịch vụ đi kèm miễn phí/giá thấp để giữ chân nhóm khách hàng "Khác" (hộ kinh doanh nhỏ) thay vì chỉ cạnh tranh bằng tính năng quản lý bán hàng thuần túy.

---

## Nguồn (đầy đủ, kèm ngày truy cập 16/11/2026)

- [Hành trình từ "nước kiệu sang nước đại" của cận kì lân KiotViet — Forbes Việt Nam](https://forbes.vn/hanh-trinh-tu-nuoc-kieu-sang-nuoc-dai-cua-can-ki-lan-kiotviet/)
- [Thế hệ những startup Kỳ lân tiếp theo của Việt Nam — TheLeader](https://theleader.vn/the-he-nhung-startup-ky-lan-tiep-theo-cua-viet-nam-d13538.html)
- [Phần mềm bán hàng KiotViet nhận khoản đầu tư 45 triệu USD từ KKR — Dân Trí](https://dantri.com.vn/cong-nghe/phan-mem-ban-hang-kiotviet-nhan-khoan-dau-tu-45-trieu-usd-tu-kkr-va-doi-tac-20210902122330322.htm)
- [KiotViet gọi vốn thành công 45 triệu USD — VnExpress](https://vnexpress.net/kiotviet-goi-von-thanh-cong-45-trieu-usd-4350129.html)
- [KKR tham gia vòng rót vốn 45 triệu USD vào KiotViet — Forbes Việt Nam](https://forbes.vn/kkr-tham-gia-vong-rot-von-45-trieu-usd-vao-kiotviet/)
- [KKR Leads Series B Funding Round in Vietnam's KiotViet — BusinessWire](https://www.businesswire.com/news/home/20210901006099/en/KKR-Leads-Series-B-Funding-Round-in-Vietnam%E2%80%99s-KiotViet)
- [Công ty này đã âm thầm đặt nền móng vào thị trường POS di động Việt Nam — about.kiotviet.vn](https://about.kiotviet.vn/cong-ty-nay-da-am-tham-dat-nen-mong-vao-thi-truong-pos-di-dong-viet-nam-cau-chuyen-khoi-nghiep/)
- [Công ty khởi nghiệp công nghệ KiotViet lọt Top 100 Forbes Asia 2023 — Diễn đàn Doanh nghiệp](https://diendandoanhnghiep.vn/cong-ty-khoi-nghiep-cong-nghe-kiotviet-cua-viet-nam-lot-top-100-forbes-asia-2023-10038034.html)
- [Ẩn số KiotViet và bàn đạp từ cửa hàng nhỏ — Báo Đầu tư](https://baodautu.vn/an-so-kiotviet-va-ban-dap-tu-cua-hang-nho-d41137.html)
- [Nữ tướng KiotViet muốn đem phần mềm bán hàng phủ khắp Việt Nam — GenK](https://genk.vn/nu-tuong-kiotviet-muon-dem-phan-mem-ban-hang-phu-khap-viet-nam-voi-phi-bang-ly-tra-da-20160222091142069.chn)
- [Phó Tổng Giám đốc KiotViet: 'Rào cản tăng trưởng chính...' — CafeF](https://cafef.vn/pho-tong-giam-doc-kiotviet-rao-can-tang-truong-chinh-cua-chung-toi-la-hien-trang-cua-linh-vuc-ban-le-20200609173217152.chn)
- [PTGĐ KiotViet Đỗ Tuấn Anh: Hộ kinh doanh cần được thấu hiểu và đồng hành — CafeF](https://cafef.vn/ptgd-kiotviet-do-tuan-anh-ho-kinh-doanh-can-duoc-thau-hieu-va-dong-hanh-188260113234158739.chn)
- [Phó TGĐ KiotViet Đỗ Tuấn Anh: "Khai thuế phải đơn giản như bán hàng" — CafeBiz](https://cafebiz.vn/pho-tgd-kiotviet-do-tuan-anh-khai-thue-phai-don-gian-nhu-ban-hang-17625100714013389.chn)
- [Nền tảng KiotViet có thêm phần mềm kế toán miễn phí — VnExpress](https://vnexpress.net/nen-tang-kiotviet-co-them-phan-mem-ke-toan-mien-phi-4944022.html)
- [Thông báo miễn phí phần mềm kế toán KiotViet — kiotviet.vn](https://www.kiotviet.vn/thong-bao-mien-phi-phan-mem-ke-toan-kiotviet/)
- [Thuế TP.HCM và KiotViet hướng dẫn chính sách thuế cho gần 346.000 hộ kinh doanh — Thương Gia](https://thuonggiaonline.vn/thue-tphcm-va-kiotviet-huong-dan-chinh-sach-thue-cho-gan-346000-ho-kinh-doanh-post564525.html)
- [Thuế TP HCM hợp tác KiotViet hỗ trợ hộ kinh doanh kê khai thuế — VnExpress](https://vnexpress.net/thue-tp-hcm-hop-tac-kiotviet-ho-tro-ho-kinh-doanh-ke-khai-thue-4959914.html)
- [KiotViet hợp tác MB giải ngân gói vay 1.000 tỷ đồng — VnExpress](https://vnexpress.net/kiotviet-hop-tac-mb-giai-ngan-goi-vay-1-000-ty-dong-4820894.html)
- [Tin Vay Biz (VietCredit) trên KiotViet — tinvay.com.vn](https://tinvay.com.vn/dich-vu/vay-ho-kinh-doanh/kiotviet)
- [KiotViet Finance](https://finance.kiotviet.vn/)
- [Kết nối KiotViet với MISA AMIS — dichvudoanhnghiepssa.vn](https://dichvudoanhnghiepssa.vn/blog/ket-noi-kiotviet-voi-misa-amis-dong-bo-du-lieu-tu-dong)
- [KiotViet — App Store (2.9/5, ~1.4k đánh giá)](https://apps.apple.com/vn/app/kiotviet/id1146695068)
- [KiotViet — Google Play (4.4/5, ~2.17k đánh giá)](https://play.google.com/store/apps/details?id=net.citigo.kiotviet.manager&hl=en-US)
- [KiotViet Café Nhà hàng — Google Play (3.6/5, ~1.18k đánh giá)](https://play.google.com/store/apps/details?id=net.citigo.kiotviet.pos.fnb)
- [Sapo hay KiotViet — VOZ forum](https://voz.vn/t/sapo-hay-kiotviet.47043/)
- [Kiot việt — VOZ forum](https://voz.vn/t/kiot-viet.428682/)
- [Review các phần mềm quản lý bán hàng — WebTreTho](https://www.webtretho.vn/f/kinh-nghiem-hay-huu-ich/review-cac-phan-mem-quan-ly-ban-hang-de-dung-chong-that-thoat-cho-hoi-chi-em-kinh-doanh)
- [So sánh MISA và KiotViet — POS365](https://www.pos365.vn/so-sanh-misa-va-kiotviet-phan-mem-nao-hop-mo-hinh-cua-ban-8611.html)
- [So sánh Sapo và KiotViet — phanmemmkt.vn](https://phanmemmkt.vn/so-sanh-sapo-va-kiotviet)
- [KiotViet vs Sapo: Which is the Best Retail POS for Vietnamese SMEs in 2026? — software-listing.com](https://software-listing.com/blog/kiotviet-vs-sapo-vietnam-retail-pos-comparison-2026)
- [KiotViet Hotel - Giải pháp vận hành khách sạn toàn diện & dễ dùng — kiotviet.vn](https://www.kiotviet.vn/kiotviet-hotel-giai-phap-van-hanh-nganh-khach-san-toan-dien-de-dung/)
- [KiotViet ra mắt phần mềm quản lý khách sạn — VnExpress](https://vnexpress.net/kiotviet-ra-mat-phan-mem-quan-ly-khach-san-4622745.html)
- [KiotViet Hotel - Công nghệ tiên phong dành cho ngành khách sạn năm 2025 — CafeF](https://cafef.vn/kiotviet-hotel-cong-nghe-tien-phong-danh-cho-nganh-khach-san-nam-2025-188241231111802152.chn)
- [Quản lý hàng hoá nhà thuốc không giới hạn — kiotviet.vn](https://www.kiotviet.vn/hang-hoa-nha-thuoc/)
- [KiotViet hoàn thành kết nối Cơ sở dữ liệu Dược Quốc gia — kiotviet.vn](https://www.kiotviet.vn/kiotviet-hoan-thanh-ket-noi-co-so-du-lieu-duoc-quoc-gia-theo-chuan-bo-y-te/)
- [Phần mềm quản lý tiệm vàng hỗ trợ xuất hóa đơn điện tử — kiotviet.vn](https://www.kiotviet.vn/phan-mem-quan-ly-tiem-vang-ho-tro-xuat-hoa-don-dien-tu/)
- [Bí quyết quản lý quán Karaoke hiệu quả nhất — kiotviet.vn](https://www.kiotviet.vn/bi-quyet-quan-ly-quan-karaoke-hieu-qua-nhat-cho-chu-quan-moi/)
- [Phần mềm quản lý sân Pickleball - Tennis - Cầu lông — kiotviet.vn](https://www.kiotviet.vn/phan-mem-quan-ly-san-pickleball-tennis-cau-long-pho-bien-nhat)
- [KiotViet Salon — hơn 6.000 chủ Salon & Spa đang sử dụng — kiotviet.vn](https://www.kiotviet.vn/kiotviet-salon/)
- [Ứng dụng Knote - POS bán hàng AI — App Store](https://apps.apple.com/vn/app/knote-pos-b%C3%A1n-h%C3%A0ng-ai/id6738162895)
- [Knote - AI bán hàng đơn giản, dễ sử dụng — knoteapp.com](https://knoteapp.com/)
- [Ra mắt ứng dụng bán hàng bằng giọng nói cho hộ kinh doanh nhỏ và siêu nhỏ — VnEconomy](https://vneconomy.vn/ra-mat-ung-dung-ban-hang-bang-giong-noi-cho-ho-kinh-doanh-nho-va-sieu-nho.htm)
- ["Lên đơn" bằng AI: Phổ cập công nghệ cho hộ kinh doanh nhỏ và siêu nhỏ — Diễn đàn Doanh nghiệp](https://diendandoanhnghiep.vn/len-don-bang-ai-pho-cap-cong-nghe-cho-ho-kinh-doanh-nho-va-sieu-nho-10156908.html)
- [Knote - POS bán hàng AI — Google Play](https://play.google.com/store/apps/details?id=com.kiotviet.kiotqr&hl=en_US)

**Hạn chế của nghiên cứu này:**
- Không tìm thấy trang thông báo giải thưởng gốc của Asian Technology Excellence Awards 2026 cho Knote — thông tin về giải thưởng này tổng hợp từ nhiều bài báo thứ cấp, chưa fetch được thông cáo báo chí gốc để trích dẫn nguyên văn.
- Chênh lệch rating rất lớn giữa App Store (2.9/5) và Google Play (4.4/5) cho cùng app KiotViet chính chưa giải thích được nguyên nhân (khác biệt hành vi người dùng iOS/Android, khác biệt thời điểm thu thập review, hay vấn đề kỹ thuật riêng trên iOS) — cần thận trọng khi dùng con số này làm kết luận tuyệt đối về "chất lượng app".
- Không fetch được toàn văn phỏng vấn "Phó Tổng Giám đốc KiotViet" trên doimoisangtao.vn do lỗi kết nối mạng (ECONNREFUSED) — phần nội dung dùng trong báo cáo lấy từ bản trích dẫn qua kết quả tìm kiếm (cafef.vn đăng lại cùng nội dung), độ tin cậy vẫn tốt vì là 2 nguồn trùng nội dung nhưng không kiểm chứng được 100% nguyên văn từ bản gốc trên trang Sở KH&CN TP.HCM.
- Việc "phần mềm kế toán tự làm" của KiotViet (09/2025) có thực sự đủ sâu để thay thế nhu cầu kế toán phức tạp hơn của khách hàng lớn hơn hộ kinh doanh hay không — không tìm được bằng chứng/review thực tế từ người dùng đã dùng tính năng này (quá mới, ra mắt chưa đầy 2 tháng tính tới thời điểm search).
- Không khảo sát được review trên các kênh mạng xã hội kín (nhóm Facebook chủ shop, Zalo group) — các nguồn forum công khai tìm được (VOZ, WebTreTho) có số lượng thảo luận về KiotViet khá ít so với quy mô 300.000 khách hàng, nên mẫu quan sát có thể chưa đại diện đầy đủ cho toàn bộ trải nghiệm người dùng.
