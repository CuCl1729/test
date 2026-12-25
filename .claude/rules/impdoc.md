---
paths:
  - "tools/impdoc/**"
  - "tools/vscode-impdoc/**"
---

# 関数の見出しの道具

Generated files get theirs from `generate.ps1` (`Format-ImpDoc`, `Get-ImpAccess`).
The installed Spyglass/DHP 4.x does not read IMP-Doc or `#declare` in mcfunction (no hover, no access checks). The
local VS Code extension `tools/vscode-impdoc/` (published to friends as `CuCl26390.impdoc-hover`, MIT; its README is
the user guide) adds that:
- hover with the header comment (description as Markdown, `@…` lines as text)
- Ctrl+click to the function or tag file
- a warning on a call from outside the callee's `@within` / `@private`
- F2 rename of a function: moves the file and rewrites every exact `ns:path` (header, calls, `@within`, tag and
  advancement JSON). It leaves generated files (setting `impdoc.generatedMarker`), quoted bare paths (`call:"…"`,
  `fn:"…"`) and partly built macro calls (`test:a/$(x)`) alone and lists them in the IMP-Doc output channel.
- `#declare` / `#define` names: completion, hover, definition, references, access warnings and rename (always
  previewed). Name positions come from `core.slots` (tag, objective, score_holder, storage, team, bossbar in the
  common commands and selectors); other types are read but have no positions.
- `spyglass-hook.js` drops Spyglass's completions of functions the caller may not call. It takes Spyglass's own
  `vscode` API object through VS Code's require interceptor and wraps its `registerCompletionItemProvider`, so it
  must run first in `activate`; it is not a public API and fails open.

`node tools/vscode-impdoc/test.cjs` checks it against the whole pack (0 violations expected). After a change, run
`node tools/vscode-impdoc/build.cjs` and install the `.vsix` with `code --install-extension`.
