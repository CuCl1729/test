// icons.json(アイコンの元の絵)の読み方・検査・書き方。build.cjs(Node)と tools/dialog-mock のページ(ブラウザ)の両方が使う。
// icons.json:
//   frames.<id> = {name, grid, x, y, w, h, ink}  枠。grid の (x, y) から w×h が中の絵の場所。中の絵の '#' を ink にする('#' 描く / '.' 抜く)
//   icons[] = {cp, kind, name, group, frame?, art}  cp は16進の文字コード。frame があると art は中の絵、無いと art がそのまま絵
//   plate = {w, h}  ボタンの枠の大きさ(全種類で共通。文字の行の上下に同じだけはみ出す)
//   plates.<種類> = cp  その種類のボタンの枠(kind "plate" の cp)。本文の押せる文字で、枠の上にアイコンを重ねる
//   spaces[] = {cp, width}  見えない空白の文字(width ドット空ける。負なら左へ戻す)
// 絵は '#' が白い点、'.' が空き。1マス 10×8。kind は送り幅の決まり(w7 = 幅7、w9 = 幅9。左端と右端の列を必ず使う)
// kind "plate" はボタンの枠(plate の大きさまで、別の画像)
(function (root) {
  const CELL_W = 10;
  const CELL_H = 8;
  const EDGE = { w7: 6, w9: 8 };
  const LINE = 9; // 本文の1行の高さ(ドット)

  // ボタンの枠の大きさと置き方。above は文字の行より上にはみ出すドット、blank は行と行の間に入れる空の行の数
  //   (枠の行どうしが重ならないよう、行の間隔 (blank + 1) × 9 を枠の高さ以上にする。空の行は最低1つ)
  function plateSize(data) {
    const { w, h } = data.plate || { w: 16, h: 12 };
    const above = Math.floor((h - CELL_H) / 2);
    return { w, h, above, below: h - CELL_H - above, ascent: 7 + above, blank: Math.max(1, Math.ceil(h / LINE) - 1) };
  }

  // アイコンの絵(枠があれば枠に中の絵を入れたもの)
  function compose(data, ic) {
    if (!ic.frame) return ic.art.slice();
    const f = data.frames[ic.frame];
    const g = f.grid.map((l) => l.split(''));
    ic.art.forEach((l, y) => [...l].forEach((c, x) => { if (c === '#') g[f.y + y][f.x + x] = f.ink; }));
    return g.map((l) => l.join(''));
  }

  // 誤りの一覧(空なら正しい)
  function check(data) {
    const errors = [];
    const isArt = (a) => Array.isArray(a) && a.every((l) => typeof l === 'string' && /^[#.]*$/.test(l));
    for (const [id, f] of Object.entries(data.frames)) {
      const name = `枠 ${id}`;
      if (!isArt(f.grid) || f.grid.length > CELL_H || f.grid.some((l) => l.length > CELL_W)) errors.push(`${name}: 格子は '#' と '.' で ${CELL_W}×${CELL_H} までです`);
      else if (f.x < 0 || f.y < 0 || f.w < 1 || f.h < 1 || f.y + f.h > f.grid.length || f.grid.slice(f.y, f.y + f.h).some((l) => f.x + f.w > l.length)) errors.push(`${name}: 中の絵の場所が格子からはみ出しています`);
      if (f.ink !== '#' && f.ink !== '.') errors.push(`${name}: ink は '#' か '.' です`);
    }
    const ps = plateSize(data);
    if (!Number.isInteger(ps.w) || !Number.isInteger(ps.h) || ps.w < CELL_W || ps.w > 32 || ps.h < CELL_H || ps.h > 32) errors.push(`ボタンの枠の大きさは幅 ${CELL_W}〜32、高さ ${CELL_H}〜32 です`);
    for (const [k, cp] of Object.entries(data.plates || {})) {
      const ic = data.icons.find((x) => x.cp === cp);
      if (!ic || ic.kind !== 'plate') errors.push(`ボタンの枠 ${k}: U+${cp} が枠(kind plate)ではありません`);
    }
    const seenCp = new Map();
    const seenArt = new Map();
    const all = [...data.icons.map((ic) => ({ ...ic, what: ic.name })), ...(data.spaces || []).map((s) => ({ cp: s.cp, what: `空白${s.width}` }))];
    for (const ic of all) {
      const n = parseInt(ic.cp, 16);
      const id = `U+${String(ic.cp).toUpperCase()} ${ic.what}`;
      if (!/^[0-9A-Fa-f]{4}$/.test(ic.cp) || n < 0xE000 || n > 0xF8FF) errors.push(`${id}: 文字コードは私用領域(E000〜F8FF)の4桁です`);
      if (seenCp.has(n)) errors.push(`${id}: 文字コードが ${seenCp.get(n)} と重なっています`);
      seenCp.set(n, id);
    }
    for (const s of data.spaces || []) if (!Number.isInteger(s.width) || s.width === 0 || Math.abs(s.width) > 64) errors.push(`空白 U+${s.cp}: 幅は -64〜64(0 以外)です`);
    for (const ic of data.icons) {
      const id = `U+${String(ic.cp).toUpperCase()} ${ic.name}`;
      if (ic.kind === 'plate') {
        if (!isArt(ic.art)) errors.push(`${id}: 絵は '#' と '.' だけで書きます`);
        else if (ic.frame || ic.art.length > plateSize(data).h || ic.art.some((l) => l.length > plateSize(data).w)) errors.push(`${id}: ボタンの枠は ${plateSize(data).w}×${plateSize(data).h} まで、枠なしです`);
        else if (!ic.art.some((l) => l.includes('#'))) errors.push(`${id}: 点が1つもありません(幅が決まりません)`);
        continue;
      }
      if (!isArt(ic.art)) { errors.push(`${id}: 絵は '#' と '.' だけで書きます`); continue; }
      if (ic.frame) {
        const f = data.frames[ic.frame];
        if (!f) { errors.push(`${id}: 枠 ${ic.frame} がありません`); continue; }
        if (ic.art.length > f.h || ic.art.some((l) => l.length > f.w)) { errors.push(`${id}: 中の絵が ${f.w}×${f.h} を超えています`); continue; }
      }
      const a = compose(data, ic);
      if (a.length > CELL_H || a.some((l) => l.length > CELL_W)) { errors.push(`${id}: ${CELL_W}×${CELL_H} を超えています`); continue; }
      const left = Math.min(...a.map((l) => (l.indexOf('#') < 0 ? 99 : l.indexOf('#'))));
      const right = Math.max(...a.map((l) => l.lastIndexOf('#')));
      const want = EDGE[ic.kind];
      if (want === undefined) errors.push(`${id}: kind は w7 か w9 です`);
      else if (left !== 0 || right !== want) errors.push(`${id}: 送り幅をそろえるため、左端の列と右端の列(${want + 1}列目)を使ってください`);
      const key = a.join('/');
      if (seenArt.has(key)) errors.push(`${id}: ${seenArt.get(key)} と同じ絵です`);
      seenArt.set(key, id);
    }
    return errors;
  }

  // 1つの枠・1つのアイコンを1行にして書く(差分が読みやすいように)
  function format(data) {
    const j = (v) => JSON.stringify(v);
    const frames = Object.entries(data.frames).map(([id, f]) => `    ${j(id)}: ${j(f)}`);
    const icons = data.icons.map((ic) => `    ${j(ic)}`);
    const spaces = (data.spaces || []).map((s) => `    ${j(s)}`);
    const plates = Object.entries(data.plates || {}).map(([id, p]) => `    ${j(id)}: ${j(p)}`);
    return `{\n  "frames": {\n${frames.join(',\n')}\n  },\n  "plate": ${j(data.plate || { w: 16, h: 12 })},\n  "plates": {\n${plates.join(',\n')}\n  },\n  "spaces": [\n${spaces.join(',\n')}\n  ],\n  "icons": [\n${icons.join(',\n')}\n  ]\n}\n`;
  }

  // 送り幅(ゲームで次の文字までのドット数)。ビットマップの文字は 絵の幅 + 1
  function advance(ic) {
    if (ic.kind === 'plate') return Math.max(...ic.art.map((l) => l.lastIndexOf('#'))) + 2;
    return EDGE[ic.kind] + 2;
  }

  // n ドット進む(負なら戻る)空白の文字の列。大きい幅から使う
  function spaceRun(data, n) {
    const list = (data.spaces || []).filter((s) => Math.sign(s.width) === Math.sign(n)).sort((a, b) => Math.abs(b.width) - Math.abs(a.width));
    let out = '';
    let rest = n;
    for (const s of list) while (Math.abs(rest) >= Math.abs(s.width)) { out += String.fromCharCode(parseInt(s.cp, 16)); rest -= s.width; }
    if (rest !== 0) throw new Error(`空白で ${n} ドットを作れません`);
    return out;
  }

  // 種類の形をしたボタン: 枠を描き、アイコンが真ん中に来る所まで戻ってアイコンを描き、次のボタンの位置まで進む
  //   ic はアイコン、gap はボタンの後ろの空き。text は並べる文字、width はボタン1つの送り幅
  function plate(data, kind, ic, gap) {
    const p = data.icons.find((x) => x.cp === data.plates[kind]);
    const ch = (cp) => String.fromCharCode(parseInt(cp, 16));
    const off = Math.floor((advance(p) - advance(ic)) / 2);
    const width = advance(p) + gap;
    return { text: ch(p.cp) + spaceRun(data, off - advance(p)) + ch(ic.cp) + spaceRun(data, width - off - advance(ic)), width, off };
  }

  const api = { CELL_W, CELL_H, LINE, plateSize, compose, check, format, advance, spaceRun, plate };
  if (typeof module !== 'undefined' && module.exports) module.exports = api; else root.IconData = api;
})(this);
