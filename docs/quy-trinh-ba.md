# Công việc của BA — quy trình thực tế đang áp dụng


## Tổng quan công việc BA

1. **Ticket thô** do Sale/KD/CSKH tạo trên Jira.
2. **BA làm rõ mã Jira** (Bước 0) — diễn giải thành yêu cầu nghiệp vụ rõ ràng.
3. **Gate: PO lên kế hoạch** — PO xem ticket đã làm rõ, quyết định có làm hay không (cần PO).
4. **BA Lead Huệ Linh chia lại task** — nếu có làm, phân việc cho BA phù hợp (cần BA Lead).
5. BA được giao → **làm giải pháp** (Bước 1–6 bên dưới) — các task này nằm trong **kế hoạch tuần của dự án**, không phải việc rời rạc ngoài kế hoạch.
6. Xong giải pháp → BA báo lại nhóm **squad-ba** (Huệ Linh, Trần Hạnh, Thu Hồng, Quyền) để cùng góp ý review → PO tạo mã Jira cho dev → đào tạo & bàn giao.

---

## Vấn đề đang giải quyết ở phần "làm giải pháp" (giữ nguyên từ bản gốc)

- Đầu ra chưa bám sát thực tế — tài liệu BA thừa/thiếu phạm vi so với nhu cầu khách hàng.
- Chỉnh sửa nhiều lần — do yêu cầu chưa chốt rõ ngay từ đầu.
- BA tự mở rộng phạm vi sau khi trao đổi với Dev/QC mà chưa xác nhận lại với stakeholder.

→ Hệ quả: tăng thời gian xử lý, giảm hiệu suất phối hợp BA–Dev–QC–stakeholder, chậm tiến độ.

**Nguyên tắc giữ nguyên:** thống nhất giải pháp nghiệp vụ, luôn xác nhận lại khi có thay đổi, giữ đầu ra ngắn gọn đúng trọng tâm. **Từ bước 1 đến bước 4: không bàn giải pháp thi công** (ảnh hưởng DB, logic code) — tránh mất thời gian khi nghiệp vụ chưa chốt, và tránh sửa thiếu vì tài liệu quá dài.

---

## Bảng ánh xạ nhanh: Bước → Skill đang dùng

| Bước | Skill/công cụ hỗ trợ | Mức độ phủ |
|---|---|---|
| 0. Làm rõ mã Jira | `ba-elicit-requirements` | Có, đầy đủ — gate bắt buộc trước khi vào bước 1 |
| Gate. PO lên kế hoạch | Không có — PO quyết định | Cần PO (go/no-go) |
| Gate. BA Lead chia task | Không có — BA Lead phân việc | Cần BA Lead (Huệ Linh) |
| 1. Giải pháp sơ bộ | (viết tay) | Phần "Yêu cầu nghiệp vụ"/"Giải pháp nghiệp vụ" + nghiên cứu đối thủ chưa có skill chuyên biệt (xem ghi chú) |
| 2. Trao đổi & chốt phạm vi | Không có — họp người thật | Chủ đích không tự động hoá |
| 3. Xây dựng Luồng & Figma | `easypos-design` (Figma theo design system) | Có; phần "luồng xử lý" mức nghiệp vụ hiện gộp chung trong `srs`, xem ghi chú |
| 4. Review & chốt giải pháp | `impact-analysis` | Có, dùng được sớm trên bản nháp; phần PO review giá trị/trải nghiệm cần PO |
| 5. Giải pháp chi tiết | `srs` (Create/Update) | Có, đầy đủ |
| 6. Đào tạo & bàn giao | Không có skill riêng | Cần PO (tạo mã Jira dev) |

---

## BƯỚC 0 — Làm rõ mã Jira (gate bắt buộc, làm trước Bước 1)

**Mục đích:** ticket Sale/KD/CSKH tạo ra thường chỉ có "Thông tin khách hàng" + "Nội dung yêu cầu" thô — phải diễn giải lại thành yêu cầu nghiệp vụ rõ ràng trước khi BA bắt tay nghiên cứu giải pháp, tránh hiểu sai đầu bài ngay từ gốc.

**Hoạt động:** chạy `/ba-elicit-requirements` trên ticket Jira (link hoặc mã, có thể nhiều ticket cùng lúc lấy từ JQL). Skill soạn đúng 5 mục — Đặc điểm người dùng / Câu chuyện nghiệp vụ / Phần mềm đáp ứng / Khó khăn / Mong muốn — giữ nguyên văn phần "Thông tin khách hàng"/"Nội dung yêu cầu" gốc bên dưới. In nháp cho xem trước, chỉ PUT lên Jira khi xác nhận; không tự ghi đè ticket đã làm rõ rồi; nhiều ticket thì xác nhận riêng từng cái, không gộp.

**Nguyên tắc quan trọng nhất:** phải phân biệt được **mong muốn** (nhu cầu nghiệp vụ, người dùng cần gì) với **giải pháp** (cách phần mềm sẽ làm) — mục 5 chỉ viết mong muốn, không lẫn cách giải quyết kỹ thuật/thiết kế màn hình vào đó.

**Xác định người cần hỏi lại (theo reporter của ticket):**
- Reporter là `quyennc` (ticket kéo từ trang khác về) → không hỏi lại quyennc, tìm thông tin KD + KH ngay trong nội dung ticket để làm rõ.
- Reporter là `Dương` → liên hệ trực tiếp Dương.

**Cách làm rõ từng mục:**
- Mục 3 (Phần mềm đáp ứng) — tự thao tác thử trên phần mềm để nắm hiện trạng, sau đó hỏi lại tester/dev phụ trách phần đó để confirm đã hiểu đúng chưa.
- Mục 5 (Mong muốn) — **bắt buộc** liên hệ KD hoặc KH để confirm đã hiểu đúng mong muốn, không tự suy diễn.

**Output:** ticket Jira đã cập nhật mô tả theo đúng 5 mục.

---

## GATE — PO lên kế hoạch

Sau khi ticket đã làm rõ (Bước 0), **PO xem và quyết định có làm hay không** (cần PO) — BA không tự ý chuyển sang làm giải pháp khi chưa qua gate này.

---

## GATE — BA Lead chia task

Nếu PO quyết định làm, **BA Lead Huệ Linh chia lại task** cho BA phù hợp (cần BA Lead) trước khi vào Bước 1.

---

## Làm giải pháp (Bước 1–6)

> Từ đây, mỗi bước là một task cụ thể nằm trong **kế hoạch tuần của dự án**, không phải việc BA tự làm ngoài kế hoạch.

### BƯỚC 1 — BA Nghiên cứu Giải pháp Sơ bộ

**Hoạt động:** từ ticket đã làm rõ ở Bước 0, nghiên cứu giải pháp đối thủ và đề xuất giải pháp sơ bộ giải quyết điểm đau chính của khách hàng.

**Đầu ra (giữ nguyên khung gốc):**
1. **Yêu cầu nghiệp vụ** — đối tượng, thời điểm, đầu vào, nội dung cần đáp ứng, đầu ra, kiểm soát nghiệp vụ, mục tiêu.
2. **Giải pháp nghiệp vụ** — phạm vi, luồng xử lý đề xuất, phạm vi ảnh hưởng.

**Dùng skill nào:**
- Nghiên cứu giải pháp đối thủ → chưa có skill chuyên biệt bám sẵn ticket; dùng `deep-recon` (loại `competitive`) hoặc nói chuyện với Mary (`agent-analyst`) khi cần đào sâu — không bắt buộc cho mọi ticket nhỏ.
- **Yêu cầu nghiệp vụ + Giải pháp nghiệp vụ → khoảng trống thật**: bộ skill hiện tại không có công cụ tách riêng sinh ra 2 mục này ở mức sơ bộ. Nghiệp vụ đủ lớn cần viết thành brief riêng thì dùng `product-brief`, nhưng đây là skill tổng quát (không có field/mẫu khớp 1-1 với khung gốc) — BA vẫn phải tự viết, không có tool sinh sẵn.

---

### BƯỚC 2 — Trao đổi & Chốt Phạm vi Giải pháp

**Mục đích:** BA trao đổi lại với team để chốt rõ phạm vi, đối tượng, quy tắc xử lý chính — đây chính là nơi chặn lỗi "BA tự mở rộng phạm vi" nêu ở đầu tài liệu.

**Nội dung cần thống nhất khi họp** (giữ nguyên bản gốc): đối tượng sử dụng, phạm vi áp dụng, luồng xử lý chính, trường hợp ngoại lệ, quy tắc kiểm tra/cảnh báo, nội dung ngoài phạm vi, có cần lưu lịch sử/nhật ký thao tác không.

**Công cụ:** không có — đây là bước con người quyết định, chủ đích không tự động hoá. Kết quả họp nên ghi lại ngay trong ticket Jira (comment hoặc mô tả) để có vết, tránh về sau cãi lại phạm vi đã chốt.

---

### BƯỚC 3 — Xây dựng Luồng & Figma

**Mục đích:** xây luồng xử lý (happy case + edge case) và thiết kế giao diện trên Figma theo đúng phạm vi đã chốt ở bước 2. **Không bàn ảnh hưởng DB/logic thi công ở bước này.**

**Đầu ra:** tài liệu mô tả luồng (happy case, edge case, hành vi người dùng, điều kiện xử lý, kết quả) + link Figma.

**Dùng skill nào:**
- Figma: `easypos-design` — dựng/cập nhật wireframe màu đúng design system EasyPOS từ wireframe trắng đen (Excalidraw).
- Luồng xử lý mức nghiệp vụ: **lưu ý quan trọng** — skill `srs` hiện viết luôn một lần cả luồng xử lý lẫn ảnh hưởng DB (mục 2.5 CSDL nằm chung trong cùng tài liệu), khác với tinh thần gốc là tách luồng (bước 3) ra khỏi DB (bước 5). Muốn giữ đúng trình tự gốc: chạy `srs` ở chế độ "Đi kỹ", dừng lại trước khi điền mục ảnh hưởng CSDL, đưa sang review ở bước 4, rồi mới quay lại điền DB ở bước 5 — việc tách giai đoạn này BA tự kiểm soát, skill chưa tự chia sẵn.

---

### BƯỚC 4 — Review & Chốt Giải pháp

**Mục đích:** xác nhận luồng và giao diện UI/UX đúng như phạm vi đã chốt — kiểm tra độ rõ ràng, tính hợp lý, bước thừa.

**Output:** luồng & Figma được chốt, kèm điểm cần chỉnh (nếu có).

**Dùng skill nào:**
- Review giá trị/trải nghiệm — cần PO ở bước này.
- `impact-analysis` — nếu nghiệp vụ có khả năng đụng module khác của EasyPOS, chạy sớm ở bước này (quét Confluence, ra ma trận ảnh hưởng) thay vì đợi tới bước 5 mới phát hiện xung đột.

---

### BƯỚC 5 — Giải pháp chi tiết

**Mục đích:** xây giải pháp kỹ thuật chi tiết — ảnh hưởng DB, giải pháp triển khai — dựa trên giải pháp nghiệp vụ đã chốt ở bước 4.

**Hoạt động:** trao đổi với Dev/QC về cấu trúc dữ liệu (nếu cần), viết tài liệu đầy đủ bám sát giải pháp đã chốt, trao đổi lại với team nếu phát sinh thay đổi phạm vi.

**Output:** tài liệu sẵn sàng cho Dev & QC thi công.

**Dùng skill nào:** `srs` (Create nếu chưa có, Update nếu đã có) — viết đủ UI chi tiết (field, ràng buộc), luồng chính/rẽ nhánh/lỗi, BR có mã tham chiếu, và mục luồng ảnh hưởng lấy từ `impact-analysis` (nếu đã chạy ở bước 4).

**Bắt buộc liên kết 2 chiều:** khi up tài liệu SRS lên Confluence, phải đính kèm mã Jira vào trang Confluence, đồng thời đính kèm ngược link Confluence vào ticket Jira — không được chỉ làm một chiều.

**Sau khi xong, BA báo lại nhóm squad-ba (Huệ Linh, Trần Hạnh, Thu Hồng, Quyền) để cùng góp ý review, rồi PO tạo mã tương ứng cho dev** (cần PO) — BA không tự tạo/giao ticket dev.

---

### BƯỚC 6 — Đào tạo & Bàn giao tài liệu cho Dev & QC

**Mục đích:** đảm bảo Dev & QC nắm rõ giải pháp nghiệp vụ + ảnh hưởng kỹ thuật, sẵn sàng triển khai — thực hiện trên mã Jira dev (cần PO, tạo ở cuối Bước 5).

**Hoạt động:** BA trình bày giải pháp chi tiết cho cả dự án, giải đáp thắc mắc, cập nhật tài liệu nếu cần. Trong quá trình thi công, BA sẵn sàng bổ sung nghiệp vụ nếu cần và **confirm lại với Hồng + Hạnh** nếu thay đổi giải pháp hoặc phạm vi.

**Người tham gia:** cả dự án.

**Output:** tài liệu giải pháp cuối cùng chính xác (nghiệp vụ + kỹ thuật), Dev & QC sẵn sàng triển khai, các bên liên quan xác nhận.

**Lưu ý:** ticket dev chỉ sẵn sàng bàn giao khi đã có **Acceptance Test** — việc tạo/chuẩn hoá ticket dev là của PO, BA chỉ cần biết để chuẩn bị nội dung AT kịp lúc, không chờ dev tự nghĩ case.

---

## Estimate thời gian theo quy mô Task (đã điều chỉnh giảm so với bản gốc)

**Định nghĩa quy mô:**
- Task Nhỏ: 1–2 màn hình, luồng đơn giản, không ảnh hưởng DB. Hầu như không cần họp chốt phạm vi riêng, review cũng nhanh. Ví dụ: quét mã QR CCCD tự động điền thông tin khách hàng.
- Task Vừa: 3–5 màn hình, luồng có điều kiện, thay đổi logic hoặc thêm field DB. Ví dụ: cải tiến toast cảnh báo/lỗi ở các màn Kho & Sản phẩm.
- Task To: module lớn, nhiều luồng, ảnh hưởng nhiều module, tích hợp API phức tạp. Ví dụ: tích hợp ShopeeFood — chưa từng có nghiệp vụ tương tự và ảnh hưởng nhiều luồng hiện có.

| Bước | Task Nhỏ | Task Vừa | Task To |
|---|---|---|---|
| 1. Giải pháp sơ bộ | 1–2 giờ | 0.5 ngày | 1–1.5 ngày |
| 2. Trao đổi & chốt phạm vi | ~15 phút | 0.25 ngày | 0.5–1 ngày |
| 3. Xây dựng Luồng & Figma | 1.5–2 giờ | 1–1.5 ngày | 2–3 ngày |
| 4. Review & chốt giải pháp | ~15–30 phút | 0.25 ngày | 0.5–1 ngày |
| 5. Viết giải pháp chi tiết | 1.5–2 giờ | 0.5–1 ngày | 2–3.5 ngày |
| 6. Đào tạo & bàn giao | ~15–30 phút | 0.25 ngày | 0.5 ngày |
| **Tổng cộng** | **~0.5–1 ngày** | **~3–4 ngày** | **~7–10 ngày** |

Thời gian làm việc thực tế (net working time); nhiều bước phê duyệt thì cộng thêm buffer. BA cập nhật tiến độ cuối ngày, họp daily đầu sáng hôm sau như hiện tại.

---

## Ghi chú cho BA Lead / người áp dụng

Các khoảng trống/điểm cần nhớ giữa quy trình gốc và bộ skill hiện có, để không hiểu nhầm là "đã tự động hết" hoặc bỏ sót bước bàn giao:
1. Bước 1 — mục "Yêu cầu nghiệp vụ" và "Giải pháp nghiệp vụ" (sau khi đã làm rõ mã Jira ở Bước 0) chưa có skill sinh sẵn, vẫn viết tay.
2. Bước 3 — skill `srs` không tách luồng nghiệp vụ ra khỏi ảnh hưởng DB như quy trình gốc muốn; cần BA tự dừng đúng chỗ nếu muốn giữ trình tự "chưa bàn DB trước khi chốt nghiệp vụ".
3. Bước 2 và 6 là các bước con người quyết định — không nên tìm cách tự động hoá, đúng tinh thần quy trình gốc (ngăn BA tự mở rộng phạm vi mà không xác nhận lại).
4. **Ranh giới ticket:** BA làm rõ (Bước 0) và làm giải pháp (Bước 1–5) trên ticket gốc do Sale/KD tạo; ticket dev là mã riêng (cần PO, tạo sau khi nhận giải pháp hoàn chỉnh) — BA không tự tạo/giao ticket dev.
