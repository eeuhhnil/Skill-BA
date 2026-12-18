# Mô hình 2 PO cho dự án EasyPOS (~70 người)

## 1. Bối cảnh

Dự án quy mô ~70 người, ~6 squad, nghiệp vụ trải rộng (bán hàng, kho, hóa đơn/thuế, vận chuyển, thanh toán, báo cáo, chuỗi/CRM...). 1 PO dễ bị quá tải, mọi việc phải chờ 1 người duyệt. Đề xuất 2 PO:

- **Lead PO** — PO có kinh nghiệm, lo roadmap, ưu tiên tổng thể, chốt khi 2 bên tranh chấp.
- **Domain PO** — chính là BA Lead hiện tại của team lên làm PO, nắm chắc nghiệp vụ POS và vận hành hàng ngày.

2 người không ngang quyền trên cùng 1 backlog, mà chia theo mảng phụ trách. Khi có tranh chấp (ví dụ giành nguồn lực Dev), Lead PO là người chốt cuối cùng.

Lưu ý: Domain PO là BA Lead chuyển lên, nên cần tính ai thay vị trí BA Lead để không bỏ trống việc điều phối đội BA hàng ngày.

## 2. Ai phụ trách mảng nào

| PO | Mảng phụ trách |
|---|---|
| **Lead PO** | Tăng trưởng, mở rộng: tích hợp thanh toán/ngân hàng, sàn TMĐT, đối tác vận chuyển mới, AI/tự động hóa, báo cáo cho chuỗi, các tính năng thử nghiệm mới |
| **Domain PO** | Lõi vận hành: bán hàng tại quầy, kho - kiểm kê - định lượng, công nợ, phân quyền nhân viên, hóa đơn điện tử/máy tính tiền, tuân thủ thuế, đối soát tiền |

## 3. Ai quyết, ai làm (RACI rút gọn)

| Việc | Lead PO | Domain PO | Ghi chú |
|---|---|---|---|
| Định hướng, mục tiêu quý | Chốt | Góp ý | Lead PO chốt với lãnh đạo, Domain PO check tính khả thi trên hệ thống cũ |
| Roadmap, phân bổ nguồn lực Dev | Chốt | Góp ý | Lead PO quyết tỷ lệ làm tính năng mới vs. tuân thủ (nợ kỹ thuật đã có SA lên kế hoạch riêng) |
| Nhận yêu cầu mới | Chốt (từ đối tác, kinh doanh) | Làm (từ CSKH, vận hành, nội bộ) | Yêu cầu phải qua 1 đầu mối lọc, không nhận việc ngang qua chat |
| Ưu tiên backlog | Chốt (khi 2 mảng đụng nhau) | Làm (trong mảng mình) | |
| Làm rõ nghiệp vụ | Góp ý | Chốt, chủ trì cùng BA/Dev | |
| Release, go-live | Chốt (thời điểm tung ra) | Chốt (đảm bảo không gãy luồng cũ) | |
| Đo hiệu quả sau ra mắt | Chốt | Góp ý | Domain PO tìm nguyên nhân nếu người dùng thao tác vướng |

## 4. Mỗi người làm gì, giá trị gì

**Lead PO:**
- Giữ hướng đi chung: roadmap, ưu tiên theo cái nào mang lại tiền/khách hàng nhiều nhất.
- Làm việc với sếp, đối tác, kinh doanh; dám từ chối/dời lịch yêu cầu chưa đủ giá trị.
- Cắt gọn scope, tránh ôm việc không mang lại tăng trưởng.
- Chốt cuối khi 2 mảng tranh chấp nguồn lực.

**Domain PO:**
- Hiểu luồng dữ liệu lõi (bán hàng → trừ kho → xuất hóa đơn → ghi công nợ) và các chỗ dễ sai của hệ thống cũ.
- Phát hiện yêu cầu tưởng đơn giản nhưng dễ làm gãy luồng dữ liệu, đề xuất cách làm gọn hơn.
- Đảm bảo đúng quy định (thuế, hóa đơn điện tử), không làm sai lệch dữ liệu.
- Là đầu mối hàng ngày với vận hành, CSKH, kế toán.

**Lợi ích khi có 2 người thay vì 1:**
- Không phải đánh đổi giữa nhìn xa (chiến lược) và hiểu sâu (nghiệp vụ) — 2 người tự phản biện nhau.
- Lọc yêu cầu tốt hơn vì áp lực đến từ nhiều phía (kinh doanh, CSKH, kế toán, sếp) được chia ra.
- Đỡ nghẽn: 2 mảng ra quyết định song song, không phải xếp hàng chờ 1 người.
- Kèm nhau: Lead PO học nghiệp vụ POS nhanh hơn nhờ Domain PO; Domain PO được rèn thêm tư duy sản phẩm.

## 5. Họp hành theo tuần

- Đầu tuần (30'): 2 PO rà việc có đụng nhau giữa 2 mảng, chốt 3 việc quan trọng nhất tuần này.
- Giữa tuần (45-60'): cùng Tech Lead/BA rà các việc sắp làm trong 1-2 sprint tới.
- Cuối sprint: cùng dự Sprint Review, sau đó dành 15' góp ý riêng cho nhau.

## 6. 30 ngày đầu làm gì

- Tuần 1: liệt kê hết việc đang chạy, chia vào 2 mảng, thông báo cho cả team biết việc gì hỏi ai.
- Tuần 2: dọn backlog. Domain PO rà nợ nghiệp vụ tồn đọng (nợ kỹ thuật đã có SA lên kế hoạch, không cần PO quản lý); Lead PO loại bớt yêu cầu không phục vụ mục tiêu quý.
- Tuần 3: Domain PO vẽ lại luồng lõi và chỉ ra chỗ dễ sai cho Lead PO; Lead PO dẫn Domain PO đi đàm phán với stakeholder khó.
- Tuần 4: mỗi người tự chạy mảng của mình trọn 1 sprint, cuối tháng ngồi lại chỉnh nếu khối lượng việc lệch quá nhiều.

## 7. Cách chấm "việc này đáng làm không"

4 kiểu giá trị để xếp ưu tiên:
1. Tăng trưởng/doanh thu — chốt khách chuỗi lớn, bán thêm gói, có nguồn thu mới.
2. Giữ khách & tăng tốc thao tác — giảm sai sót, nhanh hơn, khách không bỏ sang đối thủ.
3. Tuân thủ & giảm rủi ro — tránh bị phạt/sập hệ thống (hóa đơn điện tử, bảo mật, lỗi tồn kho/công nợ).
4. Giảm chi phí vận hành — giảm tải CSKH, giảm việc triển khai thủ công.

3 câu hỏi nhanh trước khi nhận việc:
- Ai đang gặp vấn đề này, ảnh hưởng bao nhiêu người?
- Không làm ngay thì hậu quả gì?
- Làm xong thì đo bằng con số nào?
