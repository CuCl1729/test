---
paths:
  - "data/test/function/ui/**"
  - "data/test/function/job/ui/**"
  - "data/test/function/magic/table/**"
  - "data/test/function/research/ui/**"
  - "data/test/function/howto/**"
  - "data/test/function/debug/menu/**"
  - "data/test/function/debug/menu.mcfunction"
  - "data/test/function/init/asset/menu/**"
  - "data/test/function/init/asset/icon/**"
  - "resourcepack/**"
  - "tools/icons/**"
  - "tools/dialog-mock/**"
  - "data/test/dialog/**"
---

# Dialog、HUD、リソースパック

- **Player dialogs** (`ui/dialog/`; vanilla Dialogs for screens that don't hold items):
  - The menu is `data/test/dialog/menu.json`, listed in `#minecraft:quick_actions` (the G key by default) and
    `#minecraft:pause_screen_additions`. It is generated from the sheet's メニュー tab (名前 / 説明 / 関数), with
    `asset.menu[n-1] = {fn}` (`init/asset/menu/generated/menu`). Button n sends `/trigger test.ui.dialog set n` (1..999), and
    `ui/dialog/press` → `menu_pick` calls `test:<fn>` as the player. `tick` enables `test.ui.dialog` for everyone every second.
  - **Hover descriptions come from the sheet.** The optional 説明 column of 研究 / 職業 / 職業スキル becomes `desc` in the asset and
    the first line of the button's tooltip (and of the research detail); the メニュー tab's 説明 is the menu button's tooltip.
    Put a new screen's descriptions in the tab that owns the thing, not in function literals.
  - A built dialog starts with `ui/dialog/begin {title}` (fills `storage test: ui_work.dlg`, `pause:false`, and bumps the
    player's `test.ui.dialog.seq`), adds buttons with `ui/dialog/btn {label, cmd}` (fix the label or tooltip on
    `ui_work.dlg.actions[-1]` afterwards), and ends with `return run function test:ui/dialog/show` (`ui_work.dlg.back
    {label, cmd}` turns the close button into one more command).
  - **A button never sends the command itself**, because the client asks for confirmation before any command a non-op
    couldn't run. It sends `/trigger test.ui.dialog set <seq×1000+n>`; `show` copies the commands to the player's oh_my_dat
    `test.ui`, and `press` runs the n-th one as the player only while seq is still that player's `test.ui.dialog.seq`, so a
    button of an older screen does nothing.
  - 作り方 (`howto/ui/`: `list` → `cat` → `page`) shows where each item comes from, how it is made (the crafter's shape too) and what it
    is used for. Its texts are generated from the recipe, 加工, refining, drop, shop and workshop tabs (`asset.howto`), so nothing is
    written by hand there.
  - `ui/dialog/lines` joins a list of text components with line breaks (for a tooltip or a body).
- **Resource pack** (`resourcepack/`, outside `data/`, so the data pack ignores it): font glyphs in the private-use
  area (U+E000…), white pixel art colored by the text's `color`. Write them in SNBT as `""`. The art lives in
  `tools/icons/icons.json` (frames, icons, the invisible spacers U+E0F0… of 1 to 32 dots and U+E0F8… of −1 to −64 dots, and the
  魔法台's per-kind button plates U+E100…; format in `tools/icons/icon-data.js`).
  All plates share one size (`plate {w, h}`, 16×12 now, editable in the tool) and stick out equally above and below
  the text line. `IconData.plate` lays out one element button as body text: the plate, a negative space back to the
  icon's spot, the icon, then the space to the next button. The name goes only in the hover text. The elements are one
  body text, and every row (kinds included) is followed by `IconData.plateSize(...).blank` empty lines, so plates
  never overlap each other. Text lines of neighbouring body parts are 18 dots apart (spacing 10, padding 4), so only a
  plate sticking out more than that overlaps them. `node tools/icons/build.cjs` regenerates the PNG, the fonts, `pack.mcmeta`
  and `init/asset/icon/generated/magic_plates` (`asset.magic.plate.<element> = {frame, icon, w}`, read by
  `magic/table/elements/btn`; rows wrap at 192 dots); `--install`
  copies the pack to `versions/1.20.5/resourcepacks/resources`. Never edit the generated files. `tools/icons/ICON-MAP.md`
  lists every code point and where it is used. Without the pack, the icons show as boxes.
  `node tools/dialog-mock/serve.cjs` opens a local page for drafting the 魔法台 screen (parts placed only where a
  Dialog allows them, saved to `tools/dialog-mock/layouts/magic_table.json`) and for drawing icons and frames
  (saved to `icons.json`, then `build.cjs --install`).
- **Every action-bar message goes through `function test:ui/bar/say {msg:<text>}`.** `tick` → `ui/bar/` rewrites the
  action bar every tick (the HUD, below), so a plain `title … actionbar` is gone the next tick. `say` resolves the text once
  (scores, selectors and storage, through the item modifier `test:ui/bar_resolve` on slot 26 of the 0 -64 0 shulker), keeps it in
  `storage test: bar_msg.p<test.pid>` (it never moves the caller's oh_my_dat) and shows it for 50 ticks
  (`test.ui.bar_hold`) with the HUD. Don't color a message `#E0xxxx`–`#EFxxxx`: the shader would move it.
- **HUD** (`ui/hud/`, `tools/icons/hud.json` → `tools/icons/hud.cjs`). The vanilla hearts, hunger, armor and air are blank
  sprites in the resource pack (mount hearts stay). The HP gauge sits where the hearts were, the MP gauge where the hunger
  was, and the burnout number above MP; players with 血の契約 get no MP and burnout (`hide:"blood"` → `ui/hud/hide/blood`).
  A gauge with `frame` (the HP gauge: `frame:"shield"`) also gets a white frame around it (`hud.json` `frame {thickness,
  color}`, kind `frame`): left edge always, top and bottom as long as frame ÷ max, closed when ≥ max, none at 0
  (`ui/hud/sig_frame`, `render_frame`).
  - `hud.json` declares the gauge colors and the elements `{id, kind: gauge|number, stat, max, color, icon, x, y, hide}`
    (x from the screen center, y from the bottom to the top of the element). `build.cjs` writes the font `test:hud`, its
    images, `assets/minecraft/shaders/core/text.vsh` (the game's `text.vsh`, kept in `tools/icons/vanilla-text.vsh`, plus the
    HUD block) and `init/asset/icon/generated/hud` (`asset.hud`, the parts `asset.hud_t.<id>`, the glyphs `asset.hud_glyph`).
  - Action-bar text moves left or right with the message's width, which a vertex can't know. So every HUD glyph is placed
    absolutely: its color is `#E<kind><x + 128><y>`, and the shader (GUI text only: no fog define, orthographic `ProjMat`, at
    the action bar's height) puts the glyph's corners (from the fraction of `UV0 × 256`: glyphs live in a 256×256 atlas with UVs 0.01 inside their edges; the vertex number is useless because the GUI vertex buffer is shared and a draw need not start at a multiple of 4) at that spot with the kind's size and draws it
    white (colors are in the images). Each glyph comes paired with a space that goes back by its advance, so the HUD adds
    no width and the message stays centered. Numbers are one glyph per character slot (`t.l` / `t.r` / `t.d`).
  - Every tick `ui/hud/` collects each element's values and hide flag (`sig_<kind>`) and rebuilds only the elements whose
    `test.hud.sig.<id>` changed (`render_<kind>`; gauges fill by `status/ratio`), then joins them into `test.hud.line`
    (oh_my_dat). A new element is one line in `hud.json`; a new kind is a `sig_<kind>` / `render_<kind>` pair plus its parts in
    `hud.cjs`. Shader changes can only be checked in the game: F3+T reloads the pack, and a compile error is in
    `latest.log`.
