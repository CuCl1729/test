---
paths:
  - "data/test/function/asset/enemy/**"
  - "data/test/function/battle/enemy_ai/**"
  - "data/test/function/battle/field_ai/**"
  - "data/test/function/action_ai/**"
  - "data/test/function/boss/**"
  - "data/test/function/spawn/**"
  - "data/test/function/altar/**"
  - "data/test/function/init/asset/enemy/**"
---

# 敵(レベル、ボス、AI、湧き地点、祭壇)

- **Enemies** are declared in the sheet's 敵 / 敵のギミック tabs and the 敵 rows of ドロップ (generated) as
  `asset.enemy.<id> = {name?, stats:{hp,mp,atk,def,coef,crit_rate,crit_damage,exp}, resist:{…}, growth, data}`.
  `test:asset/enemy/spawn {id, level}` → `asset/enemy/load` builds the `enemy.*` storage root and the `#enemy`
  scores from it (HP/MP start full; damage bonuses 100, pene/debuff 0 are fixed in `load`), then
  `asset/enemy/summon.mcfunction` copies `enemy.data` onto the summoned entity's `data` tag verbatim.
  The entity type is the sheet's 見た目 (`asset.enemy.<id>.entity`, armor stand when empty). Every enemy is summoned
  `NoAI`, `PersistenceRequired`, `Invulnerable` and with `DeathLootTable:"test:empty"`, so vanilla mobs never move,
  despawn or drop anything; a vex is lifted 1 block into the hit band. `#minecraft:burn_in_daylight` is emptied, so
  nothing burns in the sun. A killed vanilla mob plays its death animation for about a second, so `tick` strips all
  its tags right after `kill @e[tag=kill]`, and nothing picks the body up again.
  `data` carries `buff_on_hit`, `material_drops` (`[{id, min, max}]` from the 敵 rows of ドロップ; one roll per
  entry, see rewards in `battle.md`), `attack_element` (the
  normal attack's element, from the sheet's 攻撃属性; `battle/action/attack/damage_enemy`), `equip_drops`,
  `ai_field_enabled`, `ai` (weighted attack/defend/gimmick behavior read by
  `battle/enemy_ai/decide.mcfunction`). `dummy` is intentionally kept static (a balance-testing
  mannequin, no `ai`/`ai_field_enabled`); new behaviors go on new enemies like `goblin`, not on `dummy`.
  Spawn any enemy with `test:debug/spawn_enemy_id {id, level}` (also in the debug menu, whose 敵 page has a level field).
- **Enemy levels** (1–100, `test.enemy.level` on the entity; `spawn` clamps the range). `growth` is the sheet's 敵のレベル成長
  tab (% of the level-1 value per level, the same for every enemy), copied into each enemy by the generator so a
  per-enemy override column can be added there later. At level ≥ 2, `asset/enemy/grow` multiplies HP, MP, atk, def
  (`big/mul_pct`), exp and vanilla exp by 100 + growth × (level − 1) %; crit, resists and def coefficient stay. The name
  becomes `["Lv.N ", <name>]` and is shown as the first line of the HP bar (`status/hp_display/render`); the vanilla
  name tag is off, because the bar sits on top of it. Drops: `battle/reward/grant` puts the level (1 for an enemy without one) in `#drop_lv` and
  `battle.temporary.level`. Material counts get +`enemy_drop_per_level` % per level, with the fraction rolled
  (`item/material/level_count`, rng `material_level`, capped at 64). Equipment rarity is `equip/drop/rare`: one roll
  1..100, the top p5 % is 5, the next p4 % is 4, the rest 3 (constants `equip_rare*`; level 1 is 50/50 for 3 and 4).
- **Bosses** (the sheet's ボス / 行動回数 / 行動パターン → `data.boss`, `data.actions`, `data.ai.pattern`; `summon` tags them `boss`).
  - Bossbar (`boss/`): `tick` runs `boss/bar` on each boss. It hands out a number (`test.boss.bar`, `#boss_next`) and makes
    `test:boss_<n>` (purple, max 100, `{selector:"@s"}` as the name) when `storage test: boss_world.bars` lacks it. The value is
    the HP % (`status/hp_ratio`). Viewers are the same battle's members in turn-based battle, players within 32 in
    `test:action`, nobody in the `test:turn` field. Bossbars are saved with the world and can't be listed, so `boss/bar_gc`
    removes every recorded bar whose boss isn't loaded, once a second.
  - Turns: `battle/turn/start_enemy` sets `test.ai.actions` = 行動回数 − 1. `turn_end` returns early through `battle/turn/enemy_again`
    while it is ≥ 1, the enemy is alive and a player of that battle is alive: it re-arms `enemy_delay` and the same enemy
    acts again. The buff step, `proc_all` and `check_end` run once, after the last action.
  - Pattern: `enemy_ai/decide` skips the roll for an enemy with `data.ai.pattern` and runs step `test.ai.step` (`attack`,
    `defend`, or one of its gimmick ids, with that row's params; weights, `hp_below` and cooldowns are ignored).
    A gimmick of that enemy that is not in the pattern is an interrupt (the generator marks it `interrupt:1b`): the first
    action with HP % below its `hp_below` runs it instead, once per enemy (`data.ai.used.<id>`), and the step doesn't move
    (`enemy_ai/interrupt`).
  - `battle/action/flee` refuses (逃げられない, the turn isn't used) while a living boss is in the battle.
  - The 大蛇 (`serpent`) is an elder guardian. `NoAI` stops its mining fatigue (`customServerAiStep` only runs with AI), but
    guardian thorns fire before the invulnerability check, so `minecraft:player_attack` is added to
    `#minecraft:avoids_guardian_thorns`. Turn-based it repeats 噛みつき `bite` → 毒霧 `mist` → `bite` → 締めつけ `squeeze`, and
    脱皮 `molt` (removes its debuffs, heals) interrupts once at HP ≤ 50 %. In `test:action` its moves are 噛みつき (one, 3),
    薙ぎ払い (ring, 6) and 吐息 (cone 60°, 8).
- **Action AI** (`action_ai/`, `test:action` only): enemies with the sheet's アクションAI get `data.ai_action = {chase,
  range, interval, windup, radius, speed, wander}` (interval in ticks, wander = speed ÷ 2). One `tick` line runs
  `action_ai/tick` on each:
  - With no living, not-`downed` player within `chase`, it wanders (`field_ai/wander_turn`).
  - Otherwise it faces the nearest one. Inside `range` and off cooldown (`test.ai.cd`), it stops and telegraphs for
    `windup` ticks (`test.ai.windup`; a crit mark in front, or a ring of `radius` for area attacks).
  - When the telegraph ends, `strike` hits whoever is still inside: the nearest one in `range`, or everyone within
    `radius`. It uses the turn-based enemy attack (`battle/action/attack/damage_enemy` → `damage/` → `battle/action/attack/hit_buff`), so
    moving away during the telegraph dodges it.
  - Movement is `tp` on the ground (`step_to`): it looks 0.3 ahead for walls, steps up or down one block, and never
    enters liquids (`#test:ai_passable` / `#test:ai_liquid`). A vex moves 1 block above the ground. Gimmicks are
    turn-based only.
  - Enemies with rows in the sheet's 敵のアクション技 get `ai_action.moves` (`{id, shape: one|ring|cone, range, windup, half,
    mid, power, buffs}`, shortest range first; `range` becomes the longest). `move/pick` takes the first move that reaches
    the nearest player and keeps it as `ai_action.cur` through the telegraph (`move/windup` → `move/telegraph_<shape>`).
    `move/strike` picks `target_<shape>` (the cone turns to face each candidate and compares yaws, like `magic/homing/steer`),
    builds the damage with the turn-based `part/strike_damage` (atk × power %, the enemy's attack element, no crit) and
    gives the move's buffs.
- **AI gimmicks**: a per-enemy `data.ai.gimmicks` entry (`{id, weight, hp_below?, cooldown?, params}`, from
  the sheet's 敵のギミック tab) is matched to `battle/enemy_ai/gimmick/<id>.mcfunction`, which `act_gimmick`
  calls `with` the entry's `params` (the generator requires every `$(…)` of that file). Existing ones:
  `enrage` (buff self + attack), `magic` (element/power/target/label; its own `#damage`, no crit — the
  player magic path needs MP/burnout/effect_damage that enemies don't have), `heal`, `curse` (debuff
  players), `rally` (buff allied enemies), `molt` (`buff/remove` on every debuff, then `heal`).
  **A move that only hits (and gives a buff) is a row of the 敵の技 tab** (id, 名前, 対象 one / all, 命中時バフ): the generator
  writes its `gimmick/<id>` (`bite`, `mist`, `squeeze`). `part/strike {element, power, target, label, fn}`
  is `magic`'s damage without ending the turn. Targeting players goes through `enemy_ai/part/target_{one,all}
  {fn}`; helpers live in `enemy_ai/part/` (not in `gimmick/`, whose files are all treated as gimmicks).
  Any other move is one hand-written `gimmick/<id>` (it must end by calling `battle/action/attack`, `.../defend`, or
  `battle/turn_end` directly) and a sheet row.
  Actions are weighted-random over attack (fixed) + defend (0 unless an enemy explicitly declares
  `data.ai.defend_weight` — enemies deliberately default to *not* defending, since HP-scaled defend
  weight was found to make fights drag on) + eligible gimmicks.
- **Enemy spawn points** (`spawn/`), in both `test:action` and `test:turn` at the same coordinates, like gathering
  points.
  - Placing: a spawn egg per enemy and level (`spawn/egg/give {id, level}`, `custom_data.test = {egg:"spawn:<id>", level}`,
    the debug menu's 敵 page) → `trigger/place` → `spawn/egg/place`. It records `storage test: spawn_world = {point.s<n> =
    {n, enemy, level, x, y, z}, ids, at."x_y_z"}`. Eggs and points from before levels count as level 1, which init never wipes. A block can hold one point. `debug/remove_spawn` removes the point
    within 3 blocks, with its state and its enemies (no rewards).
  - Every second, `spawn/tick_second` checks each point in each map where it is loaded
    (`spawn_state.<action|turn>.s<n>.ready_at`):
    - If an enemy from that point is still alive, it waits. That enemy carries `test.spawn.point` and `spawn_<dim>`,
      and still counts while a battle has taken it to `test:arena`.
    - The first check after it is gone starts the sheet's 復活時間 (seconds, default 30).
    - When the time is up and no player is within 16, it spawns one at the block centre.

    Integer `positioned` coordinates are already centred on x/z, so `spawn/` never adds 0.5.
- **Altars** (`altar/`, the sheet's 祭壇 tab → `asset.altar.<id> = {name, enemy, main:{id, name, n}, extra:[{id, lv}]}`) are spawn points
  that summon on an offering instead of a timer. The record is a spawn point with `altar:"<id>"`, so placing, the block
  check, the marks on the enemy (`test.spawn.point`, `spawn_<dim>`) and `debug/remove_spawn` are the ones of `spawn/`;
  `spawn/point` hands such a point to `altar/point`. The egg is `altar/give {id}` (the debug menu's 敵 page).
  - Every second, with a player within 32: `altar/draw` draws the circle (`altar_radius`), and unless the enemy of this altar
    is alive in this map (one at a time), `altar/offer` counts the items on the ground inside the circle. An item
    floating in water is never on the ground, so an altar needs a dry floor. Several stacks add
    up. Below `main.n`, nobody loses anything and players within 6 see `夜の魚 1/3  Lv.5` on the action bar.
  - Each extra item raises the level by `lv` from 1. No more are used than it takes to reach level 100.
  - `altar/call` takes the offerings **last**. In `test:turn` it first needs a free arena and somebody within 8, starts
    `battle/start` as the nearest player (who acts first; everyone within 8 joins, as with field enemies), and if the enemy
    did not get into a battle it is discarded and nothing is taken.
  - An offering thrown by a creative player (`on origin`) is not used up: the stack is moved to that player's feet.
  - `altar/watch` removes the enemy without rewards: in `test:turn` as soon as it is outside a battle (the players lost), in
    `test:action` after `altar_leave` seconds with no player within 32.
  - `battle/close/entrance_gc` (every second, before `spawn/tick_second`) removes battle entrances whose battle is over. They
    stay when the battle ends while their chunk is unloaded, and at an altar the next battle would pick up the old id
    from the same spot.
