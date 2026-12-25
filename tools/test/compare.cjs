// Compares two result folders of run.cjs: node tools/test/compare.cjs <before> <after> [--scratch] [--show n] [suite...]
// --scratch leaves out working values (scores of #fake players, the storages in SCRATCH), which a refactoring may change.
const fs = require('node:fs'), path = require('node:path'), args = process.argv.slice(2);
const flag = n => { const i = args.indexOf(n); return i >= 0 && !!args.splice(i, 1); };
const scratch = flag('--scratch'), si = args.indexOf('--show'), show = si < 0 ? 4 : +args.splice(si, 2)[1];
const [a, b, ...only] = args;
const SCRATCH = /^SCORE \S+ #|^STORAGE test:\S* (\w+_work|buff_from|magic_buff|magic_blast|magic_revive|action_hit|registry_work|enemy_attack|smith|big|battle_ench|attack|magic_table|loot|magic)=/;
// The game lists a player's attributes and recipes in any order, and the arena's weather is a free roll
const sorted = l0 => l0.replace(/(recipes|toBeDisplayed):\[([^\]]*)\]/g, (m, k, r) => k + ':[' + r.split(',').sort().join() + ']').replace(/attributes:\[/g, '\0').split('\0').map((part, n) => {
  if (!n) return part;
  let depth = 0, from = 0, i = 0; const items = [];
  for (; depth >= 0 && i < part.length; i++) { if ('[{'.includes(part[i])) depth++; else if (']}'.includes(part[i])) depth--; else if (part[i] === ',' && !depth) { items.push(part.slice(from, i)); from = i + 1; } }
  return 'attributes:[' + [...items, part.slice(from, i - 1)].sort().join() + part.slice(i - 1);
}).join('');
const read = (d, f) => { try { return fs.readFileSync(path.join(d, f), 'utf8').split(/\r?\n/).filter(l => l && !(scratch && SCRATCH.test(l)) && !/^TIME_PROBE|#battle_weather=/.test(l)).map(sorted); } catch { return ['MISSING FILE']; } };
const names = only.length ? only : [...new Set([a, b].flatMap(d => fs.readdirSync(path.join(d, 'asserts'))))].map(f => f.slice(0, -4)).sort();
let differ = 0;
for (const s of names) for (const kind of ['asserts', 'dumps']) {
  const x = read(a, `${kind}/${s}.txt`), y = read(b, `${kind}/${s}.txt`);
  if (x.join('\n') === y.join('\n')) continue;
  const count = new Map();
  for (const l of x) count.set(l, (count.get(l) || 0) + 1);
  for (const l of y) count.set(l, (count.get(l) || 0) - 1);
  const gone = [...count].filter(e => e[1] > 0).map(e => e[0]), added = [...count].filter(e => e[1] < 0).map(e => e[0]);
  differ++;
  console.log(`DIFF ${kind}/${s} -${gone.length} +${added.length}${gone.length + added.length ? '' : ' (order only)'}`);
  for (const l of gone.slice(0, show)) console.log('  - ' + l.slice(0, 260));
  for (const l of added.slice(0, show)) console.log('  + ' + l.slice(0, 260));
}
const loads = d => names.map(s => { try { return +fs.readFileSync(path.join(d, 'loads', s + '.txt'), 'utf8').match(/commands=(\d+)/)[1]; } catch { return 0; } });
const la = loads(a), lb = loads(b), sum = v => v.reduce((p, q) => p + q, 0);
names.map((s, i) => [s, la[i], lb[i]]).filter(e => e[2] > e[1]).sort((p, q) => q[2] / q[1] - p[2] / p[1]).slice(0, 15)
  .forEach(e => console.log(`LOAD UP ${e[0]} ${e[1]} -> ${e[2]} (${((e[2] / e[1] - 1) * 100).toFixed(1)}%)`));
console.log(`commands ${sum(la)} -> ${sum(lb)}`);
console.log(`${names.length} suites, ${differ} files differ`);
process.exitCode = differ ? 1 : 0;
