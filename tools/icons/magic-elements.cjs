// 魔法の要素の種類を init/asset/magic/types から、一覧を生成した init/asset/magic/generated/elements から読む。
// 1行の先頭の id / label / color / icon / kind だけを見る(ゲームと同じ名前・色・アイコン)。build.cjs と tools/dialog-mock が使う
const fs = require('fs');
const path = require('path');

const MAGIC = path.resolve(__dirname, '../../data/test/function/init/asset/magic');

module.exports = function magicElements() {
  const types = fs.readFileSync(path.join(MAGIC, 'types.mcfunction'), 'utf8');
  const list = fs.readFileSync(path.join(MAGIC, 'generated/elements.mcfunction'), 'utf8');
  const kindsLine = types.split(/\r?\n/).find((l) => l.includes('asset.magic.kinds set value'));
  const kinds = [...kindsLine.matchAll(/\{id:"([^"]+)",label:"([^"]+)",icon:"\\u([0-9A-Fa-f]{4})",desc:"([^"]*)"\}/g)]
    .map(([, id, label, icon, desc]) => ({ id, label, icon: icon.toUpperCase(), desc }));
  const elements = [...list.matchAll(/append value \{id:"([^"]+)",label:"([^"]+)",color:"([^"]+)",icon:"\\u([0-9A-Fa-f]{4})",kind:"([^"]+)"/g)]
    .map(([, id, label, color, icon, kind]) => ({ id, label, color, icon: icon.toUpperCase(), kind }));
  if (!kinds.length || !elements.length) throw new Error('魔法の登録が読めません(types / generated/elements の書き方が変わった?)');
  return { kinds, elements };
};
