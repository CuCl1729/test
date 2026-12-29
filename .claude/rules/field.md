---
paths:
  - "data/test/function/gather/**"
  - "data/test/function/fish/**"
  - "data/test/function/aspect/**"
  - "data/test/function/research/**"
  - "data/test/function/init/asset/gather/**"
  - "data/test/function/init/asset/fish/**"
  - "data/test/function/init/asset/research/**"
---

# 採取、釣り、相、研究

- **Gathering points** (採取ポイント; `gather/`), in both `test:action` and `test:turn` at the same coordinates.
  - Registries (sheet tab 採取物, plus the 採取 rows of ドロップ and the non-pickaxe rows of 道具 → `init/asset/gather/generated/gather`):
    `asset.gather.<id> = {name, block, after, tool, respawn, drops:[{material, rank, chance, chance_rank, min,
    max}]}` (`after` is `minecraft:air` when the sheet leaves it empty), `asset.gather_tool.<id> = {item, model,
    name, kind, rank}`, plus the `*_ids` lists.
  - **Where the points are is world data, not sheet data.** It lives in `storage test: gather_world`, which init
    never wipes:
    - `point.<id> = {type, x, y, z}`
    - `ids: [{id}]`
    - `migrated` (`gather/migrate` moved the 3 points of the old 採取ポイント tab once, with their ids)

    A map maker places a point with a spawn egg per kind (`gather/egg/give {type}`, `custom_data.test.egg:"gather:<type>"`).
    Using it on a block face → `trigger/place` → `gather/egg/place` adds the block in front of that face as point
    `p<n>` (`#gather_next test.time`) and places it at once. It refuses outside `test:action`/`test:turn` and on a
    block that already has a point. `debug/remove_gather` (`gather/egg/remove`) deletes the nearest point within 3
    blocks from the record and its respawn state.
  - Placement is self-healing, no manual step: every 5 s (`tick` → `gather/tick_second` → `gather/place/all`)
    each recorded point is placed in both maps where its block is loaded and nothing is there yet (an
    `interaction` 1×1, `tag=gather_point`, `data.gather = {point, type, dim, def}`, and a separate
    `block_display` `tag=gather_display` at the block corner). `def` is the record plus the kind's `block`
    (`gather/place/def`). Every placed point whose `def` no longer matches (removed, moved, retyped, new look) is
    removed (`place/check`), so the next pass re-places it. A point whose kind left the sheet is not placed. So
    the other map's copy of an egg-placed or removed point follows when that map is next loaded.
  - Right click: advancement `trigger/gather` (`player_interacted_with_entity` on an interaction) →
    `gather/interact` finds the point whose `interaction.player` is the clicker's UUID (`gather/match`), clears
    that `interaction` data so one press is handled once, and runs `gather/take`.
  - Taking: rank = the held item's `custom_data.test.gather_tool.rank` if its `kind` is the gather's `tool`,
    else 0 (bare hands). Each drop row with `rank ≤` that rank rolls `chance + chance_rank × rank` % (cap 100,
    rng `gather_drop`) and a count (rng `gather_count`); hits are built with `item/material/build` and dropped
    at the player with `item/drop_at` (picked up at once; nothing is lost when the inventory is full). Taking
    counts even with no hit.
  - State lives in storage, not on the entity, so re-placing keeps it: `gather_state.<action|turn>.<point>.
    ready_at` (game time). Each map's point respawns separately. Every second `gather/refresh` shows `block` or
    `after` on the display by that state (`tag=gather_used` so it only writes on change).
  - Tools: `item/gather_tool/build {id}` (common base item + `item_model`, `max_stack_size` 1, lore
    `採取 ランク<N>`), given by `item/gather_tool/give`.
  - Debug menu 採取: all tools, nearby points (`debug/gather_status`, seconds to respawn), respawn nearby now.
- **Fishing** (`fish/`). **The vanilla fishing loot table `gameplay/fishing.json` is overridden by the script**:
  no rolls, one `alternatives` entry whose children are the 釣り場 rows top to bottom (`location_check` on the
  bobber position, `weather_check`, `time_check` with `clock: minecraft:overworld`, `period: 24000`), then an
  unconditional `default`; each drops one token (common base item, `item_model` cod,
  `custom_data.test.fish_token:"<pool>"`). Vanilla fish/junk/treasure never drop and Luck of the Sea does
  nothing; Lure is untouched. The `gameplay/fishing/*` sub-tables still exist (guardians drop from
  `fishing/fish`).
  - Pools: `asset.fish_pool.<id> = {entries:[{material, weight, min, max}], total}` (`default` required),
    `asset.fishing_spots` (rows with area as `x1 y1 z1 dx dy dz`, for debug), `asset.fish_token_item`.
  - Token → materials: `cache/update` runs `fish/token/convert` before copying `player_data` (like ore
    tokens): per pool it `clear`s the tokens and, per token, picks a row by weight (rng `fish_pick`) and a count
    (rng `fish_count`), dropped at the player with `item/drop_at`.
  - Debug menu 採取: `debug/fishing_here` (rows whose area contains you) and a token button per pool.
- **Aspects** 相 (`aspect/`). Per player, scoreboards `test.aspect.<id>`; spent by crafting at the 魔法台 and by research, never by casting.
  - Registry (tabs 相 / 分解 → `init/asset/research/generated/aspects`, which also adds the objectives): `asset.aspects = [{id, label,
    color, mix?}]` (no `mix` = a base aspect), `asset.aspect_mix."<a>+<b>"` (both orders), `asset.aspect_item."<key>"` = what one
    item breaks into (same keys as a crafter cell, `craft/custom/cell`). A new aspect or a new breakable item is a sheet row only.
  - `aspect/start` (one tick line, once per player, flag `test.aspect.ready`) gives `aspect_start` of each base and moves the old
    `test.research.knowledge` over (物理 → 金).
  - Costs go through `aspect/need/`: `begin`, then `add_loop` per list in `aspect_work.q`, set `aspect_work.cq` (the aspects to look at),
    `check` (→ `#asp_ok`, `aspect_work.lines`, `aspect_work.missing`), `pay`. The totals sit on the fake player `#asp_need`, so the same aspect
    used twice is compared as a sum. Creative always has enough and pays nothing.
  - Mixing (`aspect/ui/`, the 相を混ぜる button of the 魔法台): pressing two aspects makes one (`aspect/mix/`); a wrong pair costs nothing. A
    found one is recorded in oh_my_dat `test.aspect.known.<id>` and can be mixed in bulk (見つけた相).
  - 分解台 (`aspect/break/`, station `disassembler`): the button breaks the stacks in slots 9–17 and credits whoever pressed it; what has no 分解
    row stays.
- **Research** (`research/`, a Dialog `research/ui/` opened from the player menu, see `ui.md`). Players scan things (which gives aspects)
  and research entries that unlock content. Everything is per player, in oh_my_dat: `test.research.scanned.<scan id>`,
  `test.research.done.<research id>`, and the unlocks (below). Research costs skill points and aspects.
  - Registries (sheet tabs 観測 / 研究 → `init/asset/research/generated/research`): `asset.scan.<id> = {id, name,
    kind, target, aspects:[{id, label, color, n}], gain}` and, for matching, `asset.scan_entity = [{id, sel}]` (enemies
    by tag, gathering points by `data.gather.type`, vanilla entities by type, in that order), `asset.scan_block =
    [{id, block}]`, `asset.scan_item = [{id, pred}]` (material / ore `custom_data` first, then vanilla item ids);
    `asset.research.<id> = {id, name, icon, cost, pre, scans, aspects, unlock:[{kind, id, path}]}`.
    The script checks references, prerequisite cycles, duplicate scan targets, and warns
    when two researches unlock the same thing or a magic crop / machine has no research.
  - Scanner 観測鏡 (`debug/give_scanner`; `custom_data.test.scanner`, `consumable`, look `spyglass`): holding right
    click → `trigger/right_click/mainhand` → `research/scan/use` every tick. It rays 5 blocks from the eyes
    (`scan/ray`: an entity whose hitbox contains the point, else a non-air block), else the off-hand item, and
    matches the lists above. The same target for 20 ticks (`test.research.scan_start`/`scan_last`; a 2-tick gap or
    a new target restarts) finishes: first time → aspects added, `調べた: <name> 火+2`; else `調べ済み`; not
    listed → `調べられない`. The item sets `entity_interaction_range` to 0 in the main hand, so right clicks on
    armor stands / interactions (enemies, gathering points, magic crops) reach the item instead of the entity.
  - Dialog: `research/ui/list` shows your aspects and skill points, then one button per `asset.research_ids`,
    named `<name> [済]` / bright (all conditions met) / gray, with the conditions as its tooltip (cost, prerequisites,
    scans, aspects `火 3/10`; green if met, red if not; `research/eval`). A button opens `research/ui/detail {id}`
    with the same lines and 研究する when everything is met → `research/ui/do` → `research/try` (pays the cost,
    `research/grant`), back to the list with the result (`研究した: <name>` or `足りない: <first missing>`,
    `storage test: ui_work.notice`) on top.
  - Unlocks, `path` per kind: `magic` → `test.magic.known.<id>` (the old 習得, so the magic crafter and battle
    lists are unchanged), `crop` → `test.unlock.crop.<id>` (checked by `farm/plant`), `machine` →
    `test.unlock.machine.<id>` (checked by `machine/place/locked`), `recipe` → `test.unlock.recipe.<id>`. **When
    the custom crafter is built, it must read `test.unlock.recipe` and only allow unlocked recipes.**
  - Migration: every magic element has a research row (cost 1, no conditions). `research/sync/known` runs once per
    player (called when the list opens; skipped once `test.research.migrated` is set, which it sets at the end)
    and marks done every research that has at least one unlock and **all** of whose unlocks are already
    recorded, so elements learned before research existed show as [済]. A research that is only partly
    unlocked stays undone.
  - Debug menu 研究: scanner, aspects +10, scanned list and aspects, research everything, reset (clears
    `test.research`, including `migrated`, `test.unlock` and the aspects, which start again; `test.magic.known` stays, so the migration runs again
    on the next list open).
