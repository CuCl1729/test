---
paths:
  - "tools/datasheet/**"
  - "data/**/generated/**"
  - "data/test/function/item/material/**"
---

# スプレッドシートからの生成

- **Game data is generated from a Google Sheet** by `tools/datasheet/generate.ps1`
  (PowerShell 5.1; run `generate.cmd`, or `generate.cmd -Offline` to use `tools/datasheet/data/*.csv`).
  **Balance numbers belong in the sheet, not in function literals** — when adding a feature with tunable
  values, add them to a tab (or `params`) and read them via macro args/storage.
  - Tabs are configured across spreadsheet files (`config.json` `sheets.<file> = {sheet_id, tabs:{<key>: gid}}`; the old
    single-file `sheet_id`/`tabs` still works as a fallback):
    - common: stats, items, tools, drops, constants, player base stats, recipes
    - equip: weapons, forge recipes, armor/accessories, series, 4-piece effects, workshop recipes, special fusions
    - battle: enemies, enemy moves, enemy gimmicks, enemy level growth, altars, jobs, job skills, magic elements, magic values, element combinations, action recipes,
      special material effects, buff values
    - industry: mines, veins, refining main / by-products, pre-processing by-products, fuels, machine casings, machine recipes (加工)
    - field: gathering kinds, fishing spots, magic crops, aspects (相), breakdowns (分解), scans, researches, NPCs, dialogues, quests,
      quest stages, shops

    A tab without a gid is not downloaded; its local CSV is used. Downloaded CSVs are written to `data/` only
    when validation passes, so a stale sheet never overwrites newer local CSVs.
  - **Merged tabs** (`$Merged` in the script):
    - アイテム `items`: 種類 素材/触媒/特殊/型紙/エッセンス/セル → materials, 原石 → ores, ルーン → runes, 消耗品 → consumables
    - 道具 `tools`: 種類 `pickaxe` → pickaxes, any other kind → gathering tools of that kind
    - ドロップ `drops`: 種類 敵 / 採取 / 釣り / 作物 → enemy drops / gathering drops / fishing pools / crop drops; the
      column 元 is the owner

    Right after reading, each row is rebuilt as a row of the old per-kind tab (`$data.materials` …), so the rest
    of the script is unchanged. A column the kind doesn't use must be empty, and `id` is unique across アイテム
    and across 道具. A new kind in a merged tab is one entry in `$Merged`.
  - **Units**: status values (enemy HP/atk/def/…, job growth, buff params, player base stats) are written in
    display units (as in item lore) and the script multiplies by 100; resist %, exp, chance %, counts are
    as written; magic `params` are raw (internal) values.
  - Generated files start with a `# 自動生成: tools/datasheet/generate.ps1…` header. **Never edit them by
    hand**; the next run overwrites them. Change the sheet/CSV and regenerate instead.
  - Generated files: `init/asset/generated/{weapons,stats,config}`, `init/asset/equip/generated/{items,sets}`,
    `craft/weapon/forge/recipe/<material>`, `craft/equip/recipe/<material>`,
    `init/asset/{rune,consumable,material,enemy,job,magic,buff,status,ore,mine,pickaxe,refine,machine,gather,fish,crop,research,recipe,npc,quest,shop,enchant,menu}/generated/*`, and `data/test/dialog/menu.json` (rewritten whole every run).
    Stale generated `.mcfunction` files in those folders are deleted. The only generated loot tables are the
    veins' ore blocks (a fixed single token, no rolls), the machine casings' blocks (the casing item inside
    the factory, vanilla elsewhere), `data/minecraft/loot_table/blocks/<block>.json`, the four vanilla crops' blocks (see `factory.md`), and **vanilla fishing,
    `data/minecraft/loot_table/gameplay/fishing.json`** (see `field.md`). JSON can't carry the
    header, so **stale ones are not deleted: remove them by hand** when a vein or casing is removed or its block
    changes (the script lists the ones it wrote). Never touch the hand-written `red_shulker_box.json` or the
    machines' hand-written ones (dropper, dispenser, cores; see `factory.md`); the script refuses a vein ore or
    casing block that is one of the machine blocks. The block tags `data/test/tags/block/mine_ores.json` (`#test:mine_ores`, every
    vein's ore block) and `machine_casings.json` (`#test:machine_casings`) are also generated, but rewritten
    whole on every run, so they never go stale.
  - Registries that keep their structure hand-written and only get numbers merged in from the sheet:
    `init/asset/buff/buffs` (+ `init/asset/buff/generated/values`). `init/asset/magic/types` holds only the 魔法台's kinds. Constants are `asset.config.{turn_time,turn_warn,enemy_delay,accessory_limit,machine_fuel_max,machine_tank_max,factory_*,enemy_drop_per_level,equip_rare*,flee_grace,shield_cap,aura_radius,aura_cap}`.
    Player base stats are set by `init/asset/status/generated/base` (from `vanilla` on first join, and for
    everyone online on every `/reload`).
  - The script validates everything before writing anything:
    - magic elements: a function file per element (or a バフ), `projectile/on/<event>/<id>` for each 弾の処理, known 色 /
      系統 / 前の段
    - stat types against the ステータス tab rows that have a `成長` (also rune stats)
    - effect `kind`s against the files in `equip/effect/` (4-piece), `consumable/effect/` (consumables,
      which also need `consumable/lore/<kind>`), `job/skill/handler/` (job skills, except the passive `stat_bonus`, whose params must be job-growth stats
      with values > 0), gimmick ids against
      `battle/enemy_ai/gimmick/` and the 敵の技 tab, and required `params` against that file's `$(…)` names (magic: the
      per-id file; buffs: all `buff/on/*/<id>`)
    - cross-references (series, recipe materials by role, drops, enemy buffs/equip drops, job prerequisites)
    - enemy `攻撃属性` (物理/火/水/木/金/土), gimmick `params` against the gimmick file's `$(…)` (and `buff`,
      `element`, `target` values); consumable `revive` `percent` 1–100
    - mines: interval ≥ 0, area 6 / entrance 3 integers; veins: ore block unique per vein (and not
      `red_shulker_box`), ore exists, rank ≥ 1, weights (rarity 1–5, weight ≥ 0, total ≥ 1), structure
      `ns:path`; a pickaxe that can mine nothing is an error, while a vein no pickaxe can mine is only a
      warning (`Add-Warn`: printed in yellow, generation continues)
    - every magic element, buff, base stat and constant has a row; job `exp_coefficient` ≥ 1 (0 would
      level up forever); gimmick `hp_below` defaults to 100 (a missing value would read as 0)
    - consumables: `every` ≥ 1; `heal_hp`/`heal_mp` take `percent`/`flat` as non-negative integers (a
      missing one is filled with 0), at least one of them ≥ 1

    - `node tools/test/reach.cjs` (separate): a new player can get every item, recipe result and research; what has no source yet is in its `HELD`

    So adding a stat type, an effect kind or a skill kind needs no script change. Columns are documented in
    `tools/datasheet/README.md`; `tools/` is outside `data/`, so the game ignores it.
  - **Items that vanilla mechanics must not use (materials, ores, staged ores, ore tokens) all share one base
    item and get their look from `minecraft:item_model`.** Vanilla crafting, smelting, fuel, composting,
    brewing and dispensers look only at the item id, never at `custom_data`, so a material on `copper_ingot` or
    `bone` would craft into nuggets or bone meal. The base is the script's `$CommonBaseItem`
    (`minecraft:recovery_compass`, checked against the 26.3 and 26.4 jars: no recipe uses it, its only tag `compasses`
    is used by no data, and it isn't fuel/compostable/brewable/usable/placeable and stacks to 64). The アイテム
    tab's 見た目 column only chooses the look.
  - Materials (`asset.material.<id> = {item, model, name, role, data}`, roles material/catalyst/special/pattern/essence/cell)
    are built by `test:item/material/build {id}` and handed out by `test:item/material/give {id,count}`
    (straight into the inventory, not through `test:loot/give`, whose `tooltip_display` would stop them
    stacking). Enemy drops and the debug menu both use it, so dropped and given materials stack.
    Special materials' effects are code (`craft/weapon/forge/craft`,
    `asset/weapon/`). Essences (`エッセンス`, from magic crops) carry `data.essence:{kind}` instead of
    `test.material.kind`, so the forge and workshop reject them; they are reserved for a future crafter.
  - Weapons are declared at `asset.<id>` and built by `test:asset/weapon/sword/apply {material:<id>}`
    (used for wands too).
