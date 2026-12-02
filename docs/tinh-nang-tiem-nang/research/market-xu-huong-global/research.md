---
title: 'market research: Xu hướng POS toàn cầu chưa phổ biến ở Việt Nam'
type: 'market'
topic: 'Quét xu hướng POS/retail toàn cầu (tax-refund, B2B wholesale nhúng, truy xuất nguồn gốc, gig-staffing, subscription) chưa thấy ở POS Việt Nam'
decision: 'Tìm ý tưởng tính năng mới tiềm năng cho EasyPOS ngoài các mảng đã nghiên cứu'
source: 'run (quick, subagents=low, 1 round)'
status: draft
preset: 'quick'
validation: 'normal'
created: '2026-11-13'
updated: '2026-11-13'
---

# Market research: Xu hướng POS toàn cầu chưa phổ biến ở Việt Nam

**Decision this research serves:** Quét các xu hướng POS toàn cầu chưa có ai ở VN làm, để tìm ý tưởng khác biệt hóa mới cho EasyPOS.

> Chạy ở mức "quick" (1 agent, ~17 lượt search), theo yêu cầu người dùng (2026-11-13). Đã loại trừ các mảng nghiên cứu riêng: MXH/CRM-ERP/chuỗi/kiosk/Agentic AI/tài chính nhúng/AI-CV/sân tập-hồ bơi/OTA khách sạn.

## 1. Đa tiền tệ / tax-refund-at-POS cho khách du lịch

Global: Shopify POS có app "Planet" (tax-free shopping) tích hợp thẳng vào thiết bị POS tại ~30 nước — nhân viên tạo form hoàn VAT ngay trên máy, hoàn tiền 72h hoặc <1 phút; tương tự Vatfree.com, Global Blue, PIE VAT. Lưu ý: Nhật Bản từ 1/11/2026 chuyển sang mô hình "mua full giá, hoàn thuế sau tại sân bay" — xu hướng đang thay đổi nhanh ở global.

VN: KiotViet **đã có** đa tiền tệ/đa ngôn ngữ (20+ loại tiền, quy đổi tỷ giá) — đã fetch trực tiếp xác nhận đây chỉ là quy đổi giá/tiền thối lại, **KHÔNG có cơ chế hoàn thuế VAT**. Vậy: đa tiền tệ cơ bản đã có (KiotViet), nhưng tax-refund-at-POS kiểu Planet/Global Blue thì chưa ai ở VN làm.

## 2. B2B wholesale marketplace nhúng trong POS

Global: Faire tích hợp trực tiếp vào 4 POS lớn nhất (Shopify, Square, Clover, Lightspeed) — ~75.000 nhà bán lẻ sync hàng sỉ thẳng vào POS, >10 triệu sản phẩm. Ankorstore có API/connector tương tự.

VN: có VinShop (One Mount) và Telio — nhưng là app đặt hàng sỉ **độc lập** (chủ tạp hóa tải app riêng), **không tích hợp vào POS** (KiotViet/Sapo/Nhanh.vn) như cách Faire nhúng vào Square/Shopify. Khoảng trống thật: "marketplace sỉ nhúng thẳng vào màn hình nhập hàng của POS" — mô hình app riêng (VinShop/Telio) đã có rồi, nhưng chưa ai nhúng vào chính phần mềm POS.

## 3. ESG / truy xuất nguồn gốc trên POS

VN đang có bước đi lớn tầm quốc gia: Bộ Nông nghiệp & Môi trường vừa ra mắt "Hệ thống truy xuất nguồn gốc nông sản Việt Nam" (traceviet.mae.gov.vn), pilot từ 1/1/2026 (sầu riêng), **bắt buộc toàn bộ nông sản xuất/nhập khẩu từ 1/7/2027**. Hệ thống do Bộ Công an cấp mã QR, tách biệt với phần mềm POS thương mại. Sapo/Haravan chỉ tích hợp QR để **thanh toán** (VietQR/VNPay), không tìm thấy tích hợp QR truy xuất nguồn gốc vào POS bán lẻ. Về ESG dashboard nói chung (carbon tracking...): chỉ có phần mềm ESG enterprise (Sweep, Infor, IBM Envizi) cho doanh nghiệp lớn — tín hiệu yếu cho SME, không liên quan POS bán lẻ.

**Khoảng trống rõ: sắp có quy định bắt buộc (7/2027) nhưng chưa POS thương mại nào (KiotViet/Sapo/Nhanh.vn) tích hợp sẵn quét/hiển thị/khai báo truy xuất nguồn gốc cho hộ kinh doanh nhỏ.**

## 4. Gig/part-time staffing marketplace tích hợp POS

Global: Instawork (Mỹ) — nền tảng gig-staffing cho F&B/bán lẻ, tích hợp với StaffMate Online để nhà hàng thấy chung ca nhân viên cố định + gig; AI chấm điểm kỹ năng nhân viên (vận hành POS, quản lý tồn kho...). Không tìm thấy Clover/Toast/Square có marketplace tuyển gig-staff **tích hợp trực tiếp** vào chính app POS (Toast chỉ tích hợp giao hàng DoorDash/Uber Direct, không phải tuyển nhân sự). VN: không tìm thấy bằng chứng nào — ý tưởng có thật ở global nhưng còn khá non (Instawork đứng riêng, tích hợp lỏng lẻo).

## 5. Subscription/membership bán qua POS cho khách hàng cuối

Square: có recurring payment qua Square Online Checkout, cho phép thu phí định kỳ ngay tại POS vật lý, nhưng cộng đồng Square xác nhận **không có** "membership feature" chuyên biệt — merchant phải lách bằng recurring invoice. Shopify có sẵn subscription billing + membership tốt hơn. Báo cáo 2026 nói "subscription-based deployment" là phân khúc tăng nhanh nhất — nhưng đây là mô hình kinh doanh SaaS của nhà cung cấp POS (merchant trả phí), **không phải** tính năng "bán gói hội viên trả định kỳ cho khách hàng cuối". Tín hiệu còn khá mờ (ngay Square cũng thiếu); VN không có bằng chứng.

## 6. Xu hướng khác tìm được (tham khảo, không khuyến nghị sâu)

- BNPL nhúng vào thiết bị POS: Fiserv + Klarna tích hợp vào máy Clover, target 3,5 triệu terminal đầu 2026 (gần với mảng tài chính nhúng đã nghiên cứu riêng).
- AI agent trong POS: Toast có "Sous Chef" (AI assistant) và "ToastIQ" (dynamic pricing, tự quản lý tồn kho/lịch nhân sự) — gần với Agentic AI đã loại trừ.
- Loyalty blockchain/NFT-based: tín hiệu rất sớm, chưa đủ cụ thể để khuyến nghị.

## Notable findings

- **Realistic & relevant nhất:**
  1. **Tax-refund-at-POS cho khách du lịch** — VN đang đón dòng khách quốc tế lớn, KiotViet mới chỉ làm đa tiền tệ cơ bản, chưa ai làm hoàn thuế ngay tại POS.
  2. **Truy xuất nguồn gốc tích hợp sẵn trong POS** — mốc bắt buộc pháp lý 7/2027 cho nông sản, chưa POS thương mại nào tích hợp — cơ hội đi trước đáp ứng compliance cho chợ/siêu thị mini/cửa hàng thực phẩm.
- **Khá thực tế nhưng cần kiểm chứng nhu cầu thêm:** B2B wholesale marketplace nhúng trong POS (giống Faire) — nên là "tích hợp NCC sỉ ngay trong màn hình nhập hàng" thay vì xây marketplace riêng từ đầu.
- **Chưa hợp/còn quá sớm cho SME VN:** gig-staffing marketplace tích hợp POS (thị trường lao động thời vụ VN chưa có nền tảng tương đương, rủi ro xây mà không ai dùng); subscription/membership bán cho khách hàng cuối qua POS (tín hiệu global còn yếu, VN chưa thấy nhu cầu rõ).

## Nguồn

- [Planet Tax Free Shopping for Shopify POS](https://www.weareplanet.com/news/planet-tax-free-shopping-shopify-pos-global-retailers)
- [Vatfree.com Shopify app](https://apps.shopify.com/vatfree)
- [Global Blue Tax Free Shopify app](https://apps.shopify.com/global-blue)
- [PIE VAT Shopify app](https://apps.shopify.com/pie-vat)
- [Shopify: International POS cross-border 2026](https://www.shopify.com/blog/international-pos)
- [Japan tax-free shopping rules change Nov 2026](https://www.japan-guide.com/news/tax-free-shopping.html)
- [Japan switches to refund system Nov 1](https://fooddrinklife.com/japan-switches-to-a-refund-system/)
- [KiotViet: thanh toán đa tiền tệ, đa ngôn ngữ](https://www.kiotviet.vn/thanh-toan-da-tien-te-da-ngon-ngu-linh-hoat-tien-loi-ngay-tren-phan-mem-kiotviet/)
- [Square: Guide to Selling Wholesale](https://squareup.com/gb/en/the-bottom-line/operating-your-business/selling-wholesale)
- [Faire Launches Lightspeed Integration](https://www.faire.com/news/2026-03-31-faire-launches-lightspeed-integration)
- [Faire + Lightspeed X-Series setup guide](https://x-series-support.lightspeedhq.com/hc/en-us/articles/49639900496283-Setting-up-Faire-with-Retail-POS-X-Series)
- [Ankorstore: integrate via connectors/API](https://support.ankorstore.com/articles/6066756597-integrate-your-store-with-plug-and-play-connectors-or-ankorstore-s-api)
- [Ra mắt Hệ thống truy xuất nguồn gốc nông sản VN — Tuổi Trẻ](https://tuoitre.vn/ra-mat-he-thong-truy-xuat-nguon-goc-nong-san-viet-nam-20251226175935711.htm)
- [Ra mắt Hệ thống truy xuất nguồn gốc — Bộ KH&CN](https://mst.gov.vn/ra-mat-he-thong-truy-xuat-nguon-goc-nong-san-viet-nam-197251226211258661.htm)
- [VN vận hành hệ thống truy xuất nguồn gốc — VnExpress](https://vnexpress.net/viet-nam-van-hanh-he-thong-truy-xuat-nguon-goc-nong-san-4998700.html)
- [Sapo tích hợp QR Code (VNPay) — VnExpress](https://vnexpress.net/sapo-tich-hop-qr-code-rut-ngan-thoi-gian-thanh-toan-con-3-giay-3843700.html)
- [Instawork: Best Retail Staffing Apps 2026](https://www.instawork.com/blog/retail-staffing-apps)
- [Instawork: Restaurant Staffing Software](https://www.instawork.com/blog/restaurant-staffing-softwares)
- [Pizza Marketplace: QSR gig-worker partnership](https://www.pizzamarketplace.com/news/partnership-helps-qsrs-plug-gig-workers-into-empty-shifts/)
- [Square Community: Subscription/Membership](https://community.squareup.com/t5/Archived-Discussions-Read-Only/Is-it-possible-to-set-up-recurring-subscription-membership/m-p/147849)
- [Shopify: Subscription Ecommerce Platforms](https://www.shopify.com/blog/subscription-ecommerce-platform)
- [Toast POS Integrations Guide 2026](https://pos.toasttab.com/blog/on-the-line/toast-pos-integrations)
- [ConnectPOS: 5 POS Tech Trends 2026](https://www.connectpos.com/5-pos-technology-trends-to-look-for/)
- [Fiserv/Klarna BNPL on Clover](https://finance.yahoo.com/economy/policy/articles/next-chapter-buy-now-pay-131200336.html)
- [OpenLoyalty: Loyalty Program Trends 2026](https://www.openloyalty.io/insider/loyalty-software-trends)
- [VinShop giới thiệu](https://vinid.net/tin-tong-hop/gioi-thieu-app-vinshop-la-gi-app-vinshop-dung-de-lam-gi)
- [Telio/VinShop B2B wholesale VN](https://vietnambiz.vn/cuoc-chien-ga-khong-lo-nguoi-ti-hon-trong-cac-cua-hang-tap-hoa-quen-thuoc-cua-nguoi-viet-20210127130957819.htm)
- [ComplianceQuest ESG software](https://www.compliancequest.com/esg-sustainability-tracking-software/)

> Lưu ý phương pháp: không nghiên cứu giá/phí.
