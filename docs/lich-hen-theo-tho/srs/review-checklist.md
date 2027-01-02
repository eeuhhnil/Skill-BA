# Review SRS Lịch hẹn theo thợ theo checklist

Bản được review: `docs/lich-hen-theo-tho/srs/srs.md` (draft, v1, 02/01/2027). Đối chiếu: `flow.md` (chốt 02/01/2027), `giai-phap-so-bo.md`, danh mục điểm chạm EasyPOS.

**Kết luận:** SRS có đủ khung và truy vết tốt. Cần sửa một mâu thuẫn trạng thái (BR-014 với FR-04 1b), hai câu thông báo sai nội dung, một chỗ lệch bắt buộc giữa UI và BR, và định nghĩa "lịch chưa diễn ra" trước khi bàn giao. Đạt 18 / Chưa đạt 14 / Không áp dụng 0 (tính cả 25a, 25b).

## Cần sửa trước (ưu tiên cao)

- **BR-014 mâu thuẫn FR-04 1b.** FR-04 1b ghi "Lịch chưa có dịch vụ | Chạm thợ vẫn được: giữ chỗ cho thợ 60 phút từ giờ hẹn, lịch chuyển Đã hẹn". Còn BR-014 ghi "còn dịch vụ chưa có thợ hoặc chưa có dịch vụ nào → Chưa có thợ", bảng Trạng thái cũng ghi tương tự. Lịch này mở Sửa rồi Lưu lại sẽ quay về Chưa có thợ, còn thợ thì mất hoặc treo. → BA tự chốt: cho phép một dòng chỉ có thợ, chưa chọn dịch vụ (tính 60 phút). Sửa BR-014 thành "Mọi dòng đều có thợ → Đã hẹn; còn dòng chưa có thợ, hoặc lịch chưa có dòng nào → Chưa có thợ". Sửa nghĩa Chưa có thợ / Đã hẹn trong bảng Trạng thái cho khớp, thêm vào mô tả cột Thợ (4.3.1 dòng 7) câu "chọn được khi dòng chưa có dịch vụ". Sửa 4.4.1 dòng 1 từ "một dịch vụ" thành "một dịch vụ hoặc chưa có dịch vụ" (BA).
- **Câu báo sai khi nhập quá 1440.** FR-02 2f ghi "Nhập 0, số âm, số lẻ hoặc quá 1440 | 'Thời gian phải là số nguyên dương.'" Người nhập 1500 là số nguyên dương nhưng vẫn bị báo lỗi này. → Đổi thành "Thời gian phải từ 1 đến 1440 phút." (cùng kiểu với FR-11 1c). Đổi "số lẻ" thành "số thập phân" ở cả 2f và FR-11 1c, vì "số lẻ" dễ hiểu thành số không chia hết cho 2 (BA).
- **Câu báo sai nguyên nhân khi gói hết hạn.** FR-03 3e và FR-06 1d ghi "Gói đã hết lượt / hết hạn | … báo 'Gói {tên gói} đã hết lượt.'" Gói hết hạn mà báo hết lượt là sai nguyên nhân. → Tách hai câu: "Gói {tên gói} đã hết lượt." / "Gói {tên gói} đã hết hạn." (BA).
- **Ghi chú khi hủy lịch: UI và BR lệch nhau.** 4.8.1 dòng 3 ghi Ghi chú "Bắt buộc: Không", còn BR-031 ghi "Khác thì nhập ghi chú". → Giữ không bắt buộc để thao tác nhanh. Sửa BR-031 thành "Khác thì có thể nhập ghi chú" (BR-032 sửa theo cùng cách nếu cần) (BA).
- **"Lịch chưa diễn ra" chưa có định nghĩa.** Cụm này dùng ở FR-02 2a, BR-035, BR-038, 4.12. Lịch hôm nay đang Quá giờ (vẫn là Đã hẹn) có bị chặn xóa khách hoặc dịch vụ không? Có về Chưa có thợ khi bỏ thợ không? Chưa rõ. → Thêm định nghĩa dưới bảng Trạng thái: "Lịch chưa diễn ra = lịch Chưa có thợ / Đã hẹn của hôm nay (kể cả Quá giờ) hoặc các ngày sau" (BA).
- **Lịch "Xong · ghi bổ sung" không sửa lại được.** Bảng Trạng thái cho Xong chỉ có "Xem đơn", BR-032 chỉ áp cho lịch Đã hủy. Ghi nhầm Khách đã đến hoặc liên kết nhầm đơn thì không sửa lại được. Trường hợp 2b "Không có đơn" thì nút Xem đơn không có gì để mở. → Thêm "Sửa kết quả" cho lịch Xong · ghi bổ sung (không có đơn từ Khách đến), dùng đúng hộp FR-09. Ẩn Xem đơn khi lịch không liên kết đơn (BA).

## Từng mục checklist

### A. Cấu trúc
1. **Đạt.** Đủ các mục từ Lịch sử đến mục 5.
2. **Đạt.** Có dòng 02/01/2027. Cột Người viết chỉ ghi "BA", nên ghi tên người viết.
3. **Chưa đạt.** `| SRS Đặt bàn trước – Web (nghiệp vụ gốc) | Confluence EP, trang 50698265 |` và `| SRS Tính hoa hồng … | Confluence EP, trang 60555704 |` không mở được. Các file `docs/...` là đường dẫn trên máy, dev không mở được. → Ghi link Confluence đầy đủ (flow.md đã có URL). Khi đưa lên Confluence thì đính kèm hoặc dẫn link tới giải pháp sơ bộ, luồng và prototype (BA).

### B. Tổng quan
4. **Đạt.** Có đủ mục đích (ghi lịch theo thợ), đối tượng (chủ tiệm, thu ngân, lễ tân) và kết quả (biết thợ trống, nhắc khách, mở đơn không nhập lại).
5. **Đạt.** Loại hình Nail & Spa; nền tảng Web (máy tính, máy tính bảng), Mobile làm T2.
6. **Đạt.** Không có field hay button. Sơ đồ có lỗi, xem mục 26.

### C. Truy vết
7. **Đạt.**
8. **Đạt.** 13 US đều có FR phục vụ, không có FR mồ côi. Riêng thao tác "In phiếu" ở bảng Trạng thái chưa có FR hay luồng, xem mục 26.
9. **Chưa đạt.** Mục 3 ghi `FR-07 … Cảnh báo trùng giờ khi chọn nhân viên phục vụ`, mục 4.7 ghi `FR-07 – Cảnh báo trùng giờ khi chọn nhân viên phục vụ ở Bán hàng`. → Dùng chung một tên (BA).
10. **Chưa đạt.** Mã trong SRS không trùng nhau, nhưng đã đánh lại so với flow.md mà không có bảng đối chiếu. Dễ nhầm nhất: flow.md và các commit gần đây dùng **BR-LH-37 = Lịch sử**, còn SRS dùng **BR-lichhen-037 = Thời lượng dịch vụ** (Lịch sử là BR-lichhen-007). → Thêm vào Lịch sử thay đổi một dòng "Đánh lại mã BR theo SRS, bảng đối chiếu BR-LH-xx ↔ BR-lichhen-xxx", hoặc ghi mã cũ trong ngoặc ở từng BR (BA).
11. **Đạt.**

### D. Mô tả màn hình
12. **Chưa đạt.**
    - 4.3.1 dòng 1 `Khách hàng | Combobox tìm kiếm | … Tìm theo tên hoặc SĐT, từ 2 ký tự` chưa có độ dài tối đa → thêm "tối đa 100 ký tự; mọi ký tự" (cùng quy tắc với ô Tìm kiếm ở FR-01).
    - 4.8.1 dòng 3 `Ghi chú | … tối đa 200 ký tự` và 4.9.1 dòng 4 `Ghi chú | … Tối đa 200 ký tự` chưa nêu ký tự cho phép → thêm "mọi ký tự" (BA).
13. **Đạt.**
14. **Đạt.** Lệch bắt buộc ở Ghi chú khi hủy lịch đã ghi ở phần ưu tiên cao.
15. **Chưa đạt (hạn chế đã biết, không tính lỗi nặng).** Chưa có Figma, chỉ có prototype HTML. → Khi có Figma thì bổ sung link vào Tài liệu liên quan (BA/Design).

### E. Luồng xử lý
16. **Đạt.**
17. **Đạt.** Ghi chú nhỏ: main flow FR-08 gộp cả hủy (bước 1–2) và khôi phục (bước 3), đọc như hai use case. Có thể giữ, nhưng điều kiện kích hoạt nên tách rõ "bước 1–2: lịch Chưa có thợ / Đã hẹn; bước 3: lịch Đã hủy".
18. **Đạt.**
19. **Chưa đạt.** Một số luồng chép lại nội dung BR:
    - FR-03 bước 4: "mọi dịch vụ có thợ → Đã hẹn, còn thiếu → Chưa có thợ (BR-lichhen-014)".
    - FR-06 2c: "Lịch quay về Đã hẹn (đủ thợ) hoặc Chưa có thợ, bỏ liên kết đơn … (BR-lichhen-028)".
    - FR-10 bước 3: "tự chuyển Đã hủy, lý do Khách không đến, nguồn Hệ thống … (BR-lichhen-036)".
    - 4.1.1 dòng 14 chép lại câu của BR-007.
    → Luồng chỉ giữ kết quả ngắn kèm mã BR, ví dụ "Lưu lịch, xác định trạng thái (BR-lichhen-014)". Nhờ vậy khi sửa BR (như phần ưu tiên cao ở trên) chỉ phải sửa một chỗ (BA).
20. **Chưa đạt.**
    - FR-02 có bước `3a` và `3b`, nhưng main flow chỉ có 2 bước → đổi thành 1a/1b (theo bước mở popover), hoặc thêm bước 3.
    - FR-10 luồng rẽ nhánh có dòng `| 4 | Thợ bị bỏ khỏi Thợ hiện trên lịch / ngừng làm việc |` không có chữ cái và không có bước 4 gốc → chuyển thành bước 4 của main flow (flow.md FL-06 cũng để đây là một mốc tự động).
    - FR-05 `3a Bỏ tích Đã nhắc khách` không phải nhánh của bước 3 "Bấm Có" → đổi thành 1b.
    - FR-08 luồng lỗi ghi lần lượt `3d`, `2a`, `2b` → sắp lại theo thứ tự bước; 2b đang dùng chung cho cả khôi phục (bước 3) → tách ra (BA).
21. **Chưa đạt.** Còn thiếu các nhánh lỗi:
    - FR-05 chưa có "Lưu không thành công" → thêm "Chưa lưu được lịch hẹn. Vui lòng thử lại." | Không đánh dấu.
    - FR-09 chưa có trường hợp lịch vừa bị người khác khôi phục hoặc sửa → thêm nhánh "Lịch hẹn đã được cập nhật. Vui lòng tải lại." (BR-008).
    - FR-03 4g chỉ ghi "Tiền cọc âm hoặc không phải số", chưa có trường hợp vượt 999.999.999 ghi ở UI → gộp vào: "âm, không phải số hoặc vượt 999.999.999" (BA).
22. **Đạt.** Không có FE/BE, URL hay tên bảng.

### F. Quy tắc nghiệp vụ
23. **Đạt.** 38 BR đều được tham chiếu, không có mã nào thiếu định nghĩa.
24. **Chưa đạt.**
    - BR-007 ghi "phần hiển thị được dời sang T2 nếu thiếu công". Đây là quyết định kế hoạch, không phải quy tắc, nên QA không kiểm được. → Chốt có làm đợt này hay không. Nếu dời thì chuyển câu sang 1.3 "Ngoài phạm vi" và ghi rõ mốc vẫn được lưu từ đợt này (PO chốt, BA ghi).
    - BR-008 ghi "lịch vừa bị người khác **đổi trạng thái**", nhưng FR-03 4h, FR-05 3b, FR-09 dùng cho mọi thay đổi. Hai người cùng sửa nội dung một lịch (không đổi trạng thái) thì chưa có quy tắc. → "vừa bị người khác thay đổi (trạng thái hoặc nội dung)" (BA).
    - BR-032 thiếu ý flow.md BR-LH-09 "ghi người sửa, thời điểm, kết quả trước đó". → Thêm "mốc lịch sử ghi kết quả cũ → kết quả mới" (BA).

### G. Luồng ảnh hưởng
25. **Đạt.** Đã nêu rõ là chưa có tài liệu phân tích ảnh hưởng riêng.
25a. **Chưa đạt.** Đối chiếu danh mục điểm chạm, còn thiếu:
    - **Xóa nhân viên** (khác với ngừng làm việc): nhân viên đang có lịch chưa diễn ra thì chặn như FR-12 hay xử lý như ngừng làm việc? → Thêm một dòng ở mục Nhân viên. Đề xuất xử lý như ngừng làm việc (BR-035) để không chặn nghiệp vụ nhân sự.
    - **Khách ngừng hoạt động hoặc dịch vụ ngừng kinh doanh khi bấm Khách đến:** 4.12 1c ghi "lịch giữ nguyên", nhưng Bán hàng có cho chọn khách ngừng hoạt động không? → Thêm nhánh FR-06 hoặc ghi "Như Bán hàng hiện tại".
    - **Danh bạ:** đổi loại Khách hàng → Nhà cung cấp khi khách đang có lịch chưa ghi.
    - **Báo cáo:** mục 5 gộp "Doanh thu, lợi nhuận, theo nhân viên, hoa hồng, cuối ngày". Danh mục yêu cầu đi từng báo cáo → thêm trang chủ, ca, theo hình thức thanh toán, công nợ, sổ quỹ: "Không đổi: lịch không sinh đơn/chứng từ".
    - **Giao dịch bán:** phụ thu, đơn từ kênh khác (QR Order, nhập Excel) và máy POS chưa có dòng → ghi "Không đổi" kèm lý do.
    - **Tích hợp:** sàn TMĐT, vận chuyển chưa có dòng → "Không đổi".
    - **Danh sách sản phẩm:** có thêm cột hay bộ lọc Thời lượng không → ghi "Không đổi" nếu không thêm.
    - **Triển khai:** việc CSKH hướng dẫn chuyển (tiệm đang ghi lịch ngoài, ví dụ sổ hoặc Zalo) và mốc phát hành (BA).
25b. **Đạt.** Đã nêu Đặt bàn trước kèm lý do dùng lại, và lý do không giữ chỗ theo phòng hoặc giường.

### H. Nhất quán
26. **Chưa đạt.**
    - **Sơ đồ 1.4:**
      - `F -- Tới giờ --> N[Nhắc khách]` tạo một nút cụt trông như trạng thái, trong khi nhắc khách là thao tác tay làm trước giờ hẹn → bỏ nút N hoặc ghi chú ngoài sơ đồ.
      - `F -- Hủy lịch / 0h hôm sau chưa xử lý --> X` thiếu cạnh tương ứng cho E (Chưa có thợ cũng tự hủy lúc 0h theo BR-036) → đổi thành `E -- Hủy lịch / 0h hôm sau --> X`.
    - **Bảng Trạng thái với UI và luồng:**
      - Dòng Chưa có thợ có "In phiếu" (flow.md không có), nhưng không có "Gọi / Zalo", trong khi FR-05 cho Gọi / Zalo trên lịch Chưa có thợ → bổ sung "Gọi / Zalo" cho Chưa có thợ.
      - "In phiếu" từ xem nhanh không có dòng UI hay luồng nào. Nội dung Phiếu lịch hẹn chỉ nằm ở mục 5 → thêm dòng UI ở 4.1.1 (nút In phiếu), một nhánh luồng ở FR-03 hoặc FR-01, và ghi nội dung phiếu vào BR (khách, giờ, dịch vụ – thợ, cọc, ghi chú).
    - **Tên nút:**
      - FR-09 dùng "Nút Sửa", "Bấm Sửa trên lịch Đã hủy", trong khi FR-03 cũng dùng "Sửa" cho form sửa lịch, còn bảng Trạng thái ghi "Sửa kết quả" → đặt tên nút là **Sửa kết quả**.
      - Nút xác nhận trong hộp hủy: SRS ghi "Bấm Hủy lịch", flow.md FL-05 ghi "Xác nhận", bảng UI 4.8.1 không có dòng nút → thêm dòng "Đóng · Hủy lịch", đồng thời thêm câu mô tả "Lịch của {khách} lúc {giờ} sẽ chuyển sang Đã hủy." vào bảng UI. Hộp Sửa kết quả (4.9.1) cũng thiếu dòng nút "Hủy bỏ · Lưu".
    - **Tên người làm dịch vụ trên đơn:** 4.7.1 ghi "bước chọn nhân viên thực hiện", bảng UI và các chỗ khác ghi "Nhân viên phục vụ" → dùng đúng nhãn đang có ở Bán hàng cho mọi chỗ.
    - **Câu báo lưu lỗi:** FR-04 2e dùng "Chưa lưu được lịch hẹn…", FR-08 2b và FR-09 3b dùng "Chưa cập nhật được lịch hẹn…" cho cùng loại lỗi → chọn một câu.
    - **Vị trí hiện thông báo:** FR-10 bước 4 ghi `báo "{n} lịch của thợ {tên} đã chuyển sang Chưa có thợ."` nhưng chưa nói báo ở đâu (màn Nhân viên khi ngừng làm việc, hay màn Lịch hẹn) → ghi rõ nơi hiện (BA).
27. **Chưa đạt.** Các chỗ khác flow.md chưa ghi vào Lịch sử thay đổi:
    - FR-05 đặt điều kiện "chưa tới giờ hẹn + thời gian giữ lịch", nên lịch Quá giờ không gọi được khách. flow.md FL-02b không giới hạn giờ, và lọc Chưa nhắc (BR-004) vẫn gồm lịch Quá giờ → bỏ giới hạn giờ, cho Gọi / Zalo với mọi lịch Chưa có thợ / Đã hẹn.
    - Bảng Trạng thái thêm "In phiếu" cho Chưa có thợ.
    - Mã BR đánh lại (mục 10).
    - Nút hủy đổi từ "Xác nhận" sang "Hủy lịch".
    → Chỗ nào cố ý đổi thì ghi một dòng vào Lịch sử thay đổi; chỗ nào không cố ý thì sửa theo flow.md (BA).
28. **Đạt** (status: draft). Riêng câu "dời T2 nếu thiếu công" ở BR-007 cần PO chốt trước khi chuyển final.
29. **Chưa đạt.**
    - FR-03 4e ghi riêng câu "Số điện thoại chưa đúng định dạng.", trong khi UI đã ghi SĐT "Như Thêm khách hàng hiện tại" → bỏ 4e, hoặc ghi "Như Thêm khách hàng hiện tại" để không lệch với câu báo đang có.
    - FR-02 3b `Báo "Đã thêm nhân viên {tên}."` là câu của màn Nhân viên hiện tại → ghi "Như Thêm nhân viên hiện tại", chỉ giữ phần mới (tự tích vào Thợ hiện trên lịch, nút Quay lại).
    - FR-06 bước 3 ("trừ lượt gói, tính hoa hồng theo nhân viên trên đơn") và BR-027 chép lại cách tính hoa hồng → rút thành "Như Bán hàng hiện tại; lịch chuyển Xong (BR-027)" (BA).
30. **Chưa đạt.** Các câu đều không quá 15 chữ, nhưng có câu sai nội dung hoặc chưa đúng hoàn cảnh:
    - "Thời gian phải là số nguyên dương." (trường hợp quá 1440) và "Gói {tên gói} đã hết lượt." (trường hợp hết hạn): xem phần ưu tiên cao.
    - FR-03 4d "Vui lòng nhập {tên trường}." áp cho ô chọn Khách hàng sẽ ra "Vui lòng nhập Khách hàng." → với ô chọn dùng "Vui lòng chọn khách hàng."
    - Dòng Lịch sử "Sửa lần cuối {giờ} · {người làm}" hiện cả với lịch vừa tạo chưa sửa lần nào, và với mốc tự động ("· Hệ thống") → đổi thành "Cập nhật lần cuối {giờ} · {người làm} ▸" (chỉ đổi câu chữ, không đổi quyết định BR-LH-37).
    - Hướng dẫn ngày trống (BR-006) có bước "1. Bấm ô trống để đặt lịch", nhưng máy tính bảng dựng đứng hiện dạng Danh sách, không có ô trống → dạng Danh sách dùng câu "1. Bấm Đặt lịch" (BA).

## Tình huống chưa có cách xử lý (ngoài checklist)

- **Khách đến không giới hạn ngày:** FR-06 chỉ yêu cầu "Lịch Đã hẹn hoặc Chưa có thợ", nên bấm được Khách đến cho lịch ngày mai, và đơn sinh hôm nay. → Chỉ cho Khách đến với lịch hôm nay. Lịch ngày khác thì báo "Chỉ nhận khách cho lịch hôm nay." và hướng dẫn Sửa ngày trước (BA tự chốt).
- **Thông báo tự ghi không đến (FR-01 1b, UI dòng 15):** "Lần mở đầu tiên" và "bấm Đóng thì ẩn" chưa rõ tính theo từng người dùng hay cả chi nhánh → ghi "theo từng người dùng", để chủ tiệm vẫn thấy khi thu ngân đã đóng.
- **Gộp hai đơn từ lịch hẹn rồi hủy đơn sau gộp:** BR-028 chưa nói cả hai lịch cùng quay về hay không → bổ sung "các lịch theo đơn đó cùng quay về".
- **Nhắc khách trên máy tính:** Gọi chỉ hiện SĐT, không rời màn, nên bước 2 FR-05 "Quay lại màn Lịch hẹn" không xảy ra → ghi "Đóng hộp SĐT thì hỏi Đánh dấu đã nhắc khách?". Lịch đã nhắc mà gọi lại thì có hỏi lại hoặc cập nhật giờ nhắc không → ghi "có, cập nhật giờ nhắc mới".
- **Mã lịch:** được dùng để tìm, hiện trên tab đơn và phiếu, nhưng chưa định nghĩa cách sinh → thêm BR "Mã lịch tự sinh, không trùng trong cửa hàng (như mã đặt bàn hiện tại)".
- **Khách trùng SĐT:** BR-013 ghi "SĐT trùng khách có sẵn **của chi nhánh**". Nếu danh bạ khách dùng chung cả cửa hàng thì câu này sai và có thể tạo khách trùng → đối chiếu phạm vi danh bạ hiện tại rồi sửa (BA).
- **Xóa khách còn lịch Đã hủy:** BR-038 chỉ chặn khi còn lịch chưa diễn ra, nên lịch Đã hủy cũ mất khách → ghi "lịch Đã hủy giữ tên và SĐT đã lưu trên lịch".
- **FR-02 3a:** người dùng chọn "Không" ở hộp "Thoát mà không lưu thay đổi?" thì sao → ghi "ở lại popover, giữ dữ liệu".
