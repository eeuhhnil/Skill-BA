#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import re
import sys
import html as html_mod
import markdown

sys.stdout.reconfigure(encoding='utf-8')

def strip_frontmatter(text):
    if text.startswith('---'):
        end = text.find('\n---', 3)
        if end != -1:
            text = text[end + 4:].lstrip('\n')
    # Drop a leading H1 title line (Confluence page title already shows it).
    lines = text.split('\n')
    if lines and lines[0].startswith('# '):
        lines = lines[1:]
        while lines and lines[0].strip() == '':
            lines = lines[1:]
    return '\n'.join(lines)

def wrap_mermaid(html):
    def repl(m):
        code = m.group(1)
        return (
            '<ac:structured-macro ac:name="code">'
            '<ac:parameter ac:name="language">text</ac:parameter>'
            '<ac:plain-text-body><![CDATA[' + code + ']]></ac:plain-text-body>'
            '</ac:structured-macro>'
        )
    return re.sub(r'<pre><code class="language-mermaid">(.*?)</code></pre>', repl, html, flags=re.DOTALL)

def protect_code_fences(text):
    """Temporarily pull out fenced code blocks so we don't escape their contents twice."""
    blocks = []
    def repl(m):
        blocks.append(m.group(0))
        return f'\x00CODEBLOCK{len(blocks) - 1}\x00'
    text = re.sub(r'```.*?```', repl, text, flags=re.DOTALL)
    return text, blocks

def restore_code_fences(text, blocks):
    for i, b in enumerate(blocks):
        text = text.replace(f'\x00CODEBLOCK{i}\x00', b)
    return text

def md_to_storage(md_text):
    # Escape stray &, <, > in plain prose/tables so they don't get misread as XML tags/entities
    # by Confluence's strict XHTML storage-format parser (e.g. "F&B", "<tên>" placeholders).
    # Code fences are protected first since they get their own CDATA wrapping later.
    protected, blocks = protect_code_fences(md_text)
    escaped = html_mod.escape(protected, quote=False)
    escaped = restore_code_fences(escaped, blocks)
    html = markdown.markdown(escaped, extensions=['tables', 'fenced_code', 'nl2br'])
    html = wrap_mermaid(html)
    return html

def load_body(path):
    with open(path, encoding='utf-8') as f:
        text = f.read()
    return strip_frontmatter(text)

HEADING_RE = re.compile(r'^(#{2,4})\s+(.*)$')
FR_RE = re.compile(r'FR-\d+')

def extract_toast_sections(md_text):
    """Return list of (fr_heading, toast_markdown_block). Heading-level agnostic:
    tracks the nearest preceding heading that mentions FR-NN as the current FR,
    and collects any heading whose text contains both 'Đề xuất' and ('Toast' or 'Popup')
    until the next heading of any level or a horizontal rule."""
    lines = md_text.split('\n')
    sections = []
    current_fr_heading = None
    i = 0
    n = len(lines)
    while i < n:
        line = lines[i]
        m = HEADING_RE.match(line)
        if m:
            text = m.group(2).strip()
            is_toast = ('Đề xuất' in text) and ('Toast' in text or 'Popup' in text)
            if is_toast:
                block = []
                i += 1
                while i < n and not HEADING_RE.match(lines[i]) and not lines[i].strip() == '---':
                    block.append(lines[i])
                    i += 1
                sections.append((current_fr_heading, '\n'.join(block).strip()))
                continue
            elif FR_RE.search(text):
                current_fr_heading = text
        i += 1
    return sections

def build_toast_doc(module_title, sections):
    parts = []
    parts.append('> Nội dung được trích và hợp nhất từ SRS Mobile tương ứng (mục "Đề xuất Toast/Popup" của từng FR). Áp dụng đúng bộ quy tắc đã thống nhất cho các tài liệu Toast/Popup của công ty: giọng trang trọng, không gộp nhiều điều kiện lỗi khác nhau thành 1 câu chung chung, chuyển validate 1 ô trên form sang Inline FE khi phù hợp.\n')
    for fr_heading, block in sections:
        if fr_heading:
            parts.append(f'## {fr_heading}\n')
        parts.append(block + '\n')
    return '\n'.join(parts)

if __name__ == '__main__':
    import json
    modules = {
        'kho': 'Nghiệp vụ Kho',
        'san-pham': 'Nghiệp vụ Sản phẩm',
        'ban-hang': 'Nghiệp vụ Bán hàng',
        'don-hang': 'Nghiệp vụ Đơn hàng',
        'hoa-don': 'Nghiệp vụ Hóa đơn điện tử',
    }
    base = r'C:\Users\Admin\Desktop\Skill-BA\docs\srs-mobile'
    for slug, title in modules.items():
        src = f'{base}\\{slug}\\srs.md'
        body_md = load_body(src)
        srs_html = md_to_storage(body_md)
        with open(f'{base}\\{slug}\\srs-confluence.html', 'w', encoding='utf-8') as f:
            f.write(srs_html)

        sections = extract_toast_sections(body_md)
        toast_md = build_toast_doc(title, sections)
        toast_html = md_to_storage(toast_md)
        with open(f'{base}\\{slug}\\toast-confluence.html', 'w', encoding='utf-8') as f:
            f.write(toast_html)
        print(f'{slug}: srs_html_len={len(srs_html)} toast_sections={len(sections)} toast_html_len={len(toast_html)}')
