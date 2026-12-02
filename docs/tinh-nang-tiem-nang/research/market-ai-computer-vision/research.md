---
title: 'market research: AI / computer vision trong POS'
type: 'market'
topic: 'AI/computer vision trong POS — nhận diện SP không mã vạch, dự báo tồn kho, tự động đặt hàng NCC, chống thất thoát'
decision: 'Tìm ý tưởng tính năng mới tiềm năng cho EasyPOS ngoài các mảng đã nghiên cứu (voice/Agentic AI, self-service kiosk đã nghiên cứu riêng)'
source: 'run (quick, subagents=low, 1 round)'
status: draft
preset: 'quick'
validation: 'normal'
created: '2026-11-13'
updated: '2026-11-13'
---

# Market research: AI / computer vision trong POS

**Decision this research serves:** Tìm ý tưởng tính năng AI/computer-vision mới cho EasyPOS, phân biệt cái gì đã chín (nên làm) và cái gì còn hype (chưa nên đầu tư).

> Chạy ở mức "quick" (1 agent, ~19 lượt search), theo yêu cầu người dùng (2026-11-13).

## 1. Computer vision tại quầy (nhận diện SP không mã vạch)

**Quốc tế đã trưởng thành nhưng rủi ro cao ở quy mô toàn cửa hàng:** Amazon Just Walk Out (camera + RFID, 360+ địa điểm, 5 nước) đã **rút khỏi** chuỗi Amazon Fresh (siêu thị thường) để chuyển sang smart cart — cho thấy mô hình "walk out toàn phần" khó mở rộng vào bán lẻ truyền thống. Mashgin (camera 3D đa góc, >1.000 địa điểm) vẫn sống khỏe ở quy mô nhỏ hơn (cửa hàng tiện lợi, căng tin). Trigo (đối tác Tesco) còn sống; **Grabango đã đóng cửa 10/2024** vì không gọi được vốn — rủi ro tài chính cao của mảng cashierless toàn phần.

**VN đã có vendor nhỏ làm phiên bản thu nhỏ:** VietPOS — "Vision AI Kiosk + Packing Verify": camera chụp SP (train 8 góc/2 phút/SP), AI so khớp database để tính tiền không cần mã vạch, áp dụng trái cây/bánh mì/hàng rời. Case study tự công bố: Shop Online An Nhiên (giảm khiếu nại sai SP từ 7-8% xuống 1,2%), Mini-mart Hồng Hà (giảm thời gian xếp hàng 15-20 phút xuống 3-5 phút). **Lưu ý: số liệu từ trang marketing vendor, chưa xác minh độc lập.**

## 2. Dự báo nhu cầu/tồn kho bằng AI

- KiotViet: AI tập trung ở KiotViet Hotel (dự báo khách thấp điểm) và Knote (trợ lý giọng nói/ảnh cho HKD nhỏ, vừa đoạt giải Asian Technology Excellence 2026) — không thấy "dự báo số lượng cần nhập hàng" rõ ràng.
- Sapo: trang hỗ trợ nêu "hỗ trợ dự đoán nhu cầu thị trường" + báo cáo ngưỡng tồn kho, nhưng mô tả sơ khai, không có case study cụ thể.
- MISA: rõ nét ở tầng CRM/AMIS (dự báo tỷ lệ rời bỏ khách hàng, dự báo doanh số theo tháng/quý) — không phải tầng POS/nhập hàng.
- Haravan: không tìm thấy bằng chứng.

**Kết luận: không ai trong 4 đối thủ có tính năng "AI dự báo số lượng nhập hàng theo mùa vụ/xu hướng" rõ ràng, độc lập, có case study — khoảng trống thật.**

## 3. Tự động đặt hàng nhà cung cấp (automated reordering)

Không tìm thấy bằng chứng ở KiotViet/Sapo/MISA/Haravan (chỉ có phần mềm quản lý mua hàng thủ công như SmartBiz, Arito). Quốc tế: khái niệm "reorder point" + tự tạo PO đã phổ biến (Lightspeed Retail, ConnectPOS, KORONA POS, IT Retail) nhưng phần lớn vẫn dừng ở "tạo PO tự động trong hệ thống để người duyệt" — **đặt hàng thật sự tự động tới hệ thống NCC (machine-to-machine) ít bằng chứng ngay cả ở quốc tế.**

## 4. Chống thất thoát/gian lận bằng AI tại quầy

**KiotViet xác nhận KHÔNG dùng AI/camera** (đã fetch trực tiếp trang "giải pháp hạn chế thất thoát" — chỉ đối soát tồn kho/barcode truyền thống). Nhưng VN đã có ít nhất 3 vendor nhỏ khác bán giải pháp AI camera: AIVision ("giảm 45% thất thoát sau 6 tháng"), THAPP ("giảm 90% thất thoát gian lận"), MONA ("giảm 15% thất thoát, tăng 20% công suất"). **Số liệu từ marketing vendor, chưa kiểm chứng độc lập** — nhưng cho thấy công nghệ/chi phí đã đủ chín cho SME VN. Quốc tế: AI video analytics giảm shrink tới 34% (March Networks); theo NRF, 43% nhà bán lẻ đang nghiên cứu AI-enabled POS, 31% đã vận hành một phần/toàn phần.

## 5. Khác: Shelf-monitoring & kiểm kho bằng AI camera

VietPOS cũng có "phát hiện kệ trống" (cảnh báo bổ sung hàng real-time) và "kiểm đếm kho/pallet bằng camera AI" — một công ty VN đang làm bộ giải pháp AI camera bán lẻ khá toàn diện.

## Notable findings

- **Thực tế & mới nhất cho EasyPOS**: AI camera chống thất thoát (mục 4) — KiotViet chưa làm, nhưng công nghệ đã chín (3-4 vendor VN nhỏ đang bán) — khoảng trống thật so với 4 đối thủ chính.
- **Khoảng trống rõ nhưng cần build nhiều**: AI dự báo nhập hàng (mục 2) — không ai ở tầng POS/kho làm, MISA mới chỉ ở tầng CRM/doanh số.
- **Gần hype hơn thực tế cho SME VN**: Cashierless toàn cửa hàng kiểu Just Walk Out (mục 1) — ngay Amazon cũng rút, Grabango phá sản; nhưng phiên bản "mini kiosk" 1 điểm cân/đóng gói (kiểu VietPOS) khả thi hơn nhiều — nên tách 2 phiên bản ra khi đánh giá.
- **Chưa đủ bằng chứng tồn tại thật, kể cả quốc tế**: đặt hàng NCC hoàn toàn tự động không người duyệt (mục 3) — rủi ro cao (đặt sai/thừa không ai chặn), ngành vẫn giữ con người trong vòng lặp.
- **Cẩn trọng nguồn**: nhiều số liệu ấn tượng (giảm 45%/90% thất thoát) là tuyên bố tự công bố của vendor, không có báo chí/bên thứ ba xác nhận.

## Nguồn

- [Vision AI Kiosk — VietPOS](https://vietpos.com/tinh-nang/vision-ai-kiosk/)
- [Kiểm đếm kho bằng camera AI — VietPOS](https://vietpos.vn/giai-phap/ai-camera-ban-le/kiem-dem-kho.html)
- [Phát hiện hết hàng trên kệ — VietPOS](https://vietpos.vn/zh/giai-phap/ai-camera-ban-le/phat-hien-ke-trong/)
- [AWS Just Walk Out](https://aws.amazon.com/just-walk-out/)
- [Amazon Just Walk Out improves accuracy](https://www.aboutamazon.com/news/retail/amazon-just-walk-out-improves-accuracy)
- [Amazon removing Just Walk Out — NPR](https://www.npr.org/2024/04/03/1242448552/amazon-remove-walk-out-technology)
- [Mashgin](https://www.mashgin.com/)
- [Mashgin — VentureBeat](https://venturebeat.com/fintech/mashgin-taps-computer-vision-to-improve-checkout-experience)
- [Grabango shutters — CNBC](https://www.cnbc.com/2024/10/09/amazon-just-walk-out-rival-shutters-after-failing-to-secure-funding.html)
- [Tesco x Trigo — The Spoon](https://thespoon.tech/its-official-tesco-is-using-and-investing-in-trigos-cashierless-checkout-tech/)
- [KiotViet Hotel AI — CafeF](https://cafef.vn/kiotviet-hotel-nhanh-chong-dat-duoc-su-pho-bien-nho-theo-duoi-nhung-gia-tri-khac-biet-188241230195054264.chn)
- [KiotViet AI đoạt giải 2026 — CafeF](https://cafef.vn/ai-cua-kiotviet-duoc-vinh-danh-tai-asian-technology-excellence-awards-2026-188260918181815071.chn)
- [Knote app](https://knoteapp.com/)
- [Sapo báo cáo tồn kho](https://support.sapo.vn/bao-cao-ton-kho)
- [Sapo OmniAI](https://www.sapo.vn/omniai.html)
- [MISA AMIS CRM — dự báo rời bỏ/ngày mua tiếp theo](https://amis.misa.vn/226717/tro-ly-ai-du-bao-ty-le-roi-bo-va-ngay-mua-hang-tiep-theo-cua-khach-hang/)
- [MISA AMIS — AI Agent dự báo doanh số](https://amis.misa.vn/256723/ai-agent-du-bao-doanh-so/)
- [Haravan AI Chat](https://www.haravan.com/pages/haravan-ai-chat)
- [KiotViet — giải pháp hạn chế thất thoát](https://www.kiotviet.vn/giai-phap-han-che-toi-da-that-thoat-hang-hoa-trong-kinh-doanh-lp/)
- [AIVision — giảm 45% thất thoát](https://aivision.vn/bai-viet/giam-45-that-thoat-ban-le-nho-ai-camera-phan-tich-ket-qua-thuc-te-sau-6-thang-trien-khai-aivision)
- [MONA — phần mềm kho ứng dụng AI](https://mona.media/phan-mem-quan-ly-kho-hang-ung-dung-ai-giam-15-that-thoat-tang-20-cong-suat/)
- [TH-App](https://th-app.com/)
- [March Networks — Retail Loss Prevention](https://www.marchnetworks.com/industries/retail-security/)
- [ConnectPOS — automated reorder triggers](https://www.connectpos.com/pos-with-inventory-management/)
- [AI-Powered Inventory — osforyour.business](https://www.osforyour.business/retail/ai-powered-inventory-and-supply-management-for-retail)

> Lưu ý phương pháp: không nghiên cứu giá/phí. Case study trên trang vendor là tuyên bố tự công bố, chưa qua xác minh bên thứ ba.
