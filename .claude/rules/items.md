---
paths:
  - "data/test/function/item/**"
  - "data/test/function/equip/**"
  - "data/test/function/asset/equip/**"
  - "data/test/function/asset/weapon/**"
  - "data/test/function/craft/weapon/**"
  - "data/test/function/craft/equip/**"
  - "data/test/function/craft/equip_magic/**"
  - "data/test/function/enchant/**"
  - "data/test/function/smith/**"
  - "data/test/function/loot/**"
  - "data/test/function/consumable/**"
  - "data/test/function/init/asset/equip/**"
  - "data/test/function/init/asset/enchant/**"
  - "data/test/function/init/asset/item/**"
  - "data/test/function/init/asset/rune/**"
  - "data/test/function/init/asset/consumable/**"
  - "data/test/function/init/asset/material/**"
---

# 武器・防具・枠・エンチャント・鍛冶

- **Weapons / armor / accessories share one item data shape** in `custom_data`:
  - Keys: `status_bonus` (main stat), `substatus[]` (`{type, value, grow}`), `level`/`max_level`, and
    `{type, value}` entries whose `type` is `<stat>_add` / `<stat>_m` or `<element>_resist_add`.
  - Weapons additionally carry `base_status`, `weapon[]`, `damage`, and `test.*` flags.
  - Armor/accessories carry `equip:{slot, set?}` and deliberately have **no `base_status`**.
  - Stat type names must match the `test.status.<stat>` names (`hp_max_*`, not `max_hp_*`), because
    `status/update` builds `$(status)_add`/`_m` from them. A mismatch silently never applies; this happened
    with HP substats.
  - The substat roll table, per-level `grow`, and lore `stat_display` come from the sheet's ステータス tab
    (`init/asset/generated/stats`, called by `init/set_table`, which still holds `element_display`). The roll
    table is indexed by roll value: weapon-eligible rows first (0..`loot.table.substatus_weapon_max`), then
    armor-only rows such as resistances (armor rolls 0..`loot.table.substatus_armor_max`), chosen via
    `storage test: loot.substatus_max` and `test:loot/roll_substatus_type`.
  - Item lore is never edited line by line: `test:item/weapon/lore/render` rebuilds the whole lore from
    `custom_data` on creation and on every level-up. Add lore by extending that renderer.
- **Item versions** (`item/ver/`, `item/refresh/`): players' existing items follow updates of the distributed map.
  - Every item the pack builds carries `custom_data.test.ver` = `#item_ver test.constant`, set by `item/ver/stamp` in each
    builder (before the lore render where there is one). The version lives in `init/asset/item/version`.
  - `item/refresh/run {ender}` puts every item with an older `ver` back into the same slot, count kept. It covers the
    inventory, armor, off hand and cursor, plus the ender chest when `ender` is 1, and prints `<n>個の持ち物をアップデートしました`.
    It runs from `cache/update` (ender 0), on login (`tick`, before `battle/rejoin`) and at the end of `test:load` (ender 1).
  - What it does depends on the kind (`item/refresh/kind`):
    - Kinds that can be built from an id (material, ore, coin, rune, consumable, tools, seeds, machine parts, eggs,
      the factory key, the scanner) are rebuilt whole through `craft/custom/out/<kind>` or their builder.
    - Weapons, armor, accessories and magic keep their data and name. `item/ver/upgrade` runs `item/ver/migrate/v<k>`
      for each later version, then the lore is rebuilt.
    - Tokens and UI items are left alone.
  - To later rebuild them, new weapons keep `test.weapon_id`, armor and accessories `equip.id`, and magic `test.build` (the
    table's element order).
  - **When a change alters the data or look of items players already hold, bump `#item_ver`.** Add
    `item/ver/migrate/v<n>` for it (an empty file when the rebuild alone is enough), and update the `ver` in the
    hand-written `dropper` / `dispenser` loot tables. The generator writes it into the casing tables and errors when
    those two differ. Loot-table custom_data with a number is written as an SNBT string (`"{test:{…,ver:1}}"`), because a
    JSON number becomes a byte and wouldn't stack with the int `ver`.
  - Debug menu アイテム: 今すぐ作り直す (`debug/item_refresh`, every item regardless of version) and 手に持ったアイテムの版.
- **Equipment (armor/accessories)**:
  - Items live at `asset.equip.items.<id>` (generated, see above) and are built by
    `test:asset/equip/apply {id}` (rarity from `storage test: loot.rare`). They are crafted in the 工房
    station's 防具 mode (`craft/equip/craft`): slot 9 material, slot 10 reusable pattern. The generated
    `recipe/<material>` maps `loot.equip_part` to an id. Enemies can also drop them via
    `data.equip_drops:[{id, chance}]` (`equip/drop/`).
  - Stats are **aggregated, not read at use time**. `test:equip/recalc` runs from `cache/update` on every
    inventory change. It sums the 4 armor slots, up to `asset.config.accessory_limit` accessories anywhere
    in the inventory, and 2-piece set bonuses into `test.equip.<type>` (×100). `status/update` just adds
    those, and resistances are written straight into `test.<element>_resist`. A new stat type needs its
    `test.equip.<type>` objective (and a reset line in `equip/recalc/reset`).
  - 4-piece set effects are declared per series as `{event, kind, params, desc}`. They are generated into
    `init/asset/equip/generated/sets` from the sheet's 4部位効果 tab. `test:equip/event {event}` is fired at fixed hook points:
    - `magic_cast`: in `magic/` and turn-based `skill_cast/prepare_damage`
    - `attack_hit`: in `attack/hit_buff` and `battle/action/attack/hit_buff`; the target is tagged
      `equip_event_target`
    - `damaged`: at the end of `damage/`

    It dispatches matching effects to `equip/effect/<kind>` with `params` as macro args. Add a behavior
    by writing one effect file and adding a sheet row. Add a new trigger by firing `equip/event` from that hook
    point; it is gated by `test.equip.has_effects` so it costs nothing for players without a 4-piece set.
- **Equipment slots (自動発動の枠)**: armor and accessories get 1/2/3 slots at rarity 3/4/5
  (`asset/equip/apply` → `proc_roll_loop`). Each slot's `event` is rolled from `asset.equip.proc_events`
  (rng key `equip_proc_event`) and is kept even when the content changes. A slot holds exactly one of three
  kinds, set in the 強化台 station's 付与 mode (`craft/equip_magic/craft`: slot 9 the equipment, slots 10–12
  → slots 1–3):
  ```
  equip.procs: [
    {event},                                          // empty
    {event, kind:"magic", magic:{…}, name:[…]},       // casts on the event, pays MP like a normal cast
    {event, kind:"item",  item:"<consumable id>", name:[…]},  // uses 1 consumable every `every` events
    {event, kind:"rune",  rune:"<rune id>", name:[…], status:[{type,value}…]}  // always-on stats
  ]
  ```
  - A slot with no `kind` but a `magic` is a magic slot (items made before `kind` existed).
  - Inserting rebuilds the slot as `{event, kind}` first (`slot_reset`), so leftovers never mix. Magic
    and runes are consumed; consumables stay in the station (the slot only names which one to use).
    An overwritten rune is rebuilt from the current `asset.rune.<id>` and returned **after** the
    equipment is given (`return_loop`), because `loot/give` reuses `loot.item`.
  - Runes: `asset.rune.<id> = {item, name, status}`, item marked `custom_data.test.rune`, built by
    `item/rune/build {id}`. The status is copied into the slot at insert time (later definition changes
    don't alter existing gear) and summed in `equip/recalc/add_item` through the substatus `entry_queue`.
  - Consumables: `asset.consumable.<id> = {item, name, every, effect:{kind, params}}`, item marked
    `custom_data.test.consumable`, built by `item/consumable/build {id}`. `test:consumable/use {id}`
    (@s = user) runs `consumable/effect/<kind>` with `params` and is independent of slots; the turn-based
    item action (`battle/action/item/use`) uses it too. Both callers ask `consumable/can_use {id}` first and
    don't spend the item when it returns 0 (e.g. `revive` with nobody to revive). All strengths live in
    `params`, never in the effect function.
    HP/MP healing goes through `consumable/heal {stat, percent, flat}` (max × percent ÷ 100 + flat × 100;
    `flat` uses the lore's units, the scores are ×100), clamped to the max.
  - Magic and item slots are collected by `equip/recalc/add_item` → `equip/proc/collect_loop` into
    `test.equip.procs` (oh_my_dat), each tagged with a `key` `"<part>_<index>"` (`head_0`, `acc1_2`, …).
    Rune and empty slots are not collected. `test.equip.has_procs` gates `equip/event`.
  - Events only **queue** (tags `equip_proc.<event>` + `equip_proc_queued` via `equip/proc/queue`), never
    act mid-damage; `tick` runs `equip/proc/run` once per tick, which dispatches by kind in `run_entry`
    (`cast` / `use_item`). So an AoE hitting many targets counts once. Casts from a slot don't re-queue
    `magic_cast` (`equip_proc_casting` tag).
  - In turn-based battle (`test.battle.id` ≥ 1) `tick` doesn't run the queue; `battle/turn_end` →
    `battle/turn/proc_all` runs it right after each action (before `check_end`, without using a turn), and also
    checks `below` events there. Magic slots go through `equip/proc/cast_battle`, which reuses the turn-based
    magic core (`skill_cast/apply_{projectile,aoe,self}`) with an automatic target: the enemy that was hit
    (`equip_proc_target`, tagged by `queue` from `equip_event_target`) or else the nearest one. Leaving a
    battle clears the queue (`equip/proc/clear_queue` in `battle/close/return_member*`).
  - Item slots count executed queues per slot in `test.equip.proc_count.<key>` (oh_my_dat, outside the
    list that `recalc` rebuilds, so picking up/using items doesn't reset it). At `every` the count resets
    and `equip/proc/consume` runs `clear … 1` first; only a successful clear runs the effect.
  - Events are declared in `asset.equip.proc_events` (`init/asset/equip/`) as `{id, label, instant?, below?}`.
    **A new event is one line there** (plus firing `equip/proc/queue {event}` from its hook if it isn't a
    `below` event); `proc/run` clears the `equip_proc.<id>` tags by walking the list.
    - `instant:1b`: item slots skip the `every` count and use one consumable on every trigger (for rare
      events like `hp_low`); the lore then omits "(N回ごと)".
    - `below:{stat, max, percent}`: a threshold event, fired once when `test.status.<stat>`×100 drops below
      `test.status.<max>`×percent and re-armed once it's back at or above (`hp_low` is
      `{stat:"hp",max:"hp_max",percent:30}`; an `mp_low` would be one more line). `recalc` →
      `equip/proc/watch/recalc` tags the player `equip_watch.<id>` for each such event that has a filled
      slot and sets `test.equip.has_watch`; `tick` → `equip/proc/watch/check` → `equip/proc/watch/below` compares
      every tick (HP also drops from poison etc., so not inside `damage/`). The tag `equip_below.<id>`
      blocks repeats while below the line.
- **Enchants** (`enchant/`, station `enchant` エンチャント台; sheet tab エンチャント → `init/asset/enchant/generated/enchants`):
  - Registry: `asset.enchant.<id> = {id, name, target, weight, max, kind, params}`, plus the cumulative weights
    `asset.enchant_pool.<weapon|magic> = [{id, upto}]` and `asset.enchant_total`. The cost and the count weights are
    constants (`enchant_material`, `enchant_material_count`, `enchant_xp_levels`, `enchant_count_1..3`).
  - The station: slot 9 is a weapon (`custom_data.base_status`) or a magic item (`custom_data.test.magic`), slot 10
    the material, slot 26 the button. `enchant/craft/button` re-places the button with the cost in its lore.
  - `enchant/craft`:
    1. Refuses an item that already has `test.enchants`, and refuses a shortage without paying anything.
    2. Rolls the count (rng `enchant_count`) and the kinds (rng `enchant_pick`). A duplicate levels up to `max`.
    3. `enchant/compute` turns `[{id, lv}]` into one summary `{dmg, mp, radius, targets, rate, range, heal, buff[],
       extra[]}`, through one handler per kind, `enchant/kind/<kind>`. The generator checks its `$(…)`.
    4. Pays the material and the vanilla XP levels.

    Items keep the summary, so a later sheet change doesn't alter an enchanted item.
  - **Weapons** keep `test.enchants` and `test.ench`, read at use time, because fusion can change levels:
    - `attack/prepare_damage` → `enchant/weapon/damage` applies the damage percentage.
    - `action/weapon/use` → `enchant/weapon/action` writes radius, range, MP and hit effects into the action's
      `magic.player` (all stages).
  - **Magic items** are enchanted once and never fused, so `enchant/craft/apply_magic` bakes the effects into every stage:
    - the root and each `chain[].stage` get `magic_damage_bonus`, `aoe.radius`, `projectile.range` and
      `continuous.mp_per_second`
    - `cost` and `upkeep` are reduced
    - each stage gets `data.ench`

    Carriers, chained stages and proc slots then work unchanged. The lore is rebuilt with `item/magic/set_lore`.
  - Hit effects (`enchant/hit`, called by `magic/hit` and `attack/hit_apply`) read `buff_from.ench`:
    - **On-hit buff**: through `apply_list`, with the scope's caster.
    - **Extra damage**: `damage/def_rate` + `type_scale`, no crit.
    - **Heal on kill**: once per victim, tagged `ench_healed`.

    The scopes that set `buff_from` also set `ench`:
    - from the weapon's `test.ench`: `attack/damage`
    - from the stage's `data.ench`: the projectile's data, `magic/aoe/cast_body`, the beam ticks and
      `magic/field/pulse/body`

    Field and beam pulses also set `buff_from.ench_src` (`enchant/src_key`: `ef`/`ea` + the source's
    `test.magic.eid`, `eb` + the player's id). Their on-hit buffs then go through `buff/apply_source` with that key, so
    repeated pulses never add stacks and only keep the time (`enchant/hit/buff_src*`). A field also records whoever
    its pulse gave such a buff as a member with `ench:[…]` (`magic/field/member/ench_member`). Leaving, the field's end and
    the offline cleanup then remove the `ef<fid>` units too.
  - **Turn-based battle**: only weapons and equipment-proc magic carry enchants. Battle magic is built from the
    selection UI or job recipes, not from items.
    - `battle/action/attack/resolve` puts the turn weapon's `test.ench` in `storage test: battle_ench`. `battle/action/attack/hit` →
      `enchant/battle/hit_fx` runs its hit effects with the attacker as caster. Weapon skills apply the enchant the
      way a right click does (`enchant/weapon/action`, `data.ench`).
    - `skill_cast/apply_projectile` / `apply_aoe` open one caster scope over all hits, with the proc magic's
      `data.ench`; `skill_cast/magic_hit` calls `enchant/hit`.
    - 範囲+ in battle (single-target normal attack and projectile magic): `enchant/battle/targets` tags `targets`
      more enemies of the same battle, nearest to the chosen target first, as `battle_target` + `ench_extra`.
      `enchant/battle/target_hit {fn}` scales `#damage` to `rate` % for those and restores it afterwards.
- **Smithing** (`smith/`, station `smith` 鍛冶台; slot 9 the weapon, slot 10 a material or a 2nd weapon, slot 26 the button):
  - Weapon data it relies on:
    - `custom_data.rare` (written at creation since this feature)
    - `test.specials = [{id, lv}]` (special materials used; `action/material/apply_loop` records them)
    - `test.weapon_actions = [{special, action, multiplier, angle, cost}]` (every right-click action)

    `smith/read {key}` fills these in for older weapons: rarity from the name color, specials from `buff_on_hit` /
    `weapon_action.recipe`, the action list from `weapon_action` + `weapon[]` `aoe_*`. `smith/write` writes the copy
    back and mirrors the first action into `test.weapon_action` and `weapon[]` `aoe_*`, which the old lore still
    reads. It also rebuilds `test.buff_on_hit` (base + `growth` × (lv − 1)) and the effect lists `test.ench.fx.<on>`
    (the entry of that level) from the specials, then re-renders the lore and the name's level. So `test.specials` is the
    single source: never write the derived lists elsewhere.
  - 改造 (`smith/modify`, one material, no XP): what the material does comes from the アイテム tab (`asset.material.<id>.modify`):
    - `element`: one element, each damage field keeping the highest value of the old elements
    - `reroll`: keeps the total `grow`, redistributes it with rng `substatus_regrow`, value = table × (1 + grow)
    - a special material: adds its effect, or raises its level up to the sheet's 上限. A right-click one adds another
      action, built like the 工房 does on a blank item (`smith/modify/special_action`).
    - any other material with a row in 特殊素材効果 works the same way, at 鍛冶台 only

    When nothing would change it refuses without consuming anything.
  - 合成 (`smith/fuse`, constant `fuse_xp_levels`; the 2nd weapon is consumed):
    - The first weapon's item id is kept. The name becomes 「1本目・2本目」 and its color follows the merged rarity.
    - `level`, `max_level`, `rare`, `tier` and `magic_damage_bonus` take the higher value.
    - `base_status` / `status_bonus`: same type → the higher value; another type goes to `base_extra` /
      `bonus_extra`. `status/gear/one`, the lore and level-up read those lists too.
    - `weapon[]`: union; higher value, lower for `aoe_mp_cost`.
    - Damage: union of elements, highest per field.
    - Substats: same type → the higher entry, `grow` included. The first weapon's come first, then the second's
      other types up to 4.
    - Specials: levels add up, to the cap. Right-click actions of the same special keep the higher multiplier.
    - Enchants: levels add up, to each cap; `test.ench` is recomputed. Nothing is written when neither weapon had any.
  - 特殊合成 (sheet tab 特殊合成 → `asset.fusions`; hidden from the player): after the normal merge,
    `smith/fuse/special/find` looks for a row whose two weapons match in either order and whose modification is on one of
    them, and the result gets the row's name and its id in `test.specials` (which is how a fusion can be an ingredient of
    another). When only the modification is missing, the first press shows the hint and stops (slot 10 is marked
    `test.hinted`); the second press merges normally. `smith/hint/loop` shows the hint when a modification makes a weapon ready.
  - Weapon effects (`enchant/fx/`): `run {path}` runs a list, each entry calling `enchant/fx/kind/<kind>`. The owner is
    `#fx_caster test.temporary` (OhMyDatID).

    | list (`test.ench.fx.`) | run by |
    |---|---|
    | `hit`, `crit`, `kill` | `enchant/hit` (`kill` once per victim) |
    | `vs` | `damage/`, right after the crit line |
    | `hurt` | `damage/`, after the `damaged` event; reads the held weapon |
    | `self` | end of `attack/prepare_damage` |
    | `stat` | `status/gear/one`, like a substat |
    | `shot` | `attack/shot` in real time; in a turn-based battle `battle/action/attack/shot`, a second hit on the chosen target |
  - Creative players pay nothing (materials, 2nd weapon, XP, money, skill points, research cost), but one set must still be
    placed. A station function asks `@a[tag=station_user,limit=1,gamemode=creative]`; `money/pay`, `job/skill/unlock`,
    `research/try` and `craft/custom/deliver` ask `@s`. A new paying function needs the same line (suite `creative-free`).
  - Right click runs every action: `trigger/right_click/mainhand` → `action/weapon/use_all`. Actions after the first
    go through `action/weapon/use` with `weapon_use.entry`, which swaps in that action after `attack/prepare`, so each
    action prepares its own damage.
