// 魔法台の画面の案を作るツール。node tools/dialog-mock/serve.cjs でブラウザに開く(Node だけで動く)。
//   画面の案は layouts/magic_table.json に保存する。アイコンは tools/icons/icons.json に保存し、build.cjs --install を動かす。
//   要素の一覧は tools/icons/magic-elements.cjs で魔法の登録から読む(ゲームと同じ名前・色・アイコン)。
const fs = require('fs');
const path = require('path');
const http = require('http');
const { execFile, exec } = require('child_process');
const IconData = require('../icons/icon-data.js');
const magic = require('../icons/magic-elements.cjs');

const ROOT = path.resolve(__dirname, '../..');
const ICONS = path.join(ROOT, 'tools/icons/icons.json');
const LAYOUT = path.join(__dirname, 'layouts/magic_table.json');
const PORT = Number(process.env.PORT) || 8765;
function send(res, code, type, body) {
  res.writeHead(code, { 'Content-Type': type, 'Cache-Control': 'no-store' });
  res.end(body);
}
function readBody(req) {
  return new Promise((ok, ng) => {
    let s = '';
    req.setEncoding('utf8');
    req.on('data', (c) => { s += c; });
    req.on('end', () => { try { ok(JSON.parse(s)); } catch (e) { ng(e); } });
  });
}

const server = http.createServer(async (req, res) => {
  try {
    if (req.method === 'GET' && req.url === '/') return send(res, 200, 'text/html; charset=utf-8', fs.readFileSync(path.join(__dirname, 'index.html')));
    if (req.method === 'GET' && req.url === '/icon-data.js') return send(res, 200, 'text/javascript; charset=utf-8', fs.readFileSync(path.join(ROOT, 'tools/icons/icon-data.js')));
    if (req.method === 'GET' && req.url === '/api/data') {
      const layout = fs.existsSync(LAYOUT) ? JSON.parse(fs.readFileSync(LAYOUT, 'utf8')) : null;
      return send(res, 200, 'application/json', JSON.stringify({ icons: JSON.parse(fs.readFileSync(ICONS, 'utf8')), ...magic(), layout }));
    }
    if (req.method === 'POST' && req.url === '/api/layout') {
      const layout = await readBody(req);
      fs.mkdirSync(path.dirname(LAYOUT), { recursive: true });
      fs.writeFileSync(LAYOUT, JSON.stringify(layout, null, 2) + '\n');
      return send(res, 200, 'application/json', JSON.stringify({ ok: true, out: `保存しました: ${path.relative(ROOT, LAYOUT)}` }));
    }
    if (req.method === 'POST' && req.url === '/api/icons') {
      const data = await readBody(req);
      const errors = IconData.check(data);
      if (errors.length) return send(res, 200, 'application/json', JSON.stringify({ ok: false, out: errors.join('\n') }));
      fs.writeFileSync(ICONS, IconData.format(data));
      execFile(process.execPath, [path.join(ROOT, 'tools/icons/build.cjs'), '--install'], { cwd: ROOT }, (err, out, errOut) => {
        send(res, 200, 'application/json', JSON.stringify({ ok: !err, out: (out + errOut).trim() }));
      });
      return undefined;
    }
    return send(res, 404, 'text/plain', 'not found');
  } catch (e) {
    return send(res, 500, 'text/plain; charset=utf-8', String(e.stack || e));
  }
});

// 手元のこの PC からだけ開ける
server.listen(PORT, '127.0.0.1', () => {
  const url = `http://localhost:${PORT}/`;
  console.log(`開きました: ${url}  (終わるときは Ctrl+C)`);
  if (process.platform === 'win32' && !process.argv.includes('--no-open')) exec(`start "" "${url}"`);
});
