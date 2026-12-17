# Mô hình 2 PO cho dự án EasyPOS (~100 người)

## 1. Bối cảnh

Dự án POS quy mô ~70 người, nghiệp vụ trải rộng nhiều mảng (Core bán hàng, Kho, Hóa đơn/Thuế, Vận chuyển, Thanh toán, Báo cáo, Chuỗi/CRM...). 1 PO đơn lẻ dễ thành điểm nghẽn cho ~6 squad. Đề xuất mô hình 2 PO:

- **Lead PO** — PO có kinh nghiệm, giữ tầm nhìn/roadmap/ưu tiên tổng, là người chốt cuối khi có xung đột.
- **Domain PO** — BA Lead hiện tại của team lên PO, giữ chiều sâu nghiệp vụ POS và vận hành hàng ngày.

Nguyên tắc: không chia đôi quyền quyết định trên cùng một backlog, mà chia theo **mảng sở hữu** + có **1 quy tắc chốt tranh chấp duy nhất** (Lead PO quyết sau khi nghe phân tích rủi ro từ Domain PO).

Lưu ý: vì Domain PO chính là BA Lead hiện tại, cần tính luôn phương án bàn giao vai trò BA Lead (ai sẽ dẫn dắt đội BA hàng ngày) khi người này chuyển sang làm PO, tránh để trống mảng điều phối BA.

## 2. Phân chia mảng sở hữu

| PO | Mảng phụ trách |
|---|---|
| **Lead PO** | Tăng trưởng, mở rộng & tích hợp ngoài: tích hợp thanh toán/ngân hàng, sàn TMĐT, đối tác vận chuyển mới, AI/tự động hóa, báo cáo quản trị cho chuỗi, các MVP thử nghiệm thị trường |
| **Domain PO** | Lõi vận hành & tính ổn định: Core POS bán hàng tại quầy, kho — kiểm kê — định lượng, công nợ, phân quyền nhân viên, hóa đơn điện tử/máy tính tiền, tuân thủ thuế, đối soát dòng tiền |

## 3. RACI theo đầu việc

(R: trực tiếp làm — A: duyệt/chốt cuối — C: tham vấn)

| Hạng mục | Lead PO | Domain PO | Ghi chú |
|---|---|---|---|
| Định hướng & OKR quý | A/R | C | Lead PO chốt với lãnh đạo; Domain PO phản biện tính khả thi trên hệ thống cũ |
| Roadmap tổng & ngân sách Dev | A/R | C | Lead PO quyết tỷ lệ nguồn lực: tính năng mới vs. tuân thủ vs. nợ kỹ thuật |
| Tiếp nhận yêu cầu mới (Intake) | A (chiến lược/đối tác) | R (CSKH, vận hành, nội bộ) | Mọi yêu cầu qua 1 cửa lọc chung, không nhận việc ngang qua chat |
| Chốt ưu tiên backlog | A (giữa các mảng) | R (trong từng squad) | Khi đụng nguồn lực Dev/QA giữa 2 mảng, Lead PO quyết cuối |
| Làm rõ nghiệp vụ (Refinement) | C | A/R | Domain PO chủ trì bóc tách luồng POS phức tạp cùng BA/Tech |
| Release & Go-live | A (rủi ro kinh doanh) | R (chất lượng nghiệp vụ) | Domain PO xác nhận không gãy luồng cũ; Lead PO quyết thời điểm tung |
| Đo lường sau ra mắt | A/R | C | Cùng xem số liệu; Domain PO tìm nguyên nhân nếu vướng thao tác |

## 4. Giá trị cụ thể của mỗi người

### Lead PO (PO có kinh nghiệm)
- Giữ **la bàn chiến lược**: roadmap, OKR, phân bổ nguồn lực theo ROI.
- **Gác cổng tầng chiến lược**: đàm phán với C-level, đối tác, kinh doanh; dám nói "không"/dời lịch yêu cầu chưa đủ giá trị.
- Cắt scope mạnh tay cho các MVP, tránh ôm đồm tính năng không mang lại tăng trưởng.
- Chịu trách nhiệm cuối cùng khi 2 mảng tranh chấp nguồn lực.

### Domain PO (BA Lead hiện tại lên PO)
- Giữ **chiều sâu nghiệp vụ**: hiểu luồng dữ liệu lõi (bán hàng → trừ kho → xuất hóa đơn → ghi nhận công nợ) và các "vùng mìn" lịch sử của hệ thống.
- **Gác cổng tầng nghiệp vụ**: phát hiện yêu cầu tưởng đơn giản nhưng có thể làm gãy luồng dữ liệu, đề xuất phương án thay thế gọn hơn.
- Đảm bảo tuân thủ (thuế, hóa đơn điện tử) và tính toàn vẹn dữ liệu khi ra quyết định.
- Là đầu mối hàng ngày với Vận hành, CSKH, Kế toán/Thuế.

### Giá trị khi ghép cặp (so với 1 PO)
1. Không đánh đổi giữa tầm nhìn chiến lược và chiều sâu nghiệp vụ — hai góc nhìn phản biện nhau.
2. Nhân đôi năng lực gác cổng trước áp lực từ nhiều phía (kinh doanh, CSKH, kế toán, lãnh đạo).
3. Xóa điểm nghẽn cho ~100 nhân sự: 2 mảng ra quyết định song song, không phải xếp hàng chờ 1 người duyệt.
4. Kèm cặp ngược: Lead PO rút ngắn thời gian học nghiệp vụ POS; Domain PO được nâng tầm tư duy sản phẩm.

## 5. Nhịp vận hành

- **Đầu tuần (30')** — PO Sync: rà soát việc có nguy cơ đụng giữa 2 mảng, chốt 3 mục tiêu tuần, xử lý tranh chấp ưu tiên còn tồn.
- **Giữa tuần (45-60')** — Joint Backlog Refinement cấp cao với Tech Lead/BA Lead: rà Epic sắp làm 1-2 Sprint tới.
- **Cuối Sprint** — cùng dự Sprint Review; 15' phản hồi riêng cho nhau sau đó.

## 6. Kịch bản 30 ngày đầu

- **Tuần 1**: Vẽ bản đồ toàn bộ Epic đang chạy, chia vào 2 rổ sở hữu, công bố cho toàn đội.
- **Tuần 2**: Dọn backlog, thống nhất Definition of Ready; Domain PO rà nợ nghiệp vụ/kỹ thuật, Lead PO rà yêu cầu không phục vụ mục tiêu quý.
- **Tuần 3**: Cross-coaching — Domain PO vẽ sơ đồ luồng lõi và vùng mìn hệ thống cho Lead PO; Lead PO đồng hành đàm phán stakeholder khó cùng Domain PO.
- **Tuần 4**: Vận hành độc lập trọn 1 Sprint, cuối tháng điều chỉnh lại ranh giới nếu khối lượng lệch quá nhiều.

## 7. Cách đo "giá trị" khi chốt ưu tiên (dùng chung cho cả 2 PO)

4 nhóm giá trị để chấm điểm một tính năng/yêu cầu:
1. **Tăng trưởng & doanh thu** — chốt khách chuỗi lớn, upsell, mở nguồn thu mới.
2. **Giữ chân & tốc độ thao tác** — giảm sai sót, tăng tốc thao tác, giữ khách không rời sang đối thủ.
3. **Tuân thủ & giảm rủi ro** — tránh bị phạt/sập hệ thống (hóa đơn điện tử, bảo mật, sửa lỗi tồn kho/công nợ).
4. **Giảm chi phí vận hành nội bộ** — giảm tải CSKH/triển khai.

3 câu hỏi nhanh trước khi nhận việc:
- Ai đang gặp vấn đề này, ảnh hưởng bao nhiêu người?
- Không làm ngay thì hậu quả gì?
- Đo thành công bằng con số nào?
