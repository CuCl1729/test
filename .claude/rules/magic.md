---
paths:
  - "data/test/function/magic/**"
  - "data/test/function/projectile/**"
  - "data/test/function/asset/magic/**"
  - "data/test/function/action/**"
  - "data/test/function/motion/**"
  - "data/test/function/damage/pre_magic/**"
  - "data/test/function/damage/pre_magic.mcfunction"
  - "data/test/function/battle/action/skill_cast/**"
  - "data/test/function/init/asset/magic/**"
  - "data/test/function/init/asset/action/**"
  - "data/test/function/init/asset/icon/**"
---

# 魔法と魔法台

- **Magic**: the sheet's 魔法の要素 tab lists every element (generated `init/asset/magic/generated/elements` →
  `asset.magic.types` / `asset.magic.effects`, in the tab's order). `asset/magic/type/<t>` and `asset/magic/{effect,status}/<e>`
  hold the per-id logic. An effect that only gives a buff has the tab's バフ column instead of a file: `asset/magic/buff`
  handles all of them, so it needs a row in 魔法の要素 and one in 魔法の数値, and no function. Each element's `cost` and `params` (speed,
  radius, base damage, max stacks…) come from the sheet's 魔法の数値 tab (merged by
  `init/asset/magic/generated/values`); every build path calls `test:asset/magic/run {id, folder}`, which
  passes them as macro args, so per-id files read `$(cost)`/`$(…)` instead of literals. When one effect's `data modify ... set value`
  targets a compound another effect also writes to, use `merge value`, not `set value` — `set`
  silently destroys sibling keys other effects already wrote (this was a real bug: an atk-boost effect
  overwriting a fire effect's sibling key in the same compound).
- **威力上昇** `atk` / `atk_hp` / `atk_mp` / `atk_def` add `per_stack` % of the caster's atk / hp_max / mp_max / def
  (`data.magic.atk_id`, read by `damage/pre_magic/atk`). They share `conflict:"power"`: two in one stage make it invalid
  (`magic/conflict/mark` → 不正な組み合わせです), the 魔法台 dims the others, and the battle selection keeps one.
- **回復 `heal` / シールド `shield`** (self and aoe forms, battle too) share one amount: the caster's current composed
  `test.status.<ref>` × `percent` ÷ 100 + `flat` × 100 (params `{ref, percent, flat}`, shield also `duration` seconds;
  big stats through `big/mul_pct`, int ones through `big/from_int`; never below 0). `magic/effect/amounts`, run as the
  caster, puts it in `#heal_r` / `#shield_r` (`test.big`) and `#shield_dur`; `magic/effect/heal` / `shield` (`shield/add`)
  apply it to each target, so an aoe uses the caster's stats, not the target's. Every site computes it first:
  `self/cast`, `aoe/cast_body` (with `#aoe_heal` / `#aoe_shield`), `beam/prepare` (a field or auto beam reads its
  owner), `cont/self_tick` and the battle `skill_cast/apply_self` / `apply_aoe`. With 継続 it is the amount per second;
  `cont/scale` → `cont/scale_amount {key}` cuts it to one pulse and carries the rest on the body
  (`test.magic.frac.<key>`). `ref` must be a base stat with a `<ref>_add` row in ステータス (the lore shows that name:
  `回復: 神秘20%+0`, `シールド: 防御力100%+3 30秒`). 魔法構成 can override `heal.*` / `shield.*`. Items from before (版 3,
  `heal:{power}`) get the sheet's current heal params from `item/ver/migrate/v4` (root, `chain[].stage`, armor slots).
- **Chained magic (段とつなぎ)**. Types with `role:"link"` (つなぎ: `on_land` 着弾で, `on_recast` 再使用で,
  `on_touch` 接触で, `on_timer` 時間で) have no effect of their own. Each has `after`, the forms the stage before it
  may have. The form is the stage's `magic_type`, except that a stage with 継続 counts as `beam` (投射), `field` (範囲)
  or `self_sustain` (自己) (`crafter/link_form`, shared by
  `crafter/stage/link` and the 魔法台's hint). A 一定間隔 link also needs a 組み合わせ link row, or the stage is invalid.
  - **Crafting**: the 魔法台's ordered `build` is split at links into stages (`magic/table/calc` → `magic/recipe/compile` →
    `crafter/stage/loop` / `stage/close` / `stage/assemble`). Each stage is built and validated like a whole magic used to
    be. The item keeps stage 1 as today's status, plus `chain: [{link, link_params, stage}]` and a `uid`
    (`#magic_uid`). A magic without links is unchanged.
  - **Stage rules** (`magic.loot.invalid`):
    - a stage needs a delivery
    - a 設置 (`place`) stage is `place` alone and must be followed by a link
    - effects' `requires_type` must be inside the same stage

    Every rule breaks through `crafter/stage/bad {why, add}`, which keeps only the first reason as
    `registry_work.invalid_reason` = `<N>段: <why>` (shown by the 魔法台). The reasons are 不完全な魔法です (no
    delivery, or ends in 設置), 不正な段とつなぎの組み合わせです (a link's `after`) and 不正な組み合わせです (everything else).
  - **Runtime**:
    - The carrier holds `data.chain` / `data.uid` and `test.owner`. A projectile tagged `on_land` uses
      `projectile/on/<event>/on_land`. A device is an armor stand `tag=magic_device`, made by `magic/place/put`
      and run by `tick` → `magic/place/tick` (life, owner present, timer, touch).
    - A projectile can also carry `on_timer` / `on_touch` / `on_recast` (`magic/projectile/cast`). `projectile/move/body`
      checks the timer and enemies within `radius` before its hit check. When one fires, `magic/projectile/link_fire`
      starts the next stage at the projectile's position and flight direction and removes it. A projectile that hits
      or runs out of range first fizzles, and so does its own AoE.
    - A 時間で after 自己 or an instant 範囲 waits on an invisible `magic_timer` marker (`magic/timer/`). With 自己 it follows
      the owner and fires at the owner's position and look; with 範囲 it stays at the center. It ends silently when
      the owner becomes unavailable.
    - When its event happens, it calls `magic/chain/next`. That starts the next stage at that spot as the owner
      (`chain/start` → `prepare_damage` → `chain/form_<type>`). MP is paid once at the first cast.
    - `magic/` accepts a chained magic only on a fresh press (`chain/press`; `using_item` fires every tick). A press
      fires every `on_recast` device and in-flight `on_recast` projectile of the caster with the same `uid` instead of
      casting (`place/recast`; projectiles carry the uid in `test.magic_uid`).
    - `battle:0b` in a type/effect registry entry hides it from the turn-based skill UI. Battle can't place or
      chain; an equipment slot's battle cast skips `place` and runs only stage 1.
  - Effect 爆風 (`blast`, needs 範囲) pushes the players and non-battle enemies within the radius outward from the
    center (`magic/aoe/blast` → `blast_one`). Velocity is `power` along the unit vector plus `lift` upward, in 0.01
    blocks/tick.
- **What a combination becomes is owned by one sheet table**, 組み合わせ (`init/asset/magic/generated/combos` →
  `asset.magic.combos`). A row is `{id, apply, require[], forbid[], emitter, behavior, params, desc}`; a row matches
  when every `require` element is present and no `forbid` one is, so unrelated extra elements never disable it. The
  flag set it matches against (`status.type_flags`) holds **every** element id, types and effects alike
  (`crafter/build_effect/entry` sets one per processed element), so a rule may name `fire`/`heal` too. `emitter` is
  `any` / `player` (the player cast this stage) / `source` (a device or a flying projectile started it) — that is how
  one element set becomes a view-following fan from the hand but a horizontal 360/N spread from a turret.
  `magic/combo/match` is the single matcher, shared by craft validation (`crafter/stage/combo`), the 魔法台 preview and
  runtime dispatch (`magic/dispatch` for player casts, `magic/chain/form` for chained stages). **A stage with no
  matching row does not fall back to a default — it is rejected**, at craft time with a reason in the preview and at
  runtime via `magic/combo/reject`. `behavior` names a file in `magic/combo/behavior/`; the generator checks it exists
  and that `params` fills its `$(…)`, and rejects two rows that can match at once but name different behaviors. Adding
  a combination is a sheet row plus (only for a genuinely new action) one behavior file. The registry keeps just the
  structural checks the table sits on top of: `role` (delivery exclusivity) and a link's `after` list.
- **Time-based elements (real-time only; all three are `battle:0b`)**:
  - **継続 `continuous`** — a modifier. With 範囲 → a field (`magic/field/`); with 投射 → a beam (`magic/beam/`); with
    both → a beam whose AoE fires only at the wall/max-range endpoint; with 自己 → sustained self (`magic/cont/`).
    Numbers live in one place: `period` (ticks between applications), `duration` (seconds), `mp_per_second`.
    Per-second sheet values are scaled to one pulse by `magic/cont/scale`; `period` 20 makes that exact.
    A player beam has **no entity** — `magic/beam/tick` re-draws the fan from the caster's eyes every tick, so it
    follows the view for free. MP is billed **per tick actually held** (`magic/beam/upkeep`), with the sub-MP
    remainder kept in `test.magic.mp_frac` across release and re-press so tapping cannot be free; damage lands only
    after a whole `period` has been held. Auto beams (from a source) are `magic_beam` armor stands riding their
    source, with a finite life and no upkeep. Continuous self buffs and dash apply once; only healing repeats.
  - **追尾 `homing`** — a modifier. `magic/homing/` picks the nearest eligible enemy and remembers it by a serial
    (`test.magic.eid`), so a closer enemy does not steal the lock; `look` drops the lock only when the target dies,
    leaves the dimension or enters battle, and `tick` then re-acquires. `steer` turns at most `turn`÷20 degrees a tick.
    Direct player projectiles fly straight for `delay_ticks` first (default 10); turret projectiles steer immediately.
  - **一定間隔 `periodic`** — a link whose `after` is a list (設置 / 投射 / ビーム / 自己 / 自己持続 / 場). The host keeps its
    `data.periodic.interval_ticks` and fires `magic/periodic/fire` on each interval. A field host (`field_periodic`,
    `field/periodic/setup`) counts in `test.periodic.timer`, because its `test.device.timer` is the pulse, and fires
    before `field/tick` loads its own stage into `magic.player`. `chain/next` only
    reads the carrier's `data.chain`, so every activation starts a fresh copy of the rest of the chain. **Everything
    after a periodic link is free** — excluded from the quote (`#periodic_seen` in `crafter/stage/close`) and never
    charged at activation. Nested periodic links are allowed. The shared root ledger limits cumulative child casts
    (default 256; a multishot batch counts once) and that cumulative budget is shared by the whole cast; `max_alive`
    separately limits persistent children **per emitter** — every emitter (each projectile, device or auto-beam) counts
    its own simultaneous children, so three devices may each hold three. A blocked attempt
    consumes the emitter's remaining count but does not consume the cumulative allowance. Each source snapshots
    `test.periodic.reduce` when created; interval shortening uses a percentage and has a minimum of two ticks.
  - **Lifecycle** is one shared check, `magic/owner/find`: the owner counts as available only while present in the
    same dimension, alive (HP ≥ 1, not `downed`) and outside turn-based battle. While they are not, a placed device
    **pauses** — life, interval and remaining count all freeze and resume with no catch-up — while fields, auto beams
    and non-device periodic emitters end. A field whose emission source disappears is **not** ended: it detaches
    (`field/detach_check`, which also dismounts from a source already tagged `kill`, as 着弾で does) and keeps working
    at the source's last position for its remaining life. Auto beams following a physical source end with that source.
    Fields and auto beams emitted from a beam tip instead remain at that emission point for their own lifetime.
  - Fields use the buff source ledger (`buff/apply_source` / `remove_source`). Each field has its own contribution
    key; normal casts and other fields keep independent stacks and timers. Leaving a field removes only its key.
- **連鎖 `arc`** (an effect, kind 修飾, `requires_type` projectile; the beam rows of 組み合わせ forbid it). `magic/projectile/cast`
  puts `magic.player.arc = {count, radius, rate}` on the shot as `data.arc`. When it hits an enemy, `projectile/move/body` tags the
  enemy `arc_hit`, and `magic/arc/jump` records its serial in `data.arc.hit`, makes it `test.magic.skip`, and, while
  `count` ≥ 1, turns to the nearest living enemy within `radius` that is not in `data.arc.hit` and not in battle. It then
  lowers `count`, scales the six element damages to `rate` % (`damage/set/scale`), resets `test.time` and moves a homing
  lock to it; the shot is not removed. Otherwise the shot goes on as before (split, burst or pierce). Turn-based,
  `skill_cast/apply_projectile` → `arc_hits` jumps `count` times to the nearest living unhit enemy of the same battle,
  with `#damage` scaled the same way.
- **Shared actions** use `action/cast` for magic and weapon profiles. Special materials and `kind:magic` job skills
  refer to sheet-defined action recipes. Job skill acquisition spends job SP; casting spends the recipe's MP.
  `magic/battle_allowed` rejects real-time-only compiled effects before battle payment.
- **Movement effects** (`speed_up`, `jump_up`, `dash`) are real-time only. Speed and jump use named attribute modifiers
  through ordinary buffs (three stacks, ten seconds; default +20% speed or +0.1 jump strength per stack).
  Dash is self-only and horizontal. `magic/dash/` composes same-tick vectors and resolves native collision after a
  proxy's impulse tick. The acknowledgement enchantment writes a scoreboard flag, not entity NBT: reloading NBT
  clamps Motion components above 10 and would erase a large composed impulse. Keep both caster position and rotation
  explicit in helper contexts; use relative macro coordinates from decimal origin to avoid integer auto-centering.
- **Player velocity** (`motion/player/push`): set `#motion test.X0/Y0/Z0` (world axes, 0.01 blocks/tick) and run it
  as the player. It converts to look-relative axes with markers summoned at the player into `@s test.impulse.x/y/z`.
  The enchantments `test:move/add_impulse_{x,y,z}` (`apply_impulse`, bit-split levels read by `impulse/pre_*`) apply
  it on the next tick, so several players in one tick don't mix. They sit on a `test_block` in the player's saddle
  slot, which only accepts an item with `equippable={slot:"saddle"}` (vanishing curse, so it never drops).
  Non-players just get `Motion`.
- **Magic table** 魔法台 (`magic/table/`, a Dialog). The barrel stays, with an `interaction` (`tag=magic_table_i`, 1.02 wide and
  high) over it that `magic/table/tick` re-places, so a right click never opens the barrel.
  - Right click → `gather/interact` → `magic/table/open`. In `test:factory`, or by a creative player anywhere, a left click (`farm/attacked` → `magic/table/hit`)
    removes the barrel; the next `station/tick` returns the egg through `no_barrel`, which also kills the interaction.
  - The build is per player: oh_my_dat `test.magic_table.build` (element ids, up to 27). `magic/table/calc` builds from
    `storage test: magic_table.build`; `load` copies the player's list there and sets `#mt_ok`.
  - The body, top to bottom:
    - the last action's result, and a preview item (`magic/table/preview`, hover for the lore)
    - the build: one column per stage, stages left to right with the link's icon between them on the first row
      (`magic/table/line/list` → `stage_add` / `stage_link` → `row_loop`). Icons only, the name in the hover; a repeated
      element shows once as `×n`. Every row is padded to the column widths with `asset.magic.pad[n]` (n dots), because
      a plain_message centers each line
    - whether it can be made
    - the filters, clickable body text (`magic/table/filter/list`): `[すべて]`, then one `[<icon>]` per kind (hover: the kind
      and its desc; `magic/table/filter/do {k}`, oh_my_dat `test.magic_table.filter`; the chosen one is yellow)
    - every known element as a plate button (`magic/table/elements/list` → `magic/table/elements/btn`), kind by kind in `asset.magic.kinds`
      order (only the chosen kind when filtered), a new row per kind. A press adds it at the end; the hover is the name,
      the element's `desc` (the 魔法の数値 tab's 説明) and its kind. What can't attach now is dark gray but still clickable:
      a link whose `after` misses the last stage's form (`magic_table.form`, from the walk in `line`), and a 2nd delivery
      in the last stage (`#mt_del`).
  - Body clicks register their command like buttons do (`ui/dialog/cmd` → `ui_work.click`, a `run_command` of
    `/trigger test.ui.dialog`, which needs no confirmation).
  - Buttons, width 100 (four fit in the smallest window): 作成する, 外す (a screen of `× <icon> <要素>` buttons) and 全て消去, always shown and dark gray when
    they can't do anything, and 相を混ぜる (`aspect/ui/open`, see `field.md`).
  - Crafting costs aspects: `asset.magic.aspect.<element> = {need, text}` (魔法の数値 tab, 相). `magic/table/cost` sums them over the
    build (`#asp_ok`; `#mt_ok` stays "is the combination valid"), the body shows `相 風 1/1`, and `magic/table/craft` pays. Only the
    table charges: recipes, job skills and battle casts don't.
  - Kinds (`asset.magic.kinds` in `init/asset/magic/types`: 形 / 修飾 / つなぎ / 効果) come from each element's `kind`, not
    its `role` (範囲 is a modifier by role but also works alone, so it is listed as 形). Each kind has its own plate shape.
  - Icons are resource-pack glyphs (`icon:""` in the registries). See `ui.md`.
  - Every button first checks for a table within 6 (`magic/table/near`). 作成する drops the item at the player's feet
    (`loot.context` "give") and empties the build.
  - There is no naming slot: players rename the made magic on an anvil.
  - A table from the barrel days is re-entered by `station/gone/mode` (its `main` is not `magic/table/tick`); `enter`
    drops whatever was in slot 23 (the old naming book) on top of the barrel and removes the old `data.crafter_ui`.
