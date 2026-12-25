// Runs the headless suites (cases/*.txt) against a pack on a real server jar, without a client.
// node tools/test/run.cjs --out <dir> [--pack <dir>] [--jobs 2] [--batch 28] [suite...]
//   <dir>/asserts/<suite>.txt  ASSERT / COUNT lines of the suite
//   <dir>/loads/<suite>.txt    commands run and their time
//   <dir>/calls/<suite>.txt    functions called and how often
//   <dir>/dumps/<suite>.txt    scores, storages, entities and messages at its end
// Compare two result folders with compare.cjs. MC_VER picks the installed game version (default 26.4.1).
const fs = require('node:fs'), path = require('node:path'), cp = require('node:child_process'), os = require('node:os');
const here = __dirname, repo = path.resolve(here, '../..'), args = process.argv.slice(2);
const opt = (name, def) => { const i = args.indexOf('--' + name); return i < 0 ? def : args.splice(i, 2)[1]; };
const pack = path.resolve(opt('pack', repo)), jobs = +opt('jobs', 2), size = +opt('batch', 28), cases = path.resolve(opt('cases', path.join(here, 'cases')));
const out = path.resolve(opt('out', path.join(os.tmpdir(), 'test-pack', 'out')));
const all = fs.readdirSync(cases).filter(f => f.endsWith('.txt')).map(f => f.slice(0, -4)).sort();
const suites = args.length ? args : all;
for (const s of suites) if (!all.includes(s)) throw Error('no suite ' + s);

const version = process.env.MC_VER || '26.4.1', mc = path.join(process.env.APPDATA, '.minecraft');
const meta = JSON.parse(fs.readFileSync(path.join(mc, 'versions', version, version + '.json'), 'utf8'));
const jar = path.join(mc, 'versions', version, version + '.jar');
const libs = meta.libraries.map(x => x.downloads?.artifact?.path).filter(Boolean).map(x => path.join(mc, 'libraries', x)).filter(fs.existsSync);
const bin = (() => {
  if (process.env.MC_JAVA) return process.env.MC_JAVA;
  const packages = path.join(process.env.LOCALAPPDATA, 'Packages'), name = meta.javaVersion.component;
  const roots = [path.join(mc, 'runtime'), ...fs.readdirSync(packages).filter(d => d.startsWith('Microsoft.4297127D64EC6')).map(d => path.join(packages, d, 'LocalCache/Local/runtime'))];
  const found = roots.map(r => path.join(r, name, 'windows-x64', name, 'bin')).find(d => fs.existsSync(path.join(d, 'javac.exe')));
  if (!found) throw Error('no JDK ' + name + ' (set MC_JAVA to its bin folder)');
  return found;
})();
fs.rmSync(out, { recursive: true, force: true });
const work = fs.mkdtempSync(path.join(os.tmpdir(), 'test-pack-'));
const classes = path.join(work, 'classes'), classPath = [jar, ...libs, classes].join(';');
const javac = cp.spawnSync(path.join(bin, 'javac.exe'), ['-nowarn', '-d', classes, '-classpath', classPath, path.join(here, 'LifecycleCheck.java')], { encoding: 'utf8', windowsHide: true });
if (javac.status !== 0) throw Error(javac.stderr);

// The pack with its tick tag emptied (cases call what they test), a test entry point and the pack's dimensions
const dst = path.join(work, 'packs', 'test'), json = (f, v) => { fs.mkdirSync(path.dirname(f), { recursive: true }); fs.writeFileSync(f, JSON.stringify(v)); };
fs.cpSync(path.join(pack, 'data'), path.join(dst, 'data'), { recursive: true });
fs.copyFileSync(path.join(pack, 'pack.mcmeta'), path.join(dst, 'pack.mcmeta'));
fs.cpSync(path.join(here, 'probe-data'), path.join(dst, 'data/probe'), { recursive: true });
json(path.join(dst, 'data/probe/test_instance/regression.json'), { type: 'minecraft:function', environment: 'minecraft:default', function: 'probe:regression', max_ticks: 100000, required: true, setup_ticks: 1, structure: 'minecraft:empty' });
json(path.join(dst, 'data/minecraft/tags/function/tick.json'), { replace: true, values: [] });
const presetFile = 'data/minecraft/worldgen/world_preset/flat_all_dimensions.json';
const preset = JSON.parse(cp.execFileSync('C:/Windows/System32/tar.exe', ['-xOf', jar, presetFile], { encoding: 'utf8', windowsHide: true }));
for (const f of fs.readdirSync(path.join(dst, 'data/test/dimension'))) preset.dimensions['test:' + f.slice(0, -5)] = JSON.parse(fs.readFileSync(path.join(dst, 'data/test/dimension', f), 'utf8'));
json(path.join(dst, presetFile), preset);

for (const d of ['asserts', 'dumps', 'loads', 'calls', 'logs']) fs.mkdirSync(path.join(out, d), { recursive: true });
const batches = [];
for (let i = 0; i < suites.length; i += size) batches.push(suites.slice(i, i + size));
let failed = 0;
const run = (batch, n) => new Promise(done => {
  const dir = path.join(work, 'b' + n), started = Date.now();
  fs.mkdirSync(dir);
  fs.writeFileSync(path.join(dir, 'cases.txt'), batch.map(s => `SUITE ${s}\n${fs.readFileSync(path.join(cases, s + '.txt'), 'utf8')}\nDUMP ${s}\nWAIT 1\n`).join(''));
  const log = path.join(out, 'logs', 'b' + n + '.log'), fd = fs.openSync(log, 'w');
  const child = cp.spawn(path.join(bin, 'java.exe'), ['-Xmx1100m', '-Djava.awt.headless=true', '-Ddumps=' + path.join(out, 'dumps'), '-cp', classPath, 'LifecycleCheck', '--packs', path.join(work, 'packs'), '--universe', 'u', '--tests', 'probe:regression', '--report', 'r.xml'], { cwd: dir, stdio: ['ignore', fd, fd], windowsHide: true });
  child.on('exit', () => {
    fs.closeSync(fd);
    let suite = null; const kept = {};
    for (const line of fs.readFileSync(log, 'utf8').split(/\r?\n/)) {
      const m = line.match(/(SUITE|ASSERT|COUNT_PROBE|TIME_PROBE|LOAD) (.*)$/);
      if (!m) continue;
      if (m[1] === 'LOAD') { fs.writeFileSync(path.join(out, 'loads', suite + '.txt'), m[2] + '\n'); continue; }
      if (m[1] === 'SUITE') kept[suite = m[2]] = []; else if (suite) kept[suite].push(m[1] + ' ' + m[2]);
    }
    for (const s of batch) {
      const lines = kept[s] || ['NOT RUN'], bad = lines.filter(l => /^ASSERT FAIL|NOT RUN/.test(l)).length;
      if (!fs.existsSync(path.join(out, 'dumps', s + '.txt'))) lines.push('NO DUMP');
      if (bad) failed++;
      fs.writeFileSync(path.join(out, 'asserts', s + '.txt'), lines.join('\n') + '\n');
    }
    const text = fs.readFileSync(log, 'utf8'), load = text.match(/Failed to load function.*|Registry loading errors.*|Command execution stopped due to limit.*/g);
    if (load) console.log(`b${n} ${[...new Set(load)].slice(0, 5).join(' | ')}`);
    console.log(`b${n} ${((Date.now() - started) / 1000).toFixed(0)}s ${batch.join(' ')}`);
    fs.rmSync(dir, { recursive: true, force: true, maxRetries: 5, retryDelay: 200 });
    done();
  });
});
(async () => {
  let next = 0;
  await Promise.all(Array.from({ length: Math.min(jobs, batches.length) }, async () => { while (next < batches.length) { const n = next++; await run(batches[n], n); } }));
  fs.rmSync(work, { recursive: true, force: true, maxRetries: 5, retryDelay: 200 });
  console.log(`${suites.length} suites, ${failed} with failing asserts -> ${out}`);
})();
