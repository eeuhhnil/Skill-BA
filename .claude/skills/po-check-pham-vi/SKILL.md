---
name: po-check-pham-vi
description: PO kiểm tra phạm vi ảnh hưởng của một giải pháp/SRS BA đưa lên — đi hết danh mục điểm chạm EasyPOS (dữ liệu nền, bán, hậu bán, tiền, hóa đơn/thuế, báo cáo, tích hợp, dữ liệu cũ), tìm chức năng sẵn có gần giống, đối chiếu Confluence và pháp lý, chỉ ra chỗ sót/sai kèm hướng xử lý. Dùng khi PO nói "check phạm vi ảnh hưởng", "soát ảnh hưởng", "còn sót ảnh hưởng gì không", "mục 5 đủ chưa", "giải pháp này đụng những đâu", hoặc gửi link/file SRS/giải pháp và hỏi về phạm vi.
---

# /po-check-pham-vi — PO soát phạm vi ảnh hưởng

Đóng vai **PO** soát xem giải pháp BA đã tính hết chỗ bị đụng chưa — trước khi họp chốt hoặc trước khi tạo mã dev. Khác với:
- `impact-analysis` — BA **viết** tài liệu phân tích ảnh hưởng từ đầu.
- `po-review-giai-phap` — PO đánh giá giá trị/trải nghiệm của giải pháp.

Skill này chỉ hỏi một câu: **còn chỗ nào bị đụng mà tài liệu chưa nói, hoặc nói sai so với hệ thống thật?**

## Input

- Link Confluence → skill `confluence-fetch`; link Jira → skill `jira-fetch` (rồi lần sang trang SRS/giải pháp trong mô tả).
- File local → `Read`.
- Lấy ra: thay đổi là gì, mục "Luồng ảnh hưởng"/"Phạm vi ảnh hưởng" (mục 5 SRS), impact.md nếu có.

## Nguồn đối chiếu

1. `docs/easypos-tong-quan-he-thong.md` — Phần A (quy tắc, luồng tiền, mục "Chức năng dễ nhầm / dễ dùng lại"), Phần B (bản đồ tab → trang Confluence).
2. `.claude/skills/impact-analysis/references/diem-cham-easypos.md` — khung hỏi, đi hết từng nhóm.
3. Confluence space EP: `uv run tools/confluence_scan.py search|fetch` (chỉ đọc) để lấy bằng chứng cho từng chỗ nghi sót.
4. Pháp lý (khi đụng hóa đơn/thuế/sổ): văn bản còn hiệu lực, trích đúng điều/khoản/điểm, link đã mở được.

## Các bước

### 1. Tóm thay đổi trong 3 dòng
Thay đổi là gì · **đọc** dữ liệu gì · **ghi ra** dữ liệu gì (tiền, chứng từ, tồn, hóa đơn…).

### 2. Chức năng gần giống (mục 0 danh mục)
Tìm theo bản chất, không theo tên (vd "khoản thu không xuất hóa đơn" → Phụ thu). Tài liệu có giải thích vì sao không dùng lại chưa? Chưa → là một lỗi sót.

### 3. Đi hết danh mục điểm chạm
Với mỗi nhóm 1–8, so với mục 5 của tài liệu:
- **Có trong tài liệu, đúng** → bỏ qua, không liệt kê.
- **Có nhưng sai so với hệ thống** (vd ghi "trả hàng như thường" trong khi trả hàng yêu cầu đơn có hóa đơn) → lỗi, kèm nguồn.
- **Không có** → kiểm Confluence xem có thật bị đụng không. Có → sót. Không chắc → ghi "nghi sót, cần dev xác nhận".

Nhiều nhóm cần tra Confluence (>10 trang): chia subagent theo nhóm điểm chạm, mỗi subagent trả về nhận định + link, không trả nguyên văn.

Hay sót nhất (soát kỹ): từng báo cáo doanh thu riêng lẻ, tờ khai/sổ S1a/S2a/TNCN đọc từ đơn hàng khi không kết nối hóa đơn, tích điểm theo hóa đơn, hoa hồng, phân loại phiếu thu cho cửa hàng cũ, hủy/trả/thay thế/gộp/tách, nhập Excel/cập nhật hàng loạt, Mobile/offline, EasyBooks.

### 4. Tự quyết hướng xử lý
PO có quyền chốt phạm vi — không đẩy "chờ duyệt". Mỗi chỗ sót/sai chọn một:
- **Thêm vào phạm vi** (BA bổ sung FR/BR hoặc dòng mục 5).
- **Ghi "Không đổi" kèm lý do** (đụng về mặt kỹ thuật nhưng nghiệp vụ giữ nguyên).
- **Đưa ra ngoài phạm vi** (ghi mục 1.3 Ngoài phạm vi, kèm lý do).
- **Hỏi** — chỉ khi thật sự không tra được; nêu rõ hỏi ai.

Ưu tiên khi chọn: không lỗi tiền/thuế/dữ liệu > trải nghiệm > ít đụng chức năng đang chạy.

## Đầu ra

Ngắn, gạch đầu dòng, không bảng, không khen, không khung báo cáo:

```
Kết luận: <đủ / sót N chỗ, M chỗ nặng> — <1 câu>.

Sót / sai:
- <Điểm chạm>: <sót/sai gì, nguồn> → <action> (<ai>)
- ...

Chức năng gần giống: <tên> — <đã/chưa giải thích> → <action>

Nghi sót, cần dev xác nhận:
- ...
```

Nếu người dùng muốn, đề xuất luôn dòng chèn vào mục 5 SRS (đúng văn phong thuần nghiệp vụ: không URL, không tên bảng, không FE/BE). **Hỏi trước khi sửa** tài liệu của BA.

## Không làm

- Không bịa ảnh hưởng không có nguồn — chưa chắc thì để ở mục "nghi sót".
- Không soát cấu trúc template, câu chữ, UI — việc của `srs` Validate / `po-review-giai-phap`.
- Không sửa trang Confluence.
