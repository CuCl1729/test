// resourcepack/ のアイコンの画像とフォントを tools/icons/icons.cjs から作る。
//   node tools/icons/build.cjs                 作る
//   node tools/icons/build.cjs --preview <png> 確認用の拡大画像も作る
//   node tools/icons/build.cjs --install       作ったあと、ゲームが読むフォルダ(versions/<版>/resourcepacks/resources)へ写す
//   node tools/icons/build.cjs --zip           作ったあと、配布用にワールドのフォルダへ resources.zip を書き出す
const fs = require('fs');
const path = require('path');
const zlib = require('zlib');
const { ICONS } = require('./icons.cjs');

const ROOT = path.resolve(__dirname, '../..');
const PACK = path.join(ROOT, 'resourcepack');
const CELL_W = 10;
const CELL_H = 8;
const COLS = 16;

// ---- 検査
const errors = [];
const seenCp = new Map();
const seenArt = new Map();
for (const ic of ICONS) {
  const id = `U+${ic.cp.toString(16).toUpperCase()} ${ic.name}`;
  if (ic.cp < 0xE000 || ic.cp > 0xF8FF) errors.push(`${id}: 私用領域の外です`);
  if (seenCp.has(ic.cp)) errors.push(`${id}: 文字コードが ${seenCp.get(ic.cp)} と重なっています`);
  seenCp.set(ic.cp, id);
  const a = ic.art;
  if (a.length > CELL_H || a.some((l) => l.length > CELL_W)) errors.push(`${id}: ${CELL_W}×${CELL_H} を超えています`);
  if (a.some((l) => /[^#.]/.test(l))) errors.push(`${id}: '#' と '.' 以外の文字があります`);
  const left = Math.min(...a.map((l) => (l.indexOf('#') < 0 ? 99 : l.indexOf('#'))));
  const right = Math.max(...a.map((l) => l.lastIndexOf('#')));
  const want = { w7: 6, w9: 8 }[ic.kind];
  if (want === undefined) errors.push(`${id}: kind は w7 か w9 です`);
  else if (left !== 0 || right !== want) errors.push(`${id}: 送り幅をそろえるため、左端の列と右端の列(${want + 1}列目)を使ってください`);
  const key = a.join('/');
  if (seenArt.has(key)) errors.push(`${id}: ${seenArt.get(key)} と同じ絵です`);
  seenArt.set(key, id);
}
if (errors.length) { console.error(errors.join('\n')); process.exit(1); }

// ---- 画像(行 = 文字コードの 0xE000 からの上位、列 = 下位4ビット)
const rows = Math.max(...ICONS.map((ic) => (ic.cp - 0xE000) >> 4)) + 1;
const W = COLS * CELL_W;
const H = rows * CELL_H;
const px = Buffer.alloc(W * H * 4);
for (const ic of ICONS) {
  const r = (ic.cp - 0xE000) >> 4;
  const c = ic.cp & 15;
  ic.art.forEach((l, y) => [...l].forEach((ch, x) => {
    if (ch !== '#') return;
    px.fill(255, ((r * CELL_H + y) * W + c * CELL_W + x) * 4, ((r * CELL_H + y) * W + c * CELL_W + x) * 4 + 4);
  }));
}

function crc32(buf) {
  let c = ~0;
  for (const b of buf) { c ^= b; for (let k = 0; k < 8; k++) c = (c >>> 1) ^ (0xEDB88320 & -(c & 1)); }
  return ~c >>> 0;
}
function png(w, h, rgba) {
  const chunk = (type, data) => {
    const len = Buffer.alloc(4); len.writeUInt32BE(data.length);
    const td = Buffer.concat([Buffer.from(type, 'ascii'), data]);
    const crc = Buffer.alloc(4); crc.writeUInt32BE(crc32(td));
    return Buffer.concat([len, td, crc]);
  };
  const ihdr = Buffer.alloc(13);
  ihdr.writeUInt32BE(w, 0); ihdr.writeUInt32BE(h, 4); ihdr[8] = 8; ihdr[9] = 6;
  const raw = Buffer.alloc((w * 4 + 1) * h);
  for (let y = 0; y < h; y++) rgba.copy(raw, y * (w * 4 + 1) + 1, y * w * 4, (y + 1) * w * 4);
  return Buffer.concat([Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]), chunk('IHDR', ihdr), chunk('IDAT', zlib.deflateSync(raw, { level: 9 })), chunk('IEND', Buffer.alloc(0))]);
}

// ---- フォント(バニラの include/default.json と同じ bitmap の書き方。空きマスは \u0000)
const u = (cp) => '\\u' + cp.toString(16).padStart(4, '0');
const charRows = [];
for (let r = 0; r < rows; r++) {
  let s = '';
  for (let c = 0; c < COLS; c++) { const cp = 0xE000 + r * 16 + c; s += seenCp.has(cp) ? u(cp) : '\\u0000'; }
  charRows.push(`                "${s}"`);
}
const font = `{
    "providers": [
        {
            "type": "bitmap",
            "file": "test:font/icons.png",
            "height": 8,
            "ascent": 7,
            "chars": [
${charRows.join(',\n')}
            ]
        }
    ]
}
`;

const mcmeta = `{
    "pack": {
        "description": "test: icons",
        "pack_format": 97,
        "min_format": 97,
        "max_format": 104
    }
}
`;

const out = {
  'pack.mcmeta': mcmeta,
  'assets/minecraft/font/default.json': font,
  'assets/test/font/icon.json': font,
  'assets/test/textures/font/icons.png': png(W, H, px),
};
for (const [rel, data] of Object.entries(out)) {
  const f = path.join(PACK, rel);
  fs.mkdirSync(path.dirname(f), { recursive: true });
  fs.writeFileSync(f, data);
}
console.log(`ok: ${ICONS.length} icons, ${W}x${H}`);

const pi = process.argv.indexOf('--preview');
if (pi > 0) {
  // 1点を6×6に広げ、暗い背景に白で描く。マスの境目は少し明るくする
  const S = 6;
  const pw = W * S;
  const ph = H * S;
  const p = Buffer.alloc(pw * ph * 4);
  for (let y = 0; y < ph; y++) for (let x = 0; x < pw; x++) {
    const sx = Math.floor(x / S); const sy = Math.floor(y / S);
    const on = px[(sy * W + sx) * 4 + 3] > 0;
    const edge = sx % CELL_W === 0 && x % S === 0 || sy % CELL_H === 0 && y % S === 0;
    const v = on ? 255 : edge ? 90 : 45;
    p.fill(v, (y * pw + x) * 4, (y * pw + x) * 4 + 3); p[(y * pw + x) * 4 + 3] = 255;
  }
  fs.writeFileSync(process.argv[pi + 1], png(pw, ph, p));
}

if (process.argv.includes('--install')) {
  // リポジトリは versions/<版>/saves/<ワールド>/datapacks/<パック>。ゲームが読むのは versions/<版>/resourcepacks/resources
  const dest = path.resolve(ROOT, '../../../../resourcepacks/resources');
  fs.rmSync(dest, { recursive: true, force: true });
  fs.cpSync(PACK, dest, { recursive: true });
  console.log(`installed: ${dest}`);
}

if (process.argv.includes('--zip')) {
  // 配布用: ワールドのフォルダの resources.zip(ワールドを開くと自動で使われる)。deflate で圧縮する
  const dest = path.resolve(ROOT, '../../resources.zip');
  const files = [];
  const walk = (dir) => fs.readdirSync(dir, { withFileTypes: true }).forEach((e) => {
    const f = path.join(dir, e.name);
    if (e.isDirectory()) walk(f); else files.push(f);
  });
  walk(PACK);
  const locals = [];
  const centrals = [];
  let off = 0;
  for (const f of files.sort()) {
    const name = Buffer.from(path.relative(PACK, f).split(path.sep).join('/'), 'utf8');
    const data = fs.readFileSync(f);
    const comp = zlib.deflateRawSync(data, { level: 9 });
    const crc = crc32(data);
    const head = (sig, central) => {
      const h = Buffer.alloc(central ? 46 : 30);
      let o = 0;
      const w32 = (v) => { h.writeUInt32LE(v >>> 0, o); o += 4; };
      const w16 = (v) => { h.writeUInt16LE(v, o); o += 2; };
      w32(sig);
      if (central) w16(20);
      w16(20); w16(0x0800); w16(8); w16(0); w16(0x21); // 版・UTF-8 の名前・deflate・時刻・日付(1980-01-01)
      w32(crc); w32(comp.length); w32(data.length); w16(name.length); w16(0);
      if (central) { w16(0); w16(0); w16(0); w32(0); w32(off); }
      return h;
    };
    const local = Buffer.concat([head(0x04034b50, false), name, comp]);
    centrals.push(Buffer.concat([head(0x02014b50, true), name]));
    locals.push(local);
    off += local.length;
  }
  const cd = Buffer.concat(centrals);
  const end = Buffer.alloc(22);
  end.writeUInt32LE(0x06054b50, 0); end.writeUInt16LE(files.length, 8); end.writeUInt16LE(files.length, 10);
  end.writeUInt32LE(cd.length, 12); end.writeUInt32LE(off, 16);
  fs.writeFileSync(dest, Buffer.concat([...locals, cd, end]));
  console.log(`zip: ${dest}`);
}
