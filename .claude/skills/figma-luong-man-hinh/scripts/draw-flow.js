// ============================================================================
// draw-flow.js — vẽ "Luồng màn hình" của một FR trên Figma (Reqwise figma_write)
//
// Cách dùng: đọc cả file này, THAY khối SPEC ở cuối file bằng spec của FR,
// rồi gửi nguyên văn làm `code` của mcp__reqwise-figma__figma_write.
// Không sửa phần helper trừ khi đã thử trên khung nháp.
//
// Kiểu dáng lấy theo khung mẫu "FR-01 · Luồng màn hình – Tab Tổng món"
// (file Pos, node 7260:163702):
//   nền khung #E2E2E2 · màn 1920×1080 · khoảng cách cột 400 · hàng cách 700
//   chú thích: khung trắng 1000 rộng, padding 48, chữ 46 #1E1E1E, nằm trên màn
//   vùng bấm: chữ nhật không nền, viền #2F80ED 4px, bo 8
//   mũi tên: đường gấp khúc #2F80ED 5px + đầu mũi tên riêng
//   nhãn mũi tên: chữ 30 #2F80ED, rộng 360
// ============================================================================

const BLUE = "#2F80ED";

async function drawFlow(SPEC) {
  const steps = SPEC.steps;
  const byId = {};
  steps.forEach((s) => (byId[s.id] = s));

  // ---- kích thước màn nguồn --------------------------------------------------
  for (const s of steps) {
    const n = await figma.getNode(s.source);
    if (!n) throw new Error(`Không thấy node nguồn ${s.source} (bước ${s.id})`);
    s._w = n.w; s._h = n.h;
  }
  const screens = steps.filter((s) => !s.small);
  const cellW = Math.max(...screens.map((s) => s._w));
  const cellH = Math.max(...screens.map((s) => s._h));
  const k = SPEC.scale ?? (cellW >= 1200 ? 1 : 0.5); // màn mobile → thu nhỏ chữ/khoảng cách
  const GAP_X = Math.round(400 * k);
  const GAP_Y = Math.round(700 * k);
  const PAD = Math.round(600 * k);
  const CAP_W = Math.min(Math.round(1000 * k), cellW + GAP_X - 80);
  const CAP_FONT = Math.round(46 * k);
  const LBL_FONT = Math.round(30 * k);
  const LBL_W = Math.round(360 * k);
  const STROKE = Math.max(3, Math.round(5 * k));
  const TOP = Math.round(640 * k); // chừa chỗ cho chú thích hàng đầu

  const rows = Math.max(...steps.map((s) => s.row)) + 1;
  const cols = Math.max(...steps.map((s) => s.col)) + 1;
  const colX = (c) => PAD + c * (cellW + GAP_X);
  const rowY = (r) => TOP + r * (cellH + GAP_Y);
  const frameW = colX(cols) - GAP_X + PAD;
  const frameH = rowY(rows) - GAP_Y + Math.round(340 * k);

  // ---- khung ngoài ---------------------------------------------------------
  let frame;
  if (SPEC.update) {
    // vẽ lại vào khung cũ: giữ id + vị trí, xoá nội dung cũ
    frame = { id: SPEC.update };
    for (const c of await figma.getChildren(SPEC.update)) await figma.delete(c.id);
    await figma.resize(SPEC.update, { w: frameW, h: frameH });
    await figma.modify(SPEC.update, { name: SPEC.title });
  } else {
    frame = await figma.create({
      type: "FRAME", name: SPEC.title, x: SPEC.x, y: SPEC.y,
      width: frameW, height: frameH, fill: "#E2E2E2", clipsContent: true,
    });
  }
  const P = frame.id;
  const made = { frameId: P, steps: {}, missingHotspots: [], created: [] };

  // ---- màn hình + chú thích ------------------------------------------------
  for (const s of steps) {
    const cx = colX(s.col), cy = rowY(s.row);
    s._x = cx + Math.round((cellW - s._w) / 2);
    s._y = s.small ? cy + Math.round((cellH - s._h) / 2) : cy;
    const cl = await figma.clone(s.source, { parentId: P });
    await figma.move(cl.id, { x: s._x, y: s._y });
    await figma.modify(cl.id, { name: s.name });
    s._clone = cl;
    made.steps[s.id] = cl.id;

    for (const o of s.overlays || []) {
      if (o.dim) await figma.create({ type: "RECTANGLE", name: "Overlay", parentId: P,
        x: s._x, y: s._y, width: s._w, height: s._h, fill: "#00000066" });
      const oc = await figma.clone(o.source, { parentId: P });
      await figma.move(oc.id, { x: s._x + o.x, y: s._y + o.y });
      if (o.name) await figma.modify(oc.id, { name: o.name });
    }

    if (s.caption) {
      const capPad = Math.round(48 * k);
      const cap = await figma.create({
        type: "FRAME", name: `Chú thích ${s.id}`, parentId: P,
        x: s._x + Math.round((s._w - CAP_W) / 2), y: 0, width: CAP_W, height: 100,
        fill: "#FFFFFF", layoutMode: "VERTICAL", padding: capPad, itemSpacing: 0,
        primaryAxisSizingMode: "AUTO", counterAxisSizingMode: "FIXED",
        primaryAxisAlignItems: "CENTER", counterAxisAlignItems: "CENTER", clipsContent: false,
        children: [{ type: "TEXT", name: "Nội dung", characters: s.caption,
          width: CAP_W - 2 * capPad, fontSize: CAP_FONT, fill: "#1E1E1E",
          textAlignHorizontal: "CENTER", textAutoResize: "HEIGHT" }],
      });
      made.created.push(cap.id);
      const capN = await figma.getNode(cap.id);
      // chú thích nằm trên màn, cách 100; màn nhỏ (phiếu in) → đặt sát trên nó
      await figma.move(cap.id, { x: capN.x, y: s._y - Math.round(100 * k) - capN.h });
    }
  }

  // ---- tìm vị trí phần tử bấm trong màn nguồn ------------------------------
  // hotspot: {x,y,w,h} toạ độ trong màn | {nodeId} | {find:"chữ trên nút"}
  //          + up: leo lên n cấp cha (vd chữ → cả nút) · pad: nới viền · nth: lấy kết quả thứ n
  const ctxCache = {};
  async function locate(step, hs) {
    if (hs.x != null) return { x: step._x + hs.x, y: step._y + hs.y, w: hs.w, h: hs.h };
    let targetId = hs.nodeId;
    if (!targetId) {
      // searchNodes khớp cả tên layer lẫn nội dung chữ; ưu tiên khớp đúng nguyên văn
      const r = await figma.searchNodes({ query: hs.find, nodeId: step.source, limit: 50 });
      const list = r.nodes || r;
      const exact = list.filter((n) => (n.characters || "").trim() === hs.find || n.name === hs.find);
      const pick = (exact.length ? exact : list)[hs.nth || 0];
      if (!pick) return null;
      targetId = pick.id;
    }
    if (!ctxCache[step.source]) {
      const c = await figma.getDesignContext({ nodeId: step.source, detail: "sparse", depth: 40 });
      ctxCache[step.source] = c.tree || c;
    }
    let hit = null;
    (function dfs(n, path, ox, oy) {
      if (hit) return;
      const ax = ox + (path.length ? n.x : 0), ay = oy + (path.length ? n.y : 0);
      const p2 = [...path, { n, ax, ay }];
      if (n.id === targetId) { hit = p2; return; }
      for (const c of n.children || []) dfs(c, p2, ax, ay);
    })(ctxCache[step.source], [], 0, 0);
    if (!hit || hit.length < 2) return null;
    const t = hit[Math.max(1, hit.length - 1 - (hs.up || 0))];
    const pad = hs.pad ?? 6;
    return { x: step._x + t.ax - pad, y: step._y + t.ay - pad, w: t.n.w + 2 * pad, h: t.n.h + 2 * pad };
  }

  // ---- vẽ đường + đầu mũi tên ------------------------------------------------
  async function arrow(name, pts, dashed, dir) {
    const ln = await figma.create({ type: "VECTOR", name, parentId: P, points: pts,
      stroke: BLUE, strokeWeight: STROKE, strokeJoin: "ROUND",
      ...(dashed ? { dashPattern: [18, 12] } : {}) });
    made.created.push(ln.id);
    const [ex, ey] = pts[pts.length - 1], a = Math.round(16 * k + 6), b = Math.round(11 * k + 4);
    const head = dir === "right" ? [[ex - a, ey - b], [ex, ey], [ex - a, ey + b]]
      : dir === "left" ? [[ex + a, ey - b], [ex, ey], [ex + a, ey + b]]
      : dir === "down" ? [[ex - b, ey - a], [ex, ey], [ex + b, ey - a]]
      : [[ex - b, ey + a], [ex, ey], [ex + b, ey + a]];
    await figma.create({ type: "VECTOR", name: "Đầu mũi tên", parentId: P, points: head,
      stroke: BLUE, strokeWeight: STROKE, strokeJoin: "ROUND", strokeCap: "ROUND" });
  }
  async function label(text, x, y, align) {
    const t = await figma.create({ type: "TEXT", name: "Nhãn mũi tên", parentId: P, x, y,
      width: LBL_W, characters: text, fontSize: LBL_FONT, fill: BLUE,
      textAutoResize: "HEIGHT", textAlignHorizontal: align || "RIGHT" });
    made.created.push(t.id);
  }

  // ---- nhãn vào luồng của bước đầu -----------------------------------------
  for (const s of steps) if (s.entry)
    await label(s.entry, s._x - LBL_W - Math.round(20 * k), s._y + Math.round(s._h / 2) + 20);

  // ---- các liên kết ----------------------------------------------------------
  const inCount = {};
  for (const L of SPEC.links) {
    const A = byId[L.from], B = byId[L.to];
    if (!A || !B) throw new Error(`Link ${L.from}→${L.to}: không có bước này`);
    let hs = L.hotspot ? await locate(A, L.hotspot) : null;
    if (L.hotspot && !hs) made.missingHotspots.push(`${L.from}→${L.to}: "${L.hotspot.find || L.hotspot.nodeId}"`);
    if (!hs) {
      // không có vùng bấm (hệ thống tự chuyển, hoặc không tìm thấy) → đi từ cạnh màn hướng về màn đích
      const leftward = B.col < A.col || (B.col === A.col && B.row !== A.row);
      hs = { x: leftward ? A._x : A._x + A._w, y: A._y + A._h / 2, w: 0, h: 0 };
    } else {
      const r = await figma.create({ type: "RECTANGLE", name: "Vùng bấm", parentId: P,
        x: hs.x, y: hs.y, width: hs.w, height: hs.h, fills: [],
        stroke: BLUE, strokeWeight: 4, strokeAlign: "OUTSIDE", cornerRadius: 8 });
      made.created.push(r.id);
    }

    const n = (inCount[L.to] = (inCount[L.to] || 0) + 1) - 1;
    const hcx = hs.x + hs.w / 2, hcy = hs.y + hs.h / 2;
    const between = A.row === B.row && steps.some((s) => s.row === A.row &&
      s.col > Math.min(A.col, B.col) && s.col < Math.max(A.col, B.col));
    const name = `Mũi tên: ${L.label || ""}`.trim();

    if (between || L.route === "top") {
      // cùng hàng nhưng có màn ở giữa → đi vòng phía trên, cắm vào đỉnh màn đích
      const laneY = B._y - Math.round(40 * k) - n * Math.round(30 * k);
      const tx = B._x + Math.round(B._w / 2) + n * 60;
      await arrow(name, [[hcx, hs.y], [hcx, laneY], [tx, laneY], [tx, B._y - 6]], L.dashed, "down");
      if (L.label) await label(L.label, B._x - LBL_W - Math.round(20 * k), laneY - Math.round(110 * k), "RIGHT");
    } else {
      // đi ra khe bên trái màn đích, rẽ dọc, rồi cắm vào mép trái màn đích
      const gx = B._x - Math.round(GAP_X / 2) - n * Math.round(40 * k);
      const ty = B._y + Math.round(B._h / 2) + n * Math.round(70 * k);
      const sx = gx > hs.x + hs.w ? hs.x + hs.w : hs.x;
      await arrow(name, [[sx, hcy], [gx, hcy], [gx, ty], [B._x - 6, ty]], L.dashed, "right");
      if (L.label) {
        const fromBelow = hcy > ty;
        await label(L.label, B._x - LBL_W - Math.round(20 * k),
          fromBelow ? ty - Math.round(20 * k) - LBL_FONT * 3 : ty + Math.round(20 * k), "RIGHT");
      }
    }
  }

  // audit cả khung rất lớn (gồm lỗi có sẵn trong màn clone) → chỉ giữ lỗi của phần vừa vẽ
  const audit = await figma.layoutAudit(P);
  const mine = new Set(made.created);
  made.audit = (audit.records || [])
    .filter((r) => mine.has(r.id) && (r.overflowsParent || r.clippedBy || r.textTruncated))
    .map((r) => `${r.name} (${r.id})${r.overflowsParent ? " tràn khung" : ""}${r.clippedBy ? " bị cắt" : ""}${r.textTruncated ? " chữ bị cụt" : ""}`);
  delete made.created;
  return made;
}

// ============================================================================
// SPEC — THAY khối này cho từng FR. Ý nghĩa từng trường: SKILL.md mục 4.
// Ví dụ dưới đây dựng lại khung mẫu FR-01 Tab Tổng món (file Pos).
// ============================================================================
const SPEC = {
  title: "FR-01 · Luồng màn hình – Tab Tổng món",
  x: 1202, y: 60000,          // chỗ trống trên page (đọc page trước khi chọn)
  // update: "<frameId>",     // vẽ lại vào khung cũ: giữ id + vị trí
  steps: [
    // row 0 = luồng chính (Main flow), row 1, 2… = luồng rẽ nhánh / lỗi
    { id: "b1", row: 0, col: 0, source: "7260:164735",
      name: "Bước 1 · QLB3B - Quản lý bếp - Tab Tổng món",
      caption: "Tại màn quản lý bếp → chọn tab \"Tổng món\". Hiển thị danh sách món chờ trả gom theo món (mặc định \"Tất cả khu vực\"), chọn sẵn món đầu danh sách và hiển thị chi tiết các bàn bên phải",
      entry: "Nhấn tab \"Tổng món\"" },
    { id: "b5", row: 0, col: 1, source: "7260:165793",
      name: "Bước 5 · QLB3B.1 - Tổng món - Menu sắp xếp đang mở",
      caption: "Hiển thị menu sắp xếp: \"Sắp xếp theo thời gian\" (mặc định) hoặc \"Sắp xếp tên món ăn từ A-Z\"" },
    { id: "b5x", row: 0, col: 2, source: "7260:166896",
      name: "Bước 5 · QLB3B.2 - Tổng món - Đã sắp xếp tên món A-Z",
      caption: "Danh sách món xếp theo tên từ A đến Z, món đang chọn và phần chi tiết giữ nguyên" },
    { id: "b7", row: 1, col: 0, source: "7260:167972",
      name: "Bước 7 · Tổng món – Nhập số lượng đã xong",
      caption: "Hiển thị cửa sổ \"Số lượng đã xong\" của dòng bàn đó: mặc định bằng số lượng chờ trả" },
    { id: "in", row: 1, col: 1, source: "7260:169224", small: true,
      name: "Phiếu trả đồ",
      caption: "In ngay phiếu trả đồ với số lượng vừa trả. Dòng của bàn giảm số lượng, tổng của món giảm theo" },
  ],
  links: [
    { from: "b1", to: "b5", label: "Nhấn icon sắp xếp", hotspot: { x: 143, y: 217, w: 48, h: 48 } },
    { from: "b5", to: "b5x", label: "Chọn \"Sắp xếp tên món ăn từ A-Z\"", hotspot: { find: "Sắp xếp tên món ăn từ A-Z", up: 1 } },
    { from: "b1", to: "b7", label: "Trả một phần: nhấn vào ô số lượng của bàn", hotspot: { x: 826, y: 363, w: 44, h: 44 } },
    { from: "b1", to: "in", label: "Nhấn \"Đã xong\" trên dòng bàn (trả hết)", hotspot: { find: "Đã xong", nth: 1, up: 1 } },
    { from: "b7", to: "in", label: "Nhập số lượng, nhấn \"Đã xong\"", hotspot: { find: "Đã xong", nth: 0, up: 1 } },
  ],
};

return await drawFlow(SPEC);
