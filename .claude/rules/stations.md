---
paths:
  - "data/test/function/station/**"
  - "data/test/function/craft/**"
  - "data/test/function/init/asset/recipe/**"
---

# ステーションとカスタムクラフター

- **Stations** (barrel GUIs with an armor_stand marker) share one driver, `station/`. Each is declared in
  `init/asset/station` as `asset.station.<id> = {name, color, icon, breakable?, modes:[{id, label, icon,
  craft? | main?, enter?}]}`; the per-feature folders only hold what a mode does:
  | station | modes |
  |---|---|
  | `smithy` 工房 | 武器 `craft/weapon/forge/craft` / 防具 `craft/equip/craft` |
  | `enhance` 強化台 | 強化 `craft/weapon/upgrade/craft` / 付与 `craft/equip_magic/craft` |
  | `magic` 魔法台 (breakable) | no barrel screen: a Dialog (see `magic.md`); its one mode only keeps the interaction (`magic/table/{tick,enter}`) |
  | `crafter` カスタムクラフター (breakable) | one mode, `craft/custom/{main,enter}` (see below) |
  | `enchant` エンチャント台 | one mode, `enchant/{craft,enter}` (see `items.md`) |
  | `smith` 鍛冶台 | 改造 `smith/modify` / 合成 `smith/fuse` (see `items.md`) |
  | `disassembler` 分解台 (breakable) | one mode, `aspect/break/craft` (see `field.md`) |
  - Markers are tagged `station` with `data.station = {id, mode, main|craft}`; `tick` has one line for all of
    them → `station/tick`: re-place a missing barrel (or, if `breakable`, return a spawn egg via
    `station/give_egg` and remove itself), decorate (`station/decorate`), enter the mode
    (`station/enter_mode` clears UI items, copies the mode's function, sets the title `name [label]`, puts the
    mode button in slot 20 and, for `craft` modes, the lime button in slot 26, then runs `enter`), then
    run the mode: a `craft` mode is called when the slot-26 button is taken; a `main` mode runs every tick.
    `station/run/craft` tags whoever holds the taken button (cursor, inventory or off hand) `station_user` for the
    call, and a craft pays XP from and messages that player, never `@p`. The taken button is cleared by one `test:tick` line after
    every station has run: clearing it in `station/tick` made a station next to another one miss who pressed.
  - Taking the slot-20 button cycles modes (`station/next_mode`), refused while the barrel holds anything
    but UI items. UI items must carry one of the markers `station_ui` / `button` / `crafter_ui`:
    those are what `enter_mode` clears, what `next_mode` doesn't count, and what `no_barrel` deletes from
    the drops of a broken barrel.
  - **Prefer adding a mode to an existing station over adding a new station.** When a new feature needs a
    barrel GUI, first check whether it fits as a mode of a station with a similar role (e.g. another
    "make an item from materials" screen → a mode of 工房; another "modify the item in slot 9" screen →
    a mode of 強化台). Likewise, if existing stations turn out to overlap in role, merge them into one
    station with modes. Only add a separate station when no existing one fits. The exceptions so far:
    - `crafter`: it needs its own screen (a 3×3 grid of input slots plus a result slot) that doesn't fit any
      existing station's layout.
    - `disassembler` 分解台: agreed as a station of its own (nine input slots, and the result goes to the player, not to a slot).
    - `enchant` エンチャント台 and `smith` 鍛冶台 (改造 / 合成): the user chose to make them their own stations.
  - **Empty slots are filled with light gray glass panes** (`minecraft:light_gray_stained_glass_pane`, `tooltip_display`
    `hide_tooltip`, `station_ui`) by `station/fill_empty`, called at the end of every `station/tick`. Only the
    mode's `keep` slots (`keep:{s<n>:1b,…}` in the registry: the slots players put items into) stay empty;
    `enter_mode` copies them to `data.station.keep` and adds slot 20 (mode button) / 26 (craft button). **Every
    new mode must declare `keep`**, and a mode that redraws must `data remove` a slot before appending to it
    (all current ones do). Markers without `keep` re-enter their mode once.
  - `station/tick` also breaks a hopper (`setblock … destroy`) or hopper minecart directly under the barrel,
    since in the factory (survival) they could pull results, buttons and panes out of it.
  - A new station or mode is a registry line plus its `craft` (or `main`/`enter`) function. Place one with
    `test:debug/spawn_station {id:<id>}` (also listed in the debug menu). `station/migrate` (run from
    `init/`) converts markers placed before stations were merged (old per-station tags).
- **Custom crafter** (`craft/custom/`, station `crafter`): a workbench with fixed-shape recipes from the sheet's
  レシピ tab. **Everything that has no other way to be obtained is made here; to add a way to get something,
  add a recipe.** What the machines make also has a simple recipe here (about a third of the output, ids `<item>_simple`). Town crafters are placed on the map (they re-place their barrel); in the factory one is placed
  from its egg (`station_egg:crafter`, itself a recipe) and breaking it returns the egg.
  - Screen: input slots 3–5 / 12–14 / 21–23, result slot 16, everything else glass panes. Inputs stay in the
    barrel like other stations' input slots.
  - Registry (`init/asset/recipe/generated/recipes`): `asset.recipe.<id> = {id, name, shape_text, mat_text,
    out:{kind,id,count}, pred, locked?, inputs}`, `asset.recipe_ids`, and the index `asset.recipe_index."<key>" =
    {recipe, need:[9]}`. A key is the 9 grid cells joined by `,` (`m:<material id>` for materials incl.
    essences, `o:<ore id>` for unprocessed ores of any rarity, `v:minecraft:<id>` for items without `custom_data`, empty otherwise); the script inserts every
    position the shape can take in the 3×3, so a shifted shape matches and two recipes that coincide when
    shifted (even with different counts) are an error. Mirrored shapes are different recipes.
  - Matching (`eval`): build the key from the grid (anything else with `custom_data` never matches), look it up,
    then every cell's count must be ≥ `need`. Unlocked if the recipe has no `locked` (no research's 解放 lists
    it, so it's available from the start) or the player has `test.unlock.recipe.<id>`. Craftable → a button that looks
    like the result (`out/<kind>`) is placed in slot 16; locked → a 未研究 barrier.
  - `main` every tick: compares slot 16 with what it placed (`data.crafter.show`, read back from the block so the
    comparison uses the saved form) and re-evaluates when the grid changed (`data.crafter.grid`). When the
    shown item leaves slot 16, `check_show` → `station/action/accept` looks for the player who holds it by its one-time
    ticket (cursor, off hand or inventory) and runs `craft/custom/make` as that player: it checks the grid and the
    research again, `deliver` puts the real item into the slot the button is in, and only then are the inputs consumed.
    So a copied or late button makes nothing. Items a player puts into slot 16 are handed back. A broken barrel's
    shown item is killed in `station/gone/no_barrel` (`drop_kill`).
  - Eggs carry `custom_data.test.egg:"machine:<id>"` / `"station:<id>"` (`machine/build_egg`,
    `station/build_egg`) so `pred` can tell them apart. The factory key and scanner are built by
    `item/factory_key/build` / `item/scanner/build`.
  - Debug menu ステーション: crafter placement, [レシピ一覧] (`debug/recipe_list`), [全レシピの材料]
    (`debug/recipe_materials`).
- **Barrel-based GUIs** (the stations' `main` modes such as `craft/custom/`, and the minecart-based battle menus
  under `battle/ui/`) detect clicks with `execute unless data block ~ ~ ~ Items[{Slot:Nb}] ...` — the
  `data` keyword is mandatory; omitting it parses as an unrelated block-predicate form and fails
  silently. Shift-click vs. normal-click is told apart with
  `execute if items entity <player> player.cursor <item_predicate>` (index 499, the "item on cursor"
  slot) rather than inventory-changed advancements, since the latter never fires when the player's
  inventory is full. Every placed UI item carries a `custom_data` marker so it can be blanket-cleared
  from the player's hand/cursor at the end of each click handler.
