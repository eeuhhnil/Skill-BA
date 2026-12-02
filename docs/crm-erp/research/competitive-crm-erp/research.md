---
title: 'competitive research: CRM & ERP'
type: 'competitive'
topic: 'CRM & ERP trong phần mềm POS tại Việt Nam — tính năng đối thủ đang đáp ứng'
decision: 'Xác định đối thủ (KiotViet, Sapo, Nhanh.vn, Haravan, POS365, MISA) đã đáp ứng tính năng gì về CRM/ERP để EasyPOS quyết định nên làm gì, vì EasyPOS hiện "chưa có" CRM/ERP/HRM. HRM đã có SRS riêng (docs/tich-hop-hrm) — nghiên cứu này tập trung CRM và ERP/kế toán'
source: 'run (quick, subagents=low, 1 round)'
status: draft
preset: 'quick'
validation: 'normal'
created: '2026-11-12'
updated: '2026-11-12'
---

# competitive research: CRM & ERP

**Decision this research serves:** Xác định đối thủ đang làm gì về CRM (khách hàng/loyalty) và ERP (kế toán/quản trị doanh nghiệp) để EasyPOS quyết định cần xây gì để bắt kịp. HRM không nằm trong phạm vi (đã có SRS riêng tại [`docs/tich-hop-hrm/srs`](../../../tich-hop-hrm/srs/srs.md)).

> Chạy ở mức "quick" (1 round, 1 agent, ~19 lượt search) theo yêu cầu người dùng (2026-11-12) — digest gốc của agent, đã rà lại format, chưa chạy pass verify/synthesis đầy đủ.

## Bảng so sánh

| Tiêu chí | KiotViet | Sapo | Nhanh.vn | Haravan | POS365 | MISA (eShop/AMIS) |
|---|---|---|---|---|---|---|
| **Module CRM riêng** (KH, lịch sử mua, phân khúc) | ✅ Quản lý KH + lịch sử giao dịch, phân loại theo điểm | ✅ Sapo Loyalty/CRM tích hợp trên Sapo OmniAI | ✅ Module "Khách hàng" trong POS, tự cập nhật từ hóa đơn | ✅ Bộ CRM Marketing quản lý dữ liệu KH đa kênh | ✅ Lưu trữ tập trung TT khách hàng + lịch sử, phân hạng | ✅ MISA eShop (bán lẻ) + AMIS CRM (CRM+DMS 2 trong 1) |
| **Loyalty/tích điểm/hạng thành viên** | ✅ Tích điểm theo hóa đơn/SP, tự nâng hạng, voucher | ✅ Sapo Loyalty: hạng thẻ xét lại theo từng đơn, tích/đổi điểm | ✅ 3 kiểu tích điểm (hóa đơn/danh mục/SP), cấp độ KH tự đổi | ✅ Haravan Loyalty: tích điểm, đổi thưởng, hạng + quyền lợi riêng | ✅ Tích điểm tự động tại quầy, thẻ TV, QR, ưu đãi sinh nhật | ✅ Thẻ thành viên, tích điểm, tự nâng hạng (qua app 5Shop) |
| **Marketing automation** (SMS/Zalo/Email theo hành vi) | ✅ Tự động SMS/Zalo nhắc hẹn, chúc mừng sinh nhật | ✅ Sapo Hub: SMS/Zalo OA/Messenger tự động theo phân khúc, remarketing | ✅ Email/SMS/Zalo OA (ZNS/ZBS) tự động, đa kênh | ⚠️ "CRM Marketing" đa kênh được nhắc tới nhưng chi tiết kênh SMS/Zalo cụ thể chưa rõ trong nguồn chính thức | ⚠️ Chỉ đề cập chung chung (bài blog bên thứ 3), không có trang chính thức mô tả automation theo hành vi | ✅ AMIS aiMarketing trong hệ sinh thái AMIS, nhưng là module tách riêng khỏi CRM/POS |
| **Tích hợp ERP/kế toán** | ⚠️ Kết nối MISA AMIS/ASP qua API (cần mã kết nối), hoặc qua bên thứ 3 (HexaSync) | ✅/⚠️ Có app "Sapo Accounting" riêng trong hệ sinh thái; với MISA chỉ ở mức hóa đơn điện tử (meInvoice) | ⚠️ Qua bên thứ 3 (HexaSync) để chuẩn hóa dữ liệu sang MISA AMIS | ✅ Open API + Haravan Enterprise kết nối SAP/Oracle/MS Dynamics/Salesforce/Bravo; cũng tích hợp MISA AMIS | ⚠️ Chỉ thấy tích hợp hóa đơn điện tử MISA meInvoice, chưa thấy kế toán/ERP sâu hơn | ✅ Native — AMIS Kế toán/AMIS CRM/eShop cùng hệ sinh thái MISA |
| **Độ sâu đồng bộ hệ sinh thái** | ⚠️ Đồng bộ hóa đơn/tồn kho/công nợ theo tài liệu MISA, cần thiết lập thủ công ban đầu | ✅ Trong hệ sinh thái Sapo Omni (bán hàng–Loyalty–Accounting) đồng bộ tự động | ⚠️ Dữ liệu chuẩn hóa + mã tham chiếu để đối soát, vẫn cần kiểm tra thủ công khi lệch | ⚠️ Webhook đẩy dữ liệu real-time (theo nhà cung cấp dịch vụ tích hợp bên thứ 3, chưa phải tuyên bố chính thức của Haravan) | ❓ Không tìm thấy bằng chứng rõ về mức tự động hóa | ✅ Đồng bộ 2 chiều tự động giữa AMIS CRM/eShop ⇄ AMIS Kế toán |
| **Báo cáo/phân tích KH nâng cao** (RFM/CLV) | ✅ Module "Phân tích" tự phân loại KH theo RFM (Champion/Loyal/Need attention...) | ❓ Không tìm thấy bằng chứng cụ thể về RFM/CLV | ❌ Không tìm thấy bằng chứng | ✅ Báo cáo khách hàng theo phân khúc RFM (chính thức), có nhắc CLV | ❌ Không tìm thấy bằng chứng | ✅ MISA viết hẳn bài hướng dẫn RFM; AMIS CRM có 50+ báo cáo đa chiều |

**Chú thích:** ✅ xác nhận rõ (nguồn chính thức) · ⚠️ có nhưng hạn chế/qua bên thứ 3/chưa xác minh chắc · ❓ tín hiệu yếu, cần kiểm lại · ❌ không tìm thấy bằng chứng

## Nhận định nổi bật

- **MISA mạnh nhất về chiều sâu ERP**: CRM (AMIS CRM/eShop) và kế toán (AMIS Kế toán) cùng một hệ sinh thái, nên tích hợp "native" thật sự, có tài liệu kết nối 2 chiều tự động — khác hẳn đối thủ phải nối qua API/bên thứ ba.
- **Haravan mạnh nhất về mở rộng ERP ngoài hệ sinh thái riêng**: Open API + Haravan Enterprise công bố khả năng nối SAP/Oracle/MS Dynamics/Salesforce, và có báo cáo RFM chính thức — đầu tư bài bản nhất cho phân tích khách hàng nâng cao ngoài MISA.
- **KiotViet và Sapo đều có loyalty + marketing automation khá đầy đủ**, nhưng tích hợp kế toán với MISA phần lớn vẫn qua API/kết nối thủ công (KiotViet) hoặc giới hạn ở hóa đơn điện tử (Sapo–MISA), không sâu bằng việc Sapo có app Accounting riêng.
- **POS365 yếu nhất về CRM nâng cao và ERP**: không có bằng chứng về RFM/CLV, marketing automation theo hành vi, hay tích hợp kế toán ngoài hóa đơn điện tử — chỉ dừng ở CRM cơ bản (tích điểm, thẻ thành viên).
- **Nhanh.vn** có hạ tầng marketing đa kênh khá tốt (Email/SMS/Zalo ZNS/ZBS) nhưng thiếu báo cáo phân tích khách hàng nâng cao (RFM/CLV) và việc nối ERP vẫn qua bên thứ ba (HexaSync).
- **Khoảng trống chung toàn ngành**: hầu hết POS thuần Việt (trừ MISA và một phần Haravan) chưa công bố rõ năng lực phân tích dự đoán (predictive CLV, churn prediction...) — cơ hội để EasyPOS khác biệt hóa.

## So với thực trạng EasyPOS

Theo đánh giá nội bộ (báo cáo cạnh tranh EasyPOS, 2025) và xác nhận lại từ hongbt (2026-11-12): CRM/ERP/HRM EasyPOS "chưa có" — đây là gap rõ ràng nhất trong 3 mảng được khảo sát lần này (HRM đã có SRS riêng, nhưng CRM và ERP/kế toán thì chưa). Tất cả 6/6 đối thủ đã có ít nhất module CRM + loyalty cơ bản — đây gần như là tiêu chuẩn tối thiểu của thị trường. Ưu tiên tham khảo nếu làm:
1. Module CRM cơ bản + loyalty (tích điểm, hạng thành viên) — 6/6 đối thủ đã có, bắt buộc để không thua thiệt.
2. Marketing automation theo hành vi khách hàng (SMS/Zalo/Email) — tận dụng được lợi thế hệ sinh thái Softdreams đã có HĐĐT + Zalo OA (xem nghiên cứu Zalo OA).
3. Tích hợp kế toán — vì EasyPOS đã có hệ sinh thái Softdreams riêng (kế toán, HĐĐT), có cơ hội làm "native" như MISA thay vì phải nối qua bên thứ 3 như hầu hết đối thủ khác.
4. Báo cáo RFM/CLV — chỉ 3/6 đối thủ có (KiotViet, Haravan, MISA), là điểm có thể khác biệt hóa nếu đầu tư.

## Nguồn

- [KiotViet — Quản lý khách hàng](https://www.kiotviet.vn/huong-dan-su-dung-kiotviet/fnb-khach-hang/khach-hang/)
- [KiotViet — Tích điểm](https://www.kiotviet.vn/huong-dan-su-dung-kiotviet/retail-tich-diem/tich-diem/)
- [KiotViet — Tích điểm theo hàng hóa](https://www.kiotviet.vn/tich-diem-theo-hang-hoa-tuyet-chieu-giu-chan-khach-linh-hoat-hieu-qua/)
- [KiotViet — Phân tích kinh doanh thông minh](https://www.kiotviet.vn/phan-tich-kinh-doanh-thong-minh-tren-phan-mem-quan-ly-ban-hang/)
- [MISA — Kết nối API bên thứ 3 vào ASP Kế toán](https://helpasp.misa.vn/accounting/kb/ket-noi-voi-cac-ung-dung-khac-qua-api/)
- [HexaSync — Tích hợp KiotViet](https://www.hexasync.vn/tich-hop/kiotviet/)
- [Sapo Help — Tổng quan Loyalty](https://help.sapo.vn/tong-quan-ve-loyalty-cham-soc-khach-hang-than-thiet)
- [Sapo Help — Giới thiệu Sapo Loyalty](https://help.sapo.vn/gioi-thieu-ung-dung-sapo-loyalty)
- [Sapo — CRM & Marketing Automation](https://www.sapo.vn/phan-mem-crm-va-marketing-automation.html)
- [Sapo — Ra mắt Sapo Hub](https://www.sapo.vn/blog/ra-mat-sapo-hub-giai-phap-quan-ly-khach-hang-tu-dong-va-marketing-automation)
- [Sapo Apps — Sapo Accounting](https://apps.sapo.vn/sapo-accounting)
- [Nhanh.vn — Khách hàng (manual)](https://pos.manual.nhanh.vn/pos/khach-hang/khach-hang)
- [Nhanh.vn — Tích điểm (manual)](https://pos.manual.nhanh.vn/pos/khuyen-mai/tich-diem)
- [Nhanh.vn — Giải pháp marketing](https://nhanh.vn/marketing)
- [Zalo ZBS — Nhanh.vn](https://zns.nhanh.vn/)
- [HexaSync — Tích hợp MISA AMIS với POS/eCommerce/WMS](https://hexasync.vn/tich-hop-phan-mem-ke-toan-misa)
- [Haravan — Giới thiệu Haravan Loyalty](https://support.haravan.com/support/solutions/42000068100)
- [Haravan — Bộ giải pháp CRM Marketing](https://help.haravan.com/docs/customers/intro-new-loyalty/bo-giai-phap-crm-marketing/)
- [Haravan — Báo cáo khách hàng theo phân khúc RFM](https://support.haravan.com/support/solutions/articles/42000109124-b%C3%A1o-c%C3%A1o-kh%C3%A1ch-h%C3%A0ng-theo-ph%C3%A2n-kh%C3%BAc-rfm)
- [Haravan Enterprise](https://www.haravan.com/pages/enterprise)
- [Haradiamond — Kết nối Haravan với ERP/CRM](https://www.haradiamond.vn/blogs/news/ket-noi-haravan-voi-erp-crm-tu-dong-hoa-du-lieu) (nguồn bên thứ 3)
- [HexaSync — Tích hợp Misa và Haravan](https://www.hexasync.vn/tich-hop/misa-va-haravan/) (nguồn bên thứ 3)
- [POS365 — Phần mềm chăm sóc khách hàng](https://www.pos365.vn/phan-mem-cham-soc-khach-hang-6439.html)
- [POS365 — Hướng dẫn quản lý/tích điểm khách hàng](https://www.pos365.com.vn/2022/12/pos365-huong-dan-quan-ly-khach-hang.html)
- [POS365 — Hóa đơn điện tử khởi tạo từ máy tính tiền](https://www.pos365.vn/cac-don-vi-cung-cap-hddt-khoi-tao-tu-may-tinh-tien-cho-phan-mem-quan-ly-ban-hang-pos365-8273.html)
- [MISA eShop — Tiện ích thẻ thành viên](https://eshop.misa.vn/tin-tuc/6718/tien-ich-cua-viec-quan-ly-khach-hang-bang-the-thanh-vien)
- [MISA eShop help — Quản lý thẻ thành viên](https://helpeshop.misa.vn/v1/kb/5shop_the_thanh_vien)
- [MISA eShop — Kết nối với AMIS Kế toán](https://www.misaeshop.vn/9160/misa-eshop-ket-noi-phan-mem-amis-ke-toan/)
- [AMIS Kế toán help — Kết nối với eShop](https://helpact.misa.vn/kb/ket-noi-voi-phan-mem-eshop/)
- [AMIS — Giới thiệu MISA AMIS CRM](https://amis.misa.vn/phan-mem-crm-amis)
- [AMIS — Báo cáo bán hàng đa chiều](https://amis.misa.vn/bao-cao-ban-hang/)
- [AMIS — Mô hình RFM](https://amis.misa.vn/88800/mo-hinh-rfm/)
- [HELP AMIS CRM — Danh sách báo cáo](https://helpcrm.misa.vn/kb/danh-sach-bao-cao-tren-amis-crm/)

> Lưu ý phạm vi: không đề cập giá/gói cước theo yêu cầu. Các ô ⚠️/❓/❌ cần xác minh thêm nếu cần độ chắc chắn cao hơn (đặc biệt: automation của POS365, RFM/CLV của Sapo và Nhanh.vn — chưa tìm thấy trang chính thức xác nhận).
