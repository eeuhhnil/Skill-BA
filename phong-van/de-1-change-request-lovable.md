# Đề 1 — App quản lý Change Request trên Lovable

## 1. Giả định (nêu khi trình bày)

| # | Điểm đề bài chưa rõ | Giả định | Câu hỏi lại khách hàng |
|---|---|---|---|
| A1 | Estimate **đúng 5** man-day | Được duyệt nội bộ (đề chỉ bắt buộc với "trên 5") | Ngưỡng 5 tính ≤5 hay <5 là duyệt nội bộ? |
| A2 | CR ≤5 có được gửi khách duyệt không | Có — duyệt nội bộ là *được phép*, không bắt buộc | Có CR nhỏ nào bắt buộc khách duyệt (ví dụ đổi nghiệp vụ lõi)? |
| A3 | Từ chối ở bước nào | Từ "Đang đánh giá" (nội bộ thấy không khả thi) và từ "Chờ khách duyệt" (khách không đồng ý) | Nội bộ có quyền từ chối CR của khách không, hay phải hỏi khách? |
| A4 | Rời "Đang đánh giá" sang Từ chối có cần estimate | Có — quy tắc áp cho mọi lối ra khỏi "Đang đánh giá" | Từ chối sớm có cần estimate không? |
| A5 | Từ chối / Hoàn thành có mở lại được | Không — là trạng thái cuối. Muốn làm lại thì tạo CR mới | Có cần "mở lại" CR không? |
| A6 | Estimate hợp lệ | Số > 0, bước 0,5 man-day. Chỉ sửa được khi ở "Mới" hoặc "Đang đánh giá"; từ "Chờ khách duyệt" trở đi bị khóa | Estimate có được sửa sau khi khách duyệt không (phát sinh thêm)? |
| A7 | Mã CR | `CR-001`, `CR-002`… tăng dần toàn hệ thống, không dùng lại | Có cần mã theo dự án / theo năm? (đề chưa có khái niệm dự án) |
| A8 | "Tổng man-day đã duyệt" | Tính CR ở trạng thái **Đã duyệt + Hoàn thành** | Khách muốn xem tổng theo kỳ (tháng/quý) không? |
| A9 | "Ai" trong lịch sử | Không có đăng nhập → người dùng nhập tên khi chuyển trạng thái | — |
| A10 | Lưu dữ liệu | Lưu trên trình duyệt (localStorage) để không phải cấu hình database | — (nêu là hạn chế) |
| A11 | Ngày yêu cầu | Bắt buộc, không được ở tương lai | Có cần hạn hoàn thành mong muốn không? |

## 2. Luồng trạng thái

```
Mới ──► Đang đánh giá ──► Chờ khách duyệt ──► Đã duyệt ──► Hoàn thành
              │                  │                ▲
              │                  └──► Từ chối      │
              ├──► Từ chối                         │
              └──► Đã duyệt (chỉ khi estimate ≤ 5) ┘
```

| Từ | Sang | Điều kiện |
|---|---|---|
| Mới | Đang đánh giá | — |
| Đang đánh giá | Chờ khách duyệt | Có estimate |
| Đang đánh giá | Đã duyệt | Có estimate **và** estimate ≤ 5 |
| Đang đánh giá | Từ chối | Có estimate |
| Chờ khách duyệt | Đã duyệt | — |
| Chờ khách duyệt | Từ chối | — |
| Đã duyệt | Hoàn thành | — |
| Từ chối, Hoàn thành | (không có) | Trạng thái cuối |

Nguyên tắc UI: **chỉ hiện nút cho bước hợp lệ**. Nút bị chặn bởi quy tắc thì hiện mờ, kèm lý do (ví dụ "Estimate > 5 man-day, cần khách duyệt").

## 3. Các prompt cho Lovable

Gửi lần lượt, **kiểm tra xong prompt trước mới gửi prompt sau**. Không gửi tất cả cùng lúc: sai một chỗ sẽ phải sửa nhiều chỗ, tốn credit.

### Prompt 1 — Khung app, tạo CR, danh sách

```
Build a small web app in Vietnamese to manage Change Requests (CR) for a software project team.
No login. Store all data in the browser's localStorage. Use a clean, simple admin layout with a left sidebar: "Tổng quan", "Danh sách CR".

CR fields:
- Mã CR: auto-generated, format CR-001, CR-002... incrementing, never reused, not editable
- Tiêu đề (required, max 200 chars)
- Mô tả (optional, multiline)
- Người yêu cầu (required, text)
- Ngày yêu cầu (required, date, cannot be in the future)
- Mức ưu tiên: Cao / Trung bình / Thấp (required)
- Estimate (man-day): optional at creation, number > 0, step 0.5
- Trạng thái: starts at "Mới"

Pages:
1. "Danh sách CR": table with columns Mã, Tiêu đề, Người yêu cầu, Ngày yêu cầu, Ưu tiên, Estimate, Trạng thái. Two filters: Trạng thái (multi-select) and Mức ưu tiên (multi-select), combinable. A "Tạo CR" button opens a form. Clicking a row opens the CR detail page.
2. CR detail page: shows all fields. Leave space for status actions (next step).

Seed 10 sample CRs covering all statuses (Mới, Đang đánh giá, Chờ khách duyệt, Đã duyệt, Từ chối, Hoàn thành), with estimates both below and above 5 man-day, and some without estimate.
Do not build status transitions or the dashboard yet.
```

### Prompt 2 — Luồng trạng thái và quy tắc nghiệp vụ

```
On the CR detail page, add status transition buttons. Only show buttons for valid next statuses:
- Mới → Đang đánh giá
- Đang đánh giá → Chờ khách duyệt, Đã duyệt, Từ chối
- Chờ khách duyệt → Đã duyệt, Từ chối
- Đã duyệt → Hoàn thành
- Từ chối and Hoàn thành are final: no buttons.

Business rules (enforce in the logic, not only in the UI):
1. A CR cannot leave "Đang đánh giá" (to any status) without an estimate. Disable the buttons and show: "Cần nhập estimate trước khi chuyển trạng thái".
2. If estimate > 5, "Đang đánh giá → Đã duyệt" is NOT allowed; it must go through "Chờ khách duyệt". Disable that button with: "Estimate trên 5 man-day, cần khách duyệt".
3. If estimate <= 5, both "Đã duyệt" (internal approval) and "Chờ khách duyệt" are allowed.
4. Estimate can only be edited when status is "Mới" or "Đang đánh giá"; it is read-only afterwards.
   On the detail page, add an inline edit for the Estimate field (number > 0, step 0.5) that is only shown in those two statuses. Apply the same validation as the create form.

Each transition asks for a confirmation with the actor's name (required text field "Người thực hiện").
Keep the existing layout: put the buttons in the existing "Thao tác trạng thái" card on the right. Disabled buttons stay visible with the reason shown under them.

Also fix one bug in the "Tạo CR" form: after closing it (X or "Hủy") and opening it again, the old values and error messages are still there. Expected: every time the form opens, all fields are empty (Ngày yêu cầu = today) and no errors are shown.
```

### Prompt 3 — Màn hình tổng quan

```
Build the "Tổng quan" page:
- One card per status (Mới, Đang đánh giá, Chờ khách duyệt, Đã duyệt, Từ chối, Hoàn thành) showing the number of CRs. Clicking a card opens "Danh sách CR" filtered by that status.
- One highlighted card: "Tổng man-day đã duyệt" = sum of estimates of CRs with status "Đã duyệt" or "Hoàn thành".
Numbers must update immediately when a CR is created or changes status.
```

### Prompt 4 — (không bắt buộc) Lịch sử và xuất CSV

```
1. Save a history record for each status change: thời điểm, người thực hiện, từ trạng thái, sang trạng thái. Also record creation as "— → Mới". Show it as a timeline on the CR detail page, newest first.
2. On "Danh sách CR", add "Xuất CSV" that exports the currently filtered list with all fields. Use UTF-8 with BOM so Vietnamese displays correctly in Excel.
```

### Mẹo tiết kiệm credit

Theo [docs Lovable — Credits and usage](https://docs.lovable.dev/introduction/credits-and-usage), đọc ngày 07/11/2026:
- Gói Free: 5 build credit/ngày, tối đa 30/tháng, không cộng dồn; reset 00:00 UTC (7h sáng giờ VN).
- Tính theo độ phức tạp. Ví dụ docs nêu: "Make the button gray" 0,5 · "Remove the footer" 0,9 · "Add authentication" 1,2 · "Build a landing page" 2,0. Xem chính xác ở menu "More options" → "Credits used" dưới mỗi câu trả lời.
- Plan mode: 1 credit/tin nhắn, không sửa code. Chat mode: "thường một phần nhỏ của credit".
- Bấm dừng giữa chừng vẫn bị tính phần đã làm.
- Có thêm 20 credit Cloud/tháng (database) — dữ liệu dùng chung được nếu cần.

Cách áp dụng:
- Gõ prompt sẵn trong file này, đọc lại rồi mới gửi. Prompt 1 lớn nhất, nên gửi đầu ngày khi đủ 5 credit.
- Chỉ dùng Plan mode khi thật sự chưa chắc AI hiểu đúng — tốn 1 credit, đắt hơn một lệnh sửa nhỏ.
- Ghi lại "Credits used" của từng prompt để trình bày.
- Khi AI làm sai, mô tả **đúng 1 lỗi + kết quả mong đợi** trong một prompt, không viết lại cả yêu cầu.
- Ghi nhật ký mỗi prompt: nội dung, credit đã trừ, kết quả đúng/sai. Đây là phần "quá trình tiếp cận Lovable" khi trình bày.

## 4. Test case

Dữ liệu chuẩn bị: CR-A estimate 3, CR-B estimate 5, CR-C estimate 8, CR-D chưa có estimate.

| ID | Nhóm | Điều kiện đầu | Thao tác | Kết quả mong đợi | Kết quả thực tế |
|---|---|---|---|---|---|
| TC01 | Tạo CR | — | Tạo CR đủ trường bắt buộc | Lưu thành công, mã tự sinh tăng 1, trạng thái "Mới" | Đạt — tạo CR-011; F5 không mất dữ liệu, mã không trùng |
| TC02 | Tạo CR | — | Bỏ trống Tiêu đề / Người yêu cầu / Ngày / Ưu tiên | Không lưu, báo lỗi đúng trường | Đạt (sau Prompt 2) — lần đầu: đóng form mở lại vẫn còn giá trị và lỗi cũ; đã sửa trong Prompt 2 |
| TC03 | Tạo CR | — | Nhập estimate 0 hoặc số âm | Không lưu, báo estimate phải > 0 | Đạt |
| TC04 | Tạo CR | — | Chọn ngày yêu cầu ở tương lai | Không lưu, báo lỗi ngày | Đạt — báo "Ngày yêu cầu không được ở tương lai" |
| TC05 | Lọc | Có CR đủ các trạng thái và ưu tiên | Lọc Trạng thái = "Đang đánh giá" + Ưu tiên = "Cao" | Chỉ hiện CR thỏa cả hai điều kiện | Đạt — lọc Chờ khách duyệt + Đã duyệt + Cao ra 2 CR (CR-010, CR-005) |
| TC06 | Luồng | CR "Mới" | Xem các nút chuyển | Chỉ có "Đang đánh giá" | Đạt — CR-011 (Mới): chỉ có nút "Đang đánh giá" |
| TC07 | Luồng | CR "Mới" | Thử chuyển thẳng sang "Đã duyệt" | Không có nút / không cho phép | Đạt — không có nút nào khác ngoài "Đang đánh giá" |
| TC08 | BR1 | CR-D "Đang đánh giá", chưa estimate | Chuyển sang "Chờ khách duyệt", "Đã duyệt", "Từ chối" | Cả 3 bị chặn, hiện lý do cần estimate | Đạt — CR-004: cả 3 nút mờ, báo "Cần nhập estimate trước khi chuyển trạng thái" |
| TC09 | BR1 | CR-D, nhập estimate 2 | Chuyển sang "Chờ khách duyệt" | Thành công | Đạt — CR-004 nhập 2: "Đã lưu estimate", cả 3 nút mở; nhập 2,3 báo "Estimate theo bước 0.5" |
| TC10 | BR2 | CR-C (8) "Đang đánh giá" | Chuyển thẳng sang "Đã duyệt" | Bị chặn, báo cần khách duyệt | Đạt — CR-003 (8): nút Đã duyệt mờ, báo "Estimate trên 5 man-day, cần khách duyệt" |
| TC11 | BR2 | CR-C (8) "Đang đánh giá" | Chuyển sang "Chờ khách duyệt" → "Đã duyệt" | Thành công | Đạt — CR-003 (8): Đang đánh giá → Chờ khách duyệt (estimate bị khóa) → Đã duyệt |
| TC12 | BR3 | CR-A (3) "Đang đánh giá" | Chuyển thẳng sang "Đã duyệt" | Thành công (duyệt nội bộ) | Đạt — CR-004 (2) duyệt thẳng; hộp xác nhận bắt buộc "Người thực hiện" |
| TC13 | BR3 | CR-A (3) "Đang đánh giá" | Chuyển sang "Chờ khách duyệt" | Thành công (A2) | Đạt — CR-004 (2): nút Chờ khách duyệt vẫn bấm được |
| TC14 | Biên | CR-B (5) "Đang đánh giá" | Chuyển thẳng sang "Đã duyệt" | Thành công (A1) | Đạt — CR-004 estimate 5: nút Đã duyệt bấm được |
| TC15 | Biên | CR estimate 5,5 "Đang đánh giá" | Chuyển thẳng sang "Đã duyệt" | Bị chặn | Đạt — CR-004 estimate 5,5: nút Đã duyệt mờ |
| TC16 | Khóa estimate | CR "Chờ khách duyệt", estimate 3 | Sửa estimate thành 10 | Không cho sửa (A6) — chặn lách quy tắc | Đạt — CR-005 (Chờ khách duyệt): không có nút sửa estimate |
| TC17 | Luồng | CR "Chờ khách duyệt" | Chuyển sang "Từ chối" | Thành công; sau đó không còn nút nào | Đạt — CR-005 Chờ khách duyệt → Từ chối, sau đó không còn nút |
| TC18 | Luồng | CR "Đã duyệt" | Chuyển sang "Hoàn thành" | Thành công; sau đó không còn nút nào | Đạt — CR-004 Đã duyệt → Hoàn thành, sau đó không còn nút (estimate cũng bị khóa từ Đã duyệt) |
| TC19 | Tổng quan | Ghi lại số liệu trước | Chuyển 1 CR (estimate 3) từ "Đang đánh giá" sang "Đã duyệt" | "Đang đánh giá" −1, "Đã duyệt" +1, tổng man-day +3 | Đạt — CR-011 (2) → Đã duyệt: Mới 3→2, tổng 22,5 → 24,5 |
| TC20 | Tổng quan | CR estimate 3 đang "Đã duyệt" | Chuyển sang "Hoàn thành" | Tổng man-day đã duyệt **không đổi** (A8) | Đạt — CR-003 (8) → Hoàn thành: Đã duyệt 3, Hoàn thành 4, tổng giữ 24,5; trang chi tiết hiện "Trạng thái cuối — không còn thao tác" |
| TC21 | Lịch sử* | — | Chuyển trạng thái 2 lần | Có 2 dòng: thời điểm, người, từ → sang | Đạt: CR-012 có 3 dòng (Tạo CR, Mới → Đang đánh giá, Đang đánh giá → Từ chối), mới nhất trên |
| TC22 | CSV* | Đang lọc Ưu tiên = "Cao" | Xuất CSV, mở bằng Excel | Chỉ có CR ưu tiên Cao, tiếng Việt không lỗi font | Đạt sau 1 prompt sửa: lần 1 Excel dồn 1 cột; lần 2 lọc Từ chối → đúng 3 CR, đúng cột |

\* Chỉ chạy nếu làm phần không bắt buộc.

**Gợi ý khi trình bày:** chọn 6–8 case quan trọng nhất (TC08, TC10, TC12, TC14, TC16, TC19) để nói. TC16 là case đáng nói nhất: quy tắc ">5 phải qua khách" có thể bị lách bằng cách duyệt nội bộ với estimate 3 rồi sửa thành 10. Đề không yêu cầu, nhưng người làm BA nên nhìn ra.

## 5. Hạn chế dự kiến (cập nhật sau khi build)

- Dữ liệu chỉ nằm trên trình duyệt đang dùng: đổi máy hoặc xóa cache là mất, không dùng chung cho cả đội.
- Không có đăng nhập nên "người thực hiện" là tự khai, không xác thực được.
- Không lưu được bằng chứng khách đã duyệt (email, biên bản).
- Không có khái niệm dự án / hợp đồng, nên chưa tính được man-day phát sinh theo từng hợp đồng.

## 6. Nhật ký build (dùng cho slide 6)

| # | Ngày | Việc | Credit | Kết quả |
|---|---|---|---|---|
| 1 | 07/11 | Prompt 1 — khung app, tạo CR, danh sách, 10 CR mẫu | 3,10 (gồm 1 lần AI tự sửa lỗi làm hỏng preview) | Đúng spec; thiếu ô sửa estimate ở trang chi tiết vì spec không ghi → bổ sung vào Prompt 2 |
| 2 | 07/11 | Test form và lọc (TC01–05) | 0 | Phát hiện lỗi form không reset khi đóng → gộp vào Prompt 2 |
| 3 | 07/11 | Prompt 2 — luồng trạng thái, quy tắc, sửa estimate, sửa lỗi form | 3,54 | Tưởng không chạy, thực ra tab preview riêng chưa F5 |
| 4 | 07/11 | Test luồng trạng thái (TC06–18) | 0 | Đạt hết |
| 5 | 07/11 | Prompt 3 — Tổng quan + nhãn trạng thái cuối | 2,55 (hết credit, 2m35s) | Dừng ở bước AI tự kiểm tra, nhưng code đã xong: Tổng quan hiện đúng (Mới 3, Đã duyệt 3, Từ chối 2, Hoàn thành 3, tổng 22,5) |
| 6 | 08/11 | Prompt 4 — Lịch sử trạng thái + Xuất CSV | 2,72 (còn 2,28) | TC21 đạt (3 dòng lịch sử, mới nhất trên, giờ GMT+7). TC22: CSV có BOM, tiếng Việt đúng nhưng Excel vùng VN không chia cột (CSV dùng dấu phẩy, Excel VN dùng ;), cột lịch sử là JSON thô, giờ UTC → AI làm đúng chữ prompt nhưng không tính tới môi trường người dùng. Dòng tạo CR hiện "— → Mới" (do câu chữ prompt) |
| 7 | 08/11 | Prompt 4b — Sửa CSV (dấu ;, lịch sử dạng chữ, ngày dd/mm/yyyy) + "Tạo CR" | 1,90 | TC22 đạt: lọc Từ chối → 3 CR (CR-012, 007, 005), Excel chia đúng cột, lịch sử đọc được, estimate 12,5. TC21: dòng tạo hiện "Tạo CR", giờ dd/mm/yyyy HH:mm. Hạn chế: CR mẫu tạo trước Prompt 4 chỉ có lịch sử một phần |

Tổng ngày 07/11 cho project: 6,64 credit — 4,20 lấy từ credit miễn phí trong ngày, 2,44 lấy từ credit dự phòng. Còn lại: 0 trong ngày + 2,55 dự phòng (hạn 07/11/2027).

Kết quả test sau Prompt 4 + sửa CSV: 22/22 đạt; 2 lỗi đã sửa (form không reset, CSV không chia cột trong Excel).

Kết quả test sau Prompt 3: 20/22 đạt, 0 lỗi; còn TC21, TC22 chờ Prompt 4. (Trước đó: 18/22 đạt, 0 lỗi; 4 case chờ Prompt 3, 4.)

Góp ý gom cho lần prompt sau: trạng thái cuối (Từ chối, Hoàn thành) nên hiện "Trạng thái cuối — không còn thao tác" thay vì ô trống.

## 7. Việc còn lại

**Hôm nay (không tốn credit):**
- [x] TC06, TC07 — mở CR-001 (Mới): chỉ có đúng 1 nút "Đang đánh giá"
- [x] TC17 — CR-005 (Chờ khách duyệt) → Từ chối: sau đó không còn nút
- [x] TC02 (kiểm tra lại) — mở form Tạo CR, gõ dở, đóng, mở lại: form phải trống
- [x] Ghi lại "Credits used" của Prompt 2 (More options dưới câu trả lời)

**Ngày mai sau 7h (có 5 credit):**
- [x] Gửi Prompt 3 (Tổng quan) + thêm dòng "Trạng thái cuối — không còn thao tác"
- [x] Ghi số Tổng quan trước khi test
- [x] TC19 — duyệt 1 CR estimate ≤ 5 (dùng CR-011, estimate 2: Mới → Đang đánh giá → Đã duyệt → tổng +2): Đã duyệt +1, tổng man-day tăng đúng estimate
- [x] TC20 — CR-003 (Đã duyệt, 8) → Hoàn thành: tổng man-day không đổi
- [x] Gửi Prompt 4 + prompt sửa CSV, chạy TC21, TC22: đạt. Tổng project 13,9 credit (13,8 build + ~0,1 run). Kết quả: 22/22 đạt
- [ ] Bấm Publish, lấy link chính thức

**Trước buổi phỏng vấn:**
- [ ] Điền slide Đề 1: link app, số credit, lỗi AI, kết quả test (x/22)
- [ ] Đổi dữ liệu mẫu về trạng thái đẹp để demo theo kịch bản slide 2 (CR mới, chưa estimate)
- [ ] Tập demo 4 phút theo kịch bản
