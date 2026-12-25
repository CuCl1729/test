---
paths:
  - "data/test/function/debug/**"
  - "data/test/function/init/asset/debug/**"
---

# デバッグメニューとログ

- `/function test:debug/menu` opens the debug menu, a vanilla Dialog (`multi_action`, `pause:false`). It is an index of
  pages (`debug/menu/page/<section>`); a page's close button goes back to the index. A page fills
  `storage test: debug_work.dlg` (`title`, `actions`, optional `inputs` / `body` / `columns` / `after_action`) with
  `debug/menu/btn {label, cmd}` / `btn_tip {label, cmd, tip}` (`cmd` without the leading `/`) and ends with
  `return run function test:debug/menu/show`; `back {label, cmd}` replaces the close button (default: the index).
  - **Buttons never send the command itself.** The client asks for confirmation before any click that runs a command a
    non-op couldn't run, even for an op. So a button sends `/trigger test.ui.dialog.debug set <n>`: `show` copies the page's
    commands (`debug_work.cmds`) into the player's oh_my_dat `test.debug_ui`, and `tick` → `debug/menu/press` runs the
    n-th one. Only players tagged `debug_user` (set when they open the menu) are handled.
  - A button that reads a whole-number field uses `debug/menu/btn/in` (`debug_work.ib = {label, fn, args, input, ph}`): its
    template sends `<field>×10000 + n`, and `press` calls `fn` with `args.<input>` = the field. Write `ph:"$(<input>)"`
    on a non-macro line, or the macro consumes it. Text fields can't go through a trigger: 監視's 追加 still runs its
    command (with the confirmation).
  - Chat buttons of debug tools use `debug/menu/link {key, label, cmd}`, which records the command in
    `storage test: debug.links` (the newest 500) and builds `debug_work.link.<key>`, shown with
    `{storage:"test:",nbt:"debug_work.link.<key>",interpret:true}`; it sends `/trigger test.ui.dialog.debug set -<id>`.
  The 乱数 page lists every roll; a roll's button opens its own dialog (`rng_key {key}`). 素材を選んで出す
  (`page/material`) gives any material at a chosen count and stays open. A tool's chat confirmation
  (`debug/menu/done {msg, page}`) links back to its page. Add a new tool to its section's page. The menu covers:
  - sidebar on/off (`test:debug/on`/`off`, `#debug test.debug.enabled`)
  - built-in logs that can be switched on: damage calculation (`#log_damage`) and battle flow
    (`#log_battle`), both on `test.debug.enabled`; the output lives in `debug/trace/`
  - fixing or replaying each random roll
  - showing the full state of yourself or the nearest entity (`debug/inspect/`)
  - watching arbitrary scores in the sidebar (`debug/watch/`)
