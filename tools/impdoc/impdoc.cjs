// IMP-Doc を test 名前空間の手書きの関数に書く(自動生成のファイルは tools/datasheet/generate.ps1 が書く)。
//   node tools/impdoc/impdoc.cjs          書き込む
//   node tools/impdoc/impdoc.cjs --check  書き込まず、直すファイルの数を出す(1件以上なら終了コード1)
// 先頭行は #> test:<パス>。# @s = … は @context、@macro … と $(…) は @input macro {…}、呼び出し元は @within / @public。
// @within / @public / @api / @private の行はこの道具が毎回作り直す(手で書いても上書きされる)。
'use strict';
const fs = require('fs'), path = require('path');
const ROOT = path.resolve(__dirname, '..', '..'), DATA = path.join(ROOT, 'data');
const CHECK = process.argv.includes('--check');
const GEN = '# 自動生成: tools/datasheet/generate.ps1';
const MAX_LIST = 8, MAX_FOLDERS = 6;
// 文字列で関数名を渡し、マクロの $function で呼ぶ所。名前が書かれたファイル → 呼ぶ側
const STRING_DISPATCH = [
  { where: /^test\/function\/(init\/asset\/station|station\/|craft\/|magic\/crafter\/)/, text: /call:"|craft:"|main:"|enter:"/, within: 'function test:station/**' },
  { where: /^test\/function\/(init\/asset\/buff\/|buff\/)/, within: 'function test:buff/**' },
  { where: /^test\/function\/init\/asset\/quest\//, within: 'function test:quest/**' },
  // メニューのボタン(asset.menu の fn)。ほかに呼び出し元があっても足す
  { where: /^test\/function\/init\/asset\/menu\//, within: 'function test:ui/dialog/menu_run', always: true },
];

const walk = (d, out = []) => { if (!fs.existsSync(d)) return out; for (const e of fs.readdirSync(d, { withFileTypes: true })) { const p = path.join(d, e.name); e.isDirectory() ? walk(p, out) : out.push(p); } return out; };
const rel = p => path.relative(DATA, p).split(path.sep).join('/');
const files = walk(DATA);
const fns = new Map();
for (const f of files) { const m = rel(f).match(/^([^/]+)\/function\/(.+)\.mcfunction$/); if (m) fns.set(`${m[1]}:${m[2]}`, { file: f, raw: fs.readFileSync(f, 'utf8') }); }

// 呼び出し元を集める
const callers = new Map(); const add = (callee, who) => { (callers.get(callee) || callers.set(callee, new Set()).get(callee)).add(who); };
const dyn = [];
const REF = /function (#?)([a-z0-9_.-]+):([a-z0-9_./$()-]*)/g;
const code = raw => raw.split(/\r?\n/).filter(l => !/^\s*#/.test(l)).join('\n'); // コメント(この道具が書く @within も)は呼び出しではない
let allCode = '';
for (const [id, { raw }] of fns) { const c = code(raw); allCode += c + '\n'; for (const m of c.matchAll(REF)) {
  const t = `${m[2]}:${m[3]}`;
  if (m[1]) add(`#${t}`, `function ${id}`);
  else if (t.includes('$(')) { const prefix = t.slice(0, t.indexOf('$(')); dyn.push({ caller: id, prefix, one: /^\$\([a-z0-9_]+\)$/.test(t.slice(prefix.length)) }); }
  else add(t, `function ${id}`);
} }
for (const f of files) if (/\.json$/.test(f)) allCode += fs.readFileSync(f, 'utf8') + '\n';
// test:a/$(x) の形は、残りの名前が文字列としてどこかに書かれている関数だけを呼ぶとみなす
const named = rest => allCode.includes(`"${rest}"`);
for (const f of files) {
  const r = rel(f); if (!r.endsWith('.json')) continue;
  let j; try { j = JSON.parse(fs.readFileSync(f, 'utf8')); } catch { continue; }
  const tm = r.match(/^([^/]+)\/tags\/function\/(.+)\.json$/);
  if (tm) { for (const v of j.values || []) add(typeof v === 'string' ? v : v.id, `tag/function ${tm[1]}:${tm[2]}`); continue; }
  const am = r.match(/^([^/]+)\/advancement\/(.+)\.json$/);
  if (am) { if (j.rewards && j.rewards.function) add(j.rewards.function, `advancement ${am[1]}:${am[2]}`); continue; }
  const km = r.match(/^([^/]+)\/([^/]+)\/(.+)\.json$/);
  for (const m of JSON.stringify(j).matchAll(/"function":"([a-z0-9_.-]+:[a-z0-9_./-]+)"/g)) add(m[1], `* ${km ? `${km[1]}:${km[3]}` : r}`);
}
// タグ経由: #tag を呼ぶ関数は、タグの中身の呼び出し元ではない(タグ自身が呼び出し元)
const mentions = (id, always = false) => {
  const p = id.slice(id.indexOf(':') + 1), out = new Set();
  for (const [cid, { file, raw }] of fns) {
    if (cid === id || !(raw.includes(`"${p}"`) || raw.includes(`"${id}"`))) continue;
    for (const d of STRING_DISPATCH) if (!!d.always === always && d.where.test(rel(file)) && (!d.text || d.text.test(raw))) out.add(d.within);
  }
  return [...out];
};
function access(id) {
  const st = callers.get(id) ? [...callers.get(id)] : [];
  const dy = dyn.filter(d => d.prefix.length > d.prefix.indexOf(':') + 1 && id.startsWith(d.prefix) && (!d.one || named(id.slice(d.prefix.length)))).map(d => `function ${d.caller}`);
  let list = [...new Set([...st, ...dy, ...mentions(id, true)])];
  if (!list.length) list = mentions(id);
  if (!list.length) return ['# @public'];
  list.sort();
  if (list.length > MAX_LIST) {
    const folders = new Set(list.map(w => { const m = w.match(/^(\S+) ([^:]+):([^/]+)\//); return m ? `${m[1]} ${m[2]}:${m[3]}/**` : w; }));
    if (folders.size > MAX_FOLDERS) return ['# @public'];
    list = [...folders].sort();
  }
  return list.length === 1 ? [`# @within ${list[0]}`] : ['# @within', ...list.map(w => `#   ${w}`)];
}

// コメントを直す
const isAccess = l => /^# @(within|public|api|private)\b/.test(l);
const macroNames = (body) => [...new Set([...body.matchAll(/\$\(([a-z0-9_]+)\)/g)].map(m => m[1]))];
// かっこの外の最初の「。」で切る
function splitFirst(s) {
  let depth = 0;
  for (let i = 0; i < s.length; i++) {
    const ch = s[i];
    if (ch === '(' || ch === '（' || ch === '「') depth++;
    else if ((ch === ')' || ch === '）' || ch === '」') && depth > 0) depth--;
    else if (ch === '。' && depth === 0) return [s.slice(0, i).trim(), s.slice(i + 1).trim()];
  }
  return [s.trim(), ''];
}
function macroEntry(text, fallback) {
  const c = text.search(/[:：]/);
  const head = c < 0 ? text : text.slice(0, c), rest = c < 0 ? '' : text.slice(c + 1).trim();
  // 引数の名前: 説明に出てくる $(…) の名前(出てきた順)、無ければ「:」の前の語、それも無ければ全部
  let names = fallback.map(n => ({ n, i: text.search(new RegExp(`(^|[^a-z0-9_])${n}([^a-z0-9_]|$)`)) })).filter(x => x.i >= 0).sort((a, b) => a.i - b.i).map(x => x.n);
  if (!names.length) names = head.match(/[a-z_][a-z0-9_]*/g) || [];
  if (!names.length) names = fallback;
  names.forEach(n => covered.add(n));
  const [desc, more] = splitFirst(rest);
  return { lines: [`#   macro {${names.join(', ')}}`, ...(desc ? [`#       ${desc}`] : [])], more };
}
let covered = new Set();
let changed = 0, stats ={ header: 0, context: 0, macro: 0, inputAdded: 0, outside: 0 };
for (const [id, { file, raw }] of fns) {
  if (!id.startsWith('test:')) continue;
  const bom = raw.startsWith('﻿') ? '﻿' : '', eol = raw.includes('\r\n') ? '\r\n' : '\n';
  const lines = raw.slice(bom.length).split(/\r?\n/); const trailing = lines.length > 1 && lines[lines.length - 1] === ''; if (trailing) lines.pop();
  if (lines.slice(0, 2).some(l => l.startsWith(GEN))) continue;
  let end = 0; while (end < lines.length && lines[end].startsWith('#')) end++;
  let head = lines.slice(0, end), body = lines.slice(end);
  // 見出し
  const hi = head.findIndex(l => /^#>/.test(l));
  if (hi > 0) head.splice(hi, 1);
  if (hi !== 0) { head.unshift(`#> ${id}`); stats.header++; } else if (head[0] !== `#> ${id}`) { head[0] = `#> ${id}`; stats.header++; }
  // 旧アクセス指定を外す(続きの字下げ行も)
  let inAcc = false;
  head = head.filter(l => { if (isAccess(l)) { inAcc = true; return false; } if (inAcc && /^# {3}/.test(l)) return false; inAcc = false; return true; });
  const ctx = [], input = [], desc = []; covered = new Set();
  const names = macroNames(body.join('\n') + '\n' + head.join('\n'));
  // 1行を読む。「@s = 〜。」「@macro 〜: 〜。」を取り出し、残りの文は同じ規則で読み直す
  const take = l => {
    let m = l.match(/^#\s*@s\s*[=:＝]\s*(.*)$/);
    if (m) { stats.context++; const [c, more] = splitFirst(m[1]); ctx.push(`# @context ${c}`); if (more) take(`# ${more}`); return; }
    m = l.match(/^#\s*@macro\s*(.*)$/);
    if (m) {
      const [first, ...others] = m[1].split(/\s+@macro\s*/);
      stats.macro++; const e = macroEntry(first, names); input.push(...e.lines); if (e.more) take(`# ${e.more}`);
      for (const o of others) take(`# @macro ${o}`);
      return;
    }
    m = l.match(/^(#.*?。)\s*(@(?:s\s*[=:＝]|macro).*)$/);
    if (m) { desc.push(m[1]); take(`# ${m[2]}`); return; }
    desc.push(l);
  };
  for (const l of head.slice(1)) take(l);
  const hasInput = desc.some(l => /^# @input\b/.test(l));
  const rest = names.filter(n => !covered.has(n));
  if (!hasInput && rest.length) { input.push(`#   macro {${rest.join(', ')}}`); stats.inputAdded++; }
  while (desc.length && desc[desc.length - 1].trim() === '#') desc.pop();
  for (const l of body) if (/^#\s*@(s|macro)\b/.test(l)) stats.outside++;
  const out = [head[0], ...desc, ...ctx, ...(input.length ? ['# @input', ...input] : []), ...access(id), ...body];
  const text = bom + out.join(eol) + (trailing ? eol : '');
  if (text !== raw) { changed++; if (!CHECK) fs.writeFileSync(file, text); }
}
console.log(JSON.stringify({ changed, ...stats }));
if (CHECK && changed) process.exit(1);
