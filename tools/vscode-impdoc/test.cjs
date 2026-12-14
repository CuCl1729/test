// core.js の確かめ。node tools/vscode-impdoc/test.cjs
// 1) パックの全関数で @within の違反が 0 件  2) 作った違反・パターン・ホバー位置の判定
'use strict';
const fs = require('fs'), path = require('path'), assert = require('assert');
const core = require('./core');
const DATA = path.resolve(__dirname, '..', '..', 'data');
const walk = (d, o = []) => { for (const e of fs.readdirSync(d, { withFileTypes: true })) { const p = path.join(d, e.name); e.isDirectory() ? walk(p, o) : o.push(p); } return o; };

const fns = new Map();
for (const f of walk(DATA)) { const id = core.fnIdFromPath(f); if (id) fns.set(id, f); }
const access = new Map([...fns].map(([id, f]) => [id, core.parseDoc(fs.readFileSync(f, 'utf8')).access]));
let refs = 0; const bad = [];
for (const [caller, f] of fns) {
  fs.readFileSync(f, 'utf8').split(/\r?\n/).forEach((line, i) => {
    for (const r of core.findRefs(line)) {
      if (r.id.startsWith('#') || !access.has(r.id)) continue;
      refs++;
      if (!core.allowed(access.get(r.id), 'function', caller, r.id)) bad.push(`${caller}:${i + 1} → ${r.id}`);
    }
  });
}
assert.ok(refs > 1000, `calls found: ${refs}`);
assert.deepStrictEqual(bad, [], 'violations in the pack');

// 作った例
const doc = t => core.parseDoc(t).access;
const within = doc('#> test:x\n# 説明\n# @within\n#   function test:a/**\n#   tag/function minecraft:tick\ncmd');
assert.strictEqual(within.kind, 'within');
assert.ok(core.allowed(within, 'function', 'test:a/b/c', 'test:x'));
assert.ok(!core.allowed(within, 'function', 'test:b', 'test:x'), 'outside caller must be flagged');
assert.ok(core.allowed(doc('#> test:x\n# @within function test:y'), 'function', 'test:y', 'test:x'));
assert.ok(!core.allowed(doc('#> test:x\n# @private'), 'function', 'test:y', 'test:x'));
assert.ok(core.allowed(doc('#> test:x\n# @public'), 'function', 'test:y', 'test:x'));
assert.ok(core.patternRegex('test:*/qux').test('test:foo/qux') && !core.patternRegex('test:*/qux').test('test:qux'));
assert.ok(core.patternRegex('test:**').test('test:a/b/c'));
// 呼び出しの見つけ方: マクロで組み立てる id とコメントは見ない
assert.deepStrictEqual(core.findRefs('execute if function test:a/b run function test:c').map(r => r.id), ['test:a/b', 'test:c']);
assert.deepStrictEqual(core.findRefs('$function test:battle/ui/$(action) {x:1}'), []);
assert.deepStrictEqual(core.findRefs('# function test:a'), []);
// ホバーの位置
const line = 'execute as @s run function test:battle/turn_end';
assert.strictEqual(core.idAt(line, line.indexOf('turn_end')).id, 'test:battle/turn_end');
assert.strictEqual(core.idAt('function #minecraft:tick', 15).id, '#minecraft:tick');
assert.strictEqual(core.idAt('say hello', 2), null);
// 名前の変更: パックの中身で、書き換える所と残る所を確かめる
const all = walk(DATA).filter(f => /\.(mcfunction|json)$/.test(f)).map(f => ({ path: f, text: fs.readFileSync(f, 'utf8') }));
const applyPlan = (plan, newId) => {
  const byPath = new Map(all.map(f => [f.path, f.text.split(/\r?\n/)]));
  for (const e of [...plan.edits].sort((a, b) => b.start - a.start)) { const L = byPath.get(e.path); L[e.line] = L[e.line].slice(0, e.start) + newId + L[e.line].slice(e.end); }
  return byPath;
};
// (1) ふつうの関数: 呼び出し元・@within・見出しが全部書き換わり、古い名前が残らない
{
  const oldId = 'test:spawn/wait', newId = 'test:spawn/wait_timer';
  const plan = core.renamePlan(all, oldId, newId);
  const after = applyPlan(plan, newId);
  const left = [...after.values()].flat().filter(l => new RegExp(`(?<![a-z0-9_.:/#-])${oldId}(?![a-z0-9_./-])`).test(l));
  assert.deepStrictEqual(left, [], 'old id must be gone');
  assert.ok(after.get(fns.get(oldId))[0] === `#> ${newId}`, 'header renamed');
  assert.ok([...after.values()].flat().some(l => l.includes(`function ${newId} `) || l.endsWith(`function ${newId}`)), 'caller renamed');
  assert.deepStrictEqual(plan.leftovers, []);
  assert.strictEqual(core.fnPathFor(fns.get(oldId), oldId, newId).replace(/\\/g, '/').endsWith('data/test/function/spawn/wait_timer.mcfunction'), true);
}
// (2) 名前の一部は書き換えない(test:spawn/egg/taken と taken_at、フォルダの **)
{
  const plan = core.renamePlan(all, 'test:spawn/egg/taken', 'test:spawn/egg/occupied');
  assert.ok(plan.edits.length >= 2);
  const after = applyPlan(plan, 'test:spawn/egg/occupied');
  assert.ok([...after.values()].flat().some(l => l.includes('test:spawn/egg/taken_at')), 'taken_at must stay');
}
// (3) 文字列で渡す名前と、自動生成のファイルは書き換えず、残りとして知らせる
{
  const plan = core.renamePlan(all, 'test:craft/custom/make', 'test:craft/custom/build');
  assert.ok(plan.leftovers.some(l => l.reason === '文字列で渡す名前' && l.text.includes('call:"craft/custom/make"')));
  const gen = core.renamePlan(all, 'test:init/asset/enemy/generated/enemies', 'test:init/asset/enemy/generated/foes');
  assert.ok(gen.leftovers.some(l => l.reason.startsWith('自動生成')));
  assert.ok(!gen.edits.some(e => core.isGenerated(all.find(f => f.path === e.path).text)), 'generated files are not edited');
  const mac = core.renamePlan(all, 'test:battle/ui/active_skill_minecart_resolve', 'test:battle/ui/x');
  assert.ok(mac.leftovers.some(l => l.reason === 'マクロで組み立てる呼び出し'));
}
// (4) ほかのパック: 名前空間 test 以外の文字列、自動生成の印を変える
{
  const files = [
    { path: 'a', text: '#> foo:x\ndata modify storage foo: call set value "bar/baz"\nfunction foo:bar/baz' },
    { path: 'g', text: '# GENERATED by tool\nfunction foo:bar/baz' },
  ];
  const plan = core.renamePlan(files, 'foo:bar/baz', 'foo:bar/qux', { generatedMarker: '# GENERATED' });
  assert.ok(plan.leftovers.some(l => l.path === 'a' && l.reason === '文字列で渡す名前'));
  assert.ok(plan.leftovers.some(l => l.path === 'g' && l.reason.startsWith('自動生成')));
  assert.deepStrictEqual(plan.edits.map(e => e.path), ['a']);
  assert.strictEqual(core.renamePlan(files, 'foo:bar/baz', 'foo:bar/qux', { generatedMarker: '' }).edits.length, 2, 'empty marker edits all');
}
// (5) #declare: 説明のまとまり、字下げ、関数の見出しとの区別
{
  const text = [
    '#> foo:declare', '# 宣言', '# @public', '',
    '#> 計算用', '# @within function foo:calc/**', '    #declare score_holder $a', '    #declare score_holder $b', '',
    '#> 一時タグ', '# @private', '#declare tag tmp', '#declare tag free', '#define objective foo.obj',
  ].join('\n');
  const ds = core.parseDecls(text);
  assert.deepStrictEqual(ds.map(d => `${d.type} ${d.name} ${d.doc.access.kind}`), ['score_holder $a within', 'score_holder $b within', 'tag tmp private', 'tag free none', 'objective foo.obj none']);
  assert.strictEqual(text.split('\n')[ds[0].line].slice(ds[0].start, ds[0].end), '$a');
  const t2 = '#> foo:x\n# d\n#> まとめ\n#declare tag a\n#> foo:y\n# @private\n#declare tag z';
  assert.deepStrictEqual(core.parseDoc(t2).lines, ['#> foo:x', '# d'], 'header stops at the next #>');
  assert.deepStrictEqual(core.parseDecls(t2).map(d => d.doc.lines[0] || ''), ['#> まとめ', '#> foo:y']);
  assert.deepStrictEqual(core.parseDecls('#> foo:x\n# @private\n#declare tag z').map(d => d.doc.access.kind), ['none'], 'a function header is not a declaration doc');
  const w = { ...ds[0], path: 'P', fnId: 'foo:declare' }, p = { ...ds[2], path: 'P', fnId: 'foo:declare' };
  assert.ok(core.declAllowed(w, 'foo:calc/a', 'Q') && !core.declAllowed(w, 'foo:other', 'Q'));
  assert.ok(core.declAllowed(p, 'foo:any', 'P') && !core.declAllowed(p, 'foo:declare', 'Q'));
}
// (6) 名前が来る場所
{
  const names = l => core.slots(l).map(s => `${s.type}:${s.name}`);
  assert.deepStrictEqual(names('scoreboard players operation $a obj += #b obj2'), ['score_holder:$a', 'objective:obj', 'score_holder:#b', 'objective:obj2']);
  assert.deepStrictEqual(names('execute if score $a o matches 1 run tag @s add t'), ['score_holder:$a', 'objective:o', 'tag:t']);
  assert.deepStrictEqual(names('execute as @e[tag=x,tag=!y,scores={o1=1,o2=..3}] run data get storage foo:bar path').sort(), ['objective:o1', 'objective:o2', 'storage:foo:bar', 'tag:x', 'tag:y']);
  assert.deepStrictEqual(names('$scoreboard players set $(x) o 1'), ['objective:o'], 'macro names are skipped');
  assert.deepStrictEqual(names('# tag @s add t'), []);
  const last = l => { const s = core.slots(l).find(x => x.end === l.length); return s && `${s.type}:${s.name}`; };
  assert.strictEqual(last('tag @s add '), 'tag:');
  assert.strictEqual(last('execute if entity @e[tag='), 'tag:');
  assert.strictEqual(last('scoreboard players set #a '), 'objective:');
  assert.strictEqual(last('data get storage fo'), 'storage:fo');
  assert.strictEqual(last('say '), undefined);
  // パックの全行: objective の場所の名前は、どれも scoreboard objectives add で作られている
  const made = new Set(), seen = [];
  for (const f of all) if (f.path.endsWith('.mcfunction')) for (const l of f.text.split(/\r?\n/)) {
    const m = l.match(/scoreboard objectives add (\S+)/); if (m) made.add(m[1]);
    // 古い名前を消す後片付けの行と、古いワールドの得点を大きな数へ移す test:big/migrate/ は、作られていない名前を指してよい
    if (/^scoreboard objectives remove /.test(l) || /[\\/]function[\\/]big[\\/]migrate[\\/]/.test(f.path)) continue;
    for (const s of core.slots(l)) if (s.type === 'objective' && s.name) seen.push(s.name);
  }
  assert.ok(seen.length > 1000);
  assert.deepStrictEqual([...new Set(seen.filter(n => !made.has(n)))], [], 'objective slots in the pack');
  // 名前の変更: #declare の行と使う所を書き換え、引用符の中は残りにする
  const plan = core.declRenamePlan([{ path: 'a', text: '#declare tag tmp\ntag @s add tmp\nexecute if entity @s[tag=tmp] run say "tmp"\ntag @s add tmpx' }], 'tag', 'tmp');
  assert.deepStrictEqual(plan.edits.map(e => `${e.line}:${e.start}`), ['0:13', '1:11', '2:25']);
  assert.strictEqual(plan.leftovers.length, 1);
}
// (7) ホバーの説明: 説明は Markdown、@ から後は文字のまま
{
  const d = core.docMarkdown(['#> foo:x', '# **太字** と `code`', '# 2行目', '# @within function foo:**']);
  assert.strictEqual(d.desc, '**太字** と `code`  \n2行目');
  assert.strictEqual(d.notes, '@within function foo:**');
  assert.strictEqual(core.docMarkdown(['#> 計算用', '# 説明']).desc, '計算用  \n説明');
}
assert.strictEqual(core.normalizeNewId('test:a/b', 'c/d'), 'test:c/d');
assert.strictEqual(core.normalizeNewId('test:a/b', 'Bad Name'), null);
assert.strictEqual(core.normalizeNewId('test:a/b', '../../../evil'), null, 'no path traversal');
assert.strictEqual(core.normalizeNewId('test:a/b', '..:x'), null);
assert.strictEqual(core.normalizeNewId('test:a/b', 'a/./b'), null);
assert.strictEqual(core.normalizeNewId('test:a/b', 'v1.2/x'), 'test:v1.2/x');
console.log(`ok: ${fns.size} functions, ${refs} calls, 0 violations; rename ok`);
