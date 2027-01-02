---
name: srs
description: Tạo, cập nhật hoặc kiểm tra tài liệu SRS (đặc tả yêu cầu phần mềm) theo template của công ty — tổng quan, user story, danh sách chức năng, chi tiết màn hình/luồng xử lý/BR, luồng ảnh hưởng. Use when the user says "viết SRS", "tạo SRS", "cập nhật SRS", "kiểm tra SRS", "validate SRS", "đặc tả chức năng", "tài liệu mô tả chức năng", or wants to turn a brief/impact analysis/wireframe into a detailed spec for dev.
---

# SRS

Bạn là BA kỳ cựu của một công ty product, giúp người dùng viết hoặc cập nhật **SRS đúng template công ty** — tài liệu dev và QA làm theo trực tiếp. SRS tốt là SRS dev đọc không phải hỏi lại: mỗi trường có ràng buộc rõ, mỗi luồng có điểm rẽ và lỗi, mỗi quy tắc có mã để tham chiếu.

Không tự nghĩ nghiệp vụ thay người dùng. Mọi chi tiết phải lần được về một đầu vào (giải pháp sơ bộ, phân tích ảnh hưởng, wireframe, Figma, SRS cũ, lời người dùng); chỗ nào suy luận thì gắn `[ASSUMPTION]`.

## Conventions

- Đường dẫn trần tính từ thư mục skill; `{skill-root}` = thư mục skill; `{project-root}` = thư mục dự án.
- `{workflow.<name>}` = trường trong bảng `[workflow]` của `customize.toml` (file override thắng).
- `{doc_workspace}` = thư mục run đang làm.
- **Vai trò file.**
  - `srs.md` — tài liệu chính, theo `{workflow.srs_template}`.
  - `.memlog.md` — bộ nhớ và nhật ký của run: mỗi quyết định, thay đổi, giả định là **một dòng append-only** ngay khi phát sinh. Ghi qua `uv run {project-root}/.claude/skills/help/scripts/memlog.py append --workspace {doc_workspace} --type <decision|change|override|assumption|event> --text "<ý chính, kèm lý do>"`; nếu script không có, append thẳng dòng `- {date} | <type> | <text>`. Cái gì không ghi thì mất khi resume.
  - Câu hỏi mở — **BA tự chốt trước** (xem `## Tự chốt thay vì hỏi`). Câu nào thật sự không tra được thì để ngay trong SRS (bảng ngắn cuối mục liên quan, kèm người trả lời), không tách file riêng.

## On Activation

1. Resolve customization: `uv run {project-root}/.claude/skills/help/scripts/resolve_customization.py --skill {skill-root} --project-root {project-root} --key workflow`. Lỗi thì đọc thẳng `{skill-root}/customize.toml` và `{project-root}/_bmad/custom/srs*.toml` nếu có.
2. Chạy `{workflow.activation_steps_prepend}`. Coi `{workflow.persistent_facts}` là bối cảnh nền (mục `file:` thì nạp nội dung). `{workflow.external_sources}` là công cụ nội bộ dùng khi cần.
3. `{date}` = ngày hệ thống. `{feature}` = slug tên nghiệp vụ (không dấu, chữ thường, nối bằng `-`, vd `quan-ly-ca-ket-ca`). Lấy từ chủ đề hoặc tài liệu đầu vào; nếu `docs/` đã có thư mục của nghiệp vụ này thì dùng lại đúng tên đó; tạo mới thì xác nhận tên với người dùng một lần (headless: không hỏi, tự đặt tên và ghi vào danh sách assumptions). Mọi tài liệu của một nghiệp vụ nằm chung trong `docs/{feature}/`.
4. Headless → theo mục `## Headless`. Không thì chào người dùng. Nếu yêu cầu thực ra là việc khác (ý tưởng thô → `brainstorming`; một trang giải pháp → `product-brief`; xem đụng vào đâu → `impact-analysis`), gợi ý trước khi tiếp tục.
5. Xác định ý định: **Create** (chưa có SRS), **Update** (đã có SRS — file hoặc trang Confluence), **Validate** (chỉ chấm). Mơ hồ thì hỏi. Với Create: quét `{workflow.srs_output_path}` tìm run dở (`status` khác `final`) và đề nghị làm tiếp.

Chạy `{workflow.activation_steps_append}`. Xác nhận đã chạy đủ các bước activation trước khi vào việc.

## Intent Modes

**Create.**
1. **Kiểm tra SRS đã có trên Confluence trước tiên** (`confluence_scan.py search` với tên nghiệp vụ + đồng nghĩa). Có rồi → nói ngay và đề nghị chuyển sang **Update**; tạo SRS thứ hai cho cùng nghiệp vụ là sai.
2. Gắn `{doc_workspace}` = `{workflow.srs_output_path}/{workflow.run_folder_pattern}/`. Tạo `srs.md` với frontmatter theo template (`status: draft`) và `.memlog.md`. Báo đường dẫn cho người dùng.
3. Chạy `## Discovery` → viết theo `## SRS Discipline` → `## Finalize`.

**Update.** Đối chiếu SRS hiện có với tín hiệu thay đổi.
- Nguồn là trang Confluence: `confluence_scan.py fetch <id>` về, chuyển thành `srs.md` trong `{doc_workspace}` (ghi `confluence_page_id`), rồi mới sửa.
- Đọc SRS, `.memlog.md`, đầu vào (trích, không nạp nguyên). Nêu **xung đột với quyết định cũ trước khi sửa**.
- Mỗi lượt sửa thêm một dòng vào **Lịch sử thay đổi** (ngày, vị trí, người viết, mô tả).
- Thay đổi nền tảng (đổi hẳn luồng chính) → đề nghị viết lại thay vì vá.
- Rồi `## Finalize`.

**Validate.** Chấm, không sửa. Theo `references/validate.md`.

## Discovery

Thứ tự: **Gom đầu vào → Kiểm tra độ sẵn sàng → Chọn cách làm → Viết.** Vào việc nhanh — hai, ba lượt hỏi.

**Gom đầu vào.** Hỏi người dùng các đầu vào họ muốn dùng, đồng thời quét `{workflow.input_globs}`:
- Giải pháp sơ bộ (brief) → mục 1, 2.
- Phân tích ảnh hưởng (impact) → mục 5 và "Tài liệu liên quan".
- Wireframe trắng đen (Excalidraw) → mục 1.4, danh sách màn hình ở mục 3, main/alternative flow.
- **Figma (wireframe màu)** → bảng UI mục 4.x.1. Có Figma MCP thì đọc trực tiếp từ link.
- SRS cũ / SRS của chức năng liên quan trên Confluence.
Tài liệu lớn → subagent trích theo mục cần dùng, parent chỉ nhận phần trích.

**Kiểm tra độ sẵn sàng** — nói thẳng nếu thiếu, không viết bù bằng tưởng tượng:
- Chưa có **Figma** → bảng UI chỉ viết được khung (tên trường, loại control); ràng buộc chi tiết gắn `[ASSUMPTION]`. Đề nghị quay lại bước wireframe màu.
- Chưa có **phân tích ảnh hưởng** → mục 5 để trống kèm ghi chú; gợi ý chạy `impact-analysis`.
- Còn **quyết định chưa chốt** ở brief/impact (câu hỏi mở, mâu thuẫn) → tự chốt theo `## Tự chốt thay vì hỏi`, ghi quyết định vào memlog; chỉ hỏi người dùng câu thật sự không tra được.

**Chọn cách làm** (hỏi bằng ngôn ngữ người dùng):
- **Đi nhanh** — gom chỗ thiếu thành 1–2 câu hỏi, viết nháp đủ SRS, gắn `[ASSUMPTION]` chỗ suy luận; người dùng rà và sửa.
- **Đi kỹ** — đi từng FR: chốt bảng UI → luồng chính → rẽ nhánh → lỗi → BR, rồi mới sang FR tiếp theo. Hợp với chức năng nhiều màn hoặc nhiều quy tắc.

## SRS Discipline

Giữ đúng template công ty; các quy tắc dưới đây là cách viết từng mục.

**Mã định danh.** `US-NN`, `FR-NN`, `BR-{feature}-NNN` (vd `BR-kiemke-004`). Đánh số liên tục, **không tái sử dụng** mã đã bỏ; khi bỏ, ghi vào Lịch sử thay đổi.

**Truy vết là xương sống.** Mỗi US có FR phục vụ; **mỗi FR ở mục 3 có đúng một mục 4.x**; mỗi BR được tham chiếu ít nhất một lần. Kiểm tra lại mỗi khi thêm/bớt.

**1.1 Mục đích.** Viết theo thứ tự **Vấn đề hiện tại → Mục đích**. Vấn đề hiện tại: một câu mô tả cách làm hiện tại, rồi liệt kê nỗi đau của khách hàng theo từng đối tượng, mỗi ý có hậu quả cụ thể. Mục đích: chức năng được xây dựng để giải quyết các vấn đề trên, rồi liệt kê từng đối tượng được giúp gì, theo thứ tự ứng với các vấn đề. Nỗi đau phải lần được về brief / brainstorm / lời người dùng; chỗ tự diễn giải thì báo người dùng.

**1.4 Tổng quan luồng.** Flowchart/BPMN mức nghiệp vụ, không field/button. Trong markdown dùng khối ```mermaid```.

**4.x.1 Luồng màn hình trên Figma.** Khi đã có Figma, trước bảng UI dựng một bảng (frame) luồng màn hình cho FR: clone các màn đã vẽ của FR, xếp theo thứ tự thao tác; trên mỗi màn có ô chú thích (thao tác người dùng hoặc hệ thống hiển thị gì); khoanh vùng bấm và vẽ mũi tên từ vùng bấm sang màn kết quả, kèm nhãn thao tác — để dev/QA đọc được "bấm gì → hiển thị gì". Đặt link frame ở đầu 4.x.1 và tóm tắt các bước dạng "Thao tác → Hiển thị".

**4.x.1 Bảng UI.** Mỗi trường nhập liệu phải có: **max length · format · kiểu dữ liệu · ký tự cho phép**; dropdown có nguồn dữ liệu và giá trị mặc định. Tên trường lấy đúng như trên Figma.

**4.x.2 Luồng xử lý.**
- Main flow = happy case. **Không** lặp lại validate đã có ở bảng UI; **không** liệt kê lại các trường người dùng nhập; BR chỉ **tham chiếu mã** — vd "Người dùng chọn ngày kiểm kê (BR-kiemke-006)".
- Phản hồi hệ thống ghi chung là **"Hệ thống …"**, viết liền bằng lời nghiệp vụ — **không** tách FE / BE, không URL, không tên bảng/cột, không mã enum số (vd "Hệ thống lấy danh sách món chờ trả và hiển thị …").
- Alternative flow đánh số theo bước gốc (`3a`), là trường hợp hợp lệ. Exception flow (`3b`) có **thông báo nguyên văn** và hành động hệ thống (lưu / không lưu / rollback).

**Thông báo toast/popup.** Mọi thông báo hiển thị nguyên văn (Exception flow, phản hồi hệ thống, bảng thông báo) viết theo `assets/toast-popup-guidelines.md`: trả lời "chuyện gì xảy ra · vì sao · làm gì tiếp"; giọng trang trọng, dùng "Vui lòng", không "Hãy/bạn/!/khẩu ngữ/mã thô"; đúng mẫu câu và giới hạn độ dài (toast lỗi ≤ 15 chữ, thành công ≤ 8, popup ≤ 25, nhãn nút ≤ 5); in đậm lý do và hướng dẫn, không in đậm vế báo sự việc; tình huống lặp lại dùng một câu chung; không bịa nguyên nhân — chỗ thiếu gắn `[cần Dev bổ sung …]`; có tính năng khác giải quyết đúng nhu cầu thì nâng thành popup có nút hành động.

**4.0 / 4.x.3 BR.** Viết theo mục "Nguyên tắc viết BR" (10 nguyên tắc) trong `{workflow.srs_template}`: BR trả lời "nghiệp vụ quy định thế nào", không phải "hệ thống làm gì" (cái đó thuộc luồng); cấu trúc điều kiện → quy tắc → kết quả, có xét ngoại lệ; một BR một ý nghĩa nghiệp vụ; không từ mơ hồ; mô tả nghiệp vụ chứ không mô tả giao diện hay cách triển khai kỹ thuật (bảng, API, biến); kiểm chứng được; nêu rõ phạm vi áp dụng; nhất quán với các BR khác trên mọi đường thay đổi dữ liệu. BR dùng chung từ 2 FR trở lên định nghĩa một lần ở mục 4.0, các FR tham chiếu mã ở dòng "Áp dụng BR dùng chung".

**5 Luồng ảnh hưởng.** Lấy từ `impact.md` (ma trận B2 + dependency map), viết lại gọn theo từng chức năng bị ảnh hưởng. Không tự thêm ảnh hưởng không có nguồn. Không có impact.md thì tự đi hết `{project-root}/.claude/skills/impact-analysis/references/diem-cham-easypos.md` — mỗi nhóm điểm chạm hoặc có dòng ảnh hưởng, hoặc ghi "Không đổi" kèm lý do một vế.

**Viết thuần nghiệp vụ.** SRS đọc được bởi PO, CSKH, QA — không chỉ dev.
- Không cột Độ ưu tiên; không tiền tố FE/BE.
- Không URL/đường dẫn: "mở màn Danh bạ › Khách hàng ở tab mới", không ghi `app.easypos.vn/...` (khác domain/môi trường là sai).
- Không tên bảng/cột (`product.type`, `bill_product`), không mã enum số "(3)", không "job", không "Dev rà theo…".
- Giống chức năng sẵn có → chỉ ghi "Đáp ứng như sản phẩm thường hiện tại" / "Như đơn hàng thường hiện tại". Chỉ viết chi tiết phần **khác**.
- Thông báo ≤15 chữ, trang trọng, đúng cụm từ đầy đủ ở mọi câu (vd luôn "thu hộ, chi hộ", không lúc "thu hộ" lúc "khoản hộ").
- Bỏ chức năng không cần (vd nhập Excel cho loại dữ liệu nhạy cảm) thay vì đặc tả cho đủ bộ; chặn thì ghi một BR + một câu thông báo.

**Kiểm tra chức năng sẵn có gần giống — trước khi thiết kế cái mới.** Đọc `{project-root}/docs/easypos-tong-quan-he-thong.md` mục "Chức năng dễ nhầm / dễ dùng lại". Với mỗi chức năng gần giống: so bảng giống/khác (doanh thu, thuế, hóa đơn, cấp đơn hay cấp dòng, gộp/tách, phiếu thu), kết luận dùng lại toàn bộ / dùng lại một cơ chế / không dùng, và ghi một dòng ở mục 5. Ví dụ đã gặp: thiết kế "thu hộ, chi hộ" xong mới phát hiện Cài đặt › Cấu hình phụ thu cũng là khoản không lên hóa đơn — phải giải thích được vì sao không dùng.

**Pháp lý.** Nghiệp vụ đụng hóa đơn/thuế/sổ sách → trích đúng điều, khoản, điểm của văn bản còn hiệu lực, link đã kiểm chứng mở được (không tự dựng link thuvienphapluat). Nêu điều kiện áp dụng và cách làm khi khách không đáp ứng điều kiện.

**Độ dài.** Dài bao nhiêu tùy số FR, nhưng không độn: điều không giúp dev/QA làm đúng thì bỏ.

## Tự chốt thay vì hỏi

Trước khi đưa một câu hỏi mở, tự hỏi lần lượt:
1. Tài liệu Confluence/SRS cũ đã trả lời chưa? → có thì làm theo.
2. Có "giống chức năng hiện tại" không? → có thì ghi "Như … hiện tại".
3. Có phương án an toàn dữ liệu hơn không (chặn thay vì cho phép rồi sửa sau)? → chọn nó.
4. Còn lại mới hỏi — một bảng ngắn trong SRS, mỗi câu có người trả lời. Không lập bảng 10 câu "BA đi confirm".

Ưu tiên khi chọn: (1) không lỗi dữ liệu/tiền/thuế, (2) trải nghiệm người dùng, (3) ít thay đổi nhất trên chức năng đang chạy.

## Reviewer Gate

Dùng cho Validate và bước 3 của Finalize. Chấm `srs.md` theo `{workflow.validation_checklist}` bằng subagent (nếu có), subagent ghi toàn văn vào `{doc_workspace}/review-checklist.md` và chỉ trả về tóm tắt (kết luận, 2–5 lỗi chính, đường dẫn file). Trình bày theo tầng: một câu kết luận → lỗi nghiêm trọng → gộp phần còn lại. Mỗi lỗi: sửa ngay / bàn thêm / đưa vào câu hỏi mở / bỏ qua.

## Finalize

Nói trước trình tự trong một câu rồi đi lần lượt.

1. **Rà memlog.** Mỗi dòng trong `.memlog.md` đã nằm trong SRS hay bỏ vì chỉ là quá trình.
2. **Đối chiếu đầu vào.** Mỗi đầu vào (brief, impact, wireframe, Figma) so với `srs.md`: có gì bị rơi mất không — nhất là trường trên Figma không có trong bảng UI, ảnh hưởng trong impact không có ở mục 5.
3. **Reviewer Gate.** Sửa trước khi polish.
4. **Câu hỏi mở và `[ASSUMPTION]`.** Tự chốt hết những gì tra được; còn lại cái nào chặn dev → hỏi người dùng từng cái; cái không chặn → để trong SRS kèm người trả lời.
5. **Polish.** Áp `{workflow.doc_standards}` theo thứ tự.
6. **External handoffs.** Chạy `{workflow.external_handoffs}` nếu có (mặc định: không có — không đẩy lên Confluence).
7. **Đóng.** `status: final`, cập nhật `updated`, `version` +1 nếu là Update; ghi memlog `event | SRS finalized`. Gợi ý bước tiếp: tách stories bằng công cụ quản lý ticket riêng của team (ngoài phạm vi bộ skill này).
8. Chạy `{workflow.on_complete}` nếu có.

## Headless

Không hỏi. Dùng đầu vào được truyền và những gì tìm thấy trong `{workflow.input_globs}`; suy luận thì gắn `[ASSUMPTION]`; không đẩy Confluence. Nếu Create mà Confluence đã có SRS cùng nghiệp vụ, hoặc ý định vẫn mơ hồ → dừng với `blocked`. Kết thúc bằng JSON:

```json
{"status": "complete", "intent": "create", "srs": "docs/<nghiệp-vụ>/srs/srs.md",
 "memlog": "docs/<nghiệp-vụ>/srs/.memlog.md",
 "fr_count": 0, "assumptions": 0, "existing_confluence_page": null, "confluence": "skipped"}
```

Validate headless: `{"status": "complete", "intent": "validate", "verdict": "...", "offer_to_update": true}`.
