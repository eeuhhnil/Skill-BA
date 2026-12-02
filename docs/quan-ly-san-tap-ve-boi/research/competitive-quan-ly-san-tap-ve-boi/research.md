---
title: 'competitive research: Quản lý sân tập thể thao / vé bơi'
type: 'competitive'
topic: 'Quản lý sân tập thể thao (pickleball/cầu lông/tennis/bóng đá) & vé bơi/hồ bơi — phân khúc mới cân nhắc cho EasyPOS'
decision: 'Đánh giá có nên đầu tư vào phân khúc quản lý sân thể thao/hồ bơi không, và nếu có thì cần tính năng gì để cạnh tranh'
source: 'run (quick, subagents=low, 1 round)'
status: draft
preset: 'quick'
validation: 'normal'
created: '2026-11-12'
updated: '2026-11-12'
---

# competitive research: Quản lý sân tập thể thao / vé bơi

**Decision this research serves:** Đánh giá có nên đầu tư vào phân khúc quản lý sân thể thao (pickleball/cầu lông/tennis/bóng đá) và hồ bơi/vé bơi không, và cần tính năng gì để cạnh tranh.

> Chạy ở mức "quick" (1 round, 1 agent, ~15 lượt search) theo yêu cầu người dùng (2026-11-12) — digest gốc của agent, đã rà lại format, chưa chạy pass verify/synthesis đầy đủ của deep-recon.

## Sân thể thao (pickleball/cầu lông/tennis/bóng đá)

**3 đối thủ POS lớn đều đã có:**
- **KiotViet**: trang sản phẩm riêng cho pickleball/tennis/cầu lông — đặt lịch theo khung giờ, giá linh động theo giờ, tự tính tiền sân + dịch vụ đi kèm (thuê vợt, nước uống). Một nguồn bên thứ 3 (Magenest) nhận định KiotViet "chủ yếu tập trung chức năng cơ bản, chưa đáp ứng nhu cầu chuyên sâu như quản lý giải đấu, đặt định kỳ theo nhóm, phân tích hành vi khách hàng nâng cao" — cần coi là một nhận định, chưa kiểm chứng độc lập.
- **MISA CukCuk**: hiển thị trạng thái sân real-time, đặt theo khung giờ 30p/1h, tự chặn trùng lịch, gợi ý khung giờ trống, phân loại khách thường/VIP/hội viên theo chi tiêu.
- **Sapo**: trang riêng "quản lý sân Pickleball" — khách đặt sân online không cần gọi điện/Zalo, lịch trực quan theo khung giờ tránh trùng.

**Nhưng mảng này còn có nhiều đối thủ chuyên biệt (vertical) đã làm sâu hơn:**
- **Sporta** — đa sân/đa chi nhánh, đặt online 24/7, lịch cố định cho khách quen, quản lý công nợ + nhắc thanh toán, phân quyền nhân viên, hoạt động offline đồng bộ sau.
- **DigiSport** — tự nhận "#1 Việt Nam" cho pickleball: mỗi sân có website con riêng để khách đặt 24/7, đặt cọc qua VietQR tự động xác nhận, nhắc lịch SMS/Zalo/email, marketplace quảng bá sân miễn phí, phân tích tỷ lệ lấp đầy sân theo khung giờ. Tự định vị "miễn phí trọn đời" — tạo áp lực giá nếu gia nhập muộn.
- **Play Space**, **Alobo** — quản lý/đặt sân pickleball-cầu lông-bóng đá-tennis.
- **vPickleball**, **D-Joy Pickleball** — hướng về app người chơi (tìm sân, tìm bạn chơi, giải đấu, bảng xếp hạng DUPR) hơn là quản trị vận hành sân.
- PosApp, HiSport, VecGroup — xuất hiện trong search nhưng chưa xác minh chi tiết qua trang chính thức.

## Hồ bơi / vé bơi

**Không tìm thấy** KiotViet, Sapo, hay MISA có module hồ bơi riêng — search không ra kết quả nào gắn 3 tên này với "hồ bơi/vé bơi". Toàn bộ mảng này do phần mềm chuyên biệt đảm nhiệm:
- **GymMaster** — hệ sinh thái lớn, tự nhận 3.000+ khách hàng toàn quốc, quản lý phòng tập/yoga/bể bơi chung.
- **TimePool (Timesoft)** — kiểm soát ra/vào bằng vân tay/thẻ từ/FaceID, quản lý gói dịch vụ bơi, hội viên, HLV, lớp học.
- **ZinFit** — quản lý bể bơi bằng vân tay/thẻ từ, theo dõi sát thông tin khách.
- **AZZA Pool, VHB Việt Nam, KZtek, Satatech** — phần mềm/giải pháp bán vé – kiểm soát ra vào – quản lý gói bơi, một số đi kèm phần cứng (cổng kiểm soát).
- Có cả dự án mã nguồn mở nhỏ (GitHub "sw-pool-m") riêng cho trung tâm dạy bơi: quản lý học viên, giáo viên, điểm danh ca học — cho thấy quản lý lớp học bơi là một luồng nghiệp vụ tách biệt khỏi bán vé lẻ.

## Độ lớn thị trường

- **Pickleball**: số sân tăng từ ~260 sân đầu 2025 lên 4.180 sân giữa 2026 (WTT Insight). Doanh thu TMĐT liên quan pickleball đạt 988 tỷ đồng trong 10 tháng đầu 2025, tăng 377% so với quý 1/2024 (15 tỷ → 357 tỷ đồng ở Q3/2025). TP.HCM có khoảng 1.000 cụm sân; số người chơi ước ~16 triệu, xếp thứ 3 châu Á (báo cáo UPA Asia & YouGov, tháng 10/2025).
- **Gym/fitness**: thị trường dự báo đạt 3,78 tỷ USD vào 2030, CAGR 19,08% (2022-2030); tăng trưởng ngành ~20%/năm (khảo sát Vietdata 2023, qua nguồn thứ cấp). Thị trường đang phân hóa: chuỗi lớn thu hẹp (105 → 88 cơ sở trong thời gian ngắn) nhưng phòng tập nhỏ/PT cá nhân tăng >35% trong 3 năm (Deloitte, qua nguồn thứ cấp). Q&Me ghi nhận 173 cơ sở gym chuỗi chuẩn hóa toàn quốc (chưa tính hàng nghìn phòng gym độc lập).
- **Hồ bơi**: không tìm thấy số liệu thống kê số lượng hồ bơi hoặc tốc độ tăng trưởng tại Việt Nam.

> Lưu ý nguồn: số liệu gym lấy qua một blog tổng hợp (giaonhan247.com), không phải báo cáo gốc Vietdata/Q&Me/Deloitte — nên coi là thứ cấp, cần đối chiếu báo cáo gốc nếu dùng để quyết định đầu tư.

## Tính năng đặc thù mà POS bán lẻ thông thường không có

- Đặt lịch/booking theo khung giờ với chặn trùng lịch tự động.
- Đặt sân online 24/7 qua web/app riêng, không cần gọi điện/Zalo.
- Thanh toán đặt cọc giữ chỗ qua QR tự động xác nhận.
- Quản lý công suất/tỷ lệ lấp đầy sân theo khung giờ — khác hẳn báo cáo doanh số bán lẻ thông thường.
- Thẻ hội viên/gói theo thời hạn + kiểm soát ra vào bằng vân tay/thẻ từ/FaceID — đặc thù riêng mảng hồ bơi/gym.
- Quản lý HLV/giáo viên dạy bơi, lớp học, điểm danh ca học — chỉ thấy ở phần mềm hồ bơi chuyên biệt, không thấy ở KiotViet/Sapo/Misa.
- Nhắc lịch tự động qua SMS/Zalo/email.

## Nhận định đáng chú ý

- **Khoảng trống thị trường thật ở mảng hồ bơi**: 3 ông lớn POS (KiotViet/Sapo/Misa) không có module hồ bơi nào — toàn bộ mảng do các tên nhỏ/ít biết đảm nhiệm, nhiều bên gắn với phần cứng kiểm soát ra vào chứ không thuần phần mềm.
- **Mảng sân thể thao cạnh tranh gay gắt hơn dự kiến**: không chỉ 3 ông lớn POS mà còn nhiều app chuyên biệt (Sporta, DigiSport, Play Space, Alobo...) đã làm sâu (đặt cọc QR, website riêng, marketplace tìm sân) — gia nhập nghĩa là cạnh tranh trực tiếp với sản phẩm đã chuyên sâu hơn POS truyền thống, không chỉ với KiotViet/Sapo/Misa.
- **Tăng trưởng pickleball rất nóng** (260 → 4.180 sân trong hơn 1 năm) là tín hiệu thị trường rõ, nhưng tăng từ nền rất thấp, có rủi ro bong bóng (nguồn cung tăng nhanh, giá thuê giờ cao điểm chưa giảm — dấu hiệu cung chưa bắt kịp cầu ở đô thị lớn).
- **Gym là thị trường lớn hơn về giá trị nhưng đang phân hóa**: chuỗi lớn thu hẹp, phòng nhỏ/PT cá nhân tăng — nhu cầu phần mềm có thể lệch về SME/phòng tập nhỏ hơn là chuỗi lớn.
- **Thiếu hoàn toàn số liệu định lượng cho mảng hồ bơi** — không thể định cỡ cơ hội bằng số liệu, chỉ có bằng chứng định tính (nhiều phần mềm chuyên biệt tồn tại cho thấy có nhu cầu, nhưng không rõ độ lớn).
- **Rủi ro cạnh tranh giá**: DigiSport (sân thể thao) tự định vị "miễn phí trọn đời" — tạo áp lực giá nếu EasyPOS gia nhập muộn ở mảng sân thể thao.

## So với kế hoạch EasyPOS 2027

Đây là phân khúc **mới, chưa từng được đánh giá trước đó** trong báo cáo cạnh tranh 2025 hay 3 nghiên cứu trước (chuỗi/CRM-ERP/MXH). Khuyến nghị đưa vào Nhóm C (khác biệt hóa, cân nhắc) trong kế hoạch 2027 nhưng tách rõ 2 mảng vì mức độ cạnh tranh khác hẳn nhau:
- **Sân thể thao**: thị trường tăng trưởng nóng, nhưng đã đông đối thủ chuyên biệt làm sâu — nếu làm cần vượt qua mức "đặt lịch cơ bản" (điều KiotViet/Sapo/Misa đã có) để cạnh tranh được với Sporta/DigiSport.
- **Hồ bơi**: khoảng trống thật trong nhóm POS lớn, nhưng thiếu dữ liệu định cỡ thị trường — cần khảo sát thêm nhu cầu thực tế (số lượng khách hàng tiềm năng, case cụ thể) trước khi quyết định đầu tư nghiêm túc, tương tự cách EasyPOS đã có case thực tế cho cân điện tử/OTA khách sạn.

## Nguồn

- [KiotViet — Phần mềm quản lý sân Pickleball-Tennis-Cầu lông](https://www.kiotviet.vn/phan-mem-quan-ly-san-pickleball-tennis-cau-long-pho-bien-nhat)
- [MISA CukCuk — Phần mềm quản lý sân Pickleball, cầu lông, tennis](https://www.cukcuk.vn/43465/phan-mem-quan-ly-san-pickleball-san-cau-long/)
- [Sapo — Phần mềm quản lý sân Pickleball](https://www.sapo.vn/blog/phan-mem-quan-ly-san-pickleball)
- [Sporta — Phần mềm quản lý sân bóng](https://www.sporta.vn/phan-mem-quan-ly-san-bong)
- [DigiSport](https://digisport.vn/)
- [Magenest — Top 8 phần mềm quản lý sân cầu lông 2025](https://magenest.com/vi/phan-mem-quan-ly-san-cau-long/)
- [Tiền Phong — VPickleball Việt Nam ra mắt app](https://tienphong.vn/cong-ty-co-phan-vpickleball-viet-nam-ra-mat-phan-mem-ung-dung-vpickleball-phien-ban-beta-post1708231.tpo)
- [D-Joy Pickleball](https://djoy.vn/download)
- [Alobo](https://www.alobo.vn/)
- [Play Space](https://playspace.vn/)
- [GymMaster — Top 6 phần mềm quản lý bể bơi](https://gymmaster.vn/top-6-phan-mem-quan-ly-be-boi-tiet-kiem-nhat-2022)
- [TimePool (Timesoft)](https://timepool.timesoft.vn/)
- [ZinFit — Phần mềm Hồ bơi](https://zinfit.vn/phan-mem-ho-boi/)
- [AZZA HRM — Phần mềm quản lý bể bơi AZZA Pool](https://azza.vn/phan-mem-quan-ly-be-boi-azza-pool/)
- [VHB Việt Nam — Kiểm soát ra vào bể bơi](https://vhb.vn/kiem-soat-ra-vao-be-boi/)
- [KZtek — Phần mềm quản lý bể bơi](https://kztek.net/phan-mem/phan-mem-quan-ly-be-boi/phan-mem-quan-ly-be-boi-kztek)
- [Satatech — Phần mềm quản lý hồ bơi](https://satatech.vn/phan-mem-quan-ly-ho-boi/)
- [GitHub — sw-pool-m (hệ thống quản lý bể bơi & khóa học bơi)](https://github.com/Nguyn-Dunx/sw-pool-m)
- [WTT Insight (webthethao.vn) — Pickleball: từ sân trống đến ngành 400 tỷ trong 18 tháng](https://webthethao.vn/wtt-insight/bai-viet/pickleball-nganh-400-ty)
- [VnExpress — Mỏ vàng nghìn tỷ từ pickleball](https://vnexpress.net/mo-vang-nghin-ty-tu-pickleball-4986097.html)
- [giaonhan247.com — Số người tập Gym ở Việt Nam và xu hướng thị trường Gym Việt (nguồn thứ cấp)](https://www.giaonhan247.com/p/thi-truong-gym-viet-nam/)

> Lưu ý phương pháp: chưa fetch sâu PosApp, HiSport, VecGroup, Alobo, Play Space, vPickleball, D-Joy — chỉ có qua snippet search, chưa xác nhận chi tiết qua trang chính thức. Không có claim về giá/gói/chi phí (ngoài phạm vi theo yêu cầu).
