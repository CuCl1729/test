// Spyglass(DHP)の候補を、IMP-Doc の公開範囲で絞る。
// VS Code は拡張機能ごとに別の vscode API を渡す。その Spyglass の分を require の差し替え口から取り出し、候補の登録を包む。
// VS Code の中の仕組みに頼るので、更新で効かなくなることがある。失敗したら何もせず、Spyglass の候補はそのまま出る
'use strict';
const Module = require('module'), path = require('path'), vscode = require('vscode');
const SPYGLASS = 'spgoding.datapack-language-server';

// 候補の登録より前に呼ぶ(activate の最初)。filter(document, position, items) → 残す items
function install(out, filter) {
  const ext = vscode.extensions.getExtension(SPYGLASS);
  if (!ext) return null;
  const state = { ext, wrapped: false };
  try {
    const api = Module._load('vscode', { filename: path.join(ext.extensionPath, 'dist', 'extension.js') }, false);
    if (!api || api === vscode || !api.languages || typeof api.languages.registerCompletionItemProvider !== 'function') throw new Error('Spyglass の API を取り出せない');
    const orig = api.languages.registerCompletionItemProvider;
    api.languages.registerCompletionItemProvider = function (selector, provider, ...rest) {
      if (!state.wrapped) out.appendLine('Spyglass の候補を IMP-Doc の公開範囲で絞る: 有効');
      state.wrapped = true;
      return orig.call(this, selector, wrap(provider, filter), ...rest);
    };
  } catch (e) {
    out.appendLine(`Spyglass の候補は絞れない(${e.message})。@within の外の呼び出しは警告で知らせる`);
    return null;
  }
  return state;
}

function wrap(provider, filter) {
  const w = {
    provideCompletionItems(document, pos, token, ctx) {
      return Promise.resolve(provider.provideCompletionItems(document, pos, token, ctx)).then(r => {
        try {
          const items = Array.isArray(r) ? r : r && r.items;
          if (!items) return r;
          // Spyglass 4.15.3 の関数の候補は label = insertText = "ns:path"(フォルダは "ns:dir/")
          const kept = filter(document, pos, items);
          if (Array.isArray(r)) return kept;
          r.items = kept;
          return r;
        } catch { return r; }
      });
    },
  };
  if (typeof provider.resolveCompletionItem === 'function') w.resolveCompletionItem = (item, token) => provider.resolveCompletionItem(item, token);
  return w;
}

// 少し待っても包めていなければ、Spyglass が先に候補を登録していた
function checkLater(out, state) {
  if (!state) return;
  setTimeout(() => {
    if (!state.wrapped && state.ext.isActive) out.appendLine('Spyglass の候補が先に登録されていて、絞れていない。ウィンドウを再読み込みすると効く(Spyglass の候補を切っているなら関係ない)');
  }, 90000);
}

module.exports = { install, checkLater };
