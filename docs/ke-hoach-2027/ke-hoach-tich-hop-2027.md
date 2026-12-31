---
title: 'Kế hoạch tích hợp & Đánh giá cạnh tranh EasyPOS 2027'
status: draft
created: '2026-11-12'
updated: '2026-12-30'
source: 'Trao đổi PO (hongbt) - CTO (Trần Duy Hoàng) 12-13/11/2026 + Báo cáo cạnh tranh nội bộ EasyPOS 2025 (BÁO CÁO EASYPOS.pptx, 157 slide) + Báo cáo "EasyPOS vs iPOS FABi" (25 slide, nội bộ) + 18 nghiên cứu đối thủ/thị trường thực hiện 12-19/11/2026 + Biên bản họp chiến lược sản phẩm & QA với Ban lãnh đạo (BBH, 17/11/2026, đã kiểm chứng số liệu tài chính 17/11/2026) + đánh giá UX/chuẩn xử lý lỗi từ PO (19/11/2026) + Biên bản họp kỹ thuật phân hệ Bán hàng/In ấn (19/11/2026) + review App Store EasyPOS (19/11/2026)'
---

# Kế hoạch tích hợp & Đánh giá cạnh tranh EasyPOS 2027

## Mục lục

- Chương I. Bối cảnh, mục tiêu và phương pháp
- Chương II. Quy mô & định vị đối thủ trên thị trường
- Chương III. Ưu tiên theo phân khúc ngành hàng (Current value vs Unrealised value)
- Chương IV. So sánh năng lực theo từng mảng nghiệp vụ với đối thủ
- Chương V. Kế hoạch tích hợp 2027 theo nhóm ưu tiên (A/B/C/D)
- Chương VI. Trợ lý Agentic AI — hiện trạng & lộ trình chuẩn bị
- Chương VII. Câu hỏi mở, rủi ro và bước tiếp theo
- Chương VIII. Chiến lược vận hành & tổ chức (Biên bản họp Ban lãnh đạo, 17/11/2026)
- Chương IX. Chất lượng trải nghiệm người dùng & chuẩn xử lý lỗi
- Chương X. Đề xuất giải pháp & Lộ trình phát triển EasyPOS 2027
- Phụ lục. Danh mục nguồn nghiên cứu

---

## Chương I. Bối cảnh, mục tiêu và phương pháp

### 1.1 Bối cảnh

Tài liệu này tổng hợp toàn bộ quá trình đánh giá năng lực cạnh tranh và định hướng phát triển sản phẩm EasyPOS cho giai đoạn 2026-2028, dựa trên:

1. **Báo cáo cạnh tranh nội bộ EasyPOS 2025** (BÁO CÁO EASYPOS.pptx, 157 slide, do Phòng Kinh doanh thực hiện) — đánh giá tổng quan thị trường POS Việt Nam, định vị sản phẩm, so sánh năng lực cạnh tranh theo 6 nhóm tiêu chí (khả năng đáp ứng nghiệp vụ, trải nghiệm người dùng, khả năng mở rộng/tích hợp, hệ sinh thái, giá & chính sách, thị trường & thương hiệu) với 3 đối thủ chính (KiotViet, Sapo, MISA).
2. **Trao đổi trực tiếp giữa PO (hongbt) và CTO (Trần Duy Hoàng)** qua 3 buổi 12-13/11/2026, bàn về các mảng tích hợp còn thiếu, định hướng HRM tích hợp vào POS, và đặc biệt là ý tưởng Trợ lý Agentic AI (xem Chương VI).
3. **17 nghiên cứu đối thủ/thị trường bổ sung**, thực hiện 05-17/11/2026 để lấp các khoảng trống mà báo cáo 2025 chưa đánh giá hoặc đã lỗi thời, theo 4 đợt:
   - **Đợt 1 — 5 nghiên cứu mảng nghiệp vụ** (competitive, chế độ "quick"): quản lý chuỗi/đa chi nhánh, CRM & ERP, MXH Facebook & Instagram, MXH Zalo OA (05/11/2026 — chạy sớm hơn, kỹ hơn), quản lý sân tập thể thao/hồ bơi (phân khúc mới).
   - **Đợt 2 — 7 nghiên cứu thị trường/xu hướng** (market, chế độ "quick"): quy mô thị trường VN theo 8 ngành hàng (3 báo cáo con), tính năng tiềm năng mới — tài chính nhúng/AI-computer vision/xu hướng POS toàn cầu (3 báo cáo con), quy mô & định vị 6 đối thủ (tổng khách hàng, thị phần tự công bố).
   - **Đợt 3 — 3 deep-dive đối thủ riêng** (competitive, kỹ hơn đợt 1-2, 16/11/2026, ~23-44 lượt search/fetch mỗi nghiên cứu): MISA (eShop/CukCuk/AMIS), KiotViet, iPOS.vn — đối thủ F&B bị bỏ sót ban đầu, phát hiện bởi hongbt.
   - **Đợt 4 — 2 nghiên cứu xác minh/mở rộng** (17/11/2026): kiểm chứng số liệu tài chính từ Biên bản họp Ban lãnh đạo với nguồn công khai (~34 lượt search/fetch); tính năng bán lẻ đa ngành cho phân khúc "Khác" theo chỉ đạo hongbt (~12 lượt search/fetch).
4. **Biên bản họp Ban lãnh đạo (BBH, 17/11/2026)** — chiến lược phát triển sản phẩm và kiểm soát chất lượng POS, tài liệu nội bộ cấp lãnh đạo (xem Chương VIII).
5. **Voice Order v3** — Confluence EPB-24170 (23/10/2026), đầu vào cho Chương VI (Agentic AI).

### 1.2 Mục tiêu

Xác định rõ: (1) EasyPOS cần làm gì, cho ngành hàng nào, để có cửa cạnh tranh thực sự với KiotViet, Sapo, MISA, Haravan, Nhanh.vn, POS365 trong năm 2027; (2) đường đi thực tế để tiến gần vị trí dẫn đầu, dù không thể là "Top 1 toàn thị trường" trong ngắn hạn; (3) phân khúc nào dễ bán nhất để tập trung nguồn lực trước.

### 1.3 Phương pháp & giới hạn cần lưu ý khi đọc toàn bộ tài liệu

- 12/17 nghiên cứu bổ sung (Đợt 1-2, mục 1.1) chạy ở chế độ **"quick"** (1 agent/vòng, ~15-20 lượt tìm kiếm mỗi nghiên cứu) — mức khảo sát nhanh, **chưa chạy qua pass verify/synthesis đầy đủ** của quy trình deep-recon chuẩn. 5/17 nghiên cứu còn lại (Đợt 3-4: 3 deep-dive đối thủ + kiểm chứng tài chính BBH + tính năng bán lẻ) chạy sâu hơn (23-44 lượt search/fetch), có đối chiếu chéo nhiều nguồn độc lập và tự loại bỏ nguồn nhiễu/SEO khi phát hiện. Dù vậy, toàn bộ 17 nghiên cứu đều phù hợp để định hướng, **chưa đủ để làm căn cứ pháp lý/hợp đồng**.
- **Không có báo cáo market-share % độc lập nào** (Vietdata, Q&Me, Mordor Intelligence, Statista) cho riêng ngành phần mềm POS Việt Nam được tìm thấy trong bất kỳ nghiên cứu nào. Mọi số liệu "ai dẫn đầu", "thị phần", "số khách hàng" của đối thủ đều là **tự công bố bởi chính công ty đó** qua website/báo chí, chưa có bên thứ ba kiểm chứng.
- Mỗi bảng so sánh năng lực dùng ký hiệu thống nhất: ✅ xác nhận rõ (nguồn chính thức/first-party) · ⚠️ có nhưng hạn chế/qua bên thứ 3/chưa xác minh chắc · ❓ tín hiệu yếu, cần kiểm lại · ❌ không tìm thấy bằng chứng.
- Theo yêu cầu người dùng, **không nghiên cứu giá/phí/gói cước** của bất kỳ đối thủ nào trong toàn bộ 9 nghiên cứu bổ sung — chỉ so sánh tính năng/quy mô/định vị.
- Số liệu nội bộ EasyPOS (44.483 khách hàng theo ngành hàng, do PO cung cấp 12/11/2026) có độ tin cậy cao vì là dữ liệu nội bộ chính xác; số liệu thị trường/đối thủ thì độ tin cậy dao động, được ghi rõ theo từng mục.

---

## Chương II. Quy mô & định vị đối thủ trên thị trường

*(Nguồn đầy đủ: [`docs/so-sanh-doi-thu/research`](../so-sanh-doi-thu/research/market-quy-mo-thi-phan-doi-thu/research.md), nghiên cứu 14/11/2026, ~35 lượt tìm kiếm)*

### 2.1 KiotViet

Tăng trưởng khách hàng được công bố liên tục, nhất quán qua nhiều năm — đây là đối thủ duy nhất có timeline tăng trưởng rõ ràng và đáng tin nhất trong 6 đối thủ:

| Năm | Số khách hàng | Nguồn |
|---|---|---|
| 2016 | 10.000 | Forbes VN |
| 2019 | 50.000 | Forbes VN |
| 2021 | 150.000 (+5.000 KH mới/tháng) | kiotviet.vn, 01/10/2021 |
| 2022 | 200.000 | Forbes VN |
| 2025 | **300.000+** | kiotviet.vn, 25/09/2025 |

Tự nhận mạnh ở bán lẻ thời trang, tạp hóa, siêu thị mini — **43% khách hàng thuộc nhóm này** (theo Forbes VN); **99% vận hành dưới 10 cửa hàng** (tức gần như toàn bộ khách hàng KiotViet là hộ kinh doanh/cửa hàng nhỏ lẻ, không phải chuỗi lớn). Có tính năng chuyên biệt cho 20+ ngành (thời trang/điện thoại: quản lý theo màu sắc/size/IMEI; VLXD/nội thất/nông sản: quy đổi đơn vị tính). Không có số liệu market-share % chính thức được công bố hay xác nhận độc lập.

### 2.2 Sapo

**230.000 khách hàng** (sapo.vn/nha-dau-tu, công bố 01/2023, vẫn được nhắc lại trong truyền thông 2025). Quy mô công ty: 1.000+ nhân sự, 18 văn phòng. **Lưu ý mâu thuẫn số liệu chưa giải quyết được:** một nguồn khác (atpsoftware.vn) nêu "67.000 khách hàng" — chênh lệch lớn so với 230.000, chưa rõ là số liệu cũ hơn hay khác cách đếm (ví dụ chỉ đếm khách hàng trả phí vs. tổng tài khoản đăng ký).

Tự nhận định vị: *"nền tảng quản lý bán hàng hợp kênh được sử dụng nhiều nhất Việt Nam"* — tagline chính thức trên sapo.vn, nhấn mạnh omnichannel, đồng bộ tồn kho/đơn hàng real-time giữa cửa hàng vật lý và Shopee, Lazada, TikTok Shop, Tiki. Ra mắt Sapo OmniAI (10/2024), đạt giải Sao Khuê 2023 và 2025.

Diễn biến 2025 đáng chú ý: trong 5 tháng đầu năm đã tư vấn/triển khai hóa đơn điện tử cho **20.000+ nhà bán hàng mới** (TheLeader); công bố mục tiêu hỗ trợ **1 triệu hộ kinh doanh** chuyển đổi số/thuế — đây là một phần của làn sóng giành thị phần gắn với chính sách thuế hộ kinh doanh (xem mục 2.7). Không có số liệu market-share % chính thức.

> ⚠️ **Bổ sung từ Biên bản họp Ban lãnh đạo (17/11/2026, xem Chương VIII):** nội bộ ước tính **doanh thu Sapo ~300 tỷ VNĐ/năm**, đội ngũ kinh doanh **1.000-1.100 người** (khớp với số "1.000+ nhân sự" ở trên) — xếp **vị trí số 2 toàn thị trường**, có khoảng cách tương đối xa so với KiotViet. Ban lãnh đạo đánh giá Sapo là đối thủ có **tư duy tổ chức và cách làm việc linh hoạt, năng động nhất, gần tương đồng với định hướng của EasyPOS/Softdreams** — đáng chú ý vì đây là đánh giá định tính khác hẳn với MISA (mục 2.9: đối thủ gần nhất về *cấu trúc công ty*) — Sapo được xem là gần nhất về *cách vận hành/tổ chức*. Sapo cũng đã bước đầu tích hợp AI vào trả lời chat tự động và lập lịch ngắt ngưỡng xử lý — chưa được ghi nhận trong các nghiên cứu web trước đó ở mục này.
>
> ⚠️ **Kiểm chứng (17/11/2026, [`market-xac-minh-tai-chinh-bbh`](../so-sanh-doi-thu/research/market-xac-minh-tai-chinh-bbh/research.md)):** doanh thu "~300 tỷ VNĐ/năm" — **không tìm thấy nguồn công khai xác nhận hoặc phủ nhận** (Sapo không công bố báo cáo tài chính). Đội ngũ kinh doanh "1.000-1.100 người" có **dấu hiệu nhầm lẫn**: sapo.vn/nha-dau-tu (nguồn chính chủ) ghi "hơn 1.000 nhân sự" là **tổng toàn công ty**, không riêng đội kinh doanh — nếu đúng thì đội bán hàng riêng không thể cũng là 1.000-1.100 người. Dùng con số này cần ghi rõ "ước tính nội bộ, chưa kiểm chứng công khai".

### 2.3 MISA (eShop / CukCuk)

Đây là đối thủ có **số liệu rời rạc và mâu thuẫn nhất** trong 6 đối thủ nghiên cứu — cần đặc biệt thận trọng khi dùng để so sánh:
- ~150.000 khách hàng (MISA eShop, năm công bố không rõ ràng)
- 21.000+ khách hàng riêng ngành thời trang-mỹ phẩm-siêu thị
- 179.000 khách hàng toàn hệ sinh thái MISA (có khả năng gộp nhiều sản phẩm MISA khác nhau, không riêng eShop — không nên coi là con số "khách hàng POS")

Tự nhận mạnh: tối ưu cho **6 ngành cụ thể** — mỹ phẩm, thời trang, tạp hóa, siêu thị mini, nội thất, điện máy/gia dụng, mẹ và bé — cộng thêm hỗ trợ 25+ ngành khác (hoa, sơn, nhôm kính, điện tử...).

**MISA CukCuk** (sản phẩm F&B riêng biệt, tách khỏi eShop) có số liệu ấn tượng hơn hẳn: **54.000+ thương hiệu F&B tại 25 quốc gia**, và 100.000+ nhà hàng/quán ăn đã đăng ký tư vấn. Đây là tín hiệu cho thấy MISA đầu tư rất sâu và có kết quả tốt riêng ở ngách F&B — một trong ba đối thủ (cùng KiotViet, POS365) tự nhận mạnh F&B, khiến đây là phân khúc cạnh tranh gắt gao nhất (xem mục 2.8 và Chương III).

Sự kiện 2025 quan trọng: MISA công bố chương trình tặng **miễn phí phần mềm khai thuế + bán hàng cho 2 triệu hộ kinh doanh toàn quốc**, gắn với Nghị quyết 68-NQ/TW về hỗ trợ kinh tế tư nhân. Đây là mục tiêu phát miễn phí theo chính sách nhà nước, **không phải số khách hàng thực tế đang trả phí sử dụng** — không nên nhầm lẫn 2 con số này.

### 2.4 Haravan

**60.000+ nhà bán hàng** (công bố 2025; số liệu cũ hơn ghi 50.000). Thuộc hệ sinh thái Seedcom, hoạt động 10 năm (từ 2014). Tự nhận định vị: omnichannel + thương mại điện tử; tự nhận là **đối tác công nghệ duy nhất của Google tại Việt Nam trong mảng e-commerce**; tự nhận "vượt Shopify về số lượng người dùng tại Việt Nam" — tuyên bố này **chưa có bằng chứng kiểm chứng độc lập**, chỉ là tự công bố.

Mạnh đặc biệt về thời trang & mỹ phẩm — có HararRetail chuyên biệt quản lý biến thể sản phẩm (size/màu), lô hàng, hạn sử dụng. Không tìm thấy breakdown khách hàng theo ngành (%) cụ thể, cũng không tìm thấy bằng chứng về tốc độ tăng trưởng 2024-2026 — đây là đối thủ có ít dữ liệu công khai nhất về tăng trưởng gần đây trong nhóm nghiên cứu.

### 2.5 Nhanh.vn

**80.000+ cửa hàng/chuỗi** đang hoạt động (2025/2026); một nguồn khác ghi "100.000+ đã từng dùng" — đây là số tích lũy lịch sử, không phải số đang hoạt động, nên không dùng để so sánh trực tiếp với các đối thủ khác.

Tự nhận mạnh về quản lý **chuỗi bán lẻ** — có hẳn bài viết riêng "Bí kíp thành công của một chuỗi bán lẻ hàng trăm cửa hàng"; khách hàng tiêu biểu được dẫn chứng: YODY, Bò Sữa, Coolmate (đều là chuỗi thời trang lớn). MoMo là nhà đầu tư chiến lược từ 2022 — cho thấy Nhanh.vn có hậu thuẫn tài chính mạnh từ một ví điện tử lớn. Không tìm thấy breakdown theo ngành hay số liệu tăng trưởng 2024-2026.

### 2.6 POS365

**200.000+ người dùng** (2025/2026) — quy mô đứng thứ 2 trong 6 đối thủ theo số tự công bố, chỉ sau KiotViet.

Có một kết quả tìm kiếm nêu breakdown rất cụ thể: "161.250 khách hàng F&B, 38.700 bán lẻ, 15.050 karaoke" (tổng ~215.000, khớp tương đối với con số 200.000+) — **nhưng khi fetch trực tiếp bài báo gốc (thanhnien.vn) thì KHÔNG thấy các con số này xuất hiện trong nội dung bài** — nghĩa là breakdown này đến từ một nguồn khác chưa xác định được, **độ tin cậy thấp, chưa xác minh được, không nên dùng làm căn cứ quyết định**. Điều duy nhất xác nhận chắc chắn được: tổng 200.000+ người dùng, và tăng trưởng hộ kinh doanh mới **>40% trong Q1-Q2/2025 so với cùng kỳ**, đặc biệt tập trung ở các ngành chịu ảnh hưởng trực tiếp của Nghị định 70 (ăn uống, bán lẻ, làm đẹp, vận tải) — nguồn: thanhnien.vn, 15/06/2025.

Tự nhận mạnh: bán lẻ + F&B (tiêu đề chính thức trên VOV: *"Lựa chọn phát triển bền vững của nhà bán lẻ và cửa hàng F&B"*); khách hàng lớn được dẫn chứng: AEON Mall, MB Bank, King BBQ — cho thấy POS365 cũng phục vụ được cả khách hàng doanh nghiệp lớn, không chỉ hộ kinh doanh nhỏ.

### 2.7 Bảng so sánh quy mô tổng hợp

| Đối thủ | Số KH tự công bố gần nhất | Năm/nguồn | Độ tin cậy | Định vị ngành tự nhận |
|---|---|---|---|---|
| **KiotViet** | 300.000+ | 2025, kiotviet.vn | Cao — nhất quán qua 9 năm (10k→300k) | Bán lẻ thời trang/tạp hóa/siêu thị mini (43% KH), 99% dưới 10 cửa hàng |
| **POS365** | 200.000+ | 2025/2026 | Trung bình — tổng số ổn định, breakdown ngành chưa xác minh | Bán lẻ + F&B (AEON Mall, MB Bank, King BBQ) |
| **Sapo** | 230.000 | 01/2023 (nhắc lại 2025) | Trung bình — mâu thuẫn với số "67.000" ở nguồn khác, chưa giải quyết | Omnichannel — đồng bộ Shopee/Lazada/TikTok Shop/Tiki |
| **MISA eShop/CukCuk** | ~150.000 (eShop, rải rác) / 54.000+ thương hiệu (CukCuk F&B) | Không rõ năm (eShop) | Thấp (eShop — số liệu không nhất quán) / Trung bình-cao (CukCuk) | 6 ngành tối ưu (mỹ phẩm, thời trang, tạp hóa, siêu thị mini, nội thất, điện máy, mẹ&bé) + F&B riêng qua CukCuk |
| **Nhanh.vn** | 80.000+ | 2025/2026 | Trung bình | Quản lý chuỗi bán lẻ (YODY, Bò Sữa, Coolmate) |
| **Haravan** | 60.000+ | 2025 | Trung bình | Omnichannel/TMĐT, hệ sinh thái Seedcom, thời trang & mỹ phẩm |
| **EasyPOS** | **44.483** | 12/11/2026, nội bộ | Cao (số liệu nội bộ chính xác) | Bán lẻ cơ bản + xuất hóa đơn, giá rẻ |

**EasyPOS hiện nhỏ hơn tất cả 6 đối thủ nghiên cứu** — chỉ bằng khoảng 15% quy mô KiotViet (đối thủ dẫn đầu) và nhỏ hơn cả Haravan (đối thủ nhỏ nhất trong nhóm, 60.000+) khoảng 35%.

### 2.8 Notable findings — những phát hiện quan trọng cần nhớ

1. Không có báo cáo market-share % độc lập nào được tìm thấy — mọi nhận định "ai dẫn đầu" trong tài liệu này chỉ dựa trên số tự công bố, không phải thị phần thực sự được kiểm chứng.
2. KiotViet là đối thủ duy nhất có timeline tăng trưởng công bố liên tục, nhất quán 9 năm liền (2016-2025) — đây là câu chuyện tăng trưởng đáng tin cậy nhất và cũng là lý do để coi KiotViet là chuẩn tham chiếu hàng đầu khi đánh giá năng lực.
3. **F&B là phân khúc bị cạnh tranh nhiều nhất trong toàn ngành — còn gắt hơn đánh giá ban đầu**: cả KiotViet, MISA (qua CukCuk, 54.000+ thương hiệu), và POS365 đều tự nhận mạnh ở F&B — 3/6 đối thủ chính cùng dồn lực vào một ngách. **Cập nhật 16/11/2026**: còn có **iPOS.vn** — công ty F&B chuyên biệt lâu đời nhất Việt Nam (16-19 năm, tùy nguồn), tự công bố 100.000+ khách hàng — hoàn toàn bị bỏ sót khỏi nhóm 6 đối thủ ban đầu (chỉ được dùng làm nguồn số liệu thị trường, chưa phân tích như đối thủ, xem mục 2.13 và Chương III mục 3.2.2). Tính cả iPOS, F&B có ít nhất 4 đối thủ chuyên sâu/mạnh — đây là ngách khó nhổ nhất trong toàn bộ thị trường.
4. Haravan và Nhanh.vn có ít dữ liệu công khai nhất về tăng trưởng 2024-2026 và breakdown theo ngành — chưa đủ bằng chứng để kết luận họ đang chững lại hay chỉ đơn giản ít truyền thông số liệu hơn các đối thủ khác.
5. **Năm 2025 xuất hiện làn sóng miễn phí phần mềm gắn chính sách thuế hộ kinh doanh** (Nghị quyết 68-NQ/TW, Nghị định 70): MISA nhắm 2 triệu hộ, Sapo nhắm 1 triệu hộ, KiotViet cũng tham gia miễn phí phần mềm kế toán — đây là cuộc giành thị phần do thay đổi quy định thuế, **không phải tăng trưởng hữu cơ**, và tạo áp lực giá cực lớn đúng vào phân khúc "Khác"/HKD cơ bản mà EasyPOS vẫn coi là thế mạnh lịch sử (xem phân tích chi tiết ở mục 2.10 và Chương III).
6. Số liệu MISA eShop là rời rạc/mâu thuẫn nhất trong toàn bộ 6 đối thủ (150k/179k/21k tùy nguồn) — bất kỳ quyết định chiến lược nào dựa trên số liệu MISA eShop nên được kiểm chứng thêm trước khi dùng làm căn cứ.

### 2.9 Làm sao để EasyPOS đứng Top 1?

Với khoảng cách gần 7 lần so với KiotViet, **"Top 1 toàn thị trường" không khả thi trong ngắn-trung hạn**. Mục tiêu thực tế hơn là xác định **Top 1 theo ngách (niche leadership)** — nơi chưa đối thủ lớn nào áp đảo, thay vì đối đầu trực diện ở những mặt trận đã đông đúc:

1. **Đối thủ có cấu trúc công ty gần nhất với EasyPOS là MISA, không phải KiotViet/Sapo/Haravan.** MISA vốn là công ty kế toán sở hữu luôn sản phẩm POS (MISA eShop/CukCuk) trong cùng một hệ sinh thái — đúng mô hình "công ty mẹ làm kế toán/HĐĐT, làm thêm POS" giống hệt Softdreams-EasyPOS. Trong khi đó KiotViet, Sapo, Haravan là các công ty POS/omnichannel thuần túy, phải đi hợp tác với ngân hàng/công ty kế toán ngoài để có được năng lực tương đương. Đây là lý do MISA cần được theo dõi sát nhất khi EasyPOS muốn cạnh tranh bằng lợi thế hệ sinh thái — cùng chơi một "bài" nhưng MISA đã đi trước nhiều năm và có quy mô lớn hơn.
2. **Các ngách có tiềm năng để EasyPOS nhắm Top 1 thực sự** (chi tiết đầy đủ ở Chương III):
   - **Karaoke** — unrealised value (UV) ước tính ~12.700, số liệu thị trường đáng tin cậy nhất trong toàn bộ nghiên cứu (nguồn Bộ VHTTDL chính thức), và không đối thủ lớn nào công bố rõ ràng là mạnh ở đây (ngoại trừ 1 con số chưa xác minh được của POS365).
   - **Hồ bơi/vé bơi** — khoảng trống thật: không một trong 3 ông lớn POS (KiotViet, Sapo, MISA) có module hồ bơi nào, toàn bộ mảng hiện do các công ty nhỏ/ít biết (TimePool, ZinFit, AZZA Pool, VHB...) đảm nhiệm.
   - **Khách sạn qua tích hợp OTA** — current base nhỏ nhưng chưa đối thủ nào làm sâu tích hợp Traveloka/Trip.com, nên đây là khoảng trống có thể khai thác dù quy mô thị trường chưa lớn.
3. **Không nên chọn F&B làm mặt trận chính để giành Top 1** — đây là ngách bị cạnh tranh gắt nhất trong toàn ngành: KiotViet, MISA (qua CukCuk với 54.000+ thương hiệu), và POS365 đều cùng dồn lực vào đây. Dù unrealised value của F&B rất cao (~308.000-329.000, xem Chương III), mật độ cạnh tranh cũng cao tương ứng — đầu tư vào F&B để "Top 1" sẽ phải đối đầu trực diện với 3 đối thủ mạnh nhất cùng lúc, khác hẳn chiến lược đi vào ngách trống.

### 2.10 Phần nào dễ bán nhất?

Kết hợp dữ liệu quy mô/định vị đối thủ (chương này), dữ liệu CV/UV theo ngành (Chương III), và **một phát hiện quan trọng làm thay đổi đánh giá ban đầu**: làn sóng miễn phí phần mềm năm 2025 của 3 ông lớn (mục 2.8, điểm 5) diễn ra **đúng vào phân khúc "Khác"/HKD cơ bản** — phân khúc mà EasyPOS trước đây vẫn coi là thế mạnh dựa trên giá rẻ và xuất hóa đơn đơn giản. Khi MISA và Sapo đã sẵn sàng cho không, lợi thế giá của EasyPOS ở phân khúc này gần như bị vô hiệu hóa.

**Khuyến nghị xếp lại độ dễ bán (so với đánh giá UV thuần túy ở Chương III):**

1. **Karaoke** — vẫn là lựa chọn "dễ bán" nhất: UV vừa phải nhưng số liệu thị trường chắc chắn nhất (Bộ VHTTDL), tỷ lệ thâm nhập cực thấp (138/12.874 ≈ 1,1%), không ông lớn nào thực sự tập trung vào đây, và quan trọng nhất là **không bị cuốn vào cuộc chiến giá 0đ** của phân khúc HKD đại trà.
2. **Khách sạn (qua OTA)** — current nhỏ, chưa đối thủ nào làm sâu tích hợp OTA, mức độ cạnh tranh trực tiếp thấp hơn hẳn F&B.
3. **"Khác"/HKD cơ bản** — **hạ bậc ưu tiên rõ rệt so với đánh giá UV thuần túy ban đầu**: UV vẫn lớn nhất tuyệt đối (3,2-6 triệu), nhưng giờ phải cạnh tranh trực tiếp với hàng loạt chương trình miễn phí từ MISA/Sapo/KiotViet gắn chính sách thuế. Muốn giữ chân hoặc thu hút nhóm khách hàng này, EasyPOS **không thể cạnh tranh bằng giá nữa** mà phải dựa vào lợi thế hệ sinh thái Softdreams (đồng bộ kế toán-thuế-HĐĐT liền mạch, điều mà các gói miễn phí của đối thủ chưa chắc làm sâu bằng).
4. **F&B** — hạ xuống thấp nhất trong các lựa chọn "dễ bán" dù UV cao nhất sau "Khác": mật độ cạnh tranh dày đặc nhất trong toàn ngành (3/6 đối thủ chính đều mạnh), bán vào đây sẽ chậm và tốn nhiều nguồn lực hơn các ngách còn trống.

### 2.11 Phân tích sâu: MISA — đối thủ cấu trúc gần nhất

*(Nguồn đầy đủ: [`docs/so-sanh-doi-thu/research/competitive-misa`](../so-sanh-doi-thu/research/competitive-misa/research.md), nghiên cứu 16/11/2026, ~44 lượt search/fetch — deep-dive riêng cho MISA vì đây là đối thủ duy nhất có cùng cấu trúc công ty với Softdreams/EasyPOS: công ty kế toán-hóa đơn sở hữu luôn sản phẩm POS.)*

**2.11.1 Lịch sử — khoảng cách "đầu người" không quá xa như lo ngại**

MISA thành lập 1994, hơn 30 năm làm phần mềm kế toán/ERP — nhưng **chỉ bắt đầu làm POS từ 2017-2018**: MISA CukCuk ra mắt 2017 (F&B); MISA eShop ra mắt 2018 dưới tên "MShopKeeper" (quản lý cửa hàng thời trang), đổi tên chính thức thành MISA eShop ngày 18/06/2020. Tức MISA chỉ có **~7-8 năm kinh nghiệm POS** tính đến 2026 — không phải hàng chục năm như "công ty kế toán 1994" có thể khiến người ta ngộ nhận. Khoảng cách này không quá xa so với KiotViet (ra mắt 2014) hay Sapo (2013) — và cũng không quá xa so với EasyPOS nếu Softdreams làm nhanh và tốt.

> ⚠️ **Bổ sung quan trọng từ Biên bản họp Ban lãnh đạo (17/11/2026, Chương VIII) — lý do MISA chuyển từ CukCuk sang eShop:** theo đánh giá nội bộ, MISA ban đầu chỉ phát triển CukCuk cho F&B, nhưng **phân khúc F&B chỉ chiếm dưới 10% tổng thị phần doanh nghiệp/hộ kinh doanh** (khớp với số liệu Chương III mục 3.2.2: F&B ước 6-9% tổng số cơ sở kinh doanh cả nước) — giới hạn trong F&B khiến quy mô khó tăng trưởng bứt phá, nên MISA **buộc phải chuyển hướng sang bán lẻ với eShop trong 2-3 năm gần đây**. Đây là bằng chứng định tính xác nhận trực tiếp lý do đằng sau diễn biến mà nghiên cứu web (mục 2.11.1 ở trên) chỉ quan sát được qua mốc thời gian (CukCuk 2017 → eShop 2018) mà chưa biết động cơ. Dù tham gia bán lẻ sau, MISA **chưa thể đua ngay với KiotViet hay Sapo** — nhận định này khớp với phát hiện ở mục 2.11.5 (MISA được đánh giá kém KiotViet về đơn giản/dễ dùng).

**2.11.2 Độ sâu tích hợp AMIS ↔ eShop/CukCuk — mô hình đáng tham khảo, nhưng có khoảng cách giữa lời hứa và thực tế**

Cơ chế đồng bộ: merchant tích chọn khung giờ, hệ thống tự kiểm tra chứng từ hợp lệ (mặc định chỉ chuyển đơn **đã phát hành hóa đơn điện tử**) rồi tự động chuyển sang AMIS Kế toán; sau khi về tới AMIS, hệ thống "tự động lập chứng từ và ghi sổ, không cần thao tác thủ công thêm". Đây là mô hình "**cấu hình 1 lần, chạy nền mãi mãi**" đáng để EasyPOS tham khảo khi làm liên kết với sản phẩm kế toán/hóa đơn của Softdreams. MISA tự nhận "phần mềm bán hàng duy nhất trên thị trường kết nối và đồng bộ trực tiếp với phần mềm kế toán" (tuyên bố tự nhận, chưa kiểm chứng độc lập).

Tuy nhiên, **không tìm thấy complaint nào chê thẳng việc đồng bộ AMIS bị lỗi** — điểm này thực sự là điểm mạnh được người dùng khen ("chi phí cực thấp, tích hợp sẵn MISA AMIS kế toán" — review.misa.vn). Điểm yếu nằm ở chỗ khác: review trên App Store phàn nàn "đụng đến cái gì cũng bắt mua thêm gói" dù "nhân viên tư vấn ban đầu nói đủ tính năng" — cho thấy khoảng cách giữa lời hứa "trọn gói" của sales và trải nghiệm thực tế mua thêm gói mới dùng đủ.

**2.11.3 Điểm yếu thực tế qua review người dùng (không phải chỉ qua marketing)**

- MISA eShop: **3,3/5 sao, 578 đánh giá trên App Store** (truy cập 16/11/2026) — các complaint lặp lại: "xem doanh thu, nhập hàng phải dùng máy tính" (nhiều thao tác quan trọng không làm được trên mobile); "tệ, hay lỗi, bị đăng xuất liên tục" (lặp lại ở nhiều nguồn độc lập, kể cả forum.misa.vn); "chăm sóc khách hàng kém, phản hồi chậm".
- MISA CukCuk: **4,0/5 sao trên 1.468 đánh giá tại review.misa.vn** — lưu ý chênh lệch với **4,9/5 trên trang chủ cukcuk.vn** (self-reported rating khác với rating trên nền tảng review độc lập của chính MISA). Điểm yếu tự nhận ngay trên review.misa.vn (tại thời điểm nghiên cứu 16/11/2026): "**không dùng được khi mất mạng**" và "**giao diện chưa hiện đại so với đối thủ**" — đáng chú ý vì đây là MISA tự thừa nhận, không phải đối thủ bôi xấu.

> ⚠️ **Cập nhật từ hongbt (17/11/2026):** MISA đã **redesign giao diện theo một design system mới, thống nhất trên nền tảng AMIS** (áp dụng cả cho CukCuk) — tức nhận định "giao diện chưa hiện đại" ở trên **có khả năng đã lỗi thời**, vì review được thu thập trước đợt redesign này. Cần kiểm chứng lại UI thực tế hiện tại của MISA eShop/CukCuk (chưa có nguồn/ngày cụ thể cho đợt redesign — cần nghiên cứu thêm nếu muốn dùng điểm này làm căn cứ so sánh UI với EasyPOS) trước khi tiếp tục coi "UI lạc hậu" là điểm yếu khai thác được của MISA.
- Trong toàn hệ sinh thái MISA AMIS (gồm cả module HR/chấm công, không tách riêng được phần thuần POS): 217 complaint 1-3 sao tổng hợp (App Store + Google Play, 02/2022-11/2026) cho thấy app đơ/lag (24%), lỗi chấm công (24%), lỗi đăng nhập/phiên (16%), buộc cập nhật liên tục gây thêm lỗi (10%) — chỉ dùng như tín hiệu về "văn hóa chất lượng app" chung, không phải số liệu riêng cho POS.

**2.11.4 Khoảng trống ngành hàng — bất ngờ lớn: MISA phủ sóng rộng hơn giả định ban đầu**

| Ngành hàng | MISA có phủ không? |
|---|---|
| Dược phẩm/nhà thuốc | **CÓ** — trang sản phẩm riêng, kết nối CSDL Dược Quốc gia, đạt chuẩn GPP |
| Trang sức/vàng bạc | **CÓ** — trang riêng, quản lý theo tuổi vàng (18K/24K), đơn vị chỉ/lượng/gram/carat |
| Karaoke/billiard | **CÓ (qua CukCuk)** — bài hướng dẫn tính tiền giờ karaoke, quản lý phòng/bàn real-time |
| Spa/nail | **CÓ (qua CukCuk)** — CukCuk định vị phục vụ cả "nhà hàng, bar/pub, karaoke, billiard, spa, nail", không chỉ thuần F&B |
| Cây xăng | **CÓ, nhưng chỉ ở lớp kế toán/ERP** (AMIS/SME.NET/meInvoice) — **KHÔNG có POS vận hành trạm xăng riêng** như EasyPOS đang làm |
| Khách sạn | **KHÔNG rõ ràng / chưa có sản phẩm PMS riêng** — chỉ có bài blog thuế/PCCC cho lưu trú, không xác minh được trang sản phẩm PMS gốc |
| Bể bơi | **KHÔNG tìm thấy** bất kỳ dấu vết sản phẩm nào |

Kết luận quan trọng: giả định ban đầu "MISA chỉ mạnh 6 ngành + CukCuk thuần F&B" là **không chính xác** — MISA đã âm thầm mở rộng sang dược phẩm, trang sức, karaoke/billiard, spa/nail từ lâu mà không PR rầm rộ. **Khe hở thật sự còn lại, có bằng chứng rõ:** khách sạn (PMS), bể bơi/cơ sở thể thao, và cây xăng ở lớp POS vận hành (không phải lớp kế toán) — đúng 3 ngách mà EasyPOS đang có hoặc có thể định vị rõ "MISA không làm, EasyPOS làm" (khách sạn và sân tập/hồ bơi đã nằm trong Nhóm C, Chương V).

**2.11.5 Định hướng sản phẩm gần đây (2025-2026) và vị trí so với KiotViet/Sapo**

MISA eShop v2 (OneApp) gộp bán hàng + HĐĐT + kê khai thuế vào 1 app cho hộ kinh doanh, tự nhận "6 trong 1" đầu tiên tại VN. Có trợ lý AI riêng: AVA eShop (nhập đơn bằng giọng nói, rà soát thuế suất tự động) và "Trợ thủ AI" trên CukCuk. Đạt Huy đồng Make in Vietnam 2025 và TOP 10 Sao Khuê 2026. Mảng vận chuyển/TMĐT (GHN/GHTK/Viettel Post/J&T/AhaMove + đối soát tự động) đã khá đầy đủ, không còn là điểm yếu dễ khai thác.

So với KiotViet/Sapo: các bài so sánh (Tino.vn, POS365 — bản chất là nội dung SEO/affiliate, tín hiệu yếu) đồng thuận MISA mạnh về kế toán-hóa đơn-tài chính nhưng KiotViet được đánh giá đơn giản/dễ dùng hơn trong trải nghiệm thực tế. Không tìm thấy bằng chứng MISA yếu hơn Sapo về tích hợp MXH như có thể kỳ vọng — MISA eShop v2 đã quản lý đồng thời TikTok Shop, Shopee, Lazada, Facebook trên 1 app, chỉ chưa rõ độ sâu/độ mượt so với Sapo OmniAI.

**2.11.6 EasyPOS nên học gì, nên đánh vào đâu (tổng hợp)**

1. Copy mô hình đồng bộ kế toán "cấu hình 1 lần, chạy nền mãi mãi" của MISA khi làm liên kết với sản phẩm kế toán/hóa đơn Softdreams.
2. Tránh lặp lại điểm yếu rõ nhất của MISA: khoảng cách giữa lời hứa sales ("trọn gói") và thực tế (phải mua thêm gói) — minh bạch tính năng ngay từ đầu là lợi thế cạnh tranh thực tế.
3. Đầu tư vào ổn định (bug đăng xuất, lag) — đây vẫn là điểm yếu xác nhận qua review thật, không phụ thuộc UI. Về UI: MISA CukCuk từng tự nhận yếu ở thời điểm nghiên cứu, nhưng **đã redesign theo AMIS platform mới** (cập nhật từ hongbt, 17/11/2026) nên không nên coi "UI lạc hậu" là điểm yếu chắc chắn còn khai thác được nữa — cần kiểm chứng lại UI hiện tại trước khi dùng làm luận điểm so sánh.
4. Cập nhật lại bản đồ cạnh tranh: dược phẩm, vàng bạc, karaoke/billiard, spa/nail **không còn là khoảng trống** vì MISA đã phủ — chỉ còn khách sạn, hồ bơi/thể thao, và cây xăng ở lớp POS vận hành là khe hở thật sự để định vị "MISA không làm, EasyPOS làm".
5. Mảng vận chuyển/TMĐT của MISA đã đóng gần hết — không nên coi đây là điểm dễ vượt mặt nữa.

**2.11.7 Số liệu tài chính đã kiểm chứng — MISA là đối thủ duy nhất có dữ liệu công khai đáng tin cậy**

Khác với Sapo/KiotViet/iPOS (không bắt buộc công bố báo cáo tài chính), MISA từng bán 30% cổ phần cho quỹ **TA Associates (2020)** nên nhiều báo độc lập (CafeF, VietnamFinance, Congluan, MarketTimes) đã khai thác được số liệu doanh thu/lợi nhuận công ty mẹ (⚠️ *số liệu tập đoàn, không tách riêng được phần POS/eShop/CukCuk*):

| Năm | Doanh thu | LNST |
|---|---|---|
| 2018 | 795,7 tỷ | — |
| 2019 | 635,6-636 tỷ | 46 tỷ |
| 2020 | 969 tỷ | 187 tỷ |
| 2021 | 948 tỷ | 181 tỷ |
| 2022 | 1.151 tỷ | 154 tỷ |

Nhân sự: "hơn 2.000 người tại 5 văn phòng" (markettimes.vn, 22/03/2024). Vốn điều lệ 377,8 tỷ VNĐ, TA Associates nắm hơn 30%. Công ty đặt mục tiêu 10.000 tỷ vào 2028 (CafeF, 09/06/2023) — **đây là tham vọng tương lai, không phải doanh thu hiện tại**, không nên nhầm lẫn 2 con số.

> ⚠️ **Bẫy cần tránh tái diễn:** một kết quả tìm kiếm ban đầu gán nhầm số liệu "2.907 tỷ đồng doanh thu, tăng 13%" cho MISA — thực chất đó là của **MIZA**, một công ty bao bì niêm yết HoSE hoàn toàn khác, chỉ trùng tên gần giống. Đã loại bỏ khỏi tài liệu này; nếu gặp lại con số 2.907 tỷ gắn với "MISA" ở nghiên cứu sau, cần nghi ngờ ngay. (Nguồn đầy đủ: [`market-xac-minh-tai-chinh-bbh`](../so-sanh-doi-thu/research/market-xac-minh-tai-chinh-bbh/research.md).)

### 2.12 Phân tích sâu: KiotViet — đối thủ dẫn đầu, trùng đúng "sân nhà" của EasyPOS

*(Nguồn đầy đủ: [`docs/so-sanh-doi-thu/research/competitive-kiotviet`](../so-sanh-doi-thu/research/competitive-kiotviet/research.md), nghiên cứu 16/11/2026, ~23 lượt search/fetch — deep-dive vì KiotViet dẫn đầu thị trường và 43% khách hàng của họ (99% dưới 10 cửa hàng) trùng gần như khít với phân khúc "Khác" — phân khúc lớn nhất của EasyPOS.)*

**2.12.1 Lịch sử công ty và vốn đầu tư — mô hình VC-backed, khác hẳn MISA**

KiotViet thành lập 2014 tại Hà Nội, công ty con của Citigo (thành lập 2010, ban đầu làm gia công phần mềm outsourcing). **Không thuộc tập đoàn kế toán/ERP nào** — là startup độc lập do quỹ ngoại rót vốn: Series A ~6 triệu USD (Jungle Ventures, Traveloka), Series B 45 triệu USD năm 2021 do **KKR** dẫn đầu, tổng ~53 triệu USD huy động được. Định giá ước 200-300 triệu USD, được báo chí gọi là "cận kỳ lân" (soonicorn) của Việt Nam. Lọt Top 100 Forbes Asia 2023 (hạng mục công nghệ tiêu dùng), là doanh nghiệp công nghệ Việt Nam duy nhất ở hạng mục này năm đó.

**Khác biệt cấu trúc với MISA**: MISA tự chủ tài chính từ công ty kế toán có lãi từ 1994; KiotViet là mô hình VC-backed, ưu tiên giành thị phần trước, "đốt vốn" để tăng trưởng nhanh — khác hẳn triết lý phát triển của MISA hay của Softdreams.

> ⚠️ **Bổ sung từ Biên bản họp Ban lãnh đạo (17/11/2026, Chương VIII):** nội bộ ước tính **doanh thu KiotViet ~800-900 tỷ VNĐ/năm** — số liệu tài chính mà nghiên cứu web (mục 2.12 ở trên, chỉ có số vốn huy động ~53 triệu USD) không có. Ban lãnh đạo cũng ghi nhận vốn đầu tư ở mức **47-50 triệu USD** (khớp với số 53 triệu USD tổng hợp qua Series A+B tìm được qua web) và quy mô đội ngũ **hơn 2.500 người** — **lớn hơn đáng kể** so với con số 1.200 sales + 150 CSKH (~1.350 người) tìm được qua nghiên cứu web mục 2.12.2; khả năng cao con số 2.500 là **tổng toàn công ty** (gồm cả kỹ thuật, vận hành, các phòng ban khác), không chỉ riêng sales/CSKH — hai số liệu không mâu thuẫn, chỉ khác phạm vi đếm. Ban lãnh đạo xác nhận KiotViet **đứng vị trí số 1 toàn thị trường** về cả doanh thu và thị phần, với thế mạnh nổi bật là **"phát triển sản phẩm rất đều đặn, chu đáo ở tất cả các tính năng và phân hệ"** — một nhận định định tính khớp với phát hiện ở mục 2.12.6 (KiotViet đã phủ gần kín các ngành dọc).
>
> ⚠️ **Kiểm chứng (17/11/2026, [`market-xac-minh-tai-chinh-bbh`](../so-sanh-doi-thu/research/market-xac-minh-tai-chinh-bbh/research.md)):** nhân sự "hơn 2.500 người" **mâu thuẫn với nguồn công khai tốt nhất** — Forbes VN (03/2023, số liệu do chính công ty cung cấp) ghi nhận chỉ **2.000 nhân sự** (1.200 sales + 400 kỹ sư + 150 CSKH + còn lại); một ước tính độc lập khác (GetLatka, dựa LinkedIn, 12/2024) chỉ ghi nhận **570 nhân viên**. Không nguồn nào ủng hộ "2.500+", kể cả khi tính tổng toàn công ty. Doanh thu "800-900 tỷ" cũng có dấu hiệu **thấp hơn** ước tính ARR của GetLatka (quy đổi ~1.400-1.900 tỷ VNĐ, nhưng là ước tính bên thứ ba, độ tin cậy thấp). Vốn đầu tư 47-50 triệu USD thì **khớp tốt** (xác nhận qua VnExpress/Dân Trí/Tia Sáng: Series A $6tr + Series B $45tr ≈ $51tr). Khuyến nghị: dùng "47-50 triệu USD vốn đầu tư" như số đã xác nhận; coi doanh thu và nhân sự "2.500+" là **ước tính nội bộ chưa kiểm chứng, có dấu hiệu mâu thuẫn**.

**2.12.2 Vì sao tăng trưởng nhanh nhất ngành (10.000 → 300.000 trong 9 năm)**

Không phải nhờ một đột phá sản phẩm, mà từ tổ hợp: (1) chiến lược giá rẻ hơn đối thủ ít nhất một nửa + không thu phí cài đặt ngay từ 2014-2015 — hạ rào cản dùng thử cho hộ kinh doanh nhỏ vốn ít, ngại rủi ro; (2) đội ngũ sales/CSKH quy mô rất lớn: **~1.200 nhân viên bán hàng trực tiếp tại 28 tỉnh thành** + **150 nhân viên CSKH 24/7**, mô hình "bao vây" từng tỉnh thay vì chỉ bán online/tự phục vụ như nhiều SaaS khác; (3) tốc độ tăng trưởng giai đoạn đầu rất cao (450%/năm 2014-2015, sau đó duy trì 200-300%/năm nhiều năm liền) nhờ thị trường ngách gần như chưa ai khai thác bài bản bằng công nghệ (1,3-1,9 triệu cửa hàng bán lẻ nhỏ theo Nielsen 2015); (4) vốn ngoại (KKR) bơm tiền duy trì tốc độ mà các đối thủ bootstrapped khó theo kịp.

Phó TGĐ Citigo Cao Trọng Kim Trí (2020) nhận định rào cản tăng trưởng chính là "thói quen quản lý truyền thống bằng sổ sách của hộ kinh doanh quy mô gia đình" — vượt qua bằng "lấy khách hàng làm trung tâm, tạo cơ hội dùng thử qua mô hình giá rẻ và dịch vụ chăm sóc tốt". Lãnh đạo hiện tại (PTGĐ Đỗ Tuấn Anh, 2026) nhấn mạnh "hộ kinh doanh cần được thấu hiểu và đồng hành" — trên 70% khách hàng KiotViet là hộ kinh doanh, tiếp tục dùng chiến lược miễn phí (HĐĐT, chữ ký số, nay thêm kế toán — mục 2.12.4) để giữ chân nhóm này.

**2.12.3 Điểm yếu thực tế qua review — khoảng cách lớn giữa "dễ dùng" trên marketing và trải nghiệm thật**

Rating gây chú ý: **App Store chỉ 2,9/5 (~1.400 đánh giá)**, trong khi **Google Play của cùng app chính lại 4,4/5 (~2.170 đánh giá)** — chênh lệch rất lớn giữa 2 nền tảng, nguyên nhân chưa rõ (có thể do khác biệt hành vi người dùng iOS/Android hoặc vấn đề kỹ thuật riêng trên iOS), cần thận trọng khi dùng để kết luận tuyệt đối. Complaint lặp lại nhiều nguồn độc lập: "app cực kỳ chậm và lag" sau khi gộp app quản lý + app bán hàng F&B làm một; lỗi đồng bộ thực đơn với Grab gây lên món sai; "giao diện cực khó nhìn", nút mã vạch quá bé dễ bấm nhầm; CSKH "thiếu chuyên nghiệp", báo giá không nhất quán giữa các tư vấn viên; spam thông báo quảng cáo dù đã trả phí. Theo các bài so sánh với Sapo (độ tin cậy trung bình, dạng SEO/affiliate nhưng khớp với complaint độc lập): KiotViet kém hơn Sapo về đồng bộ đơn hàng Shopee/Lazada/TikTok Shop, chưa tích hợp vận chuyển tự động, báo cáo/analytics ít hơn, gộp chung 1 màn hình online/offline nên khó tách báo cáo riêng từng kênh.

**2.12.4 Phát hiện quan trọng nhất — KiotViet đang tự lấp dần khoảng trống "không có accounting"**

KiotViet vẫn kết nối với MISA AMIS/meInvoice cho nhu cầu kế toán (đúng như hiểu biết ban đầu: không có công ty kế toán riêng). **Nhưng từ 25/09/2025, KiotViet đã tự ra mắt phần mềm kế toán/kê khai thuế miễn phí do chính họ phát triển**, tích hợp ngay trong app bán hàng — tự động ghi 7 loại sổ sách theo Thông tư 88/2021/TT-BTC và tờ khai theo Thông tư 40/2021/TT-BTC, nhắm vào làn sóng hơn 5 triệu hộ kinh doanh phải chuyển từ thuế khoán sang kê khai (lộ trình bỏ thuế khoán từ 2026).

Theo phỏng vấn PTGĐ Đỗ Tuấn Anh (cafebiz.vn, 07/10/2025): động cơ là "nghĩa vụ san sẻ chi phí" cho hộ kinh doanh trước thay đổi chính sách thuế, không phải cơ hội kinh doanh mới; triển khai nhanh (3 tháng) nhờ dữ liệu 300.000+ khách hàng và đội ngũ 1.000+ tư vấn viên. KiotViet cũng chủ động hợp tác với Thuế TP.HCM để hướng dẫn chính sách thuế cho gần 346.000 hộ kinh doanh.

**Diễn giải:** đây là lớp kế toán/tờ khai thuế "mỏng", tuân thủ tối thiểu — không phải ERP kế toán đầy đủ như MISA AMIS — ra đời vì áp lực chính sách thuế chứ không phải chiến lược ecosystem dài hạn. Nhưng điều này cho thấy **lợi thế "không có accounting" của MISA so với KiotViet đang thu hẹp dần** — EasyPOS cần theo dõi sát diễn biến này khi định vị lợi thế tích hợp kế toán/hóa đơn của Softdreams, vì cả 2 đối thủ hàng đầu đều đang di chuyển về phía tích hợp kế toán sâu hơn.

**2.12.5 AI — cùng một nước đi với MISA, gần như cùng thời điểm**

**Knote** — ứng dụng AI bán hàng bằng giọng nói dành riêng cho hộ kinh doanh nhỏ/siêu nhỏ (tiểu thương chợ, xe đẩy cà phê...): tính năng "Voice-to-Order" cho phép ra lệnh bằng giọng nói hoặc chat để tạo đơn, giải phóng đôi tay giờ cao điểm; 4 cách lên đơn (giọng nói, gõ tên, copy tin nhắn, chụp ảnh); dùng mô hình AI tự tinh chỉnh riêng cho tiếng Việt địa phương hóa; còn tự động phân loại/ghi nhận chi phí qua giọng nói/ảnh/nhập tên. Đoạt giải "Vietnam Technology Excellence Award for AI" tại Asian Technology Excellence Awards 2026 (Asian Business Review, Hồng Kông).

**So với MISA AVA eShop (Chương II mục 2.11.5)**: cả 2 đối thủ hàng đầu đều chọn **đúng cùng một tính năng AI đầu tiên** — nhập đơn bằng giọng nói cho hộ kinh doanh lớn tuổi/không rành công nghệ — ra mắt gần như cùng lúc (2025). Đây là tín hiệu rõ ràng rằng "voice-to-order bằng AI cho tiểu thương" đang trở thành **chuẩn mực tối thiểu mới của thị trường**, không phải lợi thế riêng của ai — khớp với nhận định ở Chương VI rằng Voice Order của EasyPOS (v3) cũng đang đi đúng hướng này, nhưng cần vượt qua mức "chuẩn tối thiểu" để thực sự khác biệt (xem Agentic AI, Chương VI).

**2.12.6 Độ phủ ngành hàng — gần kín, chỉ còn 2 khe hở trùng với MISA**

| Ngành hàng | KiotViet có phủ không? |
|---|---|
| Khách sạn/nhà nghỉ/homestay | **CÓ — sản phẩm riêng "KiotViet Hotel"**, ra mắt 2024: quản lý phòng/đặt phòng real-time, tính tiền tự động theo giờ lưu trú, **quét CCCD/hộ chiếu tự động**, thanh toán QR động, có app Android riêng — đây là sản phẩm thật có web/app riêng, **đi trước MISA** (MISA chưa có PMS khách sạn tương đương) |
| Dược phẩm/nhà thuốc | **CÓ** — kết nối CSDL Dược Quốc gia từ 25/03/2019 (**sớm hơn MISA**), đạt chuẩn GPP |
| Trang sức/vàng bạc | **CÓ** — in tem vàng, quản lý tồn theo mã vạch, HĐĐT từ máy tính tiền |
| Karaoke/billiard | **CÓ (qua KiotViet F&B)** — tính giá theo khung giờ linh hoạt, giá riêng ngày lễ |
| Sân Pickleball/tennis/cầu lông | **CÓ — sản phẩm riêng**, xác nhận đúng với Chương IV mục 4.5: đặt sân, chống thất thoát tiền cọc, tính phí tự động theo khung giờ, gửi hóa đơn qua Zalo |
| Spa/salon/nail/massage | **CÓ — sản phẩm riêng "KiotViet Salon", hơn 6.000 khách hàng đang dùng** |
| Cây xăng/xăng dầu | **KHÔNG tìm thấy** — giống MISA, đây là khoảng trống rõ ràng của cả 2 đối thủ hàng đầu |
| Bể bơi/cơ sở thể thao dưới nước | **KHÔNG tìm thấy bằng chứng** — dù đã làm rất kỹ sân thể thao trên cạn, KiotViet chưa động tới bể bơi — **nhất quán với phát hiện ở MISA** (mục 2.11.4) |

**Kết luận:** KiotViet đã phủ gần kín các ngành dọc "dễ" với sản phẩm riêng thật sự (không chỉ landing page SEO), và ở khách sạn/dược phẩm còn **đi trước cả MISA**. Hai khoảng trống nhất quán giữa cả 2 đối thủ hàng đầu (KiotViet và MISA): **cây xăng** và **bể bơi/cơ sở thể thao dưới nước** — củng cố thêm cho kết luận ở Chương II mục 2.9 và Chương V (Nhóm C) rằng đây là 2 ngách thật sự còn trống để EasyPOS định vị khác biệt.

**2.12.7 EasyPOS nên học gì, nên đánh vào đâu**

1. KiotViet thắng bằng mô hình "đốt vốn + người" (1.200 sales, 150 CSKH, vốn KKR) chứ không phải sản phẩm vượt trội — EasyPOS không cần/không thể đua quy mô nhân sự này, nên tìm lợi thế khác (chiều sâu ngành dọc, chất lượng hỗ trợ tại chỗ, tích hợp hệ sinh thái).
2. Khoảng cách "dễ dùng" trên marketing và trải nghiệm thật (rating App Store chỉ 2,9/5) là điểm yếu rõ nhất — EasyPOS có cơ hội cạnh tranh bằng sự ổn định và UI đơn giản *đo được thật sự*, không chỉ tuyên bố.
3. Bản đồ ngành dọc gần như đã kín ở cả KiotViet và MISA — không nên giả định các ngách "dễ" còn trống; chỉ còn cây xăng và bể bơi/thể thao là khe hở xác nhận ở cả 2 đối thủ hàng đầu.
4. Theo dõi sát việc KiotViet tự làm kế toán (09/2025) — lợi thế "ecosystem kế toán" mà EasyPOS/Softdreams có thể dựa vào đang bị cả 2 đối thủ hàng đầu thu hẹp dần từ 2 hướng khác nhau (MISA vốn có sẵn, KiotViet tự xây mới).
5. Voice-to-order AI (Knote, AVA eShop) đã thành chuẩn tối thiểu thị trường — Agentic AI của EasyPOS (Chương VI) cần vượt xa mức "nhập đơn bằng giọng nói" này mới thực sự khác biệt.
6. Mô thức "biến tuân thủ pháp lý (thuế, HĐĐT) thành dịch vụ đi kèm miễn phí để giữ chân hộ kinh doanh" mà KiotViet đang làm đáng để EasyPOS tham khảo cho phân khúc "Khác" (Chương III mục 3.4).

### 2.13 Phân tích sâu: iPOS.vn — đối thủ F&B chuyên biệt bị bỏ sót

*(Nguồn đầy đủ: [`docs/so-sanh-doi-thu/research/competitive-ipos`](../so-sanh-doi-thu/research/competitive-ipos/research.md), nghiên cứu 16/11/2026, ~27 lượt search/fetch. Phát hiện bởi chính hongbt: "ipos f&b cũng nhiều mà" — đúng vậy, báo cáo thị trường F&B của iPOS.vn đã được dùng làm nguồn số liệu từ Chương III mục 3.2.2 trở đi mà chưa từng phân tích iPOS như một đối thủ.)*

**2.13.1 Lịch sử — công ty F&B chuyên biệt lâu đời nhất Việt Nam**

Năm thành lập mâu thuẫn giữa nguồn: trang chính thức ghi 2010, nhưng phỏng vấn đồng sáng lập Đỗ Văn Vinh (TheLEADER) ghi 2007 — tức **16-19 năm kinh nghiệm F&B thuần túy**, dài hơn cả MISA (7-8 năm POS) và tương đương/hơn KiotViet (2014). CEO hiện tại Vũ Thanh Hùng. Founder tự nhận "chúng tôi làm dịch vụ, không phải công ty phần mềm" — chuyên F&B ngay từ đầu, không phải POS tổng quát mở rộng sang sau. Có dấu hiệu (chưa xác minh chắc chắn) nằm trong danh mục đầu tư của quỹ Seedcom (cùng Haravan, The Coffee House).

**2.13.2 Quy mô — không nhất quán nhưng đáng kể**

Tự công bố **hơn 100.000 nhà hàng/quán cà phê/thương hiệu F&B** (một số trang khác ghi "hơn 30.000" — không có con số chính xác, nhất quán duy nhất). 12 chi nhánh, đối tác tại 34 tỉnh/thành, ~1.000 nhân sự. Khách hàng thương hiệu lớn: The Coffee House, Tocotoco, Gongcha.

> ⚠️ **Bổ sung từ Biên bản họp Ban lãnh đạo (17/11/2026, Chương VIII):** nội bộ ước tính **doanh thu iPOS ~200-300 tỷ VNĐ/năm** — thấp hơn cả KiotViet (800-900 tỷ) lẫn Sapo (~300 tỷ), dù số khách hàng tự công bố (100.000+) ở mức trung bình trong nhóm. Ban lãnh đạo mô tả chiến lược iPOS là **"tập trung chuyên sâu, chiếm lĩnh gần như toàn bộ phân khúc F&B, cung cấp giải pháp trọn gói cả phần mềm lẫn thiết bị phần cứng tại cửa hàng"** — khớp chính xác với phát hiện ở mục 2.13.5 (hệ sinh thái khóa phần cứng) từ nghiên cứu web, nay được xác nhận đây là **lựa chọn chiến lược có chủ đích** (đóng gói phần cứng+phần mềm để tối ưu trải nghiệm F&B), không chỉ là hạn chế kỹ thuật.
>
> ⚠️ **Kiểm chứng (17/11/2026, [`market-xac-minh-tai-chinh-bbh`](../so-sanh-doi-thu/research/market-xac-minh-tai-chinh-bbh/research.md)):** **hoàn toàn không tìm thấy nguồn công khai** xác nhận hay phủ nhận doanh thu 200-300 tỷ. Phát hiện gián tiếp đáng chú ý: VietnamFinance (17/12/2024) đưa tin iPOS.vn **đóng cửa nhiều văn phòng, nhiều lần bị nêu tên chậm đóng BHXH** (~1,1-1,5 tỷ đồng/lần, 02-11/2024) — tín hiệu khó khăn tài chính thực tế, dù không cho biết doanh thu cụ thể. Xác nhận thêm: **MoMo (M-Service) sở hữu 68,1% vốn điều lệ iPOS.vn** (tăng từ 65% năm 2022), vốn điều lệ ~191,7 tỷ VNĐ (2024). Khuyến nghị: con số doanh thu 200-300 tỷ vẫn nên coi là **ước tính nội bộ, không kiểm chứng được** — nhưng tín hiệu khó khăn tài chính (chậm BHXH, đóng văn phòng) là một dữ kiện mới, đáng cân nhắc khi đánh giá sức cạnh tranh dài hạn của iPOS.

**2.13.3 Độ sâu sản phẩm — hệ sinh thái F&B khá đầy đủ**

FABi/FABiBox (POS SaaS, ra mắt FABiBox 08/12/2025), KDS (order routing tới bếp nóng/lạnh/quầy bar), combo/topping, **iPOS FoodHub** (gom đơn GrabFood/ShopeeFood/MoMo về 1 thiết bị, đối tác dùng FABi còn được ưu đãi chiết khấu tới 5% trên các sàn này), iPOS CRM (loyalty theo bậc VIP), quản lý chuỗi nhiều chi nhánh, Inventory, HRM. So sánh định tính (2 nguồn độc lập, độ tin cậy trung bình): iPOS mạnh về quy trình Order-Bếp-Thu ngân chặt chẽ + trừ kho theo định lượng công thức tự động, phù hợp nhà hàng lớn/chuỗi; CukCuk mạnh hơn về kế toán/giá vốn.

**2.13.4 Phát hiện cấu trúc quan trọng nhất — mô hình gần EasyPOS/Softdreams nhất trong nhóm F&B**

Khác với MISA (dùng AMIS nội bộ cùng tập đoàn) hay đa số đối thủ khác (tích hợp MISA AMIS như đối tác ngoài), **iPOS tự xây hẳn một nhánh kế toán/hóa đơn của riêng mình**: iPOS Accounting (đồng bộ dữ liệu bán hàng cuối ngày, hữu ích cho chuỗi), iPOS Invoice (HĐĐT tự phát triển), iPOS iFaster, và "Kế toán VO" (tính năng ghi sổ cơ bản trong FABi Manager cho chủ quán 1-3 cửa hàng, không thay thế kế toán đầy đủ). Không tìm thấy trang chính thức nào của iPOS quảng bá việc kết nối AMIS (chỉ có MISA tự quảng cáo "kết nối miễn phí với iPOS" một chiều). **Đây là đối thủ có cấu trúc "tự làm trọn gói" gần giống EasyPOS/Softdreams nhất trong số tất cả đối thủ đã nghiên cứu** — đáng theo dõi kỹ cách họ vận hành mô hình này.

Về tuân thủ thuế: Tổng cục Thuế xác nhận iPOS đủ điều kiện triển khai HĐĐT khởi tạo từ máy tính tiền theo Nghị định 70/2025/NĐ-CP; tặng 10.000 HĐĐT miễn phí cho hộ kinh doanh F&B giai đoạn chuyển đổi — Giám đốc Khối Kế toán của iPOS thừa nhận công ty "quá tải" vì lượng yêu cầu hỗ trợ tăng đột biến sau Nghị định 70 (tương tự áp lực mà KiotViet/MISA/Sapo đang xử lý ở phân khúc "Khác", Chương III mục 3.4).

**2.13.5 Điểm yếu xác nhận — hệ sinh thái khóa phần cứng**

Khác biệt rõ nhất với các đối thủ khác: iPOS **bắt buộc dùng thiết bị do chính iPOS chỉ định**, khó tái sử dụng máy cũ — trong khi POS365/CukCuk/KiotViet/Sapo được mô tả "dùng được mọi loại thiết bị". Lỗi kỹ thuật đủ phổ biến để iPOS phải viết hẳn tài liệu hỗ trợ riêng ("Fabi has stopped" — crash do xung đột hệ điều hành/tràn bộ nhớ; "mất kết nối, chạm để tải lại"). Điểm App Store khiêm tốn (FABi Order 3,6/5 12 đánh giá; FABi Manager 3,4/5 81 đánh giá — mẫu nhỏ).

**2.13.6 Ngành hàng — pure-play F&B, chủ động và rõ ràng**

Khác hẳn MISA (âm thầm mở rộng đa ngành), **iPOS chủ động định vị mình là công ty F&B thuần túy** — có hẳn 2 bài viết chính thức giải thích vì sao không nên dùng chung phần mềm F&B với bán lẻ. Có phục vụ karaoke/billiard (mô thức tương tự MISA CukCuk). Claim về "Hotel Suite" chỉ có 1 nguồn blog, chưa xác minh được qua trang chính thức — độ tin cậy thấp. Không có bằng chứng về cây xăng/bể bơi — nhất quán với MISA và KiotViet, càng củng cố đây là 2 ngách thật sự còn trống trong toàn ngành.

**2.13.7 AI — chậm hơn MISA rõ rệt**

Không tìm thấy trợ lý AI tạo sinh hay giải thưởng AI nào của iPOS 2025-2026 (chỉ có "chatbot FABi" chưa rõ bản chất) — trong khi MISA đã có AVA eShop + giải Make in Vietnam 2025 + Top 10 Sao Khuê 2026, và KiotViet có Knote (mục 2.12.5). Đây là khoảng trống AI ở đúng đối thủ F&B chuyên sâu nhất — cơ hội cho EasyPOS nếu đầu tư AI đúng hướng cho F&B.

**2.13.8 EasyPOS nên học gì, nên đánh vào đâu**

1. F&B còn cạnh tranh gắt hơn đánh giá ban đầu (4 đối thủ chuyên sâu/mạnh thay vì 3) — càng củng cố khuyến nghị ở Chương II mục 2.10: không chọn F&B làm mặt trận chính để "dễ bán nhất" hay "Top 1".
2. Mô hình "tự làm trọn gói" của iPOS (POS + kế toán + hóa đơn trong cùng công ty) là case study gần nhất với chiến lược ecosystem Softdreams/EasyPOS — đáng nghiên cứu thêm về hiệu quả vận hành thực tế.
3. Khe hở rõ nhất của iPOS: hệ sinh thái khóa phần cứng — nếu EasyPOS giữ chính sách mở thiết bị (BYOD), đây là lợi thế cạnh tranh trực tiếp trong F&B.
4. Luôn gắn nhãn rõ nguồn khi trích dẫn báo cáo thị trường F&B của iPOS trong các tài liệu sau này — đây là số liệu từ một đối thủ cạnh tranh trực tiếp, không phải nghiên cứu độc lập hoàn toàn (xem cảnh báo ở Chương III mục 3.2.2).

### Nguồn Chương II

- Quy mô & định vị 6 đối thủ: xem danh sách đầy đủ 27 nguồn tại [`docs/so-sanh-doi-thu/research/market-quy-mo-thi-phan-doi-thu/research.md`](../so-sanh-doi-thu/research/market-quy-mo-thi-phan-doi-thu/research.md).
- Deep-dive MISA: xem danh sách đầy đủ 29 nguồn tại [`docs/so-sanh-doi-thu/research/competitive-misa/research.md`](../so-sanh-doi-thu/research/competitive-misa/research.md).
- Deep-dive KiotViet: xem danh sách đầy đủ 36 nguồn tại [`docs/so-sanh-doi-thu/research/competitive-kiotviet/research.md`](../so-sanh-doi-thu/research/competitive-kiotviet/research.md).
- Deep-dive iPOS.vn: xem danh sách đầy đủ 33 nguồn tại [`docs/so-sanh-doi-thu/research/competitive-ipos/research.md`](../so-sanh-doi-thu/research/competitive-ipos/research.md).

---

## Chương III. Ưu tiên theo phân khúc ngành hàng (Current value vs Unrealised value)

### 3.1 Khung phân tích

Số liệu khách hàng hiện tại theo ngành hàng do PO cung cấp (12/11/2026, tổng **44.483 khách hàng**). **Current value (CV)** = số khách hàng EasyPOS đang có trong ngành đó. **Unrealised value (UV)** = tổng quy mô thị trường Việt Nam của ngành đó **trừ** CV — tức số khách hàng tiềm năng trên thị trường mà EasyPOS **chưa tiếp cận được**. UV càng cao → thị trường càng còn nhiều để khai thác → càng nên đẩy mạnh — **nhưng UV cao không đồng nghĩa dễ khai thác** (xem lưu ý cuối chương và Chương II mục 2.10 về F&B/"Khác").

Quy mô thị trường lấy từ 3 nghiên cứu market-sizing (12/11/2026): [F&B/Khách sạn/Dược](../vn-market-sizing/research/market-vietnam-market-size-fnb-hotel-pharmacy/research.md), [Xăng dầu/Vàng bạc/Vận chuyển](../vn-market-sizing/research/market-vietnam-market-size-gas-jewelry-transport/research.md), [Spa/Karaoke/Bida/Hộ kinh doanh](../vn-market-sizing/research/market-vietnam-market-size-spa-karaoke-billiard/research.md), cộng với [nghiên cứu sân tập/hồ bơi](../quan-ly-san-tap-ve-boi/research/competitive-quan-ly-san-tap-ve-boi/research.md) cho mục Vé. **Không vertical nào có số liệu GSO gốc xác minh trực tiếp được** — tất cả qua báo chí/hiệp hội trích dẫn lại, nên UV dưới đây là ước tính bậc độ lớn (order-of-magnitude), không phải số chính xác tuyệt đối.

### 3.2 Chi tiết từng ngành hàng

**3.2.1 Khác (bán lẻ/HKD đại trà) — CV 30.964 (69,6% tổng KH)**

Quy mô thị trường mâu thuẫn rõ rệt tùy cơ quan/định nghĩa: Tổng cục Thuế (qua thanhnien.vn, 08/2024) ghi **3,24 triệu hộ, cá nhân kinh doanh** (2,03 triệu hộ có địa điểm cố định, trong đó 1,95 triệu theo diện khoán thuế, 80.000 kê khai); Cục Thống kê/GSO (qua nief.mof.gov.vn, 07/2025) ghi **~6,036 triệu hộ** (hơn 1,9 triệu có đăng ký) — đây là định nghĩa rộng nhất, gồm cả hộ chưa đăng ký chính thức; Bộ Tài chính (qua baochinhphu.vn, cuối 2025) ghi "hơn 3 triệu hộ", trong đó "hơn 2 triệu" kê khai thuế ổn định; số liệu cũ hơn (2018-2020, qua vnexpress.net) ghi hơn 5,2 triệu hộ. **Chênh lệch gần gấp đôi giữa 3,24 triệu và 6,03 triệu phần lớn do GSO đếm cả hộ chưa đăng ký/không có mã số thuế, còn Tổng cục Thuế/Bộ Tài chính chỉ đếm hộ có hồ sơ thuế — không nên cộng hay lấy trung bình 2 con số này.** Cũng không tìm được số liệu riêng cho "cửa hàng bán lẻ nói chung" (tạp hóa/thời trang/mỹ phẩm) tách biệt khỏi hộ kinh doanh cá thể nói chung — đây là một khoảng trống dữ liệu.

→ UV ước tính: **~3,2 triệu – 6 triệu** (độ tin cậy thấp do khác định nghĩa giữa nguồn).

> 🎯 **Chỉ đạo hongbt (17/11/2026):** *"xăng với hồ bơi thị phần ko cao, phần khác ấy, bán lẻ ấy, tìm chức năng nào cho bán lẻ"* — xác nhận lại đây là phân khúc ưu tiên hàng đầu (dồn lực thay vì Xăng dầu/Hồ bơi, xem mục 3.2.5/3.2.9), và yêu cầu làm rõ cụ thể cần tính năng gì. Đã có nghiên cứu riêng: [`docs/ban-le/research/competitive-tinh-nang-ban-le`](../ban-le/research/competitive-tinh-nang-ban-le/research.md) (17/11/2026) — xem tổng hợp đầy đủ ở mục 3.4 bên dưới và Chương V mục 5.2b.

> ✅ **Đối chiếu chéo từ Biên bản họp Ban lãnh đạo (17/11/2026, Chương VIII):** nội bộ ước tính tổng số hộ kinh doanh/doanh nghiệp có hoạt động thực tế tại Việt Nam là **3,6 triệu (theo số liệu nộp thuế) đến 6 triệu cơ sở** — khớp rất sát với khoảng ước tính 3,24-6,04 triệu ở trên từ 2 nguồn độc lập (Tổng cục Thuế/GSO). Đây là một điểm củng cố đáng kể cho độ tin cậy của khoảng ước tính này, dù vẫn còn biên độ rộng do khác định nghĩa "có đăng ký" vs "có hoạt động thực tế".

**3.2.2 F&B — CV 8.851 (19,9%)**

Nguồn tốt nhất: báo cáo thường niên **iPOS.vn** (kết hợp VIRAC, sau đó Nestlé Professional) — được trích dẫn rộng rãi nhất, có time-series rõ: cuối 2022 ~338.600 cơ sở; cuối 2023: 317.299 (+1,26%); giữa 2024 (T6): ~304.700 (-3,9% so với 2023 — có giai đoạn giảm giữa năm); cuối 2024: ~323.010 (+1,8%, phục hồi); dự báo 2026: ~333.600 cơ sở (+1,2%). Đây là khảo sát thị trường của iPOS, không phải thống kê hành chính GSO/Bộ Công Thương, nên coi là ước tính ngành đáng tin cậy ở mức trung bình-cao nhưng không phải đếm toàn bộ tuyệt đối.

> ⚠️ **Lưu ý quan trọng bổ sung (16/11/2026):** iPOS.vn — đơn vị xuất bản báo cáo này — **chính là một đối thủ cạnh tranh trực tiếp của EasyPOS trong ngành F&B** (xem mục 2.13), không phải một tổ chức nghiên cứu độc lập thuần túy. Từ 2025 báo cáo đồng công bố với Nestlé Professional (cũng có lợi ích thương mại trong ngành F&B tăng trưởng) và có VIRAC thẩm định một phần dữ liệu — đây là lớp bảo đảm khách quan nhất định, nhưng không thay đổi việc 2 doanh nghiệp có lợi ích thương mại trực tiếp khởi xướng và kiểm soát nội dung công bố. Không có báo chí Việt Nam nào đặt vấn đề xung đột lợi ích này; thị trường đang coi đây là nguồn tham chiếu bán-chính-thức cho ngành F&B. **Khuyến nghị:** vẫn dùng số liệu định lượng ở trên cho mục đích định hướng, nhưng luôn gắn nhãn rõ nguồn là "số liệu tự công bố của một đối thủ cạnh tranh trực tiếp" khi trích dẫn lại, và đối chiếu thêm nguồn khác khi có thể cho các quyết định đầu tư lớn.

→ UV ước tính: **~308.000 – 329.000** (độ tin cậy trung bình-cao, tốt hơn hẳn "Khác" vì là khảo sát ngành cụ thể).

> ✅ **Đối chiếu chéo tỷ lệ từ Biên bản họp Ban lãnh đạo (17/11/2026, Chương VIII):** nội bộ ước tính F&B chiếm **khoảng 6-9% (tối đa 10%)** tổng số cơ sở kinh doanh toàn thị trường. Áp tỷ lệ này vào tổng 3,6-6 triệu cơ sở (mục 3.2.1) ra khoảng **216.000 – 600.000** — khoảng này **bao trùm** số 317.000-338.000 lấy từ báo cáo iPOS (lưu ý: chính iPOS cũng là đối thủ trong tỷ lệ 6-9% này, xem cảnh báo xung đột lợi ích ở trên) — hai nguồn độc lập không mâu thuẫn nhau, củng cố thêm độ tin cậy cho khoảng UV F&B.

**3.2.3 Dược — CV 1.727 (3,9%)**

Nguồn: **Cục Quản lý Dược – Bộ Y tế** — ~61.900 cơ sở bán lẻ thuốc: 19.100 nhà thuốc + 39.000 quầy thuốc + 3.800 tủ thuốc (số liệu có vẻ từ khoảng 2021, chưa tìm được bản cập nhật 2023-2025 — đây là gap đáng chú ý nhất của ngành này). Số liệu khác không cùng định nghĩa: VNDIRECT/SSI (2021) ước ~57.000 nhà thuốc bán lẻ truyền thống — chỉ tính "nhà thuốc truyền thống", không gồm quầy/tủ thuốc, không so sánh trực tiếp được với số của Cục Quản lý Dược.

→ UV ước tính: **~60.200** (độ tin cậy trung bình — nguồn nhà nước nhưng số liệu khá cũ).

**3.2.4 Khách sạn — CV 690 (1,55%)**

Nguồn: **Tổng cục Du lịch / Cục Du lịch Quốc gia Việt Nam** (Bộ VHTTDL) — cơ quan quản lý nhà nước, độ tin cậy cao nhất trong nhóm 3 ngành F&B/Khách sạn/Dược: giữa 2022 ~33.330 cơ sở lưu trú (667.000 buồng, 215 khách sạn 5 sao, 334 khách sạn 4 sao); cuối 2023 ~38.000 cơ sở lưu trú (780.000 buồng, 247 cơ sở 5 sao, 368 cơ sở 4 sao). **Lưu ý quan trọng:** có số liệu khác ("hơn 1.500 cơ sở, 185.000 phòng" từ CBRE/Savills 2025) nhưng đó chỉ là phân khúc khách sạn thương hiệu/trung-cao cấp tại các thị trường chính (TP.HCM, Hà Nội, Đà Nẵng) — **không phải tổng thị trường**, không dùng làm mẫu số vì loại bỏ phần lớn homestay/khách sạn nhỏ lẻ không thương hiệu. Con số 38.000 là tổng "cơ sở lưu trú du lịch" nói chung (hotel + homestay + resort), chưa tách riêng được "khách sạn" thuần túy trong phạm vi nghiên cứu này.

→ UV ước tính: **~37.300** (độ tin cậy cao về nguồn, nhưng phạm vi rộng hơn "khách sạn" đơn thuần).

**3.2.5 Xăng dầu — CV 677 (1,52%)**

~17.000 cửa hàng xăng dầu trên cả nước — con số lặp lại ổn định từ 2022 đến 2025 (nhiều bài báo từ 10/2022 đến 07/2025), được gán cho Bộ Công Thương nhưng không bài nào trích dẫn trực tiếp văn bản/báo cáo gốc có năm chốt số liệu rõ ràng. Bổ sung cơ cấu: Petrolimex ~2.774-5.500 cửa hàng (tùy bài, có thể gồm đại lý/nhượng quyền), PV OIL hơn 2.600 cửa hàng (2024).

→ UV ước tính: **~16.300** (độ tin cậy trung bình).

> 🎯 **Chỉ đạo hongbt (17/11/2026):** hạ ưu tiên ngành này — "thị phần không cao" so với "Khác"/bán lẻ (xem mục 3.2.1). UV tuyệt đối không nhỏ nhưng rào cản pháp lý/kỹ thuật cao (kết nối cây xăng-thuế) khiến chi phí khai thác trên mỗi khách hàng cao hơn nhiều so với bán lẻ — khớp với cảnh báo đã có ở mục 3.4 điểm 5.

**3.2.6 Vàng bạc — CV 403 (0,91%)**

~10.000 cửa hàng kinh doanh vàng bạc, đá quý — nguồn duy nhất: VNDirect (công ty chứng khoán, không phải GSO/hiệp hội ngành), qua Tuổi Trẻ/PLO, đăng 28/10/2022 — đã 3-4 năm tuổi, không tìm được số liệu mới hơn hay số chính thức từ Hiệp hội Kinh doanh Vàng Việt Nam.

→ UV ước tính: **~9.600** (độ tin cậy thấp-trung bình — chỉ 1 nguồn, đã cũ).

**3.2.7 Spa — CV 355 (0,80%)**

~6.000-7.000 cơ sở spa — toàn bộ nguồn là blog/SEO thứ cấp (kiotviet.vn, bepos.io, goodgood.vn, brandsvietnam.com), tất cả đều trích dẫn "INC & EAS Vietnam 2023" nhưng không tìm được báo cáo gốc của EAS Vietnam/hiệp hội làm đẹp để đối chiếu trực tiếp. Một nguồn riêng lẻ nhắc "Vietnam Beauty Association... hơn 15.000 cơ sở" nhưng không xác minh được, đã loại bỏ.

→ UV ước tính: **~5.600 – 6.600** (độ tin cậy thấp — chỉ có nguồn blog/SEO thứ cấp).

**3.2.8 Karaoke — CV 138 (0,31%)**

Đây là vertical có **số liệu tốt nhất trong toàn bộ nghiên cứu**: **12.874 cơ sở kinh doanh dịch vụ karaoke** tính đến tháng 3/2025, do các địa phương tổng hợp, được **Bộ Văn hóa, Thể thao và Du lịch** đăng tải chính thức ngày 14/10/2025 trên bvhttdl.gov.vn — cơ quan quản lý nhà nước, karaoke là ngành kinh doanh có điều kiện/cấp phép nên số liệu đáng tin nhất. Số liệu cũ hơn từ đợt rà soát PCCC của Bộ Công an 2022-2023 (sau vụ cháy quán karaoke) dao động 10.482-15.161 cơ sở ở các thời điểm khác nhau (nhiều cơ sở bị đình chỉ trong giai đoạn này) — đây là 2 đợt thống kê khác nhau, không nên coi là cùng một con số.

→ UV ước tính: **~12.700** (độ tin cậy **cao nhất** trong toàn bộ 11 ngành nghiên cứu).

**3.2.9 Vé (sân thể thao + hồ bơi) — CV 85 (0,19%)**

Không gộp được thành 1 số vì đơn vị đo không khớp: sân pickleball riêng tăng từ ~260 sân (đầu 2025) lên 4.180 **sân** (giữa 2026, theo WTT Insight) — đây là đếm sân, không phải đếm doanh nghiệp; hồ bơi hoàn toàn không có số liệu tổng quốc gia nào được tìm thấy.

→ UV: **không tính được** — đơn vị đo lẫn lộn (đếm sân/hồ, không đếm doanh nghiệp).

> 🎯 **Chỉ đạo hongbt (17/11/2026):** hạ ưu tiên phần hồ bơi trong mục này — "thị phần không cao", dồn lực sang bán lẻ/"Khác" (mục 3.2.1). Khoảng trống hồ bơi (mục 2.9, Chương V mục 5.4) vẫn đúng về mặt cạnh tranh (chưa ông lớn POS nào làm), nhưng dung lượng thị trường quá nhỏ/không đo được để ưu tiên đầu tư ngay — giữ nguyên trạng thái "cần nghiên cứu thêm" ở Chương VII, không nâng lên roadmap chính thức lúc này.

**3.2.10 Dịch vụ vận chuyển — CV 518 (1,16%)**

Không có số liệu thống nhất: dao động từ ~5.000 (DN hoạt động trên thị trường logistics/kho vận) đến >100.300 ("đơn vị kinh doanh vận tải ô tô" gắn thiết bị giám sát hành trình, gồm cả cá nhân/hộ) tùy định nghĩa — các con số lẫn lộn giữa DN mới thành lập trong năm (dòng chảy, không phải tổng tồn kho), số lượng phương tiện, số hội viên hiệp hội, và ước tính ngành logistics rộng hơn vận tải thuần túy.

→ UV: **không tính được** (số liệu mâu thuẫn quá lớn, khác định nghĩa — chênh nhau tới 20 lần).

**3.2.11 Bida — CV 75 (0,17%)**

Không có số liệu tổng quốc gia nào đáng tin cậy — Liên đoàn Billiards & Snooker Việt Nam (thành lập 2022) không có báo cáo công khai về tổng số câu lạc bộ thành viên. Chỉ có số liệu rời rạc theo thành phố từ website danh bạ (TP.HCM ~300, Hà Nội 140-200+, Đà Nẵng 90+, Cần Thơ ~70) — cộng lại cũng không ra bức tranh toàn quốc đáng tin, nhiều khả năng đếm trùng/thiếu.

→ UV: **không tính được** (không có nguồn chính thức, rủi ro đếm trùng/thiếu giữa các trang danh bạ).

### 3.3 Bảng tổng hợp

| Ngành hàng | CV (số KH hiện tại) | Quy mô thị trường VN | UV ước tính (≈ thị trường − CV) | Độ tin cậy số liệu thị trường | Nguồn/năm |
|---|---|---|---|---|---|
| **Khác** (bán lẻ/HKD đại trà) | 30.964 | 3,24 triệu hộ KD cá thể có đăng ký thuế (hẹp) đến 6,04 triệu hộ (rộng, gồm chưa đăng ký) | **~3,2 triệu – 6 triệu** | Thấp — 2 cơ quan lệch nhau gần gấp đôi do khác định nghĩa | Tổng cục Thuế 08/2024; GSO 07/2025 |
| **F&B** | 8.851 | ~317.000 – 338.000 cơ sở (dao động theo kỳ 2022-2024) | **~308.000 – 329.000** | Trung bình-cao — khảo sát ngành (iPOS.vn), không phải thống kê hành chính | iPOS.vn 2022-2024 |
| **Dược** | 1.727 | ~61.900 cơ sở bán lẻ thuốc (nhà thuốc + quầy thuốc + tủ thuốc) | **~60.200** | Trung bình — nguồn Cục Quản lý Dược nhưng số liệu có vẻ từ ~2021, chưa có bản cập nhật gần hơn | Cục Quản lý Dược, ~2021 |
| **Khách sạn** | 690 | ~38.000 cơ sở lưu trú du lịch (hotel + homestay + resort nói chung) | **~37.300** | Cao (nguồn nhà nước) nhưng phạm vi rộng hơn "khách sạn" đơn thuần | Tổng cục Du lịch, cuối 2023 |
| **Xăng dầu** | 677 | ~17.000 cửa hàng | **~16.300** | Trung bình — lặp lại ổn định nhiều năm nhưng không có văn bản gốc xác nhận | Báo chí dẫn Bộ Công Thương, 2022-2025 |
| **Vàng bạc** | 403 | ~10.000 cửa hàng | **~9.600** | Thấp-trung bình — 1 nguồn duy nhất (VNDirect), đã cũ (2022) | VNDirect qua Tuổi Trẻ/PLO, 2022 |
| **Spa** | 355 | ~6.000 – 7.000 cơ sở | **~5.600 – 6.600** | Thấp — chỉ có blog/SEO thứ cấp, không có nguồn GSO/hiệp hội gốc | Trích "INC & EAS Vietnam", 2023 (chưa xác minh được báo cáo gốc) |
| **Karaoke** | 138 | 12.874 cơ sở (tính đến 03/2025) | **~12.700** | Cao — nguồn **Bộ VHTTDL** chính thức, ngành có điều kiện/cấp phép, đáng tin nhất trong toàn bộ nghiên cứu | bvhttdl.gov.vn, 03/2025 |
| **Vé** (sân thể thao + hồ bơi) | 85 | Không gộp được thành 1 số: sân pickleball riêng tăng từ ~260 → 4.180 **sân** (không phải số doanh nghiệp) trong 2025-2026; hồ bơi không có số liệu tổng quốc gia | **Không tính được** (đơn vị đo không khớp — đếm sân/hồ, không đếm doanh nghiệp) | Thấp | WTT Insight 2025-2026 (pickleball); không tìm thấy số liệu hồ bơi |
| **Dịch vụ vận chuyển** | 518 | Không có số thống nhất: dao động 5.000 – >100.000 tùy định nghĩa (DN logistics, DN mới lập, đơn vị kinh doanh vận tải có giám sát hành trình...) | **Không tính được** (số liệu mâu thuẫn quá lớn, khác định nghĩa) | Rất thấp | Nhiều nguồn mâu thuẫn, 2018-2025 |
| **Bida** | 75 | Không có số tổng quốc gia, chỉ có ước tính rời rạc theo thành phố (HCM ~300, HN 140-200+, Đà Nẵng 90+, Cần Thơ ~70) | **Không tính được** | Rất thấp — không có nguồn chính thức, nguy cơ đếm trùng/thiếu giữa các trang danh bạ | Website danh bạ/blog ngành |

### 3.4 Khuyến nghị đẩy mạnh (xếp theo UV, kèm cảnh báo độ tin cậy và mức độ cạnh tranh từ Chương II)

1. **Khác (bán lẻ đa ngành)** — UV lớn nhất tuyệt đối (hàng triệu), và sau chỉ đạo của hongbt (17/11/2026, xem mục 3.2.1) **được xác nhận lại là ưu tiên số 1**, ngang hàng với F&B nhưng ít cạnh tranh trực diện hơn ở đúng mảng tính năng vận hành (xem ngay dưới). Dù vẫn phải cạnh tranh bằng hệ sinh thái chứ không bằng giá (làn sóng miễn phí 2025 của MISA/Sapo/KiotViet, Chương II mục 2.10), nghiên cứu tính năng riêng ([`competitive-tinh-nang-ban-le`](../ban-le/research/competitive-tinh-nang-ban-le/research.md), 17/11/2026) đã tìm ra 4 hạng mục cụ thể, xếp theo độ actionable:
   - **AI dự báo tồn kho + gợi ý nhập hàng** — cơ hội khác biệt hóa cao nhất: KiotViet mới có tính năng "Dự kiến Tồn kho" (ngoại suy tuyến tính đơn giản từ tốc độ bán), Sapo dồn AI vào marketing/vận chuyển chứ không phải tồn kho, MISA chưa thấy làm — nếu EasyPOS làm dự báo thực sự theo mùa vụ/xu hướng, có thể vượt cả 3 đối thủ hàng đầu ở đúng điểm họ còn yếu.
   - **Quy trình đổi trả "thực chiến"** — MISA eShop làm tốt nhất (cho phép cấu hình số ngày đổi trả, tự ghi chú chéo hóa đơn gốc, đổi trả không cần hóa đơn gốc trên mobile) — nếu EasyPOS chưa có tương đương, đây là gap cụ thể và dễ triển khai.
   - **Quản lý thuộc tính/biến thể + IMEI/Serial** — tính năng nền tảng bắt buộc (KiotViet mô tả rõ nhất), cần xác nhận EasyPOS đã đạt mức tương đương hay chưa, đặc biệt nếu nhắm ngành điện thoại/điện máy trong "Khác".
   - **Báo cáo công nợ/tài chính đi kèm mua hàng** — MISA mạnh nhất nhờ gốc công ty kế toán; đây đúng là lợi thế hệ sinh thái Softdreams cũng có sẵn, nên khai thác triệt để thay vì chỉ làm module công nợ cơ bản.
   
   *(Lưu ý: nghiên cứu web chỉ cho biết đối thủ có gì — chưa xác nhận được EasyPOS hiện tại có/thiếu 2 hạng mục đầu, cần PO/CTO xác nhận trực tiếp trước khi đưa vào roadmap chính thức.)*
2. **F&B** — UV cao (~308-329 nghìn) với độ tin cậy số liệu tốt hơn "Khác" (khảo sát ngành cụ thể, không phải hộ KD nói chung), khớp với các khoản đầu tư kiosk/KDS/CFD/food-app đã có (Chương V) — nhưng đây cũng là ngách bị cạnh tranh gắt nhất (3/6 đối thủ chính đều mạnh, xem Chương II), nên xếp độ ưu tiên thực chất thấp hơn con số UV thuần túy gợi ý.
3. **Dược** (UV ~60.200) và **Khách sạn** (UV ~37.300) — UV cao, đáng chú ý vì tỷ lệ thâm nhập hiện tại còn rất thấp: Dược mới chiếm ~2,8% thị trường, Khách sạn mới ~1,8%. Khách sạn đã có lý do bổ sung cụ thể từ PO/CTO (đầu tư OTA giúp vượt trội đối thủ — Chương V, Nhóm C); Dược cần thêm nghiên cứu đối thủ/tính năng đặc thù (chưa làm) trước khi đầu tư.
4. **Karaoke** (UV ~12.700) — UV nhỏ hơn về số tuyệt đối nhưng có **số liệu đáng tin cậy nhất** (Bộ VHTTDL) và tỷ lệ thâm nhập rất thấp (138/12.874 ≈ 1,1%) — rủi ro đặt cược thấp vì ít nhất biết chắc quy mô thị trường, và không bị kẹt trong cuộc chiến giá của phân khúc "Khác".
5. **Xăng dầu** (UV ~16.300) và **Vàng bạc** (UV ~9.600) — UV đáng kể nhưng đều là ngành đặc thù pháp lý/kỹ thuật (kết nối cây xăng-thuế, cân vàng-giá biến động) chưa có nghiên cứu tính năng cần thiết — UV cao không tự động nghĩa là dễ khai thác, cần nghiên cứu thêm độ phức tạp triển khai trước khi xếp ưu tiên so với Dược/Khách sạn. **Cập nhật 17/11/2026:** hongbt đã chỉ đạo hạ ưu tiên Xăng dầu cụ thể (cùng Hồ bơi ở mục dưới) vì "thị phần không cao" — xếp xuống dưới Karaoke/Dược/Khách sạn trong thứ tự thực thi, dù vẫn giữ trong danh sách theo dõi UV.
6. **Hồ bơi** (trong mục Vé, UV không tính được) — cùng bị hongbt hạ ưu tiên (17/11/2026) vì thị phần/dung lượng không cao, dù về mặt cạnh tranh vẫn là khoảng trống thật (chưa ông lớn POS nào làm, Chương II mục 2.9). Giữ nguyên trạng thái "cần nghiên cứu thêm" chứ không đưa vào roadmap chính thức lúc này (xem Chương V mục 5.4).

**Không tính được UV đáng tin cậy** (không nên dùng để quyết định ưu tiên cho đến khi có số liệu tốt hơn): **Vé** (đơn vị đo lẫn lộn — đếm sân/hồ bơi chứ không đếm doanh nghiệp), **Dịch vụ vận chuyển** (định nghĩa quá khác nhau giữa các nguồn, chênh nhau 20 lần), **Bida** (không có số liệu quốc gia). Muốn quyết định dứt khoát cho 3 ngành này cần nghiên cứu sâu hơn để tìm một nguồn thống nhất, chứ không nên suy diễn từ số liệu hiện có.

**Lưu ý chung:** UV là chỉ báo quy mô cơ hội, không phải chỉ báo *dễ khai thác*. Một ngành UV cao nhưng rào cản pháp lý/kỹ thuật cao (Xăng dầu, Vàng bạc, Dược) hoặc mật độ cạnh tranh cao (F&B, "Khác") có thể tốn nhiều nguồn lực hơn để chuyển hóa UV thành khách hàng thật so với một ngành UV thấp hơn nhưng rào cản/cạnh tranh thấp (Karaoke).

---

## Chương IV. So sánh năng lực theo từng mảng nghiệp vụ với đối thủ

### 4.1 Quản lý chuỗi / đa chi nhánh

*(Nguồn đầy đủ: [`docs/quan-ly-chuoi-chi-nhanh/research`](../quan-ly-chuoi-chi-nhanh/research/competitive-quan-ly-chuoi-chi-nhanh/research.md), nghiên cứu 12/11/2026, ~16 lượt tìm kiếm)*

| Đối thủ | Đa chi nhánh | Điều chuyển hàng/kho | Phân quyền theo chi nhánh | Báo cáo tổng hợp đa chi nhánh | Đồng bộ giá/KM theo chi nhánh | Franchise riêng biệt | Điểm nổi bật |
|---|---|---|---|---|---|---|---|
| **KiotViet** | ✅ Nhiều chi nhánh + đa kho, quản lý tập trung 1 tài khoản | ✅ "Phiếu chuyển hàng" giữa kho/chi nhánh, tự cập nhật tồn 2 đầu; có cả "Phiếu xuất kho kiêm vận chuyển nội bộ" cho đơn vị hạch toán phụ thuộc | ✅ 1 user gán nhiều chi nhánh, mỗi chi nhánh 1 vai trò, tùy biến được | ⚠️ Có báo cáo theo chi nhánh (marketing) nhưng chưa thấy help-center mô tả dashboard so sánh | ❓ Không tìm thấy bằng chứng cụ thể | ❌ Không tìm thấy | Chứng từ "xuất kho kiêm vận chuyển nội bộ" khá đặc thù kế toán VN |
| **Sapo (Omni/OmniAI)** | ✅ Gói "Omni" riêng cho multi-store | ✅ Quy trình chuẩn nhất: tạo phiếu (chọn CN gửi/nhận) → Nháp → Duyệt → CN nhận "Nhận hàng vào kho" → tồn 2 bên tự cập nhật | ✅ "Phân quyền chi tiết" theo chi nhánh | ⚠️ Marketing nói quản lý tập trung theo chi nhánh, chưa thấy dashboard so sánh cụ thể | ✅ Mạnh nhất: bảng giá riêng theo chi nhánh, KM giới hạn theo (nhóm) chi nhánh hoặc áp tất cả | ❌ Không tìm thấy | Đồng bộ tồn kho với sàn TMĐT + chi nhánh vật lý cùng lúc |
| **Nhanh.vn** | ✅ Module "Chi nhánh" riêng, định vị "1 cửa hàng → nhiều chuỗi" | ❓ Manual chính thức không nêu quy trình điều chuyển/duyệt | ❓ Không tìm thấy bằng chứng | ❓ Không tìm thấy bằng chứng | ❓ Có cấu hình giá theo chi nhánh nhưng chưa rõ chi tiết KM | ❌ Không tìm thấy | "Đối soát COD liên chi nhánh" tự động |
| **Haravan** | ✅ Tự nhận "không giới hạn số cửa hàng" | ❌ Help-center KHÔNG đề cập điều chuyển hàng/kho | ❌ Không đề cập phân quyền theo chi nhánh | ❌ Không tìm thấy từ nguồn chính thức | ❓ Không rõ ràng | ❌ Không tìm thấy | Bộ lọc NCC theo chi nhánh |
| **POS365** | ⚠️ Tự mô tả "cho chuỗi bán lẻ/siêu thị mini/F&B", nguồn chủ yếu blog/landing | ⚠️ Có "phiếu chuyển hàng" khi thiếu hàng | ⚠️ Nói có phân quyền/điều phối NV, không có chi tiết | ⚠️ Nói có báo cáo doanh thu/tồn theo CN, chỉ từ landing page | ❓ Không tìm thấy bằng chứng | ❌ Không tìm thấy | Định vị giá rẻ cho chuỗi mới mở rộng |
| **MISA eShop** | ✅ Tính năng "Chuỗi cửa hàng" riêng, cần nâng gói mới bật | ✅ Help-center xác nhận: quản lý nhiều kho-cửa hàng-chi nhánh 1 hệ thống, điều chuyển giữa các địa điểm | ✅ Khá chi tiết: role admin có quyền toàn chuỗi; NV khác mặc định chỉ thấy cửa hàng gốc | ✅ "Đầy đủ báo cáo tổng quan toàn hệ thống" + chi tiết từng chi nhánh | ✅ Khá rõ: danh mục KH/NCC dùng chung toàn chuỗi hoặc riêng từng cửa hàng | ❌ Không tìm thấy | Cơ chế "kế thừa dữ liệu" khi thêm chi nhánh mới |
| **MISA CukCuk (F&B)** | ✅ Định vị rõ cho chuỗi F&B, case study khách hàng vận hành 8 chi nhánh | ❓ Không tìm thấy bằng chứng cụ thể về điều chuyển NVL | ⚠️ Nói có phân quyền kiểm soát hoạt động các CN | ✅ "Tra dữ liệu tổng và từng chi nhánh trên 1 màn hình" | ❓ Không tìm thấy bằng chứng cụ thể | ❌ Không tìm thấy | Tập trung nguyên vật liệu (NVL) theo đặc thù F&B |

**Nhận định nổi bật:**
- Không đối thủ nào có bằng chứng rõ ràng về mô hình nhượng quyền (franchise) tách biệt — phân quyền "chủ nhượng quyền" khác "chủ chuỗi". Có thể là khoảng trống thị trường thực sự, hoặc chỉ chưa được công khai tài liệu hóa.
- Sapo có quy trình điều chuyển hàng rõ ràng và chuẩn nhất (Nháp → Duyệt → Nhận hàng), và là đối thủ duy nhất có bằng chứng chính chủ về đồng bộ khuyến mãi/giá có kiểm soát theo từng chi nhánh hoặc nhóm chi nhánh.
- MISA eShop tài liệu hóa kỹ nhất cơ chế "kế thừa dữ liệu chuỗi" — đáng tham khảo kỹ nếu EasyPOS muốn làm tính năng tương tự.
- Haravan có bằng chứng yếu nhất trong nhóm — help-doc chính thức chỉ nói mã đơn hàng và bộ lọc NCC theo chi nhánh.
- POS365 và Nhanh.vn chủ yếu chỉ có bằng chứng từ marketing/blog, thiếu tài liệu kỹ thuật/help-center công khai chi tiết.

**So với thực trạng EasyPOS:** Theo đánh giá nội bộ (báo cáo cạnh tranh 2025), EasyPOS "mới chỉ dừng ở tạo chi nhánh" — chưa điều chuyển được kho qua chi nhánh khác. Đây là điểm EasyPOS đang thua ít nhất 3/7 đối thủ đã xác nhận rõ (KiotViet, Sapo, MISA eShop) có quy trình điều chuyển kho hoàn chỉnh. Khoảng trống rõ nhất cần ưu tiên: (1) quy trình điều chuyển hàng/kho (tham khảo mô hình Nháp→Duyệt→Nhận hàng của Sapo), (2) phân quyền theo chi nhánh rõ ràng (tham khảo KiotViet/MISA eShop), (3) báo cáo tổng hợp + so sánh đa chi nhánh trên 1 dashboard (tham khảo MISA eShop/CukCuk), (4) cơ chế giá/khuyến mãi theo chi nhánh hoặc nhóm chi nhánh (tham khảo Sapo).

### 4.2 CRM & ERP

*(Nguồn đầy đủ: [`docs/crm-erp/research`](../crm-erp/research/competitive-crm-erp/research.md), nghiên cứu 12/11/2026, ~19 lượt tìm kiếm. HRM không nằm trong phạm vi, đã có SRS riêng.)*

| Tiêu chí | KiotViet | Sapo | Nhanh.vn | Haravan | POS365 | MISA (eShop/AMIS) |
|---|---|---|---|---|---|---|
| **Module CRM riêng** | ✅ Quản lý KH + lịch sử giao dịch, phân loại theo điểm | ✅ Sapo Loyalty/CRM tích hợp trên Sapo OmniAI | ✅ Module "Khách hàng", tự cập nhật từ hóa đơn | ✅ Bộ CRM Marketing quản lý dữ liệu KH đa kênh | ✅ Lưu trữ tập trung TT khách hàng + lịch sử, phân hạng | ✅ MISA eShop + AMIS CRM (CRM+DMS) |
| **Loyalty/tích điểm** | ✅ Tích điểm theo hóa đơn/SP, tự nâng hạng, voucher | ✅ Sapo Loyalty: hạng thẻ xét lại theo đơn, tích/đổi điểm | ✅ 3 kiểu tích điểm, cấp độ tự đổi | ✅ Haravan Loyalty: tích điểm, đổi thưởng, hạng + quyền lợi riêng | ✅ Tích điểm tự động tại quầy, thẻ TV, QR | ✅ Thẻ thành viên, tích điểm, tự nâng hạng (qua app 5Shop) |
| **Marketing automation** | ✅ Tự động SMS/Zalo nhắc hẹn, chúc mừng sinh nhật | ✅ Sapo Hub: SMS/Zalo OA/Messenger tự động theo phân khúc | ✅ Email/SMS/Zalo OA (ZNS/ZBS) tự động, đa kênh | ⚠️ Được nhắc tới nhưng chi tiết kênh chưa rõ | ⚠️ Chỉ đề cập chung chung, không có trang chính thức | ✅ AMIS aiMarketing, nhưng tách riêng khỏi CRM/POS |
| **Tích hợp ERP/kế toán** | ⚠️ Kết nối MISA AMIS/ASP qua API, hoặc qua bên thứ 3 (HexaSync) | ✅/⚠️ Có app "Sapo Accounting" riêng; với MISA chỉ ở mức HĐĐT | ⚠️ Qua bên thứ 3 (HexaSync) | ✅ Open API + Haravan Enterprise kết nối SAP/Oracle/MS Dynamics/Salesforce/Bravo | ⚠️ Chỉ thấy tích hợp HĐĐT MISA meInvoice | ✅ Native — AMIS Kế toán/AMIS CRM/eShop cùng hệ sinh thái |
| **Độ sâu đồng bộ hệ sinh thái** | ⚠️ Cần thiết lập thủ công ban đầu | ✅ Trong hệ sinh thái Sapo Omni, đồng bộ tự động | ⚠️ Vẫn cần kiểm tra thủ công khi lệch | ⚠️ Webhook real-time (theo bên thứ 3 tích hợp) | ❓ Không rõ mức tự động hóa | ✅ Đồng bộ 2 chiều tự động giữa AMIS CRM/eShop ⇄ AMIS Kế toán |
| **Báo cáo RFM/CLV** | ✅ Module "Phân tích" tự phân loại KH theo RFM | ❓ Không tìm thấy bằng chứng cụ thể | ❌ Không tìm thấy | ✅ Báo cáo khách hàng theo phân khúc RFM chính thức | ❌ Không tìm thấy | ✅ Có bài hướng dẫn RFM; AMIS CRM có 50+ báo cáo đa chiều |

**Nhận định nổi bật:**
- MISA mạnh nhất về chiều sâu ERP: CRM và kế toán cùng một hệ sinh thái nên tích hợp "native" thật sự — khác hẳn đối thủ phải nối qua API/bên thứ ba.
- Haravan mạnh nhất về mở rộng ERP ngoài hệ sinh thái riêng: Open API + Haravan Enterprise công bố khả năng nối SAP/Oracle/MS Dynamics/Salesforce.
- KiotViet và Sapo đều có loyalty + marketing automation khá đầy đủ, nhưng tích hợp kế toán không sâu bằng MISA/Haravan.
- POS365 yếu nhất về CRM nâng cao và ERP.
- Khoảng trống chung toàn ngành: hầu hết POS thuần Việt (trừ MISA và một phần Haravan) chưa công bố rõ năng lực phân tích dự đoán (predictive CLV, churn prediction...).

**So với thực trạng EasyPOS:** CRM/ERP/HRM EasyPOS "chưa có" — gap rõ ràng nhất trong các mảng nghiệp vụ được khảo sát (HRM đã có SRS riêng). Tất cả 6/6 đối thủ đã có ít nhất module CRM + loyalty cơ bản — gần như tiêu chuẩn tối thiểu của thị trường. Ưu tiên tham khảo: (1) module CRM cơ bản + loyalty (bắt buộc, 6/6 đối thủ đã có), (2) marketing automation tận dụng hệ sinh thái Softdreams đã có HĐĐT + Zalo OA, (3) tích hợp kế toán "native" như MISA (lợi thế cấu trúc có sẵn — xem Chương II mục 2.9), (4) báo cáo RFM/CLV (chỉ 3/6 đối thủ có, cơ hội khác biệt hóa).

### 4.3 MXH: Facebook & Instagram

*(Nguồn đầy đủ: [`docs/mxh-facebook-instagram/research`](../mxh-facebook-instagram/research/competitive-mxh-facebook-instagram/research.md), nghiên cứu 12/11/2026, ~16 lượt tìm kiếm. Zalo OA xem mục 4.4 riêng.)*

| Đối thủ | Kết nối Fanpage → đơn từ comment/Messenger | Inbox hợp nhất FB Messenger + IG Direct | Livestream (chốt đơn tự động + kịch bản) | Đồng bộ catalog lên FB Shop/IG Shopping | AI chatbot/trợ lý ảo | Theo dõi Facebook Ads |
|---|---|---|---|---|---|---|
| **KiotViet** | ✅ Kết nối nhiều fanpage, hợp nhất 1 màn hình | ✅ Có trang riêng kết nối Instagram | ✅ "Tự động in bình luận Livestream giúp chốt đơn" | ✅ Facebook Catalog (Messenger Catalog), chưa rõ IG Shopping | ⚠️ Chỉ qua bên thứ 3 (Fchat, ChatPilot) | ❌ Không tìm thấy bằng chứng |
| **Sapo** | ✅ Kết nối Fanpage, đơn livestream tự gắn tag | ✅ Chat OmniAI nối cả Facebook lẫn Instagram | ✅ Mạnh nhất: có trang "Tạo kịch bản livestream" | ✅ "Kết nối Facebook Shopping"; IG chỉ cho Chat OmniAI | ✅ "Chatbot AI" tích hợp Instagram/Zalo OA | ❓ Chưa tìm kiếm riêng |
| **Nhanh.vn (Vpage)** | ✅ Vpage — kết nối fanpage, gộp nhiều fanpage | ✅ Kết nối cả FB và IG vào Vpage | ✅ Mạnh: chốt đơn theo cú pháp comment, OBS/PRISM | ❓ Không tìm thấy bằng chứng cụ thể | ✅ "Chatbot Messenger" native | ❌ Không tìm thấy |
| **Haravan** | ✅ Harasocial — Inbox tổng hợp | ✅ Mạnh nhất: 1/30 đối tác đầu tiên của Meta cho IG Direct | ✅ 3 chế độ xử lý, tự tạo giỏ hàng từ comment | ❓ Yêu cầu IG Business >10k follower, chưa rõ đồng bộ catalog | ✅ "Harasocial tích hợp AI thông minh" | ✅ Mạnh nhất: Conversion API (CAPI), báo cáo chi tiết |
| **POS365** | ⚠️/❌ Không tìm thấy trang hướng dẫn chính thức | ❌ Không tìm thấy bằng chứng | ❌ Không tìm thấy tính năng sản phẩm | ❌ Không tìm thấy bằng chứng | ❌ Không tìm thấy bằng chứng | ❌ Không tìm thấy bằng chứng |
| **MISA eShop** | ✅ Module OCM → "Connect Facebook" | ✅ Kết nối Facebook + Instagram | ✅ "Quét bình luận, chốt đơn livestream" | ❓ Chỉ tuyên bố chung, chưa cụ thể | ✅ "AI phản hồi thông minh, cá nhân hóa" | ❌ Không tìm thấy bằng chứng |

**Nhận định nổi bật:** Haravan mạnh nhất ở 2 mảng (hợp nhất inbox FB+IG, theo dõi hiệu quả Facebook Ads). Sapo mạnh nhất về "kịch bản livestream". POS365 yếu nhất/thiếu bằng chứng nhất. Đồng bộ catalog lên Instagram Shopping là lỗ hổng chung toàn ngành. AI chatbot trên FB/IG: 4/6 đối thủ có native, KiotViet chỉ qua bên thứ 3.

**So với thực trạng EasyPOS:** EasyPOS hiện "chưa có" kết nối MXH (Facebook/Zalo/Instagram) trong khi TMĐT (Shopee/Lazada/TikTok) đã đáp ứng tốt — gap rõ nhất trong các mảng nghiệp vụ. 5/6 đối thủ (trừ POS365) đã có ít nhất kết nối Fanpage cơ bản. Ưu tiên tham khảo: (1) kết nối Fanpage + inbox hợp nhất (tối thiểu để bắt kịp — 5/6 đối thủ đã có), (2) chốt đơn tự động từ bình luận livestream, (3) AI chatbot trả lời tự động (4/6 đối thủ đã có native, gần như kỳ vọng tối thiểu), (4) theo dõi Facebook Ads (chỉ Haravan làm rõ — cơ hội khác biệt), (5) đồng bộ catalog Instagram Shopping (lỗ hổng chung — cơ hội khác biệt hóa).

### 4.4 MXH: Zalo OA

*(Nguồn đầy đủ: [`docs/zalo-oa/research`](../zalo-oa/research/competitive-tich-hop-zalo-oa/research.md), nghiên cứu 05/11/2026 — chạy ở mức "standard/subagents=high", kỹ hơn các nghiên cứu khác.)*

| Tính năng | KiotViet | Sapo | Nhanh.vn | Haravan | POS365 | MISA eShop |
|---|---|---|---|---|---|---|
| ZNS tự động (xác nhận đơn/thanh toán/trả hàng) | ✅ Native | ⚠️ Qua app eSMS (marketplace) | ✅ Native, chỉ loại "thông báo" | ✅ Native + OA dùng chung | ❓ Chỉ nhắc trong blog | ⚠️ Nhắc trên blog marketing |
| Chat/CSKH 2 chiều qua OA | ✅ "Tin nhắn Zalo OA" | ✅ Chat OmniAI | ❓ Có thể qua Vpage, chưa rõ | ✅ Harasocial | ❌ Không tìm thấy | ✅ OCM — tạo đơn ngay trong khung chat |
| Chatbot tự động trả lời | ❌ Không tìm thấy | ✅ "Chatbot AI bám đuổi khách hàng" | ⚠️ Có ở Vpage, chưa rõ core | ❌ Không xác nhận | ❌ Không tìm thấy | ❌ Không tìm thấy |
| Đồng bộ đơn hàng/sản phẩm | ⚠️ Một chiều | ⚠️ Một chiều | ⚠️ Chỉ qua bên thứ 3 (Abaha) | ⚠️ Chỉ qua bên thứ 3 (Abaha) | ❌ Không xác nhận | ✅ Hai chiều, tự động mỗi 15 phút |
| Broadcast/remarketing | ⚠️ Gửi thủ công | ✅ Sapo Hub (qua eSMS) | ❌ Không xác nhận | ✅ Chiến dịch Broadcast ZNS | ❌ Không xác nhận | ⚠️ Nhắc trên blog |
| Zalo Mini App | ✅ Native (F&B gọi món + chấm công) | ⚠️ Chỉ qua đối tác (Abaha) | ⚠️ Chỉ qua đối tác | ⚠️ Chỉ qua đối tác | ❌ Không tìm thấy | ❌ Không tìm thấy |
| Tích điểm qua Zalo | ✅ Xem điểm qua OA/Mini App | ✅ Hiện hạng/điểm trên menu OA | ⚠️ Chỉ là trigger gửi ZNS | ❌ Không xác nhận | ❌ Không tìm thấy | ⚠️ Chỉ nhắc trong tin mẫu |
| Quản lý follower OA | ❌ Không xác nhận | ❌ Không xác nhận riêng | ❌ Không xác nhận | ❌ Không xác nhận | ❌ Không tìm thấy | ❌ Không xác nhận |

**Nhận định:** KiotViet và MISA eShop tích hợp "sâu" nhất kỹ thuật (Mini App native / đồng bộ 2 chiều tự động). Sapo mạnh nhất remarketing/chatbot nhưng ZNS phụ thuộc app thứ 3. Haravan khác biệt: cho phép gửi ZNS qua OA dùng chung — merchant nhỏ không cần tự đăng ký OA riêng. Không bên nào có quản lý/gắn nhãn follower OA rõ ràng.

**Lộ trình đề xuất cho EasyPOS (4 phase, theo rủi ro kho/tồn tăng dần):**
- **Phase 0** — Nền tảng kết nối: màn hình đăng ký/liên kết OA, nhận webhook follow/tin nhắn (rủi ro kho/tồn: không có).
- **Phase 1** — Thông báo giao dịch 1 chiều: 1a bản miễn phí (tin tư vấn OA cho khách đã follow + tương tác 48h), 1b nâng cấp ZNS khi cần gửi ngoài cửa sổ 48h (rủi ro kho/tồn: bằng 0).
- **Phase 2** — CSKH & giữ chân khách hàng: đồng bộ follower vào bảng khách hàng có sẵn, broadcast remarketing, hiện điểm tích lũy (rủi ro: thấp).
- **Phase 3** — Bán hàng qua kênh Zalo (rủi ro cao nhất): coi Zalo là kênh bán hàng dùng chung engine đồng bộ tồn kho đa kênh, validate tồn kho thời điểm đặt, chống trùng đơn, log đối soát, rollout thí điểm trước khi mở rộng.
- **Phase 4** — Mở rộng nâng cao (không bắt buộc): chatbot tự động theo kịch bản, đồng bộ lead Zalo Ads, tin nhắn ZBS Template.

### 4.5 Quản lý sân tập thể thao / hồ bơi

*(Nguồn đầy đủ: [`docs/quan-ly-san-tap-ve-boi/research`](../quan-ly-san-tap-ve-boi/research/competitive-quan-ly-san-tap-ve-boi/research.md), nghiên cứu 12/11/2026 — phân khúc mới, chưa từng đánh giá trong báo cáo 2025.)*

**Sân thể thao (pickleball/cầu lông/tennis/bóng đá):** cả 3 đối thủ POS lớn (KiotViet, Sapo, MISA CukCuk) **đều đã có** tính năng đặt sân theo khung giờ cơ bản — không phải khoảng trống với nhóm POS lớn. Nhưng còn có nhiều đối thủ chuyên biệt (vertical) đã làm sâu hơn: Sporta (đa sân/đa chi nhánh, quản lý công nợ), DigiSport (tự nhận #1 VN cho pickleball, website con riêng/sân, đặt cọc QR tự động, "miễn phí trọn đời"), Play Space, Alobo, vPickleball, D-Joy. Thị trường tăng rất nóng (260 → 4.180 sân trong hơn 1 năm, WTT Insight) nhưng có rủi ro bong bóng (nguồn cung tăng nhanh, giá giờ cao điểm chưa giảm).

**Hồ bơi/vé bơi:** khoảng trống thật — không tìm thấy KiotViet, Sapo, hay MISA có module hồ bơi riêng. Toàn bộ mảng do phần mềm chuyên biệt đảm nhiệm: GymMaster (3.000+ khách hàng), TimePool/Timesoft (kiểm soát ra vào vân tay/thẻ từ/FaceID), ZinFit, AZZA Pool, VHB Việt Nam, KZtek, Satatech — nhiều bên gắn liền phần cứng kiểm soát ra vào chứ không thuần phần mềm. Thiếu hoàn toàn số liệu định cỡ thị trường hồ bơi tại Việt Nam.

**Khuyến nghị:** tách rõ 2 mảng vì mức độ cạnh tranh khác hẳn nhau — sân thể thao cần vượt qua mức "đặt lịch cơ bản" để cạnh tranh với Sporta/DigiSport (đã chuyên sâu hơn); hồ bơi có khoảng trống thật với nhóm POS lớn nhưng cần khảo sát thêm nhu cầu thực tế trước khi đầu tư nghiêm túc.

---

## Chương V. Kế hoạch tích hợp 2027 theo nhóm ưu tiên (A/B/C/D)

### 5.1 Hiện trạng tích hợp (cập nhật theo trao đổi PO-CTO 12/11/2026)

| Mảng | Hiện trạng | Ghi chú |
|---|---|---|
| Food app | ⚠️ Một phần | ShopeeFood đã có; còn thiếu Be (đang bị giục), Grab, Green |
| MXH | ⚠️ Một phần | Đang làm Zalo; Facebook, Instagram chưa làm |
| Đơn vị vận chuyển | ⚠️ Thiếu 1 đối tác | Đã có 8 ĐVVC, còn thiếu Green |
| HRM (chấm công, tính lương cơ bản) | 🔶 Đang làm | Đang làm kết nối tài khoản + đồng bộ danh sách nhân viên. Nhu cầu thực tế cao kể cả quán vừa-nhỏ (case Ốc 29) |
| Cổng thanh toán điện tử | ✅ Ổn | Đã có MoMo; chuyển khoản (kênh phổ biến nhất ở VN) đáp ứng tốt |
| Tích hợp OTA khách sạn | ❌ Chưa làm | Traveloka, Trip.com — đánh giá lại: đầu tư vào đây có thể vượt trội hơn đối thủ và thu hút thêm khách hàng loại hình khách sạn |
| Thiết bị chuyên dụng | ⚠️ Một phần | Đã có 1 loại cân điện tử; còn thiếu loại cân khác, màn hình phụ cho khách (CFD), màn hình bếp (KDS) — đã có 1 case khách hàng miền Trung cần cân điện tử |
| Open API | ❌ Chưa làm | |
| Self-service kiosk | ❌ Chưa làm | Máy tự phục vụ kiểu McDonald's/KFC — đối thủ POS trong nước chưa ai làm |
| Trợ lý Agentic AI | ❌ Chưa làm / ý tưởng | Hiểu ý định bằng giọng nói và tự thực thi trên POS (không chỉ chuyển giọng nói → text) — xem Chương VI |
| Quản lý sân tập thể thao / vé bơi | ❌ Chưa làm / phân khúc mới | Pickleball/cầu lông/tennis/bóng đá + hồ bơi — xem Chương IV mục 4.5 |

### 5.2 Nhóm A — Bắt kịp thị trường (rủi ro mất khách nếu không làm)

Đây là các mảng mà phần lớn đối thủ (KiotViet, Sapo, Misa, Haravan...) đã đáp ứng từ lâu (chi tiết đầy đủ ở Chương IV):

1. **MXH: Facebook + Instagram** — 5/6 đối thủ khảo sát đã có kết nối Fanpage, livestream chốt đơn, AI chatbot. Haravan mạnh nhất (đối tác sớm của Meta cho Instagram Direct + theo dõi Facebook Ads).
2. **MXH: Zalo OA** — đang triển khai, đã có lộ trình phase riêng (Phase 0-4, Chương IV mục 4.4), ưu tiên theo rủi ro tăng dần.
3. **Food app: Be, Grab, Green** — ShopeeFood đã có; đối thủ như KiotViet F&B, Sapo, Misa CukCuk đều đã kết nối thêm GrabFood/Xanh SM nên vẫn còn khoảng cách ở Be/Grab/Green.
4. **ĐVVC: bổ sung Green** — hoàn thiện nốt phần còn thiếu trong danh sách ĐVVC.
5. **HRM: chấm công tính lương cơ bản, tích hợp làm 1 tính năng trong POS** — đang làm phần nền (kết nối tài khoản + đồng bộ danh sách nhân viên); mục tiêu cuối là đưa thẳng lên POS để khách dùng 1 chỗ thay vì bán tách rời (theo thống nhất giữa PO và CTO). PO có lưu ý việc này sẽ ảnh hưởng tới chính sách giá gói hiện tại, nhưng CTO phản hồi "cứ bình tĩnh" — ý là chưa cần vội nghĩ đến chính sách giá ở giai đoạn này, để sau khi tính năng rõ hình hài hơn mới cần bàn tới.

### 5.2b Nhóm A2 — Bán lẻ đa ngành/"Khác" (ưu tiên mới theo chỉ đạo hongbt, 17/11/2026)

*(Nguồn đầy đủ: [`docs/ban-le/research/competitive-tinh-nang-ban-le`](../ban-le/research/competitive-tinh-nang-ban-le/research.md), 17/11/2026 — xem phân tích đầy đủ ở Chương III mục 3.2.1/3.4.)*

Theo chỉ đạo "xăng với hồ bơi thị phần ko cao, phần khác ấy, bán lẻ ấy, tìm chức năng nào cho bán lẻ" — 4 hạng mục cụ thể cho phân khúc "Khác" (bán lẻ đa ngành: thời trang/tạp hóa/siêu thị mini), xếp theo độ actionable:

1. **AI dự báo tồn kho + gợi ý nhập hàng** — độ ưu tiên cao nhất: đối thủ hàng đầu (KiotViet) mới chỉ có bản ngoại suy tuyến tính đơn giản từ tốc độ bán ("Dự kiến Tồn kho"), Sapo/MISA chưa làm sâu mảng này — cơ hội vượt mặt bằng dự báo thực sự theo mùa vụ/xu hướng.
2. **Quy trình đổi trả hàng "thực chiến"** — tham khảo trực tiếp MISA eShop: cấu hình số ngày đổi trả, tự ghi chú chéo hóa đơn gốc, hỗ trợ đổi trả không cần hóa đơn gốc trên mobile.
3. **Quản lý thuộc tính/biến thể (màu/size) + định danh theo IMEI/Serial** — xác nhận EasyPOS đã đạt mức tương đương KiotViet hay chưa; đây là tính năng nền tảng bắt buộc, không phải điểm khác biệt.
4. **Báo cáo công nợ phải trả/phải thu gắn với mua hàng** — khai thác lợi thế gốc kế toán của Softdreams (giống mô hình MISA), sâu hơn module công nợ cơ bản.

> **Cần làm tiếp:** mục 1 và 2 cần PO/CTO xác nhận EasyPOS hiện có/thiếu trước khi đưa vào lịch phát hành cụ thể — nghiên cứu web chỉ biết đối thủ có gì, không tự biết được tình trạng nội bộ EasyPOS.

### 5.3 Nhóm B — Mở rộng nền tảng (không gấp bằng Nhóm A, nhưng cần cho tăng trưởng dài hạn)

6. **Open API** — mở khả năng cho đối tác/khách hàng tự tích hợp, giảm phụ thuộc vào việc EasyPOS phải làm từng kết nối riêng lẻ. Theo Chương IV mục 4.2, Haravan dùng chính Open API để mở rộng kết nối ERP ngoài (SAP, Oracle...) — đây là mô hình tham khảo.
7. **Thiết bị chuyên dụng** (cân điện tử, CFD, KDS) — đã có 1 loại cân điện tử; cần thêm loại cân khác + CFD + KDS. Đã có nhu cầu thực tế xác nhận (khách hàng miền Trung), nên đưa vào kế hoạch năm sau thay vì để ngỏ thêm.

### 5.4 Nhóm C — Khác biệt hóa (chưa đối thủ nào có/làm tốt, nhưng rủi ro/độ khó cao hơn)

Chưa xếp hạng ưu tiên giữa các mục này — để ngang hàng, so sánh theo tiềm năng và thách thức:

| Hạng mục | Tiềm năng | Khó khăn / thách thức |
|---|---|---|
| **Self-service kiosk** (máy tự phục vụ kiểu McDonald's/KFC) | Điểm khác biệt thực sự — chưa thấy đối thủ POS nội địa nào triển khai; phù hợp chuỗi F&B lớn | Cần làm rõ phân khúc khách hàng mục tiêu; cần quyết định tự làm phần cứng riêng hay tích hợp với thiết bị kiosk có sẵn trên thị trường; chưa có nghiên cứu thị trường/đối thủ quốc tế |
| **Tích hợp OTA khách sạn** (Traveloka, Trip.com) | Đầu tư nghiêm túc có thể giúp EasyPOS vượt trội hơn đối thủ ở phân khúc khách sạn, thu hút thêm khách hàng loại hình này — xem phân tích chi tiết Chương II mục 2.9/2.10 | Hiện lượng khách hàng loại hình khách sạn của EasyPOS còn nhỏ — cần xác định rõ đầu tư trước hay chờ nhu cầu tăng; chưa có đánh giá mức độ đầu tư cần thiết |
| **Trợ lý Agentic AI** | Nếu làm tốt lúc cao điểm — một câu nói thay được ~10 thao tác bấm tay; xu hướng công nghệ mới, làm trước sẽ dẫn đầu | Bài toán khó (xem Chương VI đầy đủ): chưa rõ nói có thực sự tiện hơn bấm ở cao điểm; ngay Siri của Apple cũng "không khôn lắm"; chưa rõ ai trả chi phí vận hành |
| **Quản lý sân thể thao** (pickleball/cầu lông/tennis/bóng đá) | Thị trường tăng rất nóng (260 → 4.180 sân, WTT Insight) | KiotViet/Sapo/Misa đều đã có — không phải khoảng trống với 3 ông lớn; còn vướng nhiều đối thủ chuyên biệt (Sporta, DigiSport "miễn phí trọn đời") — xem Chương IV mục 4.5 |
| **Quản lý vé bơi / hồ bơi** ⚠️ *hạ ưu tiên (hongbt, 17/11/2026 — thị phần không cao)* | Khoảng trống thật: KiotViet/Sapo/Misa đều không có module hồ bơi | Thiếu hoàn toàn số liệu định cỡ thị trường; nhiều đối thủ chuyên biệt gắn liền phần cứng kiểm soát ra vào — xem Chương IV mục 4.5. Giữ ở trạng thái "cần nghiên cứu thêm", chưa đưa vào lịch chính thức. |

### 5.5 Nhóm D — Ý tưởng mới từ nghiên cứu mở rộng (13/11/2026)

*(Nguồn đầy đủ: [tài chính nhúng](../tinh-nang-tiem-nang/research/market-tai-chinh-nhung/research.md), [AI/computer vision](../tinh-nang-tiem-nang/research/market-ai-computer-vision/research.md), [xu hướng toàn cầu](../tinh-nang-tiem-nang/research/market-xu-huong-global/research.md).)*

Quét 3 hướng chưa từng xét tới: tài chính nhúng, AI/computer vision, xu hướng POS toàn cầu chưa có ở VN. Đây là ý tưởng sơ bộ, **độ tin cậy thấp hơn Nhóm A/B/C** vì chỉ mới quét nhanh 1 vòng, nhiều số liệu đến từ trang marketing của vendor chưa kiểm chứng độc lập.

**5.5.1 Tài chính nhúng**

- *Vay vốn lưu động dựa trên dữ liệu doanh thu POS* — **đã bão hòa**: KiotViet (VietCredit/MBBank), Sapo (Sapo Money — VPBank/VietCredit), MISA (MISA Lending — VPBank/VietCredit), Haravan (Haravan Finance — Techcombank/K-Bank/Validus), Nhanh.vn (Nhanh.Money — TPBank) đều đã làm. Quốc tế: Shopify Capital, Square Loans, Lightspeed Capital. → Không nên theo đuổi, chỉ là đuổi kịp.
- *BNPL mua hàng nhập kho từ NCC* — **khoảng trống thật**: Sapo chỉ có BNPL cho khách hàng cuối (qua Fundiin), không phải hộ kinh doanh mua/nhập hàng trả chậm. Chưa đối thủ VN nào làm; ở Đông Nam Á (Fairbanc, AwanTunai, GudangAda) cũng chỉ là app fintech riêng, chưa nhúng vào POS nào.
- *Bảo hiểm cho hộ kinh doanh* (cháy nổ, trách nhiệm, tài sản) — chỉ báo dẫn đầu mạnh từ quốc tế: Square Insurance bán trực tiếp trong app <10 phút, Toast tích hợp AP Intego/NEXT Insurance. Chưa ai ở VN làm.
- *Thẻ tín dụng ảo/ví doanh nghiệp riêng* — Shopify Balance, Square debit card đã làm ở quốc tế. Ở VN, ngân hàng (MB Hi BIZ, VPBank/FINAN) đã làm tương tự nhưng ở tầng kế toán, chưa ai làm ở tầng POS.
- *Bảo hiểm bán kèm cho khách hàng cuối tại quầy* — khái niệm có ở VN (Chubb, Prudential, Saladin) nhưng chưa gắn với phần mềm POS cụ thể nào — cần nghiên cứu thêm đối tác insurtech trước khi kết luận.

**5.5.2 AI/computer vision**

- *AI camera chống thất thoát tại quầy* — KiotViet xác nhận **chưa làm** (đã fetch trực tiếp help-center), nhưng công nghệ đã chín: 3-4 vendor VN nhỏ (AIVision, THAPP, MONA) đã bán, cho thấy chi phí phù hợp SME. Số liệu hiệu quả (giảm 45-90% thất thoát) là tuyên bố marketing vendor, chưa kiểm chứng độc lập.
- *AI dự báo số lượng cần nhập hàng* (demand forecasting) — không ai trong KiotViet/Sapo/MISA/Haravan có ở tầng POS/kho (MISA mới làm ở tầng CRM/doanh số) — khoảng trống thật.
- *Computer vision tính tiền không mã vạch toàn cửa hàng* kiểu Amazon Just Walk Out — **rủi ro cao, gần hype hơn thực tế**: ngay Amazon cũng đã rút khỏi siêu thị thường, Grabango đã phá sản 10/2024. Bản "mini kiosk" 1 điểm cân/đóng gói (kiểu VietPOS — Vision AI Kiosk) khả thi hơn nhiều cho SME Việt Nam.
- *Tự động đặt hàng NCC hoàn toàn tự động* (không người duyệt) — rủi ro cao, ngay cả quốc tế cũng chưa làm thật sự machine-to-machine, phần lớn vẫn là "tạo PO tự động để người duyệt".

**5.5.3 Xu hướng POS toàn cầu chưa có ở VN**

- *Tax-refund-at-POS cho khách du lịch* — VN đang đón dòng khách quốc tế lớn; KiotViet mới có đa tiền tệ cơ bản (quy đổi giá/tiền thối), chưa ai làm hoàn thuế VAT ngay tại POS kiểu Planet/Global Blue (đã tích hợp vào Shopify POS tại ~30 nước).
- *Truy xuất nguồn gốc tích hợp sẵn trong POS* — **cơ hội đón đầu quy định rõ ràng nhất**: Việt Nam bắt buộc truy xuất nguồn gốc nông sản xuất/nhập khẩu từ **1/7/2027** (hệ thống traceviet.mae.gov.vn, pilot từ 1/1/2026 với sầu riêng). Chưa POS thương mại nào (KiotViet/Sapo/Nhanh.vn) tích hợp sẵn.
- *B2B wholesale marketplace nhúng trong POS* (giống Faire/Ankorstore — đã tích hợp vào Shopify/Square/Clover/Lightspeed) — VinShop/Telio đã chứng minh nhu cầu đặt hàng sỉ online tại VN nhưng là app riêng, chưa ai nhúng thẳng vào màn hình nhập hàng của POS.
- *Gig-staffing marketplace tích hợp POS* (kiểu Instawork) — thị trường lao động thời vụ VN chưa có nền tảng tương đương, rủi ro xây mà không ai dùng.
- *Subscription/membership bán cho khách hàng cuối qua POS* — tín hiệu global còn yếu (ngay Square cũng thiếu tính năng membership chuyên biệt), VN chưa thấy nhu cầu rõ.

**Khuyến nghị:** 2 ý đáng chú ý nhất là **truy xuất nguồn gốc** (có mốc pháp lý 7/2027 rõ ràng) và **BNPL nhập hàng** (chưa ai làm) — cần nghiên cứu sâu hơn + xác nhận nhu cầu thực tế từ khách hàng trước khi cân nhắc đưa vào roadmap chính thức. **Không khuyến nghị theo đuổi lúc này:** vay vốn lưu động (đã bão hòa), thẻ ảo/ví doanh nghiệp riêng, cashierless toàn cửa hàng (rủi ro cao), tự động đặt hàng NCC không người duyệt, gig-staffing marketplace, subscription cho khách hàng cuối.

---

## Chương VI. Trợ lý Agentic AI — hiện trạng & lộ trình chuẩn bị

### 6.1 Bối cảnh trao đổi PO-CTO (12/11/2026, buổi 2)

CTO đặt câu hỏi cốt lõi: người vận hành sẽ thích *nói* hơn hay *bấm* hơn, và nếu nói thì ở **số lượng ít** (vài thao tác) có thể ổn, nhưng ở **số lượng nhiều/cao điểm (đơn dồn dập)** thì sao? PO cho rằng nếu AI xử lý tốt đúng lúc cao điểm — một câu nói thay được ~10 thao tác bấm tay — thì khách sẽ rất thích, nhưng thừa nhận đây là bài toán khó: ngay cả Siri của Apple (mới cập nhật Agentic AI + vừa nhận tiếng Việt) vẫn "không khôn lắm" với lệnh đơn giản (theo nhận xét, nói quá cho vui, của PO — không phải mốc thời gian thật). CTO cũng nêu vấn đề monetization: "ai trả tiền để dùng kiểu đấy" — cần làm rõ ai chi trả chi phí vận hành AI trước khi đầu tư.

### 6.2 Yêu cầu cụ thể từ CTO

Không đưa thẳng vào roadmap như một hạng mục chắc chắn làm, mà làm bước chuẩn bị trước, gồm 5 phần:

1. **Đặt ngữ cảnh/kịch bản cụ thể** — ví dụ rõ: giờ cao điểm, đơn dồn dập, nhân viên quầy đang bận tay, voice command giúp ích ở điểm nào cụ thể.
2. **Xác định phần hiện tại cần làm gì** để chuẩn bị nền tảng, và "biến cái app đấy thành app gì" — định hình lại sản phẩm đích, không chỉ thêm 1 tính năng nhỏ.
3. **Liệt kê điều kiện xung quanh** cần có để khả thi (môi trường ồn ào ở quán, chất lượng mic, độ trễ xử lý, độ chính xác nhận diện tiếng Việt theo giọng vùng miền...).
4. **Đề xuất yêu cầu thử nghiệm (pilot)** cụ thể sau khi đặt xong ngữ cảnh — không làm đại trà ngay.
5. **Tính toán chi phí người dùng (khách hàng EasyPOS) phải bỏ ra** khi dùng tính năng này — gắn với câu hỏi monetization CTO nêu ở trên.

### 6.3 Phần hiện tại đang ở đâu — Voice Order v3

Theo tài liệu [Voice Order v3](https://confluence-sds.softdreams.vn:8090/spaces/EP/pages/60556170) (đã phát triển & kiểm thử, chờ triển khai — EPB-24170, cập nhật 23/10/2026), phạm vi hiện tại **chỉ dừng ở tạo dòng hàng bằng giọng nói**, chưa phải Agentic AI theo đúng nghĩa CTO/PO đang hình dung:

- **Làm được:** nhận câu nói (đã chuyển sẵn thành văn bản bởi thiết bị/app — STT không thuộc phạm vi) → tách thành từng dòng hàng (sản phẩm/số lượng/đơn vị/giá) → gợi ý đúng sản phẩm trong phạm vi cửa hàng + bảng giá đang chọn → nhân viên xem gợi ý, tự xác nhận và thêm vào đơn. Hiểu được câu nhiều món, nói đảo thứ tự, từ đệm, không dấu, sai chính tả nhẹ, số lượng bằng chữ.
- **Chưa làm được** (đúng phần khoảng cách tới Agentic AI thật): không tự tạo đơn/hóa đơn thật (vẫn cần nhân viên xác nhận tay); không tự áp mã giảm giá theo lệnh nói; không truy vấn/thao tác dữ liệu ngoài tạo dòng hàng (ví dụ không trả lời được "đơn Shopee của chị Lan đã giao chưa" — ví dụ PO nêu khi trao đổi với CTO, hoàn toàn chưa nằm trong v3); không tự suy đoán thương hiệu/đơn vị/giá ngoài những gì người nói nói ra (BR-06).
- **Tốc độ** (liên quan trực tiếp câu hỏi "cao điểm" của CTO): câu đơn giản (chế độ Kết hợp) ~0,15-0,3 giây — gần như tức thì; câu cần AI xử lý ~1,2 giây; lần gọi đầu sau khi hệ thống khởi động lại có thể chậm 2-4 giây. Độ chính xác đo được: 57/58 câu thường và 28/28 câu khó (giọng nói thật, có từ đệm/đảo thứ tự/lỗi gõ) ở chế độ AI/Kết hợp.
- **Ý nghĩa cho kế hoạch Agentic AI:** v3 là nền tảng tốt cho phần "hiểu ngôn ngữ tự nhiên + tra sản phẩm", nhưng **thực thi hành động** (áp KM, tạo đơn tự động không cần xác nhận, truy vấn chéo hệ thống khác như trạng thái đơn TMĐT) vẫn là khoảng trống hoàn toàn chưa có — đây chính là phần việc lớn nếu muốn tiến tới Agentic AI thật sự, không phải chỉ nâng cấp nhỏ từ v3.

### 6.4 Câu hỏi tiếp theo từ CTO (buổi 3, 13/11/2026)

CTO nêu thêm: "Quay lại bài toán nói thì liệu số lượng ít thì còn hay, nhiều thì sao nhỉ" — ý là quay lại vấn đề voice ordering: khi số lượng đơn/thao tác **ít** thì nói có thể ổn, nhưng khi số lượng **nhiều** (giờ cao điểm, dồn dập) thì liệu nói có còn hiệu quả không, hay lúc đó bấm tay vẫn nhanh và chắc ăn hơn. PO làm rõ thêm: ý là giờ cao điểm đơn dồn dập thì nói có tiện hơn không, và nếu AI xử lý tốt đúng lúc cao điểm — một câu nói thay được ~10 thao tác — thì khách sẽ rất thích, nhưng khó (dẫn chứng Siri vẫn chưa xử lý tốt lệnh đơn giản dù mới nhận tiếng Việt). CTO kết luận: "Vấn đề là ai trả tiền để dùng kiểu đấy thôi" — và chỉ đạo PO đặt hẳn ngữ cảnh cụ thể rồi mới yêu cầu thử nghiệm, kèm tính toán chi phí người dùng phải bỏ ra (đây chính là nguồn gốc của 5 yêu cầu ở mục 6.2).

---

## Chương VII. Câu hỏi mở, rủi ro và bước tiếp theo

1. **Chính sách giá khi gộp HRM vào POS** — PO có nêu lo ngại, nhưng CTO phản hồi "cứ bình tĩnh" — ý là chưa cần vội nghĩ đến chính sách giá ở giai đoạn này, để sau khi tính năng rõ hình hài hơn mới cần bàn tới.
2. **HRM — khảo sát đối thủ** — hiện mới dừng ở mức khảo sát nhanh (theo xác nhận của PO), chưa phải nghiên cứu cạnh tranh đầy đủ như các mảng khác — có thể cân nhắc làm thêm nếu cần input sâu hơn trước khi hoàn thiện SRS.
3. **Nhóm C (self-service kiosk / OTA khách sạn / Agentic AI / sân tập / hồ bơi)** — mỗi mục cần một vòng làm rõ riêng (nghiên cứu thị trường cho kiosk, đánh giá mức đầu tư cho OTA, 5 phần ngữ cảnh cho Agentic AI, khảo sát nhu cầu thực tế cho sân tập/hồ bơi) trước khi xếp vào roadmap chính thức.
4. **Nhóm D (ý tưởng mới từ nghiên cứu mở rộng)** — mới quét 1 vòng nhanh, độ tin cậy thấp hơn các nhóm còn lại — 2 ý đáng chú ý nhất (truy xuất nguồn gốc do có mốc pháp lý 7/2027, và BNPL nhập hàng vì chưa ai làm) cần nghiên cứu sâu hơn + xác nhận nhu cầu thực tế từ khách hàng.
5. **Dược, Vàng bạc, Dịch vụ vận chuyển** — current value ở mức trung bình-thấp nhưng chưa có đánh giá năng lực đối thủ sâu — cần nghiên cứu thêm để xếp hạng chính xác hơn so với Karaoke/Khách sạn. ~~Xăng dầu~~ **đã được hongbt chỉ đạo hạ ưu tiên (17/11/2026)** — không cần nghiên cứu sâu thêm trừ khi có thay đổi chỉ đạo.
6. **Vé, Dịch vụ vận chuyển, Bida** — không tính được UV đáng tin cậy vì số liệu thị trường quá mâu thuẫn hoặc khác đơn vị đo — cần nghiên cứu sâu hơn để tìm nguồn thống nhất trước khi quyết định đầu tư.
7. ~~MISA là đối thủ cấu trúc gần nhất — cần nghiên cứu riêng, sâu hơn~~ **Đã làm (16/11/2026)** — xem Chương II mục 2.11. Phát hiện chính: MISA đã phủ sóng rộng hơn giả định (dược, vàng bạc, karaoke/billiard, spa/nail); khe hở thật sự còn lại là khách sạn (PMS), hồ bơi/thể thao, và cây xăng ở lớp POS vận hành.
8. ~~KiotViet cần deep-dive riêng (đối thủ dẫn đầu)~~ **Đã làm (16/11/2026)** — xem Chương II mục 2.12. Phát hiện chính: KiotViet đã tự ra mắt phần mềm kế toán miễn phí (09/2025), thu hẹp lợi thế "ecosystem kế toán" của MISA/Softdreams; khoảng trống nhất quán với MISA vẫn là cây xăng và bể bơi.
9. **Sapo chưa có deep-dive riêng** — là đối thủ còn lại trong top 3 theo quy mô (230.000 KH, định vị omnichannel) chưa được nghiên cứu sâu như MISA và KiotViet — nên làm tiếp nếu cần bức tranh đầy đủ cả 3 đối thủ hàng đầu.
10. ~~iPOS.vn bị bỏ sót khỏi danh sách đối thủ (chỉ dùng làm nguồn số liệu F&B)~~ **Đã làm (16/11/2026)**, phát hiện bởi hongbt — xem Chương II mục 2.13. Phát hiện chính: iPOS là đối thủ F&B lâu đời nhất (16-19 năm), có cấu trúc "tự làm trọn gói" gần EasyPOS nhất, khóa phần cứng là điểm yếu rõ nhất; báo cáo thị trường F&B của chính họ cần gắn nhãn rõ nguồn khi trích dẫn (Chương III mục 3.2.2). **Bài học quy trình quan trọng: khi dùng báo cáo thị trường của một công ty làm nguồn số liệu, cần kiểm tra công ty đó có phải đối thủ cạnh tranh không — nếu có, phải phân tích họ như đối thủ song song với việc trích dẫn số liệu.**
11. ~~Các trao đổi trong BBH cần confirm lại có nguồn chính xác~~ **Đã làm (17/11/2026)** — xem [`market-xac-minh-tai-chinh-bbh`](../so-sanh-doi-thu/research/market-xac-minh-tai-chinh-bbh/research.md) và các ô "⚠️ Kiểm chứng" chèn vào mục 2.2, 2.11.7, 2.12.1, 2.13.2, 8.1. Kết luận: phần lớn số liệu doanh thu/nhân sự của KiotViet/Sapo/iPOS **không có nguồn công khai độc lập** để xác nhận tuyệt đối (đúng bản chất doanh nghiệp tư nhân); KiotViet "2.500+ nhân sự" và Sapo "1.000-1.100 đội kinh doanh" có dấu hiệu mâu thuẫn/nhầm phạm vi đếm với nguồn tốt nhất tìm được; chỉ MISA có chuỗi doanh thu công khai đáng tin cậy (2018-2022, qua thương vụ TA Associates).
12. ~~Xăng dầu/Hồ bơi thị phần không cao, tìm chức năng cần cho bán lẻ ("Khác")~~ **Đã làm (17/11/2026)** — xem [`competitive-tinh-nang-ban-le`](../ban-le/research/competitive-tinh-nang-ban-le/research.md), Chương III mục 3.2.1/3.4 và Chương V mục 5.2b. Phát hiện chính: 4 hạng mục tính năng bán lẻ cụ thể, actionable nhất là AI dự báo tồn kho/gợi ý nhập hàng (đối thủ hàng đầu còn làm sơ sài) và quy trình đổi trả "thực chiến" (MISA eShop làm tốt nhất) — 2 mục này cần PO/CTO xác nhận tình trạng hiện tại của EasyPOS trước khi đưa vào lịch phát hành.
13. ~~Danh sách trong Chương V chưa xếp lịch theo quý/tháng cụ thể~~ **Đã làm (18/11/2026)** — xem Chương X mục 10.3, đề xuất lộ trình Q1-Q4/2027. **Lưu ý: đây là đề xuất sắp xếp sơ bộ dựa trên mức độ rủi ro/urgency đã phân tích xuyên suốt tài liệu, chưa phải lịch đã chốt** — vẫn cần họp ưu tiên hóa (prioritization) giữa PO, CTO và các phòng ban liên quan để xác nhận hoặc điều chỉnh trước khi đưa vào kế hoạch chính thức (khớp với lộ trình chốt kế hoạch giữa tháng sau, Chương VIII mục 8.8).
14. **Chuẩn Toast/Popup và nội dung thông báo lỗi (Chương IX, nêu bởi hongbt 19/11/2026) chưa được team Product/Design/CTO xác nhận chính thức** — chương IX chỉ là khung nguyên tắc đề xuất dựa trên thông lệ UX phổ biến và quan sát của PO, cần một buổi thảo luận riêng để chốt trước khi đưa vào quy trình QA (Chương VIII mục 8.6) hay roadmap chính thức (Chương X).

---

## Chương VIII. Chiến lược vận hành & tổ chức (Biên bản họp Ban lãnh đạo, 17/11/2026)

*(Nguồn: Biên bản họp (BBH) trao đổi mong muốn của sếp — chiến lược phát triển sản phẩm và kiểm soát chất lượng POS, 17/11/2026. Đây là tài liệu nội bộ cấp lãnh đạo, không phải nghiên cứu web — độ tin cậy cao nhất trong toàn bộ tài liệu vì là quyết định/đánh giá trực tiếp từ Ban lãnh đạo, không phải suy luận từ dữ liệu công khai.)*

### 8.1 Bối cảnh thị trường & đối chiếu số liệu đối thủ

Ban lãnh đạo đưa ra số liệu tài chính/nhân sự của 4 đối thủ mà các nghiên cứu web trước đó (Chương II) không có được (báo cáo tài chính doanh nghiệp tư nhân không công khai) — xem các ô "⚠️ Bổ sung từ Biên bản họp" đã chèn vào từng mục 2.2 (Sapo), 2.11.1 (MISA), 2.12.1 (KiotViet), 2.13.2 (iPOS) ở trên. Bảng tổng hợp:

| Chỉ số / Đặc điểm | KiotViet | Sapo | iPOS | MISA (eShop/CukCuk) |
|---|---|---|---|---|
| Doanh thu ước tính | 800-900 tỷ VNĐ/năm | ~300 tỷ VNĐ/năm | 200-300 tỷ VNĐ/năm | Đang mở rộng mảng bán lẻ (chưa có số) |
| Quy mô nhân sự kinh doanh | ~2.500 người | 1.000-1.100 người | Chuyên sâu đội F&B | Đội ngũ tập trung eShop |
| Vốn đầu tư nổi bật | 47-50 triệu USD | Tự chủ & mở rộng | Tập trung F&B | Nền tảng doanh nghiệp (tự chủ từ kế toán) |
| Phân khúc cốt lõi | Bán lẻ đa ngành | OmniChannel/Bán lẻ | F&B (nhà hàng, quán) | Chuyển từ F&B sang bán lẻ |

> ⚠️ **Kiểm chứng số liệu BBH với nguồn công khai (17/11/2026, [`market-xac-minh-tai-chinh-bbh`](../so-sanh-doi-thu/research/market-xac-minh-tai-chinh-bbh/research.md)):** theo yêu cầu của hongbt ("các trao đổi trong BBH cần confirm lại có nguồn chính xác"), đã chạy ~34 lượt search/fetch để đối chiếu. Kết quả tổng quan — **KiotViet**: vốn đầu tư 47-50tr USD khớp tốt với nguồn độc lập, nhưng nhân sự "2.500+" **mâu thuẫn** với nguồn tốt nhất (Forbes VN: 2.000 người, tự công ty công bố); doanh thu 800-900 tỷ có dấu hiệu **thấp hơn** ước tính bên thứ ba (GetLatka, độ tin cậy thấp). **Sapo**: doanh thu 300 tỷ không kiểm chứng được; đội kinh doanh "1.000-1.100 người" có dấu hiệu **nhầm lẫn** với tổng nhân sự công ty (sapo.vn tự công bố "hơn 1.000 nhân sự" là toàn công ty). **iPOS**: doanh thu hoàn toàn không kiểm chứng được qua nguồn công khai, nhưng phát hiện tín hiệu khó khăn tài chính mới (chậm đóng BHXH nhiều lần 2024, đóng cửa văn phòng — VietnamFinance). **MISA**: duy nhất có chuỗi doanh thu công khai đáng tin cậy (635-1.151 tỷ VNĐ, 2019-2022, xem mục 2.11.7) nhờ từng bán cổ phần cho TA Associates. **Kết luận chung: phần lớn số liệu BBH không có nguồn công khai độc lập để xác nhận** (đúng với bản chất doanh nghiệp tư nhân không công bố báo cáo tài chính) — nên tiếp tục dùng như ước tính nội bộ có giá trị tham khảo chiến lược, không trình bày như sự thật đã xác nhận 100%, trừ các điểm đã ghi rõ "khớp tốt" ở trên.

Về dung lượng thị trường: tổng số hộ kinh doanh/doanh nghiệp hoạt động thực tế tại Việt Nam ước **3,6-6 triệu cơ sở** (khớp với Chương III mục 3.2.1); F&B chỉ chiếm **6-9% (tối đa 10%)** tổng số cơ sở (đối chiếu với Chương III mục 3.2.2) — dung lượng tổng thể nhỏ nhưng là phân khúc **đóng gói bán hàng rất tốt** (kết hợp phần mềm chuyên sâu + phần cứng), giải thích vì sao F&B lại đông đối thủ chuyên biệt mạnh (KiotViet, MISA CukCuk, POS365, iPOS — Chương II mục 2.8) dù dung lượng không lớn nhất.

### 8.2 Triết lý đầu tư dài hạn & điểm neo chính sách

- **Tầm nhìn dài hạn**: sản phẩm POS không thể kỳ vọng tăng trưởng nóng đột biến ngắn hạn — đầu tư phải có chiều sâu, bền bỉ. Công ty xác định sẵn sàng đồng hành và đầu tư bài bản cho sản phẩm này lâu dài.
- **Điểm neo chính sách nhà nước**: một thế mạnh cốt lõi và bài đi thị trường của EasyPOS là tận dụng các chính sách hỗ trợ chuyển đổi số, quản lý thuế, hóa đơn điện tử của nhà nước làm đòn bẩy thâm nhập thị trường — đây chính là mô thức mà KiotViet (phần mềm kế toán miễn phí 09/2025, Chương II mục 2.12.4), Sapo và MISA (chương trình miễn phí gắn Nghị quyết 68-NQ/TW, Chương II mục 2.8) đều đang làm; Ban lãnh đạo xác nhận đây là hướng đi đúng và là một thế mạnh cạnh tranh có chủ đích của EasyPOS, không chỉ là phản ứng bị động theo đối thủ.

### 8.3 Vận hành (Operations) là cốt lõi tạo ra doanh thu — phân định rõ 2 phân hệ

- **Phân hệ Vận hành (Operations)**: phần cốt lõi giúp khách hàng bán hàng mượt mà, chốt đơn nhanh, tăng doanh thu — đây là **điểm nóng quyết định thắng-thua và khả năng đua thị phần**.
- **Phân hệ Tuân thủ (Compliance)**: xuất hóa đơn, kế toán, báo cáo thuế — mang tính tuân thủ quy định. Khi nhu cầu tăng, xử lý bằng cách thêm nhân sự hoặc mua công cụ phụ trợ, **không để ảnh hưởng tới trải nghiệm vận hành chính**.

Hàm ý cho roadmap: các hạng mục Nhóm A/B/C/D (Chương V) nên được gắn nhãn rõ thuộc phân hệ nào khi lên kế hoạch triển khai chi tiết — ví dụ HRM/kế toán/HĐĐT thuộc Compliance, trong khi MXH/chuỗi/kiosk/Agentic AI thuộc Operations và cần ưu tiên nguồn lực cao hơn vì đây là nơi quyết định thắng-thua thị phần.

### 8.4 Triết lý tốc độ: ưu tiên ra nhanh, chấp nhận sai sớm để sửa sớm

- Ở giai đoạn hiện tại, công ty **ưu tiên tốc độ phát hành tính năng** hơn độ hoàn thiện tuyệt đối.
- Nguyên tắc: **thà phát hành ở mức 7/10 điểm** để đo lường phản hồi thực tế rồi nâng cấp lên 8-9 điểm, **còn hơn cố hoàn thiện 9-10 điểm ngay từ đầu** khiến tiến độ vỡ và bỏ lỡ thời cơ thị trường.

Hàm ý trực tiếp cho Chương VI (Agentic AI) và Chương V (Nhóm C/D): các hạng mục đang ở giai đoạn "cần nghiên cứu thêm trước khi cam kết" (self-service kiosk, OTA khách sạn, sân tập/hồ bơi, các ý tưởng Nhóm D) nên được xem xét lại dưới lăng kính "ra bản 7/10 để đo phản hồi" thay vì chờ nghiên cứu đầy đủ 100% mới bắt đầu — miễn là không ảnh hưởng tới phân hệ Vận hành cốt lõi (mục 8.3) hoặc gây lỗi kho/tồn (nguyên tắc đã áp dụng cho lộ trình Zalo OA, Chương IV mục 4.4).

### 8.5 Tái cấu trúc tổ chức: mô hình Squad theo mục tiêu

Đội ngũ kỹ thuật hiện ~70 người, đang hướng tới bài toán quản trị cho 100 người. Xóa bỏ tổ chức cố định theo phân hệ truyền thống, chuyển sang mô hình **Squad linh hoạt theo mục tiêu kinh doanh**:

- **Squad F&B**: tập trung phát triển sâu tính năng vận hành tại cửa hàng F&B trong giai đoạn trọng điểm 2-3 tháng tới.
- **Squad OmniChannel (Bán hàng đa kênh)**: xây tính năng chốt đơn, đồng bộ tồn kho tức thì, quản lý kho bãi, đăng bán hàng loạt trên TMĐT/MXH — khớp trực tiếp với Nhóm A (MXH FB/IG/Zalo, Chương V mục 5.2) và Chương IV mục 4.3/4.4.
- **Squad Nền tảng (Platform & Integration)**: duy trì/phát triển liên tục các thành phần nền tảng, đảm bảo tích hợp linh hoạt với hệ thống ngoài và đáp ứng yêu cầu tuân thủ — khớp với Nhóm B (Open API, Chương V mục 5.3).

**Đội Mobile không tách rời**: phân bổ nhân sự Mobile tương ứng theo từng Squad (F&B hoặc Bán lẻ/Omnichannel) để tốc độ phát triển Mobile đồng bộ tuyệt đối với Backend, tránh Mobile bị bỏ lại phía sau hoặc phát triển rời rạc so với Web.

> **Việc cần làm tiếp:** đối chiếu danh sách hạng mục ở Chương V (Nhóm A/B/C/D) với 3 Squad này để phân công rõ ràng — hiện tài liệu này chưa gán squad cụ thể cho từng hạng mục, nên làm trong buổi họp chốt kế hoạch (mục 8.8).

### 8.6 Kiểm soát chất lượng (QA/QC) & quy trình phát hành Mobile

**Thực trạng tồn tại:**
- Tỷ lệ lỗi khi phát hành cao, đặc biệt Mobile — nhiều bản phát hành vừa đẩy lên đã phát sinh lỗi nghiêm trọng ảnh hưởng khách hàng.
- **Lỗi lây lan (regression bugs)**: sửa/thêm tính năng A làm vỡ tính năng B đã ổn định nhiều tháng, không lường trước được phạm vi ảnh hưởng.
- **Thiếu thông tin báo lỗi chi tiết từ khối Kinh doanh & Dịch vụ**: phản hồi lỗi còn chung chung, thiếu mô tả thao tác (context) — kỹ thuật viên nhiều khi phải tự ra trải nghiệm thực tế tại điểm bán (**case "quán Ốc 29" gần công ty** — cùng case đã nhắc tới ở Chương I mục 1.1/Chương V mục 5.2 khi nói về nhu cầu HRM thực tế) để tự quan sát, tái hiện lỗi.
- **Tâm lý sợ sai, thiếu tiêu chuẩn qualify đầu ra**: phê duyệt phát hành còn dựa nhiều vào cảm tính, thiếu kịch bản kiểm thử tự động và quy trình đánh giá minh bạch.

**Kế hoạch hành động đã thống nhất, triển khai ngay:**
1. **Bộ kịch bản kiểm thử tự động**: ~500 test cases trong 10 test suites chính. Mỗi lần Release hoặc Hotfix, bắt buộc chạy qua bộ test tự động này trong vài ngày đến 1 tuần, đảm bảo 100% chức năng cốt lõi không vỡ.
2. **Công cụ kiểm thử AI/Automation**: đội QA/QC (Tài và Thắm phụ trách) xây công cụ kiểm thử tự động, áp KPI bắt buộc cho toàn bộ Tester (10+ người) — dành thời gian cố định hàng ngày chạy kịch bản tự động, báo cáo kết quả theo tuần.
3. **Chuẩn hóa quy trình phát hành Mobile**: tách rõ 2 luồng — **Phát hành tính năng mới (Official Release)** và **Sửa lỗi gấp (Hotfix/Patch)**; tận dụng cơ chế đẩy cập nhật nhanh (hot-push/patch) cho lỗi nhỏ để người dùng không phải tải lại app trên App Store/Google Play.
4. **Code Review công khai**: thiết lập tiêu chí đánh giá chất lượng mã nguồn (loại bỏ "vibe code"), xử lý công khai các trường hợp vi phạm.

### 8.7 Quản trị nhân sự, kỷ luật công việc

- **Cơ chế đánh giá hàng tháng (tham khảo mô hình Viettel)**: xây hệ thống đánh giá năng suất/chất lượng công việc hàng tháng từng nhân viên; kết quả đánh giá (KBI/KPI) **tác động trực tiếp tới lương, thưởng, quyền lợi cá nhân**.
- **Nâng cao tinh thần trách nhiệm**: môi trường làm việc siết chặt kỷ luật hơn — quyền lợi tăng phải đi đôi trách nhiệm cao hơn; nhân viên cần hiểu hậu quả của sản phẩm lỗi ảnh hưởng tới cả công ty lẫn quyền lợi cá nhân.
- **Vai trò dẫn dắt của Team Lead/PM/BA**: chủ động đứng ra giải quyết vướng mắc liên phòng ban, chủ động đặt yêu cầu chi tiết với khối kinh doanh/dịch vụ thay vì thụ động chờ quy trình hoàn hảo. Tuyển chọn BA/PM cẩn trọng, ưu tiên tư duy nền tảng chắc chắn để phân tích nghiệp vụ chính xác ngay từ đầu.

### 8.8 Lộ trình hoàn thiện kế hoạch chiến lược năm tới

1. **Thu thập phản hồi từ khối Kinh doanh**: đội sản phẩm phối hợp bộ phận kinh doanh tại các tỉnh, tổng hợp danh sách loại hình cửa hàng bán mạnh nhất, khó khăn và tính năng còn thiếu — đây là kênh dữ liệu thực địa bổ sung cho các nghiên cứu web ở Chương II-IV, nên đối chiếu 2 chiều khi có kết quả (ví dụ: liệu phản hồi tỉnh có xác nhận lại các gap đã tìm được qua web — cây xăng, bể bơi, karaoke — Chương II mục 2.9/2.11.4/2.12.6/2.13.6 — hay chỉ ra gap khác mà nghiên cứu web bỏ sót?).
2. **Chốt kế hoạch chiến lược**: toàn bộ thông tin từ Kinh doanh, Dịch vụ, Kỹ thuật và kế hoạch Squad (mục 8.5) sẽ hoàn thiện để báo cáo Ban Giám đốc, **chốt kế hoạch năm tới vào giữa tháng sau**.

> **Việc cần làm tiếp (bổ sung vào Chương VII):** tài liệu này (ke-hoach-tich-hop-2027.md) nên là đầu vào chính cho bước 1 và 2 ở trên — cần rà soát lại toàn bộ Chương III-V dưới góc nhìn Squad (mục 8.5) và triết lý tốc độ 7/10 (mục 8.4) trước buổi chốt kế hoạch giữa tháng sau.

---

## Chương IX. Chất lượng trải nghiệm người dùng & chuẩn xử lý lỗi

*(Cấu trúc chương: 9.1 vấn đề nêu bởi hongbt → 9.2 hiện trạng EasyPOS, 4 góc nhìn độc lập → 9.3 đối thủ đang làm gì → 9.4-9.5 nguyên tắc đề xuất → 9.6 gốc rễ → 9.7 ba phương án giải pháp để lựa chọn → 9.8 lộ trình 12 tháng theo từng phương án → 9.9 rủi ro. Nguồn: quan sát của PO hongbt (19/11/2026) + 4 nguồn nội bộ độc lập cho mục 9.2 (biên bản họp kỹ thuật, báo cáo cạnh tranh EasyPOS vs iPOS, báo cáo chiến lược công ty 2025, review App Store thực tế — chi tiết nguồn ở từng mục con 9.2.1-9.2.4) + [nghiên cứu cạnh tranh UX xử lý lỗi](../ux-loi/research/competitive-ux-xu-ly-loi/research.md) (19/11/2026, ~7 lượt search).)*

### 9.1 Bối cảnh & vấn đề

hongbt nêu: sau khi đã bàn nhiều về các tính năng "wow" (Agentic AI, AI dự báo tồn kho, tích hợp OTA...), cần quay lại những thứ cơ bản nhưng quan trọng nhất khi làm sản phẩm — cụ thể:

- Phần mềm đang bị đánh giá là **khó dùng**.
- Khi gặp lỗi, người dùng **không hiểu phải xử lý gì tiếp theo** — một phần vì phần mềm có **quá nhiều chức năng**, và **một câu thông báo lỗi là quá mơ hồ** đối với người dùng phổ thông (thường không rành công nghệ, đúng đặc thù khách hàng hộ kinh doanh/chủ cửa hàng nhỏ — xem Chương II mục 2.2/2.12.2).
- Đáng chú ý hơn: **thậm chí chính người làm ra sản phẩm (nội bộ) còn nhiều chỗ chưa biết dùng, chưa hiểu** — tức đây không chỉ là vấn đề truyền đạt cho khách hàng, mà là vấn đề về độ phức tạp/thiết kế của chính sản phẩm.

Vấn đề này khớp trực tiếp với phát hiện đã ghi nhận ở Chương VIII mục 8.6 (Biên bản họp Ban lãnh đạo): "tâm lý sợ sai, thiếu tiêu chuẩn qualify đầu ra" và "thiếu thông tin báo lỗi chi tiết từ khối Kinh doanh & Dịch vụ" — cả hai là triệu chứng của cùng một gốc rễ: **sản phẩm chưa có chuẩn chung về cách hiển thị và diễn đạt lỗi/thông báo cho người dùng**, nên mỗi màn hình/tính năng tự xử lý theo cách riêng, dẫn đến trải nghiệm không nhất quán và khó đoán.

### 9.2 Hiện trạng EasyPOS — 4 góc nhìn độc lập, không chỉ 1 biên bản họp

*(hongbt lưu ý đúng: biên bản họp kỹ thuật chỉ là 1 phần/1 góc nhìn — mục này tổng hợp thêm 3 nguồn nội bộ khác đã có sẵn, độc lập với nhau về thời điểm và bộ phận, để tránh kết luận chỉ dựa trên 1 nguồn duy nhất.)*

**9.2.1 Góc nhìn kỹ thuật (Dev/QA/BA, 19/11/2026)** — *(Nguồn: [biên bản họp kỹ thuật](../luong-in/transcript-cuoc-hop-ky-thuat.md), phân hệ Bán hàng/Kết nối thiết bị/In ấn)*

| Nhóm vấn đề | Chi tiết thật đã ghi nhận | Có hướng dẫn cho người dùng không? |
|---|---|---|
| Kết nối máy in mạng LAN | Lệch dải IP (`.50.x` vs `.1.x`) do router chia Subnet/VLAN — máy in "biến mất" khỏi app | ⚠️ Mới dừng ở "sẽ thêm thông báo" |
| Quyền Local Network/Location (iOS/Android) | App không quét thấy máy in do OS chưa cấp quyền — người dùng tự mò Cài đặt | ❌ Chưa có — team tự đề xuất Permission Checker |
| Tràn bộ nhớ đệm máy in ("in sớ") | Spam lệnh in khiến máy in lặp ký tự lạ, không dừng | ❌ Chỉ biết tắt nguồn theo kinh nghiệm truyền miệng CSKH |
| QR Order không điều hướng đúng màn hình; nút +/- quá nhỏ; chồng giao diện | — | — (lỗi UI/điều hướng, không phải lỗi cần thông báo) |

**Nhận định:** đội kỹ thuật đã tự đề xuất đúng hướng (Permission Checker chủ động, đúng tinh thần mục 9.5 câu hỏi 3) — vấn đề là các đề xuất này còn rải rác theo từng lỗi, chưa thành chuẩn chung.

> ⚠️ Bài học đội kỹ thuật tự rút ra: *"kiểm thử 1 thiết bị đơn lẻ tại văn phòng luôn mượt mà, nhưng vận hành thực tế tại nhà hàng (nhiều nhân viên cùng thao tác, cùng đẩy lệnh về 1 máy in) các sự cố mới bộc lộ"* — môi trường test hiện tại chưa mô phỏng đúng tải thực tế.

**9.2.2 Góc nhìn kinh doanh/cạnh tranh (Báo cáo "EasyPOS vs iPOS FABi", 25 slide, nội bộ, không rõ ngày — phát hiện khi rà soát lại tài liệu 19/11/2026)**

Đây là báo cáo so sánh trực tiếp từng thao tác màn hình giữa EasyPOS và iPOS — **độc lập hoàn toàn với biên bản họp kỹ thuật**, do một nhóm khác (có vẻ Kinh doanh/Giải pháp) thực hiện để huấn luyện Sale, nhưng phát hiện trùng khớp đáng chú ý:

- **Đồng bộ real-time bị lỗi tương tự biên bản họp:** *"Trên app khi chọn bàn tạo đơn phải load lại mới thấy được đơn ở bàn vừa chọn"* — cùng một họ vấn đề với lỗi "async queue" ở mục 9.2.1 (thao tác không phản ánh ngay lập tức lên giao diện).
- **Trạng thái bàn không phân biệt được bằng mắt:** *"Giao diện dễ nhìn tuy nhiên chỉ hiện thị số bàn đang sử dụng, còn trống không ấn vào để xem trực tiếp bàn nào đang sử dụng, bàn nào đang trống"* — đúng vấn đề "không biết trạng thái hiện tại là gì" mà Chương IX mục 9.5 câu hỏi 1 đang nói tới, nhưng ở màn hình chọn bàn chứ không phải thông báo lỗi.
- **Thao tác lặp lại không cần thiết:** *"Oder kém thông minh, khách chọn nhiều sản phẩm phải bấm chọn đi chọn lại ở nhóm sản phẩm trên app"*.
- **Đánh giá trực diện về giao diện:** *"iPos có giao diện dễ nhìn, đẹp mắt, dễ thao tác, mang tính chuyên nghiệp hơn EasyPos"* (nhận định của chính nhóm thực hiện báo cáo, không phải đối thủ nói).
- Một bug cụ thể được ghi nhận: *"Sửa lỗi khi quét QR order trên bàn POS android k nhận được món khách order"*.

**9.2.3 Góc nhìn chiến lược công ty (Báo cáo cạnh tranh nội bộ EasyPOS 2025, BÁO CÁO EASYPOS.pptx) — vấn đề đã được xác định từ hơn 1 năm trước**

Đây là phát hiện quan trọng nhất của mục 9.2: **"chuẩn hóa UI/UX" không phải ý tưởng mới** — báo cáo chiến lược công ty (thực hiện ~11/2025) đã:

- Chạy khảo sát nội bộ đội Sale, chấm điểm giao diện EasyPOS so với 3 đối thủ theo 3 tiêu chí (Hiện đại/Dễ nhìn/Thống nhất, thang 5) — và tự kết luận: *"EasyPOS đang có 1 giao diện đơn giản dễ nhìn. Tuy nhiên vẫn còn khá một màu và chưa có nhiều tính công nghệ như các đối thủ."*
- Đưa "**Cải tiến UX/UI**" vào danh sách mục tiêu cần làm.
- Đưa "**Chuẩn hóa giao diện và trải nghiệm người dùng**" thành 1 trong 6 đầu việc chính của **Giai đoạn 1 (2026 – giữa 2027)** trong chiến lược kinh doanh đề xuất — cùng nhóm với "hoàn thiện tính năng ưu tiên P1" và "không cạnh tranh bằng đủ tính năng".
- Kết luận chung của toàn báo cáo: *"EasyPOS vẫn còn nhiều khoảng cách so với các sản phẩm dẫn đầu thị trường, đặc biệt về nghiệp vụ và trải nghiệm người dùng."*

→ Nói cách khác: vấn đề UX/UI đã được **chính công ty xác định là ưu tiên chiến lược Giai đoạn 1 từ cách đây khoảng 1 năm**, nhưng tới 19/11/2026 (biên bản họp kỹ thuật + lời nêu của hongbt) vẫn là vấn đề đang tồn tại — tức đây không phải phát hiện mới, mà là một cam kết chưa hoàn thành.

**9.2.4 Góc nhìn khách hàng thực tế (App Store/Google Play, EasyPOS by Softdreams, truy cập 19/11/2026)**

*(Nguồn: review công khai trên Apple App Store VN — [apps.apple.com/vn/app/easy-pos/id1660697226](https://apps.apple.com/vn/app/easy-pos/id1660697226), 4,6/5 — 917 lượt đánh giá. Google Play không fetch được nội dung review do trang tải bằng JavaScript, chỉ xác nhận được app tồn tại tại `vn.softdreams.easypos`.)*

Bốn review gần đây nhất, trích nguyên văn:

| Ngày | Review (nguyên văn) | Phản hồi của Softdreams |
|---|---|---|
| 1 ngày trước | *"Đã xuất hoá đơn nhưng trang giao diện không hiện doanh thu và số hoá đơn được. S app càng bắt cập nhật càng lỗi linh tinh"* | (không có phản hồi) |
| 4 ngày trước (tiêu đề "UX") | *"14/11 Lần thứ 3 đáng giá. Team phát triển có thể sửa tính năng sắp xếp theo số lượng cao - thấp..."* — **lần thứ 3 phản ánh cùng 1 vấn đề** | Phản hồi mẫu chung, xin lỗi + hướng dẫn gọi tổng đài 1900 3369 |
| 26/10 | *"...thao tác thì lag giật lên giật xuống tạo có cái đơn hàng thì lag đéo chịu được... mỗi lần x[uất]hdd[iện tử] thì lag không vào được app thì không biết phạt xuất muộn ai chịu trách nhiệm đây"* | Phản hồi mẫu chung giống hệt review trên |
| 23/10 | "Tốt" (5 sao) | Cảm ơn |

**Nhận định quan trọng nhất của mục 9.2.4:** 2 phản hồi của Softdreams cho 2 complaint hoàn toàn khác nhau (lag/treo app vs. thiếu tính năng sắp xếp) **dùng chung một đoạn văn mẫu giống hệt nhau** ("xin lỗi vì trải nghiệm chưa tốt... liên hệ tổng đài... Softdreams sẽ không ngừng cải thiện") — đây là **ví dụ thật, đang diễn ra ngay lúc này**, của đúng vấn đề mục 9.5 cảnh báo: phản hồi không trả lời được câu hỏi 3 ("giờ phải làm gì" cho đúng vấn đề của riêng người dùng đó), không có hành động cụ thể, không xác nhận đã ghi nhận đúng vấn đề gì — khiến người dùng phải quay lại complain lần thứ 3 cho cùng một vấn đề.

### 9.2.5 Vì sao 4 góc nhìn hội tụ lại quan trọng

Đây không phải 1 ý kiến cá nhân (hongbt) hay 1 bộ phận (Dev) phàn nàn — mà là **4 nguồn độc lập, 4 thời điểm, 4 bộ phận/đối tượng khác nhau** (chiến lược công ty 2025 → kinh doanh/cạnh tranh → kỹ thuật 19/11/2026 → khách hàng thực tế liên tục) đều chỉ về cùng một kết luận: EasyPOS có vấn đề UX/xử lý lỗi thật, đã tồn tại hơn 1 năm, và phản hồi hiện tại cho khách hàng khi họ phàn nàn cũng mắc đúng lỗi "mơ hồ, không hướng dẫn cụ thể" mà Chương IX đang muốn khắc phục ở tầng sản phẩm.

### 9.3 Đối thủ đang làm gì — nghiên cứu cạnh tranh

*(Nguồn đầy đủ: [`docs/ux-loi/research/competitive-ux-xu-ly-loi`](../ux-loi/research/competitive-ux-xu-ly-loi/research.md), 19/11/2026 — tập trung đúng nhóm lỗi kết nối máy in/mạng vì đây là điểm đau cụ thể nhất của EasyPOS theo mục 9.2, cộng thêm Square/Toast POS làm mốc tham chiếu quốc tế.)*

1. **Troubleshooting kết nối máy in là tiêu chuẩn tối thiểu đã có ở 3/4 đối thủ F&B-liên quan**: KiotViet, MISA CukCuk, iPOS.vn đều có help doc công khai riêng cho lỗi kết nối máy in — **MISA CukCuk thậm chí đã công khai đúng giải pháp kỹ thuật** cho đúng lỗi EasyPOS đang gặp (đặt IP tĩnh cho máy in ngoài vùng DHCP, tránh lệch dải IP). Nếu EasyPOS chưa có tài liệu tương đương, đây là gap rẻ nhất để vá trước (chỉ cần viết tài liệu, không cần code).
2. **Mẫu UX tốt nhất tìm được: iPOS.vn — "Mất kết nối, chạm để tải lại"** — nhúng thẳng hành động khắc phục vào ngay câu thông báo, thay vì tách rời "lỗi hiện ra" và "cách sửa nằm ở help doc". Đây là ví dụ có nguồn, thực tế, của đúng nguyên tắc ở mục 9.5 — và đáng chú ý vì iPOS là đối thủ có cấu trúc gần EasyPOS nhất (Chương II mục 2.13).
3. **Benchmark quốc tế (Square, Toast POS — không phải đối thủ VN, chỉ để tham chiếu chất lượng):** Square hướng dẫn đích danh đường dẫn Settings cho đúng lỗi quyền Local Network iOS; Toast POS đặt tên lỗi theo đúng triệu chứng vật lý ("Printer cover is open", "Printer feed button is pressed") thay vì mã lỗi trừu tượng — minh chứng rõ nhất cho nguyên tắc "câu 1: chuyện gì vừa xảy ra?" (mục 9.5).
4. **Khoảng trống chung của toàn bộ 4 đối thủ VN — cơ hội thật, không chỉ bắt kịp:** không đối thủ nào (kể cả Square) có bằng chứng về **cơ chế chủ động kiểm tra quyền (Permission Checker) ngay trong app** — tất cả đều ở dạng phản ứng (lỗi xảy ra → người dùng tự tra help doc). Đội kỹ thuật EasyPOS đã tự đề xuất đúng hướng chủ động này (mục 9.2) — nếu làm được, **EasyPOS sẽ đi trước cả 4 đối thủ VN lẫn ngang bằng Square** ở đúng điểm đau cụ thể này. Cũng không đối thủ nào công khai nguyên tắc phân biệt Toast vs Popup (mục 9.4) — không phải vì không có, mà vì chưa ai công bố, nên đây vẫn là cơ hội để EasyPOS định hình chuẩn cho chính mình trước.
5. **"Quá nhiều chức năng" là nỗi đau chung của cả ngành** (tín hiệu từ 1 blog ngành, độ tin cậy trung bình) — không đối thủ VN nào định vị bằng "đơn giản/dễ dùng nhất", tất cả đều quảng cáo theo hướng nhiều tính năng. Đây là khoảng trống định vị tiềm năng nếu EasyPOS giải quyết tốt vấn đề UX — nhưng cần xác nhận thêm đây có phải nhu cầu thật của khách hàng EasyPOS hay không trước khi dùng làm định vị chính thức.

### 9.4 Nguyên tắc đề xuất — khi nào dùng Toast, khi nào dùng Popup/Dialog

*(Khung nguyên tắc tổng hợp theo thông lệ UX phổ biến + đối chiếu mục 9.3 — đề xuất để team Product/Design/Dev thảo luận và điều chỉnh, chưa phải chuẩn đã chốt. Lưu ý: không đối thủ nào trong mục 9.3 công khai một khung tương đương, nên đây là cơ hội để EasyPOS tự định hình trước.)*

| Tiêu chí | Toast (thông báo nhẹ, tự biến mất) | Popup / Dialog (chặn luồng, cần xác nhận) |
|---|---|---|
| Mức độ nghiêm trọng | Thấp — không ảnh hưởng dữ liệu, có thể bỏ qua | Cao — ảnh hưởng dữ liệu, tiền, hoặc không thể hoàn tác |
| Hành động của người dùng | Không bắt buộc phản hồi ngay, có thể tiếp tục thao tác khác | Bắt buộc phải đọc và chọn hành động trước khi tiếp tục |
| Ví dụ | Mất kết nối mạng tạm thời (đã tự kết nối lại), lưu nháp thành công, cảnh báo tồn kho sắp hết | Xóa đơn hàng không thể khôi phục, lỗi thanh toán, trùng dữ liệu cần người dùng chọn giữ bản nào, không quét được máy in sau khi đã thử tự động |
| Thời gian hiển thị | Ngắn (3-5 giây), không cần người dùng bấm tắt | Hiển thị đến khi người dùng chọn hành động |

**Nguyên tắc chung đề xuất:** nếu lỗi có thể khiến người dùng **mất tiền, mất dữ liệu, hoặc làm sai một bước không thể quay lại** → bắt buộc Popup. Nếu lỗi chỉ là tín hiệu thông tin, không chặn được việc gì quan trọng → Toast là đủ, không nên làm phiền bằng popup liên tục (đây cũng là nguyên nhân gây cảm giác "khó dùng" nếu dùng popup tràn lan cho mọi lỗi nhỏ).

### 9.5 Nguyên tắc nội dung thông báo lỗi — không được chỉ có 1 câu mơ hồ

Một thông báo lỗi tốt (theo thông lệ UX writing phổ biến, ví dụ Nielsen Norman Group và các design system lớn như Material/Human Interface Guidelines — và đã có bằng chứng thực tế từ đối thủ ở mục 9.3) cần trả lời được **3 câu hỏi** mà người dùng phổ thông (không rành kỹ thuật) sẽ hỏi ngay khi thấy lỗi:

1. **Chuyện gì vừa xảy ra?** — diễn đạt bằng ngôn ngữ người dùng hiểu được, không phải mã lỗi kỹ thuật. Tham khảo Toast POS (mục 9.3): đặt tên theo đúng triệu chứng vật lý ("máy in hết giấy", "máy in mất kết nối") thay vì "Lỗi 500" hay mã lỗi kỹ thuật vô nghĩa với chủ quán.
2. **Vì sao lại xảy ra?** (nếu biết được nguyên nhân) — ví dụ "do mất kết nối mạng" khác hẳn về hướng xử lý so với "do sản phẩm này đã hết hàng". Tham khảo MISA CukCuk/iPOS (mục 9.3): giải thích đúng nguyên nhân kỹ thuật (lệch dải IP, khác network class) trong help doc dù chưa đưa được lên UI.
3. **Giờ phải làm gì?** — đây là phần **quan trọng nhất và hay bị thiếu nhất** theo đúng vấn đề hongbt nêu: luôn phải có hướng dẫn hành động cụ thể tiếp theo. Mẫu tốt nhất tìm được: **iPOS "Mất kết nối, chạm để tải lại"** (mục 9.3) — nhúng hành động khắc phục ngay trong câu thông báo, không bắt người dùng tự tra help doc.

**Hệ quả nếu thiếu mục 3:** đúng như hongbt mô tả — người dùng bị kẹt, không biết xử lý gì tiếp, và với một phần mềm có nhiều chức năng (rủi ro tăng theo số lượng màn hình/luồng nghiệp vụ, xem Chương IV/V), số lượng điểm có thể xảy ra tình huống này cũng tăng theo.

### 9.6 Vấn đề gốc rễ: độ phức tạp sản phẩm vượt quá khả năng ghi nhớ của cả người dùng lẫn nội bộ

Chi tiết hongbt nêu — "thậm chí chính người làm ra sản phẩm còn nhiều chỗ chưa biết dùng, chưa hiểu" — là tín hiệu nghiêm trọng hơn một lỗi UX đơn lẻ: cho thấy **số lượng chức năng đã vượt quá khả năng một người (kể cả nội bộ) nắm hết**, không chỉ là vấn đề diễn đạt câu chữ — khớp với phát hiện ở mục 9.3 điểm 5 rằng đây là nỗi đau chung toàn ngành, không riêng EasyPOS. Hai hướng xử lý cần làm song song, không thay thế nhau:

1. **Ngắn hạn (xử lý triệu chứng):** chuẩn hóa thông báo lỗi theo mục 9.4/9.5, bổ sung hướng dẫn/tooltip/trợ giúp theo ngữ cảnh ngay tại màn hình đang gặp lỗi thay vì bắt người dùng tự tìm hiểu nơi khác.
2. **Dài hạn (xử lý gốc rễ):** rà soát lại độ phức tạp của chính sản phẩm — có chức năng nào nên gộp/đơn giản hóa/ẩn bớt khỏi luồng chính không; đồng thời đảm bảo nội bộ có tài liệu/đào tạo đủ để hiểu sản phẩm mình đang làm (khớp vai trò "dẫn dắt của Team Lead/PM/BA" đã nêu ở Chương VIII mục 8.7).

### 9.7 Đề xuất giải pháp — 3 phương án để lựa chọn

*(Không có phương án nào "đúng tuyệt đối" — mỗi phương án đánh đổi khác nhau giữa tốc độ, chi phí, và tính hệ thống lâu dài. Cần PO/CTO chọn hoặc kết hợp trước khi đưa vào Chương X mục 10.3.)*

**Phương án A — "Vá đúng điểm đau" (nhanh, rẻ, tập trung vận hành)**

Triết lý: chỉ giải quyết đúng 9 vấn đề đã xác định trong biên bản họp kỹ thuật (mục 9.2.1) + các thao tác UX cụ thể nêu ở mục 9.2.2 + viết help doc troubleshooting giống đối thủ (mục 9.3 điểm 1), **chưa xây chuẩn chung cho toàn sản phẩm**. Khớp sát nhất với triết lý "Vận hành là cốt lõi" (Chương VIII mục 8.3) và tốc độ 7/10 (mục 8.4).

| Quý | Việc làm |
|---|---|
| Q1 | Sửa 9 lỗi kỹ thuật trong biên bản họp + lỗi đồng bộ real-time/trạng thái bàn (mục 9.2.1-9.2.2, đã có action plan + đội phụ trách) + viết help doc troubleshooting máy in (tham khảo cấu trúc MISA CukCuk/iPOS, mục 9.3) |
| Q2 | Triển khai Permission Checker chủ động cho đúng luồng tìm máy in (cơ hội vượt mặt đối thủ đã xác nhận, mục 9.3 điểm 4) |
| Q3-Q4 | Theo dõi phản hồi thực tế qua kênh Kinh doanh (Chương VIII mục 8.8); mở rộng mẫu "nhúng hành động khắc phục vào thông báo" (như iPOS) sang lỗi mới phát sinh — không chủ động audit toàn sản phẩm |

*Đánh đổi:* thấy kết quả nhanh nhất, chi phí thấp nhất, nhưng không có chuẩn chung — rủi ro tái diễn đúng vấn đề này ở tính năng mới của Nhóm A/A2/C (Chương X).

**Phương án B — "Chuẩn hóa toàn diện" (đầu tư hệ thống, chậm hơn ở giai đoạn đầu)**

Triết lý: xây chuẩn UX/error-handling áp dụng cho toàn sản phẩm ngay từ đầu, không chỉ vá điểm đau hiện tại.

| Quý | Việc làm |
|---|---|
| Q1 | Audit toàn bộ thông báo lỗi/toast/popup hiện có (không chỉ 9 lỗi trong biên bản họp) + viết bộ chuẩn UX writing chính thức (mục 9.5) + sửa song song 9 lỗi biên bản họp |
| Q2 | Triển khai chuẩn Toast/Popup (mục 9.4) toàn sản phẩm + Permission Checker + bắt đầu đào tạo nội bộ |
| Q3 | Gắn chuẩn vào quy trình Code Review/QA bắt buộc cho mọi tính năng mới (Chương VIII mục 8.6); rà soát đơn giản hóa luồng phức tạp nhất theo phản hồi khối Kinh doanh (mục 8.8) |
| Q4 | Đo lường hiệu quả (ví dụ số lượng phản hồi/ticket liên quan lỗi mơ hồ, nếu có dữ liệu) + điều chỉnh chuẩn |

*Đánh đổi:* giải quyết gốc rễ triệt để nhất, nhưng Q1-Q2 cần nhiều thời gian audit/đồng thuận hơn, có thể làm chậm tốc độ ra tính năng mới nếu không cân đối tốt với triết lý tốc độ 7/10 (Chương VIII mục 8.4).

**Phương án C — "Theo rủi ro, mở rộng dần" (hybrid, cân bằng)**

Triết lý: bắt đầu như Phương án A (vá đúng điểm đau vận hành trước) nhưng có chủ đích rút kinh nghiệm để mở rộng dần thành chuẩn chung (như Phương án B) — không dừng lại ở vá lẻ tẻ, cũng không audit toàn bộ ngay từ đầu.

| Quý | Việc làm |
|---|---|
| Q1 | Sửa 9 lỗi biên bản họp + Permission Checker (ưu tiên cao nhất, cơ hội vượt đối thủ) + help doc troubleshooting |
| Q2 | Từ kinh nghiệm Q1, rút ra mẫu chung (như "chạm để tải lại" của iPOS) → viết bản nháp chuẩn UX writing + khung Toast/Popup, **thử nghiệm trên 2-3 tính năng mới đang phát triển ở Nhóm A2** (Chương X mục 10.2) trước khi bắt buộc toàn sản phẩm |
| Q3 | Chốt chuẩn chính thức dựa trên kết quả thử nghiệm Q2, gắn vào Code Review/QA (Chương VIII mục 8.6) |
| Q4 | Audit lại màn hình cũ theo chuẩn mới, ưu tiên màn hình nhiều lượt dùng nhất trước + đào tạo nội bộ |

*Đánh đổi:* cân bằng giữa tốc độ (không chặn Q1-Q2 để audit toàn bộ trước) và tính hệ thống (không dừng ở vá lẻ tẻ như Phương án A) — nhưng đòi hỏi kỷ luật thực hiện đúng lộ trình 4 quý, không bị cuốn theo việc phát sinh.

### 9.8 Bảng so sánh 3 phương án

| Tiêu chí | A — Vá điểm đau | B — Chuẩn hóa toàn diện | C — Hybrid theo rủi ro |
|---|---|---|---|
| Tốc độ thấy kết quả | Nhanh nhất | Chậm nhất (ở Q1-Q2) | Trung bình |
| Chi phí/nguồn lực | Thấp nhất | Cao nhất | Trung bình |
| Rủi ro tái diễn ở tính năng mới | Cao nhất (không có chuẩn chung) | Thấp nhất | Thấp |
| Khớp triết lý tốc độ 7/10 (Chương VIII mục 8.4) | Khớp hoàn toàn | Rủi ro lệch nếu làm cứng nhắc | Khớp tốt nhất (nhanh + có hệ thống) |

**Lưu ý:** tài liệu này không tự chốt phương án — đây là quyết định cần PO/CTO đưa ra. Nếu phải đưa ra một gợi ý dựa trên các dữ kiện đã nêu, Phương án C khớp sát nhất với triết lý vận hành/tốc độ đã thống nhất ở Chương VIII, nhưng cả 3 đều là lựa chọn hợp lệ tùy mức ưu tiên thực tế của PO/CTO.

### 9.9 Rủi ro & lưu ý chung cho cả 3 phương án

1. **Môi trường test hiện tại chưa mô phỏng đúng tải thực tế** (mục 9.2.1) — dù chọn phương án nào, cần bổ sung kịch bản stress test nhiều thiết bị đồng thời (đã có trong action plan biên bản họp, mục 09) trước khi coi bất kỳ lỗi nào trong mục 9.2 là "đã xử lý xong".
2. **Phản hồi CSKH hiện tại (mục 9.2.4) cũng cần sửa song song với sản phẩm** — nếu chỉ sửa lỗi trong app mà đội CSKH vẫn trả lời bằng mẫu chung chung cho mọi complaint khác nhau, vấn đề "thông báo mơ hồ, thiếu hướng dẫn cụ thể" vẫn tồn tại ở kênh hỗ trợ dù sản phẩm đã cải thiện — nên đưa vào phạm vi của bất kỳ phương án nào ở mục 9.7, không chỉ giới hạn trong UI.
3. **9.3 chỉ chạy nghiên cứu ở mức "quick" (~7 lượt search)** — đủ xác nhận các mẫu hình tồn tại, chưa đủ khẳng định tuyệt đối "đối thủ X không có Y" (ví dụ: không loại trừ khả năng Sapo có tài liệu troubleshooting máy in nhưng không nổi bật trên kết quả tìm kiếm). Google Play review của chính EasyPOS (mục 9.2.4) cũng chưa fetch được do giới hạn kỹ thuật — chỉ có dữ liệu từ App Store.
4. Dù chọn phương án nào, cần đồng bộ với lộ trình chung ở Chương X mục 10.3 — không nên xếp lịch Chương IX độc lập, tách rời roadmap tính năng.

> **Lưu ý về phạm vi:** chương này là khung nguyên tắc + phương án đề xuất dựa trên quan sát của hongbt, bằng chứng từ biên bản họp kỹ thuật, và nghiên cứu cạnh tranh — **chưa phải chuẩn thiết kế hay lộ trình đã được team Product/Design/CTO xác nhận** — cần một buổi thảo luận riêng để chọn phương án và chốt chi tiết trước khi áp dụng chính thức (xem Chương VII mục 14).

---

## Chương X. Đề xuất giải pháp & Lộ trình phát triển EasyPOS 2027

*(Chương tổng hợp — kết nối lại toàn bộ cơ sở nghiên cứu ở Chương II-IV và Chương VIII thành một đề xuất giải pháp + lộ trình thực thi duy nhất. Đây là bước tổng hợp cuối cùng theo cấu trúc: nghiên cứu đối thủ (Chương II) → nghiên cứu thị trường (Chương III) → đánh giá hiện trạng EasyPOS so với đối thủ (Chương IV, Chương V mục 5.1) → **giải pháp & lộ trình đề xuất (chương này)**. Không có số liệu/phát hiện mới ở đây — mọi con số đều trỏ ngược về chương gốc đã trích nguồn.)*

### 10.1 Tóm tắt cơ sở đề xuất

**Từ nghiên cứu đối thủ (Chương II):** EasyPOS hiện nhỏ hơn cả 6 đối thủ nghiên cứu (44.483 KH so với KiotViet 300.000+, Chương II mục 2.7) — không thể cạnh tranh "Top 1 toàn thị trường" ngắn-trung hạn, nên chọn chiến lược **Top 1 theo ngách** (mục 2.9). MISA là đối thủ có cấu trúc công ty gần nhất (công ty kế toán sở hữu POS, giống Softdreams) nên là chuẩn tham chiếu chính khi khai thác lợi thế hệ sinh thái; KiotViet là chuẩn tham chiếu về tốc độ phủ tính năng và mô hình "biến tuân thủ thuế thành dịch vụ miễn phí giữ chân khách". F&B là ngách cạnh tranh gắt nhất (4 đối thủ chuyên sâu — KiotViet, MISA CukCuk, POS365, iPOS — mục 2.8/2.13), nên không chọn làm mặt trận chính.

**Từ nghiên cứu thị trường (Chương III):** phân khúc "Khác"/bán lẻ đa ngành có current value lớn nhất (30.964 KH, 69,6% tổng khách EasyPOS) và unrealised value lớn nhất tuyệt đối (~3,2-6 triệu cơ sở) — được hongbt xác nhận lại là ưu tiên số 1 (17/11/2026, mục 3.2.1). F&B đứng sau về UV (~308.000-329.000) nhưng cạnh tranh gắt hơn. Karaoke có UV khiêm tốn (~12.700) nhưng số liệu đáng tin cậy nhất (Bộ VHTTDL) và ít cạnh tranh nhất — vẫn là lựa chọn "dễ bán" rủi ro thấp. Xăng dầu và Hồ bơi bị hạ ưu tiên theo chỉ đạo 17/11/2026 vì thị phần/dung lượng không cao so với bán lẻ.

**Từ đánh giá hiện trạng EasyPOS so với đối thủ (Chương IV, Chương V mục 5.1):** 3 khoảng trống nghiệp vụ rõ nhất, xếp theo mức độ "tiêu chuẩn tối thiểu thị trường" đã bị bỏ lỡ:
1. **MXH Facebook/Instagram** — "chưa có" trong khi 5/6 đối thủ đã có kết nối Fanpage cơ bản từ lâu (mục 4.3) — rủi ro mất khách cao nhất vì đây gần như chuẩn tối thiểu.
2. **CRM/ERP/loyalty** — "chưa có" trong khi 6/6 đối thủ đã có module CRM + loyalty cơ bản (mục 4.2) — tiêu chuẩn tối thiểu thứ hai bị bỏ lỡ.
3. **Quản lý chuỗi/đa chi nhánh** — mới dừng ở "tạo chi nhánh", chưa điều chuyển kho được, trong khi KiotViet/Sapo/MISA eShop đã có quy trình hoàn chỉnh (mục 4.1).

Ngược lại, EasyPOS đã đóng gần hết gap TMĐT (Shopee/Lazada/TikTok Shop) và đơn vị vận chuyển (8/9 đối tác) — đây là nền đã vững, không cần đầu tư thêm nhiều.

### 10.2 Giải pháp đề xuất theo nhóm ưu tiên (tổng hợp từ Chương V, VI, VIII)

| Nhóm | Hạng mục chính | Vì sao ưu tiên ở mức này |
|---|---|---|
| **A — Bắt kịp thị trường** (mục 5.2) | MXH FB/IG, Zalo OA (Phase 0-4), Food app Be/Grab/Green, ĐVVC Green, HRM chấm công cơ bản | Rủi ro mất khách nếu không làm — đây là tiêu chuẩn tối thiểu 5-6/6 đối thủ đã có |
| **A2 — Bán lẻ đa ngành** (mục 5.2b, mới 17/11) | AI dự báo tồn kho/gợi ý nhập hàng; đổi trả hàng "thực chiến"; biến thể+IMEI/Serial; công nợ phải trả/thu | Đúng phân khúc CV/UV lớn nhất (mục 10.1) + cơ hội vượt mặt đối thủ đúng lúc họ còn làm sơ sài (AI tồn kho) |
| **B — Mở rộng nền tảng** (mục 5.3) | Open API, thiết bị chuyên dụng (CFD/KDS/cân) | Không gấp bằng A/A2 nhưng cần cho tăng trưởng dài hạn, đã có nhu cầu thực tế xác nhận |
| **C — Khác biệt hóa** (mục 5.4) | Self-service kiosk, OTA khách sạn, Trợ lý Agentic AI (xem Chương VI), sân thể thao, hồ bơi (hạ ưu tiên) | Tiềm năng cao nhưng rủi ro/độ khó cao hơn — cần làm rõ từng mục trước khi cam kết lịch |
| **D — Ý tưởng mới** (mục 5.5) | Truy xuất nguồn gốc (mốc pháp lý 7/2027), BNPL nhập hàng NCC | Độ tin cậy thấp hơn A/B/C (mới quét 1 vòng) — 2 ý này đáng nghiên cứu sâu hơn trước, phần còn lại không nên theo đuổi lúc này |
| **Tổ chức & vận hành** (Chương VIII) | Squad F&B/OmniChannel/Nền tảng (mục 8.5); 500 test case tự động/10 suite + KPI QA (mục 8.6); đánh giá nhân sự hàng tháng (mục 8.7) | Nền tảng tổ chức/chất lượng chạy song song toàn bộ roadmap trên, không phải một giai đoạn riêng |

Áp dụng xuyên suốt: **triết lý tốc độ 7/10** (Chương VIII mục 8.4) — ưu tiên ra bản đo được phản hồi thực tế hơn là hoàn thiện tuyệt đối, trừ phân hệ Vận hành cốt lõi (mục 8.3) không được để ảnh hưởng.

### 10.3 Đề xuất lộ trình theo quý năm 2027

> ⚠️ **Đây là đề xuất sắp xếp sơ bộ của tài liệu này, dựa trên mức độ rủi ro/urgency đã phân tích ở các chương trên — chưa phải lịch đã được PO/CTO chốt.** Cần họp ưu tiên hóa để xác nhận hoặc điều chỉnh (xem Chương VII mục 13, Chương VIII mục 8.8).

**Quý 1/2027 — Vá các tiêu chuẩn tối thiểu còn thiếu + đặt nền QA/tổ chức**
- **Ổn định vận hành theo 2 nhóm khách hàng chính** (Kinh doanh phản ánh, 30/12/2026) — ưu tiên trước các hạng mục tính năng mới bên dưới, đúng tinh thần Vận hành cốt lõi (mục 8.3):
  1. Khách bán lẻ thuần POS, chủ yếu F&B: cần **KDS ổn định** + luồng bán hàng local/offline hoạt động ổn định.
  2. Khách bán combo cả hóa đơn, chủ yếu TMĐT: cần tích hợp **EasyPOS-EcomBridge (EP-EB) ổn định**, kho/tồn chuẩn — hiện tại **hóa đơn đầu vào** đang là điểm bất ổn nhất theo phản ánh thực tế.
- Nhóm A: MXH Facebook/Instagram (kết nối Fanpage + inbox hợp nhất trước, mục 4.3), tiếp tục Zalo OA Phase 1-2, bổ sung Green vào Food app + ĐVVC.
- Khởi động ngay (không chờ quý nào, theo BBH mục 8.6): 500 test case tự động/10 suite, KPI automation cho QA, chuẩn hóa quy trình Release/Hotfix Mobile.
- Bắt đầu tái cấu trúc Squad (mục 8.5) song song.
- HRM chấm công cơ bản: tiếp tục hoàn thiện phần đang làm.

**Quý 2/2027 — Nhóm A2 (bán lẻ) + nền tảng mở rộng**
- Xác nhận với PO/CTO tình trạng hiện tại của EasyPOS cho 2 mục ưu tiên cao nhất của Nhóm A2 (AI dự báo tồn kho, quy trình đổi trả) — điều kiện tiên quyết trước khi code (mục 5.2b).
- Triển khai: quy trình đổi trả "thực chiến" (tham khảo MISA), xác nhận/hoàn thiện biến thể+IMEI, bắt đầu prototype AI dự báo tồn kho.
- Nhóm B: Open API, thiết bị chuyên dụng còn thiếu (CFD, KDS, loại cân thứ 2).
- CRM/ERP: module CRM + loyalty cơ bản (tiêu chuẩn tối thiểu 6/6 đối thủ đã có, mục 4.2) — nên làm sớm vì gap này ảnh hưởng mọi ngành hàng, không riêng bán lẻ.
- Zalo OA Phase 3 (bán hàng qua kênh Zalo) — rủi ro cao nhất trong 4 phase nên làm sau khi Phase 1-2 ổn định.

**Quý 3/2027 — Quản lý chuỗi + chuẩn bị Nhóm C**
- Quản lý chuỗi/đa chi nhánh: quy trình điều chuyển kho (tham khảo Sapo: Nháp→Duyệt→Nhận hàng), phân quyền theo chi nhánh (tham khảo KiotViet/MISA), báo cáo tổng hợp đa chi nhánh — gap nghiệp vụ còn lại cuối cùng trong 3 gap chính ở mục 10.1.
- Agentic AI: hoàn thành 5 phần chuẩn bị theo yêu cầu CTO (mục 6.2) — đặt ngữ cảnh cụ thể, pilot nhỏ, tính chi phí vận hành — TRƯỚC khi quyết định đầu tư tiếp, không đưa thẳng vào roadmap chắc chắn.
- Bắt đầu làm rõ phạm vi/mức đầu tư cho OTA khách sạn và self-service kiosk (còn thiếu nghiên cứu, mục 5.4) — chưa cam kết triển khai trong quý này.
- Dược, Vàng bạc, Dịch vụ vận chuyển: nếu còn dư nguồn lực, nghiên cứu tính năng cần thiết sâu hơn (mục 3.4 điểm 5, Chương VII mục 5).

**Quý 4/2027 — Nhóm D ưu tiên + tổng kết, chuẩn bị 2028**
- Nếu Agentic AI pilot (Q3) cho kết quả tích cực: mở rộng có kiểm soát; nếu không, dừng lại đúng tinh thần "thất bại sớm, sửa sớm" (mục 8.4).
- Truy xuất nguồn gốc nông sản: ưu tiên vì mốc pháp lý bắt buộc 1/7/2027 đã cận kề — nên bắt đầu sớm hơn nếu nguồn lực cho phép, chậm nhất phải xong nghiên cứu/thiết kế trong quý này.
- BNPL nhập hàng từ NCC: tiếp tục nghiên cứu sâu + xác nhận nhu cầu thực tế (chưa ai ở VN làm — cơ hội thật, nhưng chưa kiểm chứng nhu cầu).
- Tổng kết năm, đối chiếu phản hồi thực địa từ khối Kinh doanh (mục 8.8) với các gap đã xác định qua nghiên cứu web, chuẩn bị kế hoạch 2028.

### 10.4 Rủi ro & phụ thuộc chính cần theo dõi

1. **2 mục ưu tiên cao nhất của Nhóm A2 (AI tồn kho, đổi trả) phụ thuộc vào việc PO/CTO xác nhận hiện trạng EasyPOS** — nghiên cứu web chỉ biết đối thủ có gì (mục 5.2b) — có thể trễ lịch Quý 2 nếu xác nhận chậm.
2. **Agentic AI (Quý 3) có rủi ro cao nhất về ROI** — chưa rõ ai trả chi phí vận hành (câu hỏi gốc của CTO, mục 6.1) — cần giữ đúng tinh thần "chuẩn bị trước, không cam kết ngay".
3. **Mốc pháp lý truy xuất nguồn gốc (1/7/2027) là deadline cứng duy nhất trong toàn bộ roadmap** — nếu nguồn lực Q1-Q3 bị dồn hết vào Nhóm A/A2, cần cảnh báo sớm nguy cơ trễ mốc này.
4. **Phần lớn số liệu thị trường/đối thủ trong tài liệu là ước tính bậc độ lớn, không phải số chính xác tuyệt đối** (Chương III mục 3.1, Chương II mục 2.8) — lộ trình trên nên được xem là định hướng ưu tiên, không phải cam kết về kết quả định lượng.
5. **Sapo vẫn chưa có deep-dive riêng** (Chương VII mục 9) — nếu quyết định đầu tư lớn cạnh tranh trực tiếp với Sapo (đối thủ gần nhất về tư duy tổ chức, Chương II mục 2.2), nên bổ sung nghiên cứu này trước.
6. **Chuẩn UX/thông báo lỗi (Chương IX) chưa được xác nhận chính thức** — nếu các tính năng mới ở Nhóm A/A2/C (Q1-Q3) được triển khai trước khi chuẩn này chốt, rủi ro là chính các tính năng mới đó lại tiếp tục mắc đúng vấn đề "thông báo lỗi mơ hồ" đã nêu — nên ưu tiên chốt khung nguyên tắc ở Chương IX mục 9.5 sớm trong Quý 1, song song với Nhóm A, thay vì để riêng.

### 10.5 Kết luận

EasyPOS không cạnh tranh được bằng quy mô (nhỏ hơn cả 6 đối thủ nghiên cứu) hay bằng giá (làn sóng miễn phí 2025 của MISA/Sapo/KiotViet đã vô hiệu hóa lợi thế giá ở phân khúc "Khác"). Con đường khả thi là: (1) vá nhanh các tiêu chuẩn tối thiểu đang thiếu (MXH, CRM/ERP, chuỗi) để không tiếp tục mất khách vào tay đối thủ, (2) dồn lực vào đúng phân khúc có CV/UV lớn nhất và ít rào cản nhất — bán lẻ đa ngành, với các tính năng cụ thể đối thủ còn làm sơ sài (AI tồn kho), và (3) khai thác lợi thế cấu trúc duy nhất mà EasyPOS/Softdreams có — hệ sinh thái kế toán-hóa đơn tích hợp sẵn, giống mô hình MISA nhưng với tổ chức linh hoạt hơn (gần với đánh giá của Ban lãnh đạo về Sapo, Chương II mục 2.2) — thay vì chạy đua trực diện ở F&B hay quy mô nhân sự bán hàng, nơi các đối thủ VC-backed (KiotViet) hoặc có hàng nghìn nhân sự (Sapo, MISA) đã đi trước quá xa.

---

## Phụ lục. Danh mục nguồn nghiên cứu

| # | Nghiên cứu | Loại | Ngày | Đường dẫn |
|---|---|---|---|---|
| 1 | Quản lý chuỗi/đa chi nhánh | Competitive | 12/11/2026 | [`docs/quan-ly-chuoi-chi-nhanh/research`](../quan-ly-chuoi-chi-nhanh/research/competitive-quan-ly-chuoi-chi-nhanh/research.md) |
| 2 | CRM & ERP | Competitive | 12/11/2026 | [`docs/crm-erp/research`](../crm-erp/research/competitive-crm-erp/research.md) |
| 3 | MXH Facebook & Instagram | Competitive | 12/11/2026 | [`docs/mxh-facebook-instagram/research`](../mxh-facebook-instagram/research/competitive-mxh-facebook-instagram/research.md) |
| 4 | MXH Zalo OA | Competitive | 05/11/2026 | [`docs/zalo-oa/research`](../zalo-oa/research/competitive-tich-hop-zalo-oa/research.md) |
| 5 | Quản lý sân tập thể thao/hồ bơi | Competitive | 12/11/2026 | [`docs/quan-ly-san-tap-ve-boi/research`](../quan-ly-san-tap-ve-boi/research/competitive-quan-ly-san-tap-ve-boi/research.md) |
| 6 | Quy mô thị trường: F&B/Khách sạn/Dược | Market | 12/11/2026 | [`docs/vn-market-sizing/research/market-vietnam-market-size-fnb-hotel-pharmacy`](../vn-market-sizing/research/market-vietnam-market-size-fnb-hotel-pharmacy/research.md) |
| 7 | Quy mô thị trường: Xăng dầu/Vàng bạc/Vận chuyển | Market | 12/11/2026 | [`docs/vn-market-sizing/research/market-vietnam-market-size-gas-jewelry-transport`](../vn-market-sizing/research/market-vietnam-market-size-gas-jewelry-transport/research.md) |
| 8 | Quy mô thị trường: Spa/Karaoke/Bida/Hộ kinh doanh | Market | 12/11/2026 | [`docs/vn-market-sizing/research/market-vietnam-market-size-spa-karaoke-billiard`](../vn-market-sizing/research/market-vietnam-market-size-spa-karaoke-billiard/research.md) |
| 9 | Tính năng tiềm năng: Tài chính nhúng | Market | 13/11/2026 | [`docs/tinh-nang-tiem-nang/research/market-tai-chinh-nhung`](../tinh-nang-tiem-nang/research/market-tai-chinh-nhung/research.md) |
| 10 | Tính năng tiềm năng: AI/computer vision | Market | 13/11/2026 | [`docs/tinh-nang-tiem-nang/research/market-ai-computer-vision`](../tinh-nang-tiem-nang/research/market-ai-computer-vision/research.md) |
| 11 | Tính năng tiềm năng: Xu hướng toàn cầu | Market | 13/11/2026 | [`docs/tinh-nang-tiem-nang/research/market-xu-huong-global`](../tinh-nang-tiem-nang/research/market-xu-huong-global/research.md) |
| 12 | Quy mô & thị phần đối thủ | Market | 14/11/2026 | [`docs/so-sanh-doi-thu/research/market-quy-mo-thi-phan-doi-thu`](../so-sanh-doi-thu/research/market-quy-mo-thi-phan-doi-thu/research.md) |
| 13 | Deep-dive: MISA (eShop/CukCuk/AMIS) | Competitive | 16/11/2026 | [`docs/so-sanh-doi-thu/research/competitive-misa`](../so-sanh-doi-thu/research/competitive-misa/research.md) |
| 14 | Deep-dive: KiotViet | Competitive | 16/11/2026 | [`docs/so-sanh-doi-thu/research/competitive-kiotviet`](../so-sanh-doi-thu/research/competitive-kiotviet/research.md) |
| 15 | Deep-dive: iPOS.vn | Competitive | 16/11/2026 | [`docs/so-sanh-doi-thu/research/competitive-ipos`](../so-sanh-doi-thu/research/competitive-ipos/research.md) |
| 16 | Kiểm chứng số liệu tài chính BBH (KiotViet/Sapo/iPOS/MISA) | Market | 17/11/2026 | [`docs/so-sanh-doi-thu/research/market-xac-minh-tai-chinh-bbh`](../so-sanh-doi-thu/research/market-xac-minh-tai-chinh-bbh/research.md) |
| 17 | Tính năng bán lẻ đa ngành (phân khúc "Khác") | Competitive | 17/11/2026 | [`docs/ban-le/research/competitive-tinh-nang-ban-le`](../ban-le/research/competitive-tinh-nang-ban-le/research.md) |
| 18 | UX xử lý lỗi, Toast/Popup, troubleshooting máy in (đối thủ VN + benchmark Square/Toast POS) | Competitive | 19/11/2026 | [`docs/ux-loi/research/competitive-ux-xu-ly-loi`](../ux-loi/research/competitive-ux-xu-ly-loi/research.md) |

Cộng với: Báo cáo cạnh tranh nội bộ EasyPOS 2025 (BÁO CÁO EASYPOS.pptx, 157 slide, Phòng Kinh doanh — xem Chương IX mục 9.2.3); Báo cáo "EasyPOS vs iPOS FABi" (25 slide, nội bộ, không rõ ngày — xem Chương IX mục 9.2.2); Voice Order v3 — Confluence EPB-24170 (23/10/2026); Biên bản họp chiến lược sản phẩm & QA với Ban lãnh đạo (17/11/2026, nội bộ — xem Chương VIII); [Biên bản họp kỹ thuật phân hệ Bán hàng/Kết nối thiết bị/In ấn](../luong-in/transcript-cuoc-hop-ky-thuat.md) (19/11/2026, nội bộ — xem Chương IX mục 9.2.1); Review App Store "Easy Pos" by Softdreams (apps.apple.com/vn/app/easy-pos/id1660697226, truy cập 19/11/2026 — xem Chương IX mục 9.2.4).
