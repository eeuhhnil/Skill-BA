---
name: figma-luong-man-hinh
description: Vẽ "Luồng màn hình" tổng quan cho từng FR của SRS lên Figma — mỗi FR một khung xám, bản sao các màn thật xếp theo bước, ô chú thích phản hồi hệ thống trên mỗi màn, khung xanh đánh dấu chỗ bấm, mũi tên + nhãn hành động; luồng chính hàng trên, rẽ nhánh/lỗi hàng dưới. Dùng khi BA nói "vẽ luồng màn hình", "vẽ flow tổng quan FR", "vẽ luồng chức năng lên Figma", "nối các màn theo FR", hoặc gọi /figma-luong-man-hinh.
allowed-tools: Read, Glob, Grep, Bash, Edit, Write, AskUserQuestion, mcp__reqwise-figma__figma_status, mcp__reqwise-figma__figma_read, mcp__reqwise-figma__figma_write, mcp__reqwise-figma__figma_docs
user-invocable: true
argument-hint: "[đường dẫn srs.md] [FR-01, FR-02… | tất cả] — để trống thì hỏi"
---

# /figma-luong-man-hinh — Luồng màn hình theo từng FR

Trả lời BA bằng **tiếng Việt**. Công cụ là plugin **Reqwise Figma MCP** (`mcp__reqwise-figma__*`).

**Khung mẫu (chuẩn kiểu dáng):** file `Pos`, node `7260:163702` — "FR-01 · Luồng màn hình – Tab Tổng món"
(https://www.figma.com/design/sWkzUgnnhnNGnj94KXzim7/Pos?node-id=7260-163702). Khi nghi ngờ cách trình bày, chụp khung này (scale 0.15) để so.

Khác với `/figma-userflow` (hộp + mũi tên trừu tượng): ở đây là **màn thật** đã thiết kế, nối với nhau như một storyboard để dev/tester nhìn là biết bấm gì → ra màn nào → hệ thống làm gì.

## Tài nguyên trong skill

- `scripts/draw-flow.js` — script vẽ cả khung một lần. Đọc file, thay khối `SPEC` cuối file, gửi nguyên văn làm `code` của `figma_write`. Không sửa phần helper.

## 0. Hỏi đầu vào (luôn làm đầu tiên)

1. **Đã có `docs/{feature}/ux/figma/figma-log.md`?** Có file + page Figma ghi sẵn → hỏi một câu xác nhận dùng lại.
2. Nếu chưa, **hỏi BA một lượt** bằng AskUserQuestion (không đặt mặc định cho link):
   - **Link Figma**: link file (hoặc link tới một node/section chứa các màn của nghiệp vụ) và tên page muốn vẽ khung luồng vào.
   - **Tài liệu SRS**: Glob `docs/*/srs/srs*.md`, liệt kê làm lựa chọn (file sửa gần nhất xếp đầu); BA có thể dán đường dẫn khác hoặc link Confluence.
   - **FR nào**: một FR, vài FR, hay tất cả FR có mục "Luồng xử lý".
3. Tách `node-id` từ link: `node-id=7260-163702` → `7260:163702`. Có node-id thì đó là vùng chứa màn để tìm (mục 2), không phải chỗ vẽ.

## 1. Kết nối plugin Figma (bắt buộc trước khi đọc/vẽ)

1. Gọi `figma_status`. Đọc `mode` rồi `pluginConnected`:
   - `false` → **dừng**, hướng dẫn BA: mở file trong **Figma Desktop** → Plugins → Development → **Reqwise Figma MCP**, giữ cửa sổ plugin mở; rồi gọi lại `figma_status`.
   - `null` → chưa rõ, không kết luận mất kết nối; thử `figma_read` op `get_document_info` — chạy được là đã thông.
2. Đối chiếu `channels[].fileName` với file trong link BA đưa. Lệch → báo BA mở đúng file; nhiều cửa sổ → truyền `file` (và `page`) cho mọi lệnh sau.
3. Chỉ kiểm tra **một lần mỗi phiên**.

## 2. Đọc SRS theo từng FR → dựng danh sách bước

Đọc mục `### 4.x. FR-xx – {Tên}` (đọc theo khoảng dòng, không đọc cả file nếu dài). Lấy:

| Nguồn trong FR | Thành gì trên khung |
|---|---|
| `Điều kiện kích hoạt` / bước 1 Main flow | màn đầu tiên + nhãn vào luồng (`entry`) |
| Main flow – cột **Hành động người dùng** | **nhãn mũi tên** + **vùng bấm** trên màn nguồn |
| Main flow – cột **Phản hồi hệ thống** | **ô chú thích** trên màn đích (viết gọn, giữ nguyên tên nút/trường trong ngoặc kép) |
| Alternative flow (`3a`, `5a`…) | hàng dưới (row 1…), nối từ màn của bước gốc |
| Exception flow (`8c`…) | hàng dưới cùng; màn đích là trạng thái lỗi (toast/inline) nếu đã có thiết kế |
| `#### 4.x.1. Màn hình chức năng` | tên màn / mã màn để tìm artboard |
| Kết quả không phải màn (phiếu in, file Excel, thông báo đẩy) | bước `small: true` dùng node có sẵn (vd `giay-in-K80`) |

Quy tắc gom:
- **Một màn đích = một bước.** Thao tác không đổi màn (chọn món, gõ tìm kiếm) mà không có thiết kế trạng thái riêng → gộp vào chú thích của màn hiện tại, không bịa màn mới.
- **Không gồm** bước chỉ là quy tắc hệ thống không nhìn thấy (tính lại tổng, đồng bộ realtime) — nêu trong chú thích nếu quan trọng.
- Đánh tên bước theo số bước SRS: `Bước 5 · {mã màn} - {tên màn}`; nhánh `Bước 2a · …`.
- Bỏ qua dòng ghi `[ASSUMPTION]` chưa chốt khi không có màn tương ứng; liệt kê lại cho BA ở báo cáo.

## 3. Tìm màn thật trong Figma cho từng bước

1. Đọc `figma-log.md` của nghiệp vụ (bảng "Màn đã vẽ" có node id) — nguồn nhanh nhất.
2. Còn thiếu → `figma_read` op `search_nodes` theo mã màn (vd `QLB3B`) / tên màn, giới hạn trong node BA đưa (`params.nodeId`) nếu có. Chỉ nhận FRAME cỡ màn (web 1920×1080, mobile ~390 rộng).
3. Trạng thái mở menu/popup chưa có artboard riêng → dùng `overlays` (clone popup/menu đã thiết kế ở màn khác đè lên màn nền, `dim: true` nếu là modal). Không có popup nào để clone → **ghi là thiếu**, không tự vẽ UI.
4. **Không có màn nào khớp** → đừng đoán. Hỏi BA một lần cho tất cả bước thiếu (AskUserQuestion: "chỉ node id", "bỏ bước này", "vẽ màn trước bằng /easypos-figma").
5. **Vị trí vùng bấm** (chỗ người dùng nhấn), theo thứ tự ưu tiên:
   - `{ find: "Đã xong", up: 1 }` — tìm theo chữ trên nút / tên layer trong màn nguồn, `up` leo lên khung nút; `nth` khi có nhiều kết quả (thứ tự như `search_nodes` trả về).
   - `{ nodeId: "…" }` — khi đã biết id phần tử (id trong màn **nguồn**, không phải bản clone).
   - `{ x, y, w, h }` — toạ độ trong màn, cho icon không có chữ (đo bằng `get_design_context` của màn, depth vừa đủ).
   - Bỏ trống — hệ thống tự chuyển (không có thao tác bấm): mũi tên đi từ cạnh màn.

## 4. Lập SPEC và cho BA duyệt trước khi vẽ

Trình BA **bảng storyboard** (ngắn) trước, rồi mới vẽ:

| Bước | Màn (node) | Hàng/cột | Chú thích | Từ ← nhãn mũi tên | Vùng bấm |
|---|---|---|---|---|---|

Sau khi BA đồng ý, viết `SPEC`:

```js
const SPEC = {
  title: "FR-02 · Luồng màn hình – {Tên FR}",   // luôn bắt đầu "FR-xx · Luồng màn hình – "
  x, y,                       // chỗ trống trên page (mục 5)
  update: "<frameId>",        // tuỳ chọn: vẽ lại khung cũ, giữ id + vị trí
  scale: 1,                   // tuỳ chọn; tự = 0.5 khi màn mobile
  steps: [{ id, row, col, source, name, caption, entry?, small?, overlays?: [{source, x, y, dim?, name?}] }],
  links: [{ from, to, label, hotspot?, dashed?, route?: "top" }],
};
```

- `row 0` = luồng chính, từ trái sang phải theo thứ tự bước. Nhánh rẽ đặt ở hàng dưới, **cùng cột hoặc lệch phải** so với màn gốc để mũi tên ngắn.
- `dashed: true` cho quay lại / Hủy / thử lại. `route: "top"` ép đi vòng trên (tự bật khi cùng hàng có màn ở giữa).
- Chú thích ≤ ~45 từ; dài hơn thì rút gọn, không chép nguyên bảng SRS.
- Nhãn mũi tên ≤ ~10 từ, bắt đầu bằng động từ: "Nhấn …", "Chọn …", "Nhập …, nhấn …".

## 5. Vẽ

1. **Chỗ đặt:** `figma_read` op `get_design_context` của page (sparse, depth 1), tìm khung `FR-xx · Luồng màn hình` đã có. Cùng FR đã có → hỏi BA vẽ đè (`update`) hay vẽ bản mới cạnh. Bản mới → đặt dưới khung luồng cuối cùng (y = đáy + 1000) hoặc cách x lớn nhất ≥ 2000. Không tự tạo page.
2. **Vẽ:** đọc `scripts/draw-flow.js`, thay khối `SPEC`, gửi cả file qua `figma_write` (`file`, `page` theo mục 0). Nhiều khung (nhiều FR / nhiều nền tảng) → gửi helper **một lần** và lặp qua mảng `SPECS` trong cùng lệnh, `y` khung sau = `box.y + box.h + 600` của khung trước. `state` của figma_write **không giữ được hàm** giữa các lần gọi, nên không tách ra nhiều lệnh.
   - Khung có mũi tên nét đứt quay về màn cột 0 (Hủy / quay lại) → **bỏ `entry`** của màn đó, vì nhãn quay về nằm đúng chỗ nhãn vào luồng.
3. **Đọc kết quả:**
   - `missingHotspots` — phần tử không tìm thấy; sửa `find`/`nth` hoặc dùng `{x,y,w,h}` rồi vẽ lại bằng `update`.
   - `audit` — chỉ lỗi của phần vừa vẽ (chú thích tràn, chữ bị cụt). Phải rỗng.
4. **Chụp một ảnh** khung (`screenshot`, scale 0.15) để tự kiểm: mũi tên có cắt ngang chú thích, nhãn có đè nhau không. Lệch nhỏ → bảo BA kéo tay được; lệch lớn → đổi hàng/cột trong SPEC rồi vẽ lại `update`.

Kiểu dáng do script lo (theo khung mẫu): nền `#E2E2E2`; màn giữ kích thước gốc, cách cột 400, hàng 700; chú thích nền trắng rộng 1000, padding 48, chữ 46 `#1E1E1E`; vùng bấm viền `#2F80ED` 4px bo 8; mũi tên gấp khúc `#2F80ED` 5px; nhãn chữ 30 `#2F80ED`.

## 6. Luật cứng

- **Chỉ dùng màn đã thiết kế** (clone), không vẽ UI mới, không sửa màn gốc. Thiếu màn → báo, không bịa.
- **Câu chữ theo SRS**; tên nút/trường giữ nguyên văn trong ngoặc kép. SRS và màn lệch nhau (nút tên khác, thiếu trường) → ghi vào báo cáo, không tự sửa bên nào.
- **Mỗi FR một khung.** Không gộp nhiều FR vào một khung.
- Không vẽ khi plugin chưa kết nối; không tạo page; không xoá khung của người khác.

## 7. Ghi log và báo cáo

1. Thêm dòng vào `docs/{feature}/ux/figma/figma-log.md`, bảng "Màn đã vẽ" (tạo theo `.claude/skills/easypos-figma/assets/figma-log-template.md` nếu chưa có): `| L-FRxx | FR-xx · Luồng màn hình – … | n bước, m nhánh | SRS mục 4.x | <frameId> (x, y) |`.
2. Báo cáo ngắn cho BA:
   - khung đã vẽ: tên, node id, link `https://www.figma.com/design/<fileKey>/…?node-id=<id có dấu ->`;
   - bảng **bước không có màn / phần tử không tìm thấy** và đã xử lý thế nào;
   - **chỗ SRS và thiết kế lệch nhau** phát hiện khi nối;
   - nhắc: các khối kéo tay được, nhưng mũi tên là đường vẽ tĩnh — dời màn thì phải kéo lại mũi tên hoặc chạy lại skill với `update`.
