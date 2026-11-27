// IMP-Doc のホバー・定義へ移動・候補・参照・@within の違反の波線・名前の変更(mcfunction)
'use strict';
const vscode = require('vscode');
const fs = require('fs'), path = require('path');
const core = require('./core');
const spyglass = require('./spyglass-hook');

const files = new Map();        // "ns:path" / "#ns:path" → Uri
const docs = new Map();         // Uri.toString() → parseDoc の結果
const decls = new Map();        // "<type> <name>" → [宣言]
const declsByPath = new Map();  // fsPath → [宣言]
const key = (type, name) => `${type} ${name}`;

function docOf(uri) {
  const k = uri.toString();
  if (!docs.has(k)) { try { docs.set(k, core.parseDoc(fs.readFileSync(uri.fsPath, 'utf8'))); } catch { docs.set(k, { lines: [], access: { kind: 'none', within: [] } }); } }
  return docs.get(k);
}

// そのファイルの #declare を読み直す(消えたファイルなら外すだけ)
function setDecls(uri) {
  const p = uri.fsPath;
  for (const d of declsByPath.get(p) || []) {
    const rest = decls.get(key(d.type, d.name)).filter(x => x !== d);
    rest.length ? decls.set(key(d.type, d.name), rest) : decls.delete(key(d.type, d.name));
  }
  declsByPath.delete(p);
  let text;
  try { text = fs.readFileSync(p, 'utf8'); } catch { return; }
  if (!/#(declare|define)\s/.test(text)) return;
  const fnId = core.fnIdFromPath(p);
  const list = core.parseDecls(text).map(d => ({ ...d, path: p, uri, fnId }));
  declsByPath.set(p, list);
  for (const d of list) decls.set(key(d.type, d.name), [...(decls.get(key(d.type, d.name)) || []), d]);
}

function add(uri) {
  const id = core.fnIdFromPath(uri.fsPath) || core.tagIdFromPath(uri.fsPath);
  if (id) files.set(id, uri);
  docs.delete(uri.toString());
  if (uri.fsPath.endsWith('.mcfunction')) setDecls(uri);
}
function del(uri) {
  const id = core.fnIdFromPath(uri.fsPath) || core.tagIdFromPath(uri.fsPath);
  if (id) files.delete(id);
  docs.delete(uri.toString());
  setDecls(uri);
}

async function indexAll() {
  for (const u of await vscode.workspace.findFiles('**/data/*/function/**/*.mcfunction')) add(u);
  for (const u of await vscode.workspace.findFiles('**/data/*/tags/function/**/*.json')) add(u);
}

// 呼び出し元から見える宣言
const visible = (document, type, name) => (decls.get(key(type, name)) || []).filter(d => core.declAllowed(d, core.fnIdFromPath(document.uri.fsPath) || '', document.uri.fsPath));

function appendDoc(md, lines, empty) {
  const { desc, notes } = core.docMarkdown(lines);
  if (desc) md.appendMarkdown(desc + '\n\n');
  if (notes) md.appendCodeblock(notes, 'text');
  if (!desc && !notes && empty) md.appendMarkdown(empty);
}

function fnHover(id, uri) {
  const md = new vscode.MarkdownString();
  md.appendMarkdown(`**${id}**\n\n`);
  if (id.startsWith('#')) {
    let vals = [];
    try { vals = (JSON.parse(fs.readFileSync(uri.fsPath, 'utf8')).values || []).map(v => typeof v === 'string' ? v : v.id); } catch { }
    md.appendCodeblock(vals.join('\n') || '(空)', 'text');
    return md;
  }
  appendDoc(md, docOf(uri).lines, '(説明なし)');
  return md;
}

function declHover(list) {
  const md = new vscode.MarkdownString();
  const root = vscode.workspace.workspaceFolders?.[0]?.uri.fsPath || '';
  for (const d of list) {
    md.appendMarkdown(`**${d.type}** \`${d.name}\`  (${path.relative(root, d.path).replace(/\\/g, '/')}:${d.line + 1})\n\n`);
    appendDoc(md, d.doc.lines, '(説明なし)\n\n');
  }
  return md;
}

// 行の位置にある、宣言された名前
function declAt(document, pos) {
  const s = core.slotAt(document.lineAt(pos.line).text, pos.character);
  const list = s && s.name && decls.get(key(s.type, s.name));
  return list ? { s, list } : null;
}

function validate(diag, document) {
  if (document.languageId !== 'mcfunction') return;
  const caller = core.fnIdFromPath(document.uri.fsPath);
  if (!caller) return;
  const out = [];
  const warn = (i, s, e, msg) => { const g = new vscode.Diagnostic(new vscode.Range(i, s, i, e), msg, vscode.DiagnosticSeverity.Warning); g.source = 'IMP-Doc'; out.push(g); };
  for (let i = 0; i < document.lineCount; i++) {
    const text = document.lineAt(i).text;
    for (const r of core.findRefs(text)) {
      if (r.id.startsWith('#')) continue;
      const uri = files.get(r.id);
      if (uri && !core.allowed(docOf(uri).access, 'function', caller, r.id)) warn(i, r.start, r.end, `${r.id} は @within の外(${caller})から呼ばれている`);
    }
    if (!decls.size) continue;
    for (const s of core.slots(text)) {
      if (s.name && decls.has(key(s.type, s.name)) && !visible(document, s.type, s.name).length) warn(i, s.start, s.end, `${s.type} ${s.name} は @within の外(${caller})から使われている`);
    }
  }
  diag.set(document.uri, out);
}

// 開いていて保存前のファイルは、エディタの中身を使う
function textOf(uri) {
  const open = vscode.workspace.textDocuments.find(d => d.uri.fsPath === uri.fsPath);
  return open ? open.getText() : fs.readFileSync(uri.fsPath, 'utf8');
}
async function allFunctions() {
  return (await vscode.workspace.findFiles('**/data/**/*.mcfunction')).map(u => ({ path: u.fsPath, uri: u, text: textOf(u) }));
}

function showLeftovers(out, title, leftovers) {
  if (!leftovers.length) return;
  out.appendLine(`書き換えていない所 ${leftovers.length} 件(手で確かめる):`);
  const root = vscode.workspace.workspaceFolders?.[0]?.uri.fsPath || '';
  for (const l of leftovers) out.appendLine(`  ${path.relative(root, l.path)}:${l.line + 1}  [${l.reason}]  ${l.text}`);
  out.show(true);
  vscode.window.showWarningMessage(`${title}の名前を変えました。書き換えていない所が ${leftovers.length} 件あります(出力の「IMP-Doc」)`);
}

// 名前の変更(F2)
// 関数: ファイルを移し、見出し・呼び出し・@within・タグや進捗の JSON の名前を書き換える。
//   自動生成のファイル、文字列で渡す名前、マクロで組み立てる呼び出しは書き換えず、出力の「IMP-Doc」に一覧を出す
// 宣言: #declare の行と、名前が来る場所を書き換える。必ずプレビューを出してから適用する
function renameProvider(out) {
  const target = (document, pos) => {
    const hit = core.idAt(document.lineAt(pos.line).text, pos.character);
    if (hit && !hit.id.startsWith('#') && files.has(hit.id)) return { fn: hit };
    const d = declAt(document, pos);
    if (d) return { decl: d };
    throw new Error('関数の名前か、#declare した名前の上で使ってください');
  };
  const renameFn = async (oldId, newName) => {
    const newId = core.normalizeNewId(oldId, newName);
    if (!newId) throw new Error('名前は ns:path の形にしてください(小文字・数字・_ . - /)');
    if (newId === oldId) return new vscode.WorkspaceEdit();
    if (files.has(newId)) throw new Error(`${newId} はもうあります`);
    const jsons = (await vscode.workspace.findFiles('**/data/**/*.json')).map(u => ({ path: u.fsPath, uri: u, text: textOf(u) }));
    const list = [...await allFunctions(), ...jsons];
    const plan = core.renamePlan(list, oldId, newId, { generatedMarker: vscode.workspace.getConfiguration('impdoc').get('generatedMarker') });
    const byPath = new Map(list.map(f => [f.path, f.uri]));
    const edit = new vscode.WorkspaceEdit();
    for (const e of plan.edits) edit.replace(byPath.get(e.path), new vscode.Range(e.line, e.start, e.line, e.end), newId);
    const oldUri = files.get(oldId);
    edit.renameFile(oldUri, vscode.Uri.file(core.fnPathFor(oldUri.fsPath, oldId, newId)), { overwrite: false });
    out.clear();
    out.appendLine(`${oldId} → ${newId}: ${plan.edits.length} か所を書き換え`);
    showLeftovers(out, `${oldId} `, plan.leftovers);
    return edit;
  };
  const renameDecl = async ({ s }, newName) => {
    const name = newName.trim();
    if (!name || name.includes('$(') || !core.NAME[s.type].test(name)) throw new Error(`${s.type} の名前に使えない文字があります`);
    if (name === s.name) return new vscode.WorkspaceEdit();
    if (decls.has(key(s.type, name))) throw new Error(`${s.type} ${name} はもう宣言されています`);
    const list = await allFunctions();
    const plan = core.declRenamePlan(list, s.type, s.name);
    const byPath = new Map(list.map(f => [f.path, f.uri]));
    const edit = new vscode.WorkspaceEdit();
    const meta = { needsConfirmation: true, label: `${s.type} ${s.name} → ${name}` };
    for (const e of plan.edits) edit.replace(byPath.get(e.path), new vscode.Range(e.line, e.start, e.line, e.end), name, meta);
    out.clear();
    out.appendLine(`${s.type} ${s.name} → ${name}: ${plan.edits.length} か所を書き換え`);
    showLeftovers(out, `${s.type} ${s.name} `, plan.leftovers);
    return edit;
  };
  return {
    prepareRename(document, pos) {
      const t = target(document, pos);
      if (t.fn) return { range: new vscode.Range(pos.line, t.fn.start, pos.line, t.fn.end), placeholder: t.fn.id };
      return { range: new vscode.Range(pos.line, t.decl.s.start, pos.line, t.decl.s.end), placeholder: t.decl.s.name };
    },
    provideRenameEdits(document, pos, newName) {
      const t = target(document, pos);
      return t.fn ? renameFn(t.fn.id, newName) : renameDecl(t.decl, newName);
    },
  };
}

const KIND = { tag: 'Constant', objective: 'Field', score_holder: 'Variable', storage: 'Module', team: 'EnumMember', bossbar: 'Event' };

// 宣言した名前の候補(名前が来る場所だけ、見える物だけ)
const completionProvider = {
  provideCompletionItems(document, pos) {
    const prefix = document.lineAt(pos.line).text.slice(0, pos.character);
    const s = core.slots(prefix).find(x => x.end === prefix.length);
    if (!s) return;
    const items = [];
    for (const list of decls.values()) {
      if (list[0].type !== s.type) continue;
      const vis = visible(document, s.type, list[0].name);
      if (!vis.length) continue;
      const it = new vscode.CompletionItem(list[0].name, vscode.CompletionItemKind[KIND[s.type]]);
      it.range = new vscode.Range(pos.line, s.start, pos.line, s.end);
      it.detail = `#declare ${s.type}`;
      const { desc } = core.docMarkdown(vis[0].doc.lines);
      if (desc) it.documentation = new vscode.MarkdownString(desc);
      it.sortText = '0' + list[0].name;
      items.push(it);
    }
    return items;
  },
};

// Spyglass の候補から、呼んではいけない関数と、こちらが出す宣言の名前を外す
function spyglassFilter(document, pos, items) {
  const caller = document.languageId === 'mcfunction' && core.fnIdFromPath(document.uri.fsPath);
  if (!caller) return items;
  const prefix = document.lineAt(pos.line).text.slice(0, pos.character);
  const s = core.slots(prefix).find(x => x.end === prefix.length);
  return items.filter(it => {
    const label = typeof it.label === 'string' ? it.label : it.label && it.label.label;
    if (!label) return true;
    const uri = !label.startsWith('#') && files.get(label);
    if (uri && !core.allowed(docOf(uri).access, 'function', caller, label)) return false;
    return !(s && decls.has(key(s.type, label)));
  });
}

async function activate(context) {
  const out = vscode.window.createOutputChannel('IMP-Doc');
  const hook = spyglass.install(out, spyglassFilter);  // Spyglass が候補を登録する前に包むので、最初に呼ぶ
  spyglass.checkLater(out, hook);
  await indexAll();
  context.subscriptions.push(out, vscode.languages.registerRenameProvider({ language: 'mcfunction' }, renameProvider(out)));
  const diag = vscode.languages.createDiagnosticCollection('impdoc');
  const sel = { language: 'mcfunction' };
  const revalidateOpen = () => vscode.workspace.textDocuments.forEach(d => validate(diag, d));

  context.subscriptions.push(
    diag,
    vscode.languages.registerHoverProvider(sel, {
      provideHover(document, pos) {
        const line = document.lineAt(pos.line).text;
        const hit = core.idAt(line, pos.character);
        if (hit && files.has(hit.id)) return new vscode.Hover(fnHover(hit.id, files.get(hit.id)), new vscode.Range(pos.line, hit.start, pos.line, hit.end));
        const d = declAt(document, pos);
        if (d) return new vscode.Hover(declHover(d.list), new vscode.Range(pos.line, d.s.start, pos.line, d.s.end));
      },
    }),
    vscode.languages.registerDefinitionProvider(sel, {
      provideDefinition(document, pos) {
        const hit = core.idAt(document.lineAt(pos.line).text, pos.character);
        if (hit && files.has(hit.id)) return new vscode.Location(files.get(hit.id), new vscode.Position(0, 0));
        const d = declAt(document, pos);
        if (d) return d.list.map(x => new vscode.Location(x.uri, new vscode.Position(x.line, x.start)));
      },
    }),
    vscode.languages.registerReferenceProvider(sel, {
      async provideReferences(document, pos) {
        const d = declAt(document, pos);
        if (!d) return;
        const list = await allFunctions();
        const byPath = new Map(list.map(f => [f.path, f.uri]));
        return core.declRenamePlan(list, d.s.type, d.s.name).edits.map(e => new vscode.Location(byPath.get(e.path), new vscode.Range(e.line, e.start, e.line, e.end)));
      },
    }),
    vscode.languages.registerCompletionItemProvider(sel, completionProvider, ' ', '=', ',', '{'),
    vscode.workspace.onDidOpenTextDocument(d => validate(diag, d)),
    vscode.workspace.onDidChangeTextDocument(e => validate(diag, e.document)),
    vscode.workspace.onDidSaveTextDocument(d => { docs.delete(d.uri.toString()); if (d.languageId === 'mcfunction') setDecls(d.uri); revalidateOpen(); }),
    vscode.workspace.onDidCloseTextDocument(d => diag.delete(d.uri)),
  );
  for (const glob of ['**/data/*/function/**/*.mcfunction', '**/data/*/tags/function/**/*.json']) {
    const w = vscode.workspace.createFileSystemWatcher(glob);
    w.onDidCreate(u => { add(u); revalidateOpen(); });
    w.onDidChange(u => { add(u); revalidateOpen(); });
    w.onDidDelete(u => { del(u); revalidateOpen(); });
    context.subscriptions.push(w);
  }
  revalidateOpen();
}

function deactivate() { }

module.exports = { activate, deactivate };
