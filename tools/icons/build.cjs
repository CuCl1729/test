// resourcepack/ のアイコンの画像とフォントを tools/icons/icons.json から作る(書き方は icon-data.js)。
//   node tools/icons/build.cjs                 作る
//   node tools/icons/build.cjs --preview <png> 確認用の拡大画像も作る
//   node tools/icons/build.cjs --install       作ったあと、ゲームが読むフォルダ(versions/<版>/resourcepacks/resources)へ写す
//   node tools/icons/build.cjs --zip           作ったあと、配布用にワールドのフォルダへ resources.zip を書き出す
// 魔法台の要素のボタン(種類の形の枠にアイコンを重ねた本文の文字)も、データパックの生成ファイルに書く(PLATE_FN)
const fs = require('fs');
const path = require('path');
const zlib = require('zlib');
const IconData = require('./icon-data.js');
const magicElements = require('./magic-elements.cjs');
const hud = require('./hud.cjs');

const ROOT = path.resolve(__dirname, '../..');
const PACK = path.join(ROOT, 'resourcepack');
const { CELL_W, CELL_H } = IconData;
const COLS = 16;

// ---- 検査
const DATA = JSON.parse(fs.readFileSync(path.join(__dirname, 'icons.json'), 'utf8'));
const errors = IconData.check(DATA);
if (errors.length) { console.error(errors.join('\n')); process.exit(1); }
const glyphs = (list) => list.map((ic) => ({ cp: parseInt(ic.cp, 16), art: IconData.compose(DATA, ic) }));
const ICONS = glyphs(DATA.icons.filter((ic) => ic.kind !== 'plate'));
const PLATES = glyphs(DATA.icons.filter((ic) => ic.kind === 'plate'));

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

// ---- 画像とフォントの bitmap(行 = 文字コードの base からの上位、列 = 下位4ビット。空きマスは \u0000)
const u = (cp) => '\\u' + cp.toString(16).padStart(4, '0');
function sheet(list, cw, ch, base) {
  const seen = new Set(list.map((ic) => ic.cp));
  const rows = Math.max(...list.map((ic) => (ic.cp - base) >> 4)) + 1;
  const w = COLS * cw;
  const h = rows * ch;
  const px = Buffer.alloc(w * h * 4);
  for (const ic of list) {
    const r = (ic.cp - base) >> 4;
    const c = ic.cp & 15;
    ic.art.forEach((l, y) => [...l].forEach((p, x) => {
      if (p !== '#') return;
      const o = ((r * ch + y) * w + c * cw + x) * 4;
      px.fill(255, o, o + 4);
    }));
  }
  const chars = [];
  for (let r = 0; r < rows; r++) {
    let s = '';
    for (let c = 0; c < COLS; c++) { const cp = base + r * 16 + c; s += seen.has(cp) ? u(cp) : '\\u0000'; }
    chars.push(`                "${s}"`);
  }
  return { w, h, px, chars };
}
const iconSheet = sheet(ICONS, CELL_W, CELL_H, 0xE000);
const { w: W, h: H, px } = iconSheet;
const plateSheet = PLATES.length ? sheet(PLATES, IconData.plateSize(DATA).w, IconData.plateSize(DATA).h, Math.min(...PLATES.map((p) => p.cp)) & ~15) : null;
const plateProvider = plateSheet ? `,
        {
            "type": "bitmap",
            "file": "test:font/plates.png",
            "height": ${IconData.plateSize(DATA).h},
            "ascent": ${IconData.plateSize(DATA).ascent},
            "chars": [
${plateSheet.chars.join(',\n')}
            ]
        }` : '';
// 見えない空白の文字(列をそろえるため。width ドット空ける)
const spaces = (DATA.spaces || []).map((s) => `"${u(parseInt(s.cp, 16))}": ${s.width}`);
const spaceProvider = spaces.length ? `,
        {
            "type": "space",
            "advances": { ${spaces.join(', ')} }
        }` : '';
const font = `{
    "providers": [
        {
            "type": "bitmap",
            "file": "test:font/icons.png",
            "height": 8,
            "ascent": 7,
            "chars": [
${iconSheet.chars.join(',\n')}
            ]
        }${plateProvider}${spaceProvider}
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
if (plateSheet) out['assets/test/textures/font/plates.png'] = png(plateSheet.w, plateSheet.h, plateSheet.px);
else fs.rmSync(path.join(PACK, 'assets/test/textures/font/plates.png'), { force: true });
// ---- 魔法台の要素のボタン(データパックの生成ファイル。送り幅の計算は mcfunction ではできないので、ここで文字列にする)
//   frame は灰色の枠とアイコンの位置まで戻る空白、icon はアイコンと次のボタンまでの空白、w はボタンの送り幅、adv はアイコンの送り幅
const PLATE_FN = path.join(ROOT, 'data/test/function/init/asset/icon/generated/magic_plates.mcfunction');
const PLATE_GAP = 2; // ボタンの間(ドット)
{
  const esc = (str) => [...str].map((c) => '\\u' + c.charCodeAt(0).toString(16).toUpperCase().padStart(4, '0')).join('');
  const byCp = (cp) => DATA.icons.find((ic) => ic.cp === cp);
  const lines = [];
  for (const e of magicElements().elements) {
    const ic = byCp(e.icon);
    if (!ic) { console.error(`魔法の要素 ${e.id} のアイコン U+${e.icon} が icons.json にありません`); process.exit(1); }
    if (!DATA.plates || !DATA.plates[e.kind]) { console.error(`種類 ${e.kind} のボタンの枠が icons.json の plates にありません`); process.exit(1); }
    const p = IconData.plate(DATA, e.kind, ic, PLATE_GAP);
    const [frame, icon] = [p.text.slice(0, p.text.indexOf(String.fromCharCode(parseInt(ic.cp, 16)))), p.text.slice(p.text.indexOf(String.fromCharCode(parseInt(ic.cp, 16))))];
    lines.push(`data modify storage test: asset.magic.plate.${e.id} set value {frame:"${esc(frame)}",icon:"${esc(icon)}",w:${p.width},adv:${IconData.advance(ic)}}`);
  }
  const brk = '\\n'.repeat(IconData.plateSize(DATA).blank + 1);
  const pad = Array.from({ length: 65 }, (_, n) => `{text:"${esc(IconData.spaceRun(DATA, n))}"}`).join(',');
  const text = `#> test:init/asset/icon/generated/magic_plates
# 自動生成: tools/icons/build.cjs。直接編集しない(tools/icons/icons.json か魔法の登録を直して node tools/icons/build.cjs)
# 魔法台の要素のボタン(本文の押せる文字。種類の形の枠にアイコンを重ねる)。plate.<要素> = {frame, icon, w, adv}
#   frame は枠と、アイコンの位置まで戻る空白(灰色で出す)。icon はアイコンと次のボタンまでの空白(要素の色で出す)
#   w はボタンの送り幅、adv はアイコンの送り幅。plate_break はボタンの行の区切り(枠が重ならないよう空の行を挟む)
#   pad[n] は n ドット進む空白(0〜64。並べた要素の列を揃える)
# @within function test:init/asset/

data modify storage test: asset.magic.plate set value {}
data modify storage test: asset.magic.plate_break set value "${brk}"
data modify storage test: asset.magic.pad set value [${pad}]
${lines.join('\n')}
`;
  fs.mkdirSync(path.dirname(PLATE_FN), { recursive: true });
  fs.writeFileSync(PLATE_FN, text);
}

// ---- HUD(hud.json → フォント・画像・文字用シェーダーとデータパックの表)。vanilla-text.vsh はゲームの jar の assets/minecraft/shaders/core/text.vsh の写し
const HUD = hud(JSON.parse(fs.readFileSync(path.join(__dirname, 'hud.json'), 'utf8')), png, fs.readFileSync(path.join(__dirname, 'vanilla-text.vsh'), 'utf8'));
if (HUD.errors.length) { HUD.errors.forEach((e) => console.error(e)); process.exit(1); }
Object.assign(out, HUD.files);
fs.writeFileSync(path.join(ROOT, 'data/test/function/init/asset/icon/generated/hud.mcfunction'), HUD.mcfunction);

for (const [rel, data] of Object.entries(out)) {
  const f = path.join(PACK, rel);
  fs.mkdirSync(path.dirname(f), { recursive: true });
  fs.writeFileSync(f, data);
}
console.log(`ok: ${ICONS.length} icons, ${W}x${H}` + (plateSheet ? `, ${PLATES.length} plates, ${plateSheet.w}x${plateSheet.h}` : ''));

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
