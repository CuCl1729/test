// IMP-Doc の読み取りと @within の判定(VS Code に頼らない部分。test.cjs からも使う)
'use strict';

const ID_CHARS = /[a-z0-9_.\/:-]/;

// …/data/<ns>/function/<path>.mcfunction → "<ns>:<path>"
function fnIdFromPath(p) {
  const m = p.replace(/\\/g, '/').match(/\/data\/([^/]+)\/function\/(.+)\.mcfunction$/);
  return m ? `${m[1]}:${m[2]}` : null;
}
// …/data/<ns>/tags/function/<path>.json → "#<ns>:<path>"
function tagIdFromPath(p) {
  const m = p.replace(/\\/g, '/').match(/\/data\/([^/]+)\/tags\/function\/(.+)\.json$/);
  return m ? `#${m[1]}:${m[2]}` : null;
}

const DECL = /^(\s*#(?:declare|define)\s+)(\S+)(\s+)(\S+)/;
const FN_HEADER = /^#>\s*[a-z0-9_.-]+:\S*\s*$/;

// 先頭のコメント(# で始まる行が続くあいだ。次の #> や #declare の手前まで)と、アクセス指定
function parseDoc(text) {
  const lines = [];
  for (const raw of text.replace(/^﻿/, '').split(/\r?\n/)) {
    if (!raw.startsWith('#') || (lines.length && (raw.startsWith('#>') || DECL.test(raw)))) break;
    lines.push(raw);
  }
  return { lines, access: parseAccess(lines) };
}

function parseAccess(lines) {
  const access = { kind: 'none', within: [] };
  let inWithin = false;
  for (const l of lines) {
    const m = l.match(/^#\s*@(within|public|api|private|internal)\b\s*(.*)$/);
    if (m) {
      inWithin = false;
      if (m[1] === 'public' || m[1] === 'api') access.kind = 'public';
      else if (m[1] === 'private') access.kind = 'private';
      else if (m[1] === 'internal') access.kind = 'internal';
      else { access.kind = 'within'; if (m[2].trim()) access.within.push(entry(m[2])); else inWithin = true; }
      continue;
    }
    if (inWithin && /^# {2,}\S/.test(l)) { access.within.push(entry(l.slice(1))); continue; }
    inWithin = false;
  }
  return access;
}

// #declare / #define の一覧: [{type, name, line, start, end, doc:{lines, access}}]
// 説明は直前の #> のまとまり。2文字以上字下げした宣言は同じ説明を共有し、字下げなしの宣言は1つで説明を使い切る。
// 1行目の「#> ns:path」は関数の見出しなので、宣言の説明にはしない
function parseDecls(text) {
  const out = [], lines = text.replace(/^﻿/, '').split(/\r?\n/);
  const none = { lines: [], access: { kind: 'none', within: [] } };
  let doc = null;
  for (let i = 0; i < lines.length; i++) {
    const l = lines[i], m = DECL.exec(l);
    if (m) {
      const start = m[1].length + m[2].length + m[3].length;
      out.push({ type: m[2], name: m[4], line: i, start, end: start + m[4].length, doc: doc || none });
      if (!/^\s{2}/.test(l)) doc = null;
      continue;
    }
    if (l.startsWith('#>')) {
      const block = [l];
      while (i + 1 < lines.length && lines[i + 1].startsWith('#') && !lines[i + 1].startsWith('#>') && !DECL.test(lines[i + 1])) block.push(lines[++i]);
      doc = i - block.length + 1 === 0 && FN_HEADER.test(l) ? null : { lines: block, access: parseAccess(block) };
      continue;
    }
    if (!(doc && /^\s{2,}\S/.test(l))) doc = null;
  }
  return out;
}
function entry(s) {
  const t = s.trim().split(/\s+/);
  return t.length >= 2 ? { type: t[0], pattern: t[1] } : { type: '*', pattern: t[0] };
}

// IMP-Doc の ID パターン: ? は1文字、* は1文字以上([a-z0-9_.-])、** は何でも(: と / も)
function patternRegex(p) {
  let r = '';
  for (let i = 0; i < p.length; i++) {
    const c = p[i];
    if (c === '*' && p[i + 1] === '*') { r += '.*'; i++; }
    else if (c === '*') r += '[a-z0-9_.-]+';
    else if (c === '?') r += '[a-z0-9_.-]';
    else r += c.replace(/[.+^${}()|[\]\\]/g, '\\$&');
  }
  return new RegExp('^' + r + '$');
}

// 呼んでよいか。callerType は 'function'
function allowed(access, callerType, callerId, targetId) {
  if (access.kind === 'none' || access.kind === 'public') return true;
  if (access.kind === 'private') return callerId === targetId;
  if (access.kind === 'internal') return callerId.split(':')[0] === targetId.split(':')[0] || callerId.startsWith('minecraft:');
  return access.within.some(w => (w.type === '*' || w.type === callerType) && patternRegex(w.pattern).test(callerId));
}

// 1行の中の関数の呼び出し(function <id> / function #<tag>)。コメント行と、マクロで組み立てる id は見ない
function findRefs(line) {
  const out = [];
  if (/^\s*#/.test(line)) return out;
  const re = /\bfunction\s+(#?[a-z0-9_.-]+:[a-z0-9_.\/-]*)/g;
  let m;
  while ((m = re.exec(line))) {
    const start = m.index + m[0].length - m[1].length, end = start + m[1].length;
    if (line[end] === '$') continue;
    out.push({ id: m[1], start, end });
  }
  return out;
}

// 文字の位置にある ID(関数・関数タグ)を返す
function idAt(line, col) {
  let s = col, e = col;
  while (s > 0 && (ID_CHARS.test(line[s - 1]) || line[s - 1] === '#')) s--;
  while (e < line.length && ID_CHARS.test(line[e])) e++;
  let id = line.slice(s, e);
  if (id.lastIndexOf('#') > 0) { const k = id.lastIndexOf('#'); s += k; id = id.slice(k); }
  return /^#?[a-z0-9_.-]+:[a-z0-9_.\/-]*$/.test(id) ? { id, start: s, end: e } : null;
}

// ---- #declare の名前が来る場所 ----

// 種類ごとの名前に使える文字(空は入力の途中)
const NAME = {
  tag: /^[A-Za-z0-9_.+-]*$/,
  objective: /^[A-Za-z0-9_.+-]*$/,
  team: /^[A-Za-z0-9_.+-]*$/,
  score_holder: /^(?![@*])\S*$/,
  storage: /^[a-z0-9_.-]*(:[a-z0-9_.\/-]*)?$/,
  bossbar: /^[a-z0-9_.-]*(:[a-z0-9_.\/-]*)?$/,
};
const SLOT_TYPES = Object.keys(NAME);

// 1行を空白で区切る([ ] { } ( ) と引用符の中では区切らない)。行末が空白なら、入力の途中として空の語を足す
function tokens(line) {
  const out = [], n = line.length;
  let i = 0;
  while (i < n) {
    while (i < n && line[i] === ' ') i++;
    if (i >= n) break;
    const s = i;
    let depth = 0, q = null;
    for (; i < n; i++) {
      const c = line[i];
      if (q) { if (c === '\\') i++; else if (c === q) q = null; }
      else if (c === '"') q = c;
      else if ('[{('.includes(c)) depth++;
      else if (']})'.includes(c)) depth--;
      else if (c === ' ' && depth <= 0) break;
    }
    out.push({ t: line.slice(s, i), s, e: i });
  }
  if (!n || line[n - 1] === ' ') out.push({ t: '', s: n, e: n });
  return out;
}

// セレクター @e[tag=a,team=!b,scores={c=1..}] の中の tag / team / objective
function selectorSlots(tok, push) {
  const t = tok.t;
  let i = t.indexOf('[') + 1;
  while (i > 0 && i <= t.length) {
    const ks = i;
    while (i < t.length && /[a-z_]/.test(t[i])) i++;
    const key = t.slice(ks, i);
    if (t[i] !== '=') return;
    i++;
    if (t[i] === '!') i++;
    if (key === 'scores' && t[i] === '{') {
      i++;
      while (i <= t.length && t[i] !== '}') {
        const os = i;
        while (i < t.length && !'=,}'.includes(t[i])) i++;
        push('objective', tok.s + os, tok.s + i);
        while (i < t.length && t[i] !== ',' && t[i] !== '}') i++;
        if (t[i] !== ',') break;
        i++;
      }
      if (t[i] === '}') i++;
    } else {
      const vs = i;
      for (let depth = 0; i < t.length; i++) {
        const c = t[i];
        if (c === '{' || c === '[') depth++;
        else if (c === '}' || c === ']') { if (!depth) break; depth--; }
        else if (c === ',' && !depth) break;
      }
      if (key === 'tag' || key === 'team') push(key, tok.s + vs, tok.s + i);
    }
    if (t[i] !== ',') return;
    i++;
  }
}

// 1つのコマンド(execute の run で区切った1つ分)の中の、名前の場所
function commandSlots(a, push) {
  const w = k => a[k] && a[k].t;
  const at = (type, k) => { if (a[k]) push(type, a[k].s, a[k].e); };
  if (w(0) === 'tag' && (w(2) === 'add' || w(2) === 'remove')) at('tag', 3);
  if (w(0) === 'scoreboard' && w(1) === 'objectives') {
    if (['add', 'remove', 'modify'].includes(w(2))) at('objective', 3);
    if (w(2) === 'setdisplay') at('objective', 4);
  }
  if (w(0) === 'scoreboard' && w(1) === 'players') {
    if (['set', 'add', 'remove', 'reset', 'get', 'enable', 'display'].includes(w(2))) { at('score_holder', 3); at('objective', 4); }
    if (w(2) === 'operation') { at('score_holder', 3); at('objective', 4); at('score_holder', 6); at('objective', 7); }
    if (w(2) === 'list') at('score_holder', 3);
  }
  if (w(0) === 'team' && ['add', 'remove', 'empty', 'join', 'modify'].includes(w(1))) at('team', 2);
  if (w(0) === 'bossbar' && ['add', 'get', 'remove', 'set'].includes(w(1))) at('bossbar', 2);
  if (w(0) === 'trigger') at('objective', 1);
  for (let k = 1; k < a.length; k++) {
    if (w(k) === 'storage') at('storage', k + 1);
    if (w(k) === 'bossbar' && (w(k - 1) === 'result' || w(k - 1) === 'success')) at('bossbar', k + 1);
    if (w(k) === 'score' && w(0) === 'execute') {
      at('score_holder', k + 1); at('objective', k + 2);
      if ((w(k - 1) === 'if' || w(k - 1) === 'unless') && w(k + 3) && w(k + 3) !== 'matches') { at('score_holder', k + 4); at('objective', k + 5); }
    }
  }
}

// 1行の中の、#declare の名前が来る場所: [{type, name, start, end}](name が空なら入力の途中)
// shortcut: よく使うコマンドだけを見る。NBT の Tags や JSON の中は見ない。困ったら commandSlots に足す
function slots(line) {
  if (/^\s*#/.test(line)) return [];
  const text = line.startsWith('$') ? ' ' + line.slice(1) : line;
  const out = [];
  const push = (type, s, e) => {
    const name = text.slice(s, e);
    if (!name.includes('$(') && NAME[type].test(name)) out.push({ type, name, start: s, end: e });
  };
  const tk = tokens(text);
  for (const t of tk) if (/^@[a-z]\[/.test(t.t)) selectorSlots(t, push);
  let from = 0;
  for (let i = 0; i <= tk.length; i++) if (i === tk.length || tk[i].t === 'run') { commandSlots(tk.slice(from, i), push); from = i + 1; }
  return out;
}

// 行の col の位置にある名前の場所(入力の途中なら、その語の終わりが col)
const slotAt = (line, col) => slots(line).find(s => s.start <= col && col <= s.end);

// 宣言を呼び出し元から使ってよいか。@private は同じファイル、ほかは関数と同じ判定(宣言したファイルの関数の名前で見る)
function declAllowed(decl, callerId, callerPath) {
  if (decl.doc.access.kind === 'private') return callerPath === decl.path;
  return allowed(decl.doc.access, 'function', callerId, decl.fnId || '');
}

// 宣言の名前の変更: 名前の場所と #declare の行を書き換える。引用符の中の同じ名前は残りとして知らせる
function declRenamePlan(files, type, oldName) {
  const edits = [], leftovers = [];
  const quoted = `"${oldName}"`;
  for (const f of files) {
    f.text.split(/\r?\n/).forEach((line, i) => {
      const d = DECL.exec(line);
      if (d && d[2] === type && d[4] === oldName) { const s = d[1].length + d[2].length + d[3].length; edits.push({ path: f.path, line: i, start: s, end: s + oldName.length }); return; }
      for (const s of slots(line)) if (s.type === type && s.name === oldName) edits.push({ path: f.path, line: i, start: s.start, end: s.end });
      if (line.includes(quoted)) leftovers.push({ path: f.path, line: i, text: line.trim(), reason: '引用符の中の名前' });
    });
  }
  return { edits, leftovers };
}

// ---- ホバーの中身 ----

// 説明(最初の @ の行の手前まで)は Markdown のまま、@ から後は文字のまま出す
function docMarkdown(lines) {
  const body = lines.map((l, i) => i === 0 && l.startsWith('#>') ? l.slice(2).trim() : l.replace(/^# ?/, ''));
  if (lines[0] && FN_HEADER.test(lines[0])) body[0] = '';
  const k = body.findIndex(l => /^\s*@\w/.test(l));
  const desc = (k < 0 ? body : body.slice(0, k)).filter((l, i, a) => l.trim() || (i > 0 && i < a.length - 1)).join('  \n').trim();
  const notes = k < 0 ? '' : body.slice(k).join('\n');
  return { desc, notes };
}

// ---- 関数の名前の変更 ----

const VALID_ID = /^[a-z0-9_.-]+:[a-z0-9_.-]+(\/[a-z0-9_.-]+)*$/;
const esc = s => s.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
// 自動生成のファイル: 1行目か2行目が marker で始まる(marker が空なら見分けない)
const isGenerated = (text, marker = '# 自動生成') => !!marker && text.replace(/^﻿/, '').split(/\r?\n/, 2).some(l => l.startsWith(marker));

// 新しい名前を "ns:path" にそろえる(ns を省けば元の ns)。正しくなければ null
function normalizeNewId(oldId, input) {
  const s = input.trim();
  const id = s.includes(':') ? s : `${oldId.split(':')[0]}:${s}`;
  // . と .. の区切りは、ファイルを function フォルダの外へ移せてしまうので断る
  return VALID_ID.test(id) && !id.split(/[:/]/).some(s => s === '.' || s === '..') ? id : null;
}

// files: [{path, text}]。書き換え(edits)と、機械的には書き換えない残り(leftovers)を返す
// - 書き換え: 自動生成でないファイルの中の、名前そのもの(前後が名前の文字でない)
// - 残り: 自動生成のファイルの中の名前、"path" の形の文字列(ns を省いた呼び出し名)、$function ns:<パスの一部>$(…) の組み立て
//   (ns:$(x) と名前を丸ごと渡す呼び出しは、渡す側の文字列で拾う)
function renamePlan(files, oldId, newId, { generatedMarker } = {}) {
  const [ns, p] = oldId.split(':');
  const exact = new RegExp(`(?<![a-z0-9_.:/#-])${esc(oldId)}(?![a-z0-9_./-])`, 'g');
  const bare = new RegExp(`"${esc(p)}"`, 'g');
  const macro = /\$?function\s+([a-z0-9_.-]+:[a-z0-9_.\/-]*)\$\(/g;
  const edits = [], leftovers = [];
  for (const f of files) {
    const gen = isGenerated(f.text, generatedMarker);
    f.text.split(/\r?\n/).forEach((line, i) => {
      let m;
      exact.lastIndex = 0;
      while ((m = exact.exec(line))) {
        if (gen) leftovers.push({ path: f.path, line: i, text: line.trim(), reason: '自動生成(生成元を直す)' });
        else edits.push({ path: f.path, line: i, start: m.index, end: m.index + oldId.length });
      }
      bare.lastIndex = 0;
      if (bare.test(line)) leftovers.push({ path: f.path, line: i, text: line.trim(), reason: '文字列で渡す名前' });
      macro.lastIndex = 0;
      while ((m = macro.exec(line))) if (!m[1].endsWith(':') && oldId.startsWith(m[1])) leftovers.push({ path: f.path, line: i, text: line.trim(), reason: 'マクロで組み立てる呼び出し' });
    });
  }
  return { edits, leftovers };
}

// …/data/<ns>/function/<path>.mcfunction の、新しい名前のファイルの場所
function fnPathFor(oldPath, oldId, newId) {
  const norm = oldPath.replace(/\\/g, '/');
  const root = norm.slice(0, norm.lastIndexOf('/data/') + 1);
  const [ns, p] = newId.split(':');
  return `${root}data/${ns}/function/${p}.mcfunction`;
}

module.exports = {
  fnIdFromPath, tagIdFromPath, parseDoc, parseDecls, patternRegex, allowed, findRefs, idAt, normalizeNewId, renamePlan, fnPathFor, isGenerated,
  NAME, SLOT_TYPES, tokens, slots, slotAt, declAllowed, declRenamePlan, docMarkdown,
};
