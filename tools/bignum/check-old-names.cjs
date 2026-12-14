// 大きな数(hi/lo の組)に移して消したスコアの名前が、まだどこかに残っていないかを調べる。
//   node tools/bignum/check-old-names.cjs [Codex の verification フォルダ]
// 名前の無いスコアを読み書きする行は、読み込みでは失敗せず、動かしたときに黙って何もしないので、この道具で見つける。
// 1件でも残っていれば一覧を出して終了コード1。
'use strict';
const fs = require('fs'), path = require('path');

// 消した名前。段階を進めるときはここに足す(段階4: HP・MP・攻撃力など)
//   name: 正規表現の元。後ろに「.」「_」英数字が続くもの(.bonus、_damage_inc など別のスコア)は数えない
const REMOVED = [
  { stage: 3, name: 'test\\.(?:physics|fire|water|wood|metal|earth)_damage' },
  // マクロで属性を差し込む形
  { stage: 3, name: 'test\\.\\$\\((?:type|element|ch)\\)_damage' },
  // ダメージのポップアップ(合計を hi/lo で持つようにした)
  { stage: 3, name: 'test\\.damage_pop\\.value' },
  // 攻撃力と、その合計に入る取り分(乗率 test.buff.m.atk と test.equip.atk_m は32bitのまま)
  { stage: 4, name: 'test\\.(?:status(?:\\.base|\\.gear)?|buff(?:\\.flat)?|job_bonus|level_bonus)\\.atk' },
  { stage: 4, name: 'test\\.equip\\.atk_add' },
  // 防御力と、その合計に入る取り分(test.def.coefficient / pene / debuff と乗率は32bitのまま)
  { stage: 4, name: 'test\\.(?:status(?:\\.base|\\.gear)?|buff(?:\\.flat)?|job_bonus|level_bonus)\\.def' },
  { stage: 4, name: 'test\\.equip\\.def_add' },
  // HP・MP とその最大値・毎秒の回復量と、その合計に入る取り分(乗率 test.buff.m.<名前> と test.equip.<名前>_m は32bitのまま)
  { stage: 4, name: 'test\\.status\\.(?:hp|mp)' },
  { stage: 4, name: 'test\\.(?:status(?:\\.base|\\.gear)?|buff(?:\\.flat)?|job_bonus|level_bonus)\\.(?:hp_max|mp_max|hp_regene|mp_regene)' },
  { stage: 4, name: 'test\\.equip\\.(?:hp_max|mp_max|hp_regene|mp_regene)_add' },
  // HPバーの控え(.hi / .lo にした)
  { stage: 4, name: 'test\\.hp_display\\.(?:cur|max)' },
];
const RE = new RegExp(`(?:${REMOVED.map(r => r.name).join('|')})(?![._A-Za-z0-9])`, 'g');

// 古い名前を使ってよいケース: 自分のスナップショット(古いコードの写し)でだけ走る試しと、古い得点を作って移す試し
const FROZEN = ['bignum-spike4a-cases.txt', 'bignum-upgrade-cases.txt'];
const ROOT = path.resolve(__dirname, '..', '..');
// 古いワールドの得点を移す所(test:big/migrate/)だけは古い名前を書く
const MIGRATION_DIR = path.join(ROOT, 'data', 'test', 'function', 'big', 'migrate') + path.sep;
const DEFAULT_V = 'C:/Users/cifat/.codex/visualizations/2026/11/05/01a1a974-656c-78d1-a0aa-9e0630c3c37f/magic-expansion/verification';
const V = process.argv[2] || DEFAULT_V;

const walk = (d, out = []) => { if (!fs.existsSync(d)) return out; for (const e of fs.readdirSync(d, { withFileTypes: true })) { const p = path.join(d, e.name); e.isDirectory() ? walk(p, out) : out.push(p); } return out; };
const targets = [
  ...walk(path.join(ROOT, 'data')).filter(f => /\.(mcfunction|json)$/.test(f) && !f.startsWith(MIGRATION_DIR)),
  path.join(ROOT, 'tools', 'datasheet', 'generate.ps1'),
  ...(fs.existsSync(V) ? fs.readdirSync(V).filter(f => /-cases\.txt$/.test(f) && !FROZEN.includes(f)).map(f => path.join(V, f)) : []),
];
if (!fs.existsSync(V)) console.warn(`(Codex のケースは見ていない: ${V} が無い)`);

let hits = 0;
for (const f of targets) {
  if (!fs.existsSync(f)) continue;
  fs.readFileSync(f, 'utf8').split(/\r?\n/).forEach((line, i) => {
    // 古い名前を消す行(init/scoreboard の後片付け)は残してよい
    if (/^\s*scoreboard objectives remove /.test(line)) return;
    // test:big/text_score {obj:"<名前>"} の名前は .hi / .lo を付けて読む元の名前なので数えない
    const m = line.replace(/text_score \{obj:"[^"]*"/g, "").match(RE);
    if (!m) return;
    hits++;
    const shown = f.startsWith(path.resolve(V)) ? 'V/' + path.relative(V, f) : path.relative(ROOT, f);
    console.log(`${shown.split(path.sep).join('/')}:${i + 1}: ${[...new Set(m)].join(', ')}`);
  });
}
console.log(`消した名前の残り: ${hits} 行`);
process.exitCode = hits ? 1 : 0;
