// Checks on the sheet data that a new player can get every item, recipe result and research from nothing.
// node tools/test/reach.cjs [data dir]   (exit 1 when something is out of reach and not listed in HELD, or HELD is out of date)
// It models what gives an item (enemies, gathering, fishing, veins, crops, machines, shops, quests, the crafter, scans);
// it does not model how long it takes, or map contents (which scan targets, NPCs and veins are really placed).
const fs = require('node:fs'), path = require('node:path');
const dir = process.argv[2] || path.join(__dirname, '../datasheet/data');
// Out of reach on purpose: see IDEAS.md (no source decided yet) and the aspects that will replace knowledge
const HELD = ['material:iron_catalyst', 'material:diamond_catalyst', 'material:poison_fang', 'weapon:diamond_sword', 'research:archmage_study', 'research:blood_study'];

const csv = name => {
  const text = fs.readFileSync(path.join(dir, name + '.csv'), 'utf8').replace(/^\uFEFF/, ''), rows = [[]];
  for (const m of text.matchAll(/(?:"((?:[^"]|"")*)"|([^,\r\n]*))(,|\r?\n|$)/g)) {
    if (m.index >= text.length && !m[0]) break;
    rows.at(-1).push(m[1] !== undefined ? m[1].replace(/""/g, '"') : m[2]);
    if (m[3] !== ',') rows.push([]);
  }
  const [head, ...body] = rows.filter(r => r.some(Boolean));
  return body.map(r => Object.fromEntries(head.map((h, i) => [h, (r[i] || '').trim()])));
};
const list = s => s.split(';').map(x => x.trim()).filter(Boolean), pairs = s => list(s).map(x => x.split('=').map(y => y.trim()));
const bare = s => s.replace(/@\d+$/, '').replace(/\*\d+$/, ''), full = s => s.includes(':') ? s : `${s}:${s}`;
const T = Object.fromEntries(['items', 'tools', 'drops', 'recipes', 'shops', 'quests', 'veins', 'refine_main', 'refine_by', 'pre_by', 'processes', 'fuels', 'magic_crops', 'scans', 'researches', 'enemies', 'forge_recipes', 'workshop_recipes', 'special_material_effects', 'equipment', 'altars'].map(n => [n, csv(n)]));

const kindOf = { 原石: 'ore', ルーン: 'rune', 消耗品: 'consumable' }, itemKey = i => `${kindOf[i.種類] || 'material'}:${i.id}`;
const lockedBy = {}; for (const r of T.researches) for (const u of list(r.解放)) lockedBy[u] = r.id;
const have = new Set(), know = {}, scanned = new Set();
const has = k => have.has(k), free = u => !lockedBy[u] || has('research:' + lockedBy[u]);
const tool = (kind, rank) => T.tools.some(t => (kind === 'pickaxe') === (t.種類 === 'pickaxe') && +t.ランク >= rank && has(`${kind}:${t.id}`));
const seedOf = { wheat: 'wheat_seeds', beetroots: 'beetroot_seeds', carrots: 'carrot', potatoes: 'potato' };
const runs = m => has('machine_egg:' + m) && free('machine:' + m) && has('factory_key:factory_key') && ['port_in', 'port_out'].every(p => has('machine_part:' + p))
  && [...have].some(k => k.startsWith('machine_part:casing_')) && T.fuels.some(f => has('vanilla:' + f.アイテム));
// 水は水入りバケツか水のセル、ほかの液体は作る機械から空のセルで運ぶ
const fluid = f => has('material:cell_' + f) || (f === 'water' && has('vanilla:water_bucket'));
const step = () => {
  const n = have.size + scanned.size, get = (k, ok) => { if (ok) have.add(k); };
  for (const d of T.drops) {
    if (+d.最大 < 1) continue;
    if (d.種類 === '作物') get('vanilla:' + d.アイテム, has('factory_key:factory_key') && has('vanilla:' + seedOf[d.元]));
    else get('material:' + d.アイテム, d.種類 !== '採取' || !+d.必要ランク || tool('gather_tool', +d.必要ランク));
  }
  for (const e of T.enemies) for (const [id] of pairs(e.装備ドロップ)) get('equipment:' + id, true);
  for (const v of T.veins) get('ore:' + v.原石, tool('pickaxe', +v.必要ランク));
  for (const r of [...T.refine_main, ...T.refine_by]) get('material:' + r.素材, runs('smelter') && has('ore:' + r.原石));
  for (const r of T.pre_by) get('material:' + r.素材, runs(r.機械) && has('ore:' + r.原石));
  for (const p of T.processes) {
    const ok = runs(p.機械) && list(p.材料).every(m => has(bare(m))) && (!p.液体 || fluid(bare(p.液体)));
    for (const o of list(p.出るもの)) get(bare(o), ok);
    if (p.出る液体) get('material:cell_' + bare(p.出る液体), ok && has('material:cell_empty'));
  }
  for (const s of T.shops) get(full(s.品物), s.買値 !== '');
  for (const q of T.quests) for (const m of q.報酬.matchAll(/give:([a-z_]+:[a-z0-9_]+)/g)) get(m[1], true);
  for (const c of T.magic_crops) get('material:' + c.エッセンス, has('factory_key:factory_key') && has('magic_seed:' + c.id) && free('crop:' + c.id));
  for (const r of T.recipes) get(full(r.出るもの), free('recipe:' + r.id) && pairs(r.材料).every(([, m]) => has(bare(m))));
  for (const f of T.forge_recipes) get('weapon:' + f.武器id, has('material:' + f.素材) && (f.触媒 === 'none' || has('material:' + f.触媒)));
  for (const w of T.workshop_recipes) get('equipment:' + w.装備id, has('material:' + w.素材) && has(`material:${w.部位}_pattern`));
  if (has('scanner:scanner')) for (const s of T.scans) {
    if (scanned.has(s.id) || (s.種類 === 'item' && !has('material:' + s.対象))) continue;
    scanned.add(s.id); for (const [el, v] of pairs(s.知識)) know[el] = (know[el] || 0) + +v;
  }
  for (const r of T.researches) get('research:' + r.id, list(r.前提).every(p => has('research:' + p)) && list(r.観測).every(s => scanned.has(s)) && pairs(r.知識).every(([el, v]) => (know[el] || 0) >= +v));
  return have.size + scanned.size > n;
};
while (step());

const want = new Set([...T.items.map(itemKey), ...T.recipes.map(r => full(r.出るもの)), ...T.researches.map(r => 'research:' + r.id), ...T.tools.map(t => (t.種類 === 'pickaxe' ? 'pickaxe:' : 'gather_tool:') + t.id),
  ...T.forge_recipes.map(f => 'weapon:' + f.武器id), ...T.equipment.map(e => 'equipment:' + e.id)]);
const missing = [...want].filter(k => !has(k)), bad = missing.filter(k => !HELD.includes(k)), stale = HELD.filter(k => !missing.includes(k));
const used = new Set([...T.recipes.flatMap(r => pairs(r.材料).map(([, m]) => bare(m))), ...T.processes.flatMap(p => list(p.材料).map(bare)), ...T.forge_recipes.flatMap(f => ['material:' + f.素材, 'material:' + f.触媒]), ...T.workshop_recipes.map(w => 'material:' + w.素材), ...T.special_material_effects.map(e => 'material:' + e.素材), ...T.altars.flatMap(a => pairs(`${a.捧げ物}; ${a.追加の捧げ物}`).map(([m]) => 'material:' + m)), ...T.shops.filter(s => s.売値).map(s => s.品物)]);
const unused = T.items.filter(i => (i.種類 === '素材' || i.種類 === 'エッセンス') && !i.効果 && !used.has(itemKey(i))).map(i => i.名前);
console.log(`届く: ${want.size - missing.length} / ${want.size}、保留: ${HELD.length - stale.length}、知識の上限: ${JSON.stringify(know)}`);
if (unused.length) console.log('使い道がまだ無い素材: ' + unused.join(' '));
if (bad.length) console.log('届かない: ' + bad.join(' '));
if (stale.length) console.log('届くようになったので HELD から消す: ' + stale.join(' '));
process.exit(bad.length || stale.length ? 1 : 0);
