# Review SRS Skill

Skill hỗ trợ BA Lead review SRS và tài liệu BA thuần nghiệp vụ. Được thiết kế để hoạt động độc lập, có thể đặt cạnh skill `srs` hiện tại.

## Cấu trúc

```text
review-srs/
├── SKILL.md
├── README.md
├── references/
│   ├── review-workflow.md
│   ├── review-checklist.md
│   ├── edge-case-catalog.md
│   ├── ui-figma-check.md
│   └── severity.md
└── templates/
    └── review-report.md
```

## Cài đặt

### Claude Code

Copy thư mục `review-srs` vào:

```text
.claude/skills/review-srs/
```

Sau đó gọi `/review-srs` hoặc yêu cầu tự nhiên, ví dụ:
- Review toàn bộ SRS này trước khi bàn giao.
- Review riêng FR-03, tập trung vào flow và business rule.
- Review edge case cho nghiệp vụ hủy đơn.
- Re-review tài liệu sau khi BA đã sửa các finding.

### Dùng cùng skill `srs`

- `srs`: tạo, cập nhật, hoàn thiện SRS.
- `review-srs`: kiểm tra chất lượng độc lập, không sửa tài liệu khi đang review.

Không thay thế `srs-template.md` và không sửa trực tiếp `SKILL.md` của skill `srs`. Khi template SRS thay đổi, cần cập nhật checklist tương ứng để tránh lệch chuẩn.

## Nguyên tắc vận hành

- Review không đồng nghĩa với tự chốt nghiệp vụ.
- Mọi finding cần dẫn vị trí cụ thể.
- Edge case phải được rà theo từng FR, nhưng chỉ giữ các tình huống có liên quan.
- Bảng UI được đối chiếu với màn Figma (bản Web) qua Reqwise Figma MCP; cần mở plugin Reqwise Figma MCP trên Figma Desktop.
- Thiếu nguồn thì nêu giới hạn đánh giá.
- Không review API/DB/kiến trúc trong phạm vi mặc định.
