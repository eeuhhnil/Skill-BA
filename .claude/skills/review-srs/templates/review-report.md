# Báo cáo Review SRS — {Tên tài liệu}

- **Ngày review:** {DD/MM/YYYY}
- **Phiên bản tài liệu:** {Phiên bản/trạng thái}
- **Người review:** {Tên/BA Lead}
- **Phạm vi:** {Toàn bộ / các mục / FR}
- **Nguồn đã đối chiếu:** {Brief, impact, Figma, SRS liên quan...}
- **Nguồn còn thiếu:** {Nếu có}

## 1. Kết luận

**{Sẵn sàng bàn giao / Cần sửa trước khi bàn giao / Chưa đủ căn cứ đánh giá}**

{Một đến ba câu nêu lý do chính.}

## 2. Tổng hợp phát hiện

| Mức độ | Số lượng | Ghi chú |
|---|---:|---|
| P0 | {n} | {…} |
| P1 | {n} | {…} |
| P2 | {n} | {…} |
| P3 | {n} | {…} |
| Cần xác nhận | {n} | {…} |

## 3. Các vấn đề cần xử lý

| ID | Mức độ | Vị trí | Vấn đề/bằng chứng | Rủi ro | Hướng xử lý |
|---|---|---|---|---|---|
| REV-01 | P1 | {Mục/FR/BR/bước} | {Nội dung cụ thể} | {Nếu không sửa sẽ xảy ra gì} | {Sửa gì hoặc cần hỏi ai} |

## 4. Review Edge Case

| FR/nhóm nghiệp vụ | Tình huống biên | Đánh giá | Vị trí hiện tại | Rủi ro/câu hỏi cần làm rõ |
|---|---|---|---|---|
| FR-01 | {Ví dụ: người dùng gửi thao tác hai lần} | {Đã đặc tả / Chưa đặc tả / Cần xác nhận / Không áp dụng} | {Mục/bước} | {…} |

**Nhận xét chung về Edge Case:** {Các nhóm đã rà soát, nhóm rủi ro cao, phần còn thiếu.}

## 5. Đối chiếu giao diện với Figma

| Màn / Node Figma | FR | Trường / thành phần | SRS ghi | Figma thể hiện | Đánh giá | Mức độ | Hướng xử lý |
|---|---|---|---|---|---|---|---|
| {Tên màn – node 1234:5678} | FR-01 | {Nhãn trường/nút/cột/thông báo} | {Nội dung trong SRS, mục 4.x.1} | {Nội dung trên Figma} | {Lệch / Thiếu trong SRS / Thừa so với Figma / Cần xác nhận} | {P1/P2/P3} | {Sửa SRS theo Figma / Hỏi UX-PO: Q-xx} |

**Tổng hợp:** {Đã so n màn, m điểm khớp, k điểm không khớp. Màn chưa so được và lý do.}

## 6. Câu hỏi nghiệp vụ cần xác nhận

| ID | Câu hỏi | Vì sao cần chốt | Người/nhóm xác nhận | Mức độ ảnh hưởng |
|---|---|---|---|---|
| Q-01 | {Câu hỏi đóng, cụ thể} | {Tác động nếu chưa chốt} | {PO/BA/khách hàng} | {Cao/TB/Thấp} |

## 7. Kiểm tra truy vết và nhất quán

| Hạng mục | Kết quả | Ghi chú |
|---|---|---|
| US → FR | {Đạt/Chưa đạt/Cần xác nhận} | {…} |
| FR danh sách → chi tiết | {…} | {…} |
| FR → BR | {…} | {…} |
| Flow ↔ BR | {…} | {…} |
| Trạng thái và dữ liệu | {…} | {…} |
| Quyền và cấu hình | {…} | {…} |
| Bảng UI ↔ Figma | {…} | {…} |
| Luồng ảnh hưởng | {…} | {…} |
| Thuật ngữ | {…} | {…} |

## 8. Phần chưa thể đánh giá

- {Ví dụ: Không có Figma nên chưa thể xác nhận bảng UI có khớp thiết kế.}
- {Ví dụ: Không có impact analysis nên chưa thể xác nhận đầy đủ module bị ảnh hưởng.}

## 9. Đề xuất thứ tự xử lý

1. {Blocker/P1 cần xử lý trước}
2. {Câu hỏi nghiệp vụ cần chốt}
3. {P2/P3 có thể hoàn thiện sau}

## 10. Phạm vi review và lưu ý

{Ghi rõ những gì đã xem, những gì không xem. Nêu rõ review không thay thế xác nhận nghiệp vụ của PO/khách hàng.}
