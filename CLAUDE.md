# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Implementation ownership and live verification

Claude CLI runs with Opus as the primary implementation owner. Opus may delegate bounded implementation to Sonnet and focused read-only investigation to Haiku. Avoid redundant agents, overlapping file edits and parallel dependent work. Opus integrates and checks worker changes; Codex reviews the final diff and runs static checks and automated tests.

The user performs all verification in the running Minecraft client. Do not capture its screen, send input, click, reload, or otherwise operate the client. Provide concise manual steps with prerequisites, actions, expected results and cleanup. Report automated results separately from user-confirmed live results. Ask before introducing unconfirmed gameplay behavior.

## What this is

A Minecraft Java Edition data pack (namespace `test`) implementing a turn-based/real-time RPG battle
system (stats, buffs/debuffs, magic crafting, weapons, enemy AI) entirely in `.mcfunction` + JSON. There
is no compiler, linter, or test runner — every `.mcfunction` file is loaded verbatim by the game.

**The folder path says `1.20.5` but the actual game version in use is 26.4** (data pack format 129;
`pack.mcmeta` declares `min_format` 121 to `max_format` 129 as bare integers, so 26.3 still loads it). The move
from 26.3 needed no pack changes: the vanilla data files this pack overrides or relies on are the same in both
jars, and the headless test suites give the same results on 26.4 as on 26.3. Notes below that name 26.3 were
checked there and still hold in 26.4. Do not assume 1.20.5-era syntax/mechanics; when unsure, check how an
existing, working file in this pack already does something rather than relying on general Minecraft knowledge.
For vanilla schemas, the authoritative source is the installed client jar
(`.minecraft/versions/<version>/<version>.jar`): read its bundled `data/minecraft/...` JSON, or the class files'
strings for codec field names — web/wiki summaries were wrong or contradictory several times during the 26.3
migration. `MIGRATION-26.3.md` records what actually changed in 26.3 and how this pack followed; it lives
outside `data/` so the game ignores it.

A third-party library is bundled under another namespace and should not be edited: `data/oh_my_dat`
(per-player/per-entity storage library, loaded via `test:load` → `oh_my_dat:sys/load`). Trig and
other float math is done with the vanilla `compute` command against providers registered under
`data/test/context_float_provider/` (syntax: `compute <context> float <provider-id> <scale>` returns
floor(value × scale); `sin`/`cos`/`from_int` take `input`, `mul`/`add` take `inputs`, `div` takes
`left`/`right`, and a provider can reference another registered one by its id string).

## "Build / lint / test"

There isn't any — verification is manual, in-game:

- `/reload` after editing any file to reload the data pack.
- `/function test:debug/spawn_enemy` or `test:debug/spawn_goblin` (see `data/test/function/debug/`)
  to summon test enemies; `test:debug/goto_turn` / `goto_action` / `goto_arena_<n>` to jump between
  the pack's dimensions.
- `/function test:debug/menu` opens the debug menu, a vanilla Dialog (`multi_action`, `pause:false`). It is an index of
  pages (`debug/menu/page/<section>`); a page's close button goes back to the index. A page fills
  `storage test: debug_work.dlg` (`title`, `actions`, optional `inputs` / `body` / `columns` / `after_action`) with
  `debug/menu/btn {label, cmd}` / `btn_tip {label, cmd, tip}` (`cmd` without the leading `/`) and ends with
  `return run function test:debug/menu/show`; `back {label, cmd}` replaces the close button (default: the index).
  - **Buttons never send the command itself.** The client asks for confirmation before any click that runs a command a
    non-op couldn't run, even for an op. So a button sends `/trigger test.ui.dialog.debug set <n>`: `show` copies the page's
    commands (`debug_work.cmds`) into the player's oh_my_dat `test.debug_ui`, and `tick` → `debug/menu/press` runs the
    n-th one. Only players tagged `debug_user` (set when they open the menu) are handled.
  - A button that reads a whole-number field uses `btn_in` (`debug_work.ib = {label, fn, args, input, ph}`): its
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
- When hunting a bug, reach for these before writing temporary `tellraw` lines. If a value isn't covered,
  prefer adding a permanent, switchable log under `debug/trace/<category>/` (gated at the call site by
  `execute if score #log_<category> test.debug.enabled matches 1 run function ...`) over a throwaway one.
  `function test:debug/log {msg:"..."}` still prints a plain `[DEBUG]` line while `#debug` is on.
- **All randomness goes through `test:rng/roll {key, min, max}`**, never a bare `random value`.
  - It returns the roll as the function result, so call it as
    `execute store result <target> run function test:rng/roll {...}`.
  - It honors per-key overrides in `storage test: debug.rng.<key>` (`mode`: `min`/`max`/`value`).
  - Otherwise it draws from the named sequence `test:<key>`, so `random reset test:<key> <seed>` replays it.
  - Every key must be declared in `init/asset/debug/rng.mcfunction` (the menu lists rolls from there).
    Mark it `fixable:0b` if a fixed result could loop forever (e.g. re-roll-on-duplicate loops).
  - ルートテーブルは抽選に使わない(条件で決まるものだけに使う)。抽選は関数で `test:rng/roll` を通す。
- Game chat/log output for this specific instance is **not** in the top-level `.minecraft/logs/` —
  this launcher setup keeps a separate log dir per version at
  `.minecraft/versions/1.20.5/logs/latest.log` (and `.../saves/<world>/...` for world data). Check
  that path, not the top-level one, when asked to read what happened in-game.
- **Test in creative mode.** `tick` switches anyone in survival outside the factory (`test:factory`) to
  adventure, and anyone in adventure inside it to survival; creative and spectator are left alone.
- There's no automated equivalent of unit tests; when a fix is non-obvious, ask for the actual
  in-game/log result rather than guessing twice. Have the user turn on the relevant debug log or watch,
  or fix/replay the roll involved; add debug output only when those don't cover it.
- **Screenshots, clipboard contents and anything else that may hold personal information** (e.g. from
  agent-desktop, which can capture the whole desktop including other apps): never commit them or put them in
  the repo, keep them only in the session's scratch/temp directory, and delete them as soon as they are no
  longer needed.
- A malformed registry JSON (predicate, loot table, enchantment, advancement, item_modifier, provider)
  stops the world from loading at all; `latest.log` names the exact file and key under
  `Registry loading errors`. A `.mcfunction` parse error doesn't block loading but shows up as
  `Failed to load function` on `/reload`.
- **Every function starts with an IMP-Doc header**, in this order:
  - `#> test:<path>`
  - the description
  - `# @context …` (who `@s` is)
  - `# @input` / `#   macro {a, b}` / `#       …` (macro args)
  - `# @within function …` or `# @public`

  After adding, moving or calling a function, run `node tools/impdoc/impdoc.cjs`. It recomputes the access lines
  (static calls, function tags, advancements, `$function test:<prefix>$(x)` with `x` named in a string, and
  station / buff / quest name dispatch) and leaves the rest alone. `--check` exits 1 when something is out of date.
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

## Entry points and per-tick flow

- `data/minecraft/tags/function/{load,tick}.json` point to `test:load` / `test:tick`.
- `test:load` → `test:init/` (forceloads arena chunks, ensures singleton helper entities exist,
  wipes and rebuilds the `class`/`asset` storage roots, then `init/scoreboard` → `init/class` →
  `init/asset/` → `init/set_table`) → `oh_my_dat:sys/load`.
- `test:tick` is a flat dispatcher: one line per subsystem, each gated by a tag/dimension/condition
  check (e.g. `execute as @e[tag=enemy] ... run function test:status/hp_display/tick`). When adding a
  new per-tick subsystem, add one gated line here rather than hooking into another subsystem's file.
- A separate 1-second clock lives inside `tick.mcfunction` (`#clock test.time`) and drives
  `test:buff/tick_second_all` — buff/debuff durations are tracked in seconds, not ticks.

## Dimensions

Four custom flat dimensions under `data/test/dimension/`, each a distinct game area:

- `test:turn` — the explorable field map. Enemies with `data.ai_field_enabled` wander/chase here
  (`battle/field_ai/`) and trigger `test:battle/start` on contact.
- `test:arena` — void dimension holding up to 4 battle instances at fixed offsets
  (`(0,100,0)`, `(500,100,0)`, `(1000,100,0)`, `(1500,100,0)`), each tracked by a `battle_marker` entity that
  owns that instance's turn order/state. `test:battle/open/setup` claims a free slot and builds the arena;
  `battle/tick` → `turn_start_actor`/`turn_start_enemy` → the acting side's action → `turn_end` is the
  per-battle loop.
- `test:action` — the other player-controlled real-time area (weapon/skill use outside turn-based
  battle).
- `test:factory` — 工場: per-player plots, always forceloaded, where players build machines in survival
  (see "Factory" below). Everywhere else players are in adventure.

## The core idiom: declarations + a generic driver

The pack's main extensibility pattern, used consistently across very different subsystems: a leaf file
under `asset/` (or an `init/asset/*` registry) *declares data only*, and separate generic code reads
that data to decide what to do. Adding a new instance of something almost never means touching the
generic driver — it means adding a declaration plus a small per-id handler function.

- **Enemies** are declared in the sheet's 敵 / 敵のギミック tabs and the 敵 rows of ドロップ (generated, see below) as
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
  entry, see rewards under "Battle/combat pipeline"), `attack_element` (the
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
  name tag is off, because the bar sits on top of it. Drops: `grant_reward` puts the level (1 for an enemy without one) in `#drop_lv` and
  `battle.temporary.level`. Material counts get +`enemy_drop_per_level` % per level, with the fraction rolled
  (`item/material/level_count`, rng `material_level`, capped at 64). Equipment rarity is `equip/drop/rare`: one roll
  1..100, the top p5 % is 5, the next p4 % is 4, the rest 3 (constants `equip_rare*`; level 1 is 50/50 for 3 and 4).
- **Bosses** (the sheet's ボス / 行動回数 / 行動パターン → `data.boss`, `data.actions`, `data.ai.pattern`; `summon` tags them `boss`).
  - Bossbar (`boss/`): `tick` runs `boss/bar` on each boss. It hands out a number (`test.boss.bar`, `#boss_next`) and makes
    `test:boss_<n>` (purple, max 100, `{selector:"@s"}` as the name) when `storage test: boss_world.bars` lacks it. The value is
    the HP % (`status/hp_ratio`). Viewers are the same battle's members in turn-based battle, players within 32 in
    `test:action`, nobody in the `test:turn` field. Bossbars are saved with the world and can't be listed, so `boss/bar_gc`
    removes every recorded bar whose boss isn't loaded, once a second.
  - Turns: `turn_start_enemy` sets `test.ai.actions` = 行動回数 − 1. `turn_end` returns early through `battle/turn/enemy_again`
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
    `radius`. It uses the turn-based enemy attack (`attack_damage_enemy` → `damage/` → `attack_hit_buff`), so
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
  players), `rally` (buff allied enemies), `bite` / `mist` (`part/strike` + a buff on each hit, one / all), `squeeze`
  (`part/strike`), `molt` (`buff/remove` on every debuff, then `heal`). `part/strike {element, power, target, label, fn}`
  is `magic`'s damage without ending the turn. Targeting players goes through `enemy_ai/part/target_{one,all}
  {fn}`; helpers live in `enemy_ai/part/` (not in `gimmick/`, whose files are all treated as gimmicks).
  Extending an enemy's move set is: write that one function (it must end by calling
  `battle/action/attack`, `.../defend`, or `battle/turn_end` directly) and add a sheet row.
  Actions are weighted-random over attack (fixed) + defend (0 unless an enemy explicitly declares
  `data.ai.defend_weight` — enemies deliberately default to *not* defending, since HP-scaled defend
  weight was found to make fights drag on) + eligible gimmicks.
- **Buffs/debuffs** (`buff/`; behavior spec: Codex's `magic-expansion/BUFF_REWORK_SPEC.md`):
  - `init/asset/buff/buffs` holds only the look and the side (id, label, color, icon, kind). The sheet adds the rest
    (`init/asset/buff/generated/values`): バフの数値 gives `duration`, `max_stacks`, `stack_lifetime` (`independent` /
    `refresh_all`), `interval` and the `params` of function rows; バフ効果 gives `effects`, rows of
    - `stat`: `+atk_add=hp_max*10+atk*20+100; max=1000` (`_add` / `_m`, percentages of the caster's reference stats,
      `max` per stack)
    - `function`: a function or `#tag`, on `apply` / `interval` / `timer` / `expire`
    - `heal` / `damage` on the current HP or MP. `damage` `type:true` ignores defense; an element type uses
      `damage/def_rate` + `damage/type_scale` without crit or 神秘
    The parser is `tools/datasheet/buff-effects.ps1`; nothing parses strings at run time.
  - Entry points (@s = target): `buff/apply {id,stacks}`, `buff/apply_list` (`buff_work.pending`, with `chance`),
    `buff/apply_source {id,stacks,key,duration,initial}` / `buff/remove_source {id,key}` (fields: staying never adds
    stacks; leaving removes only that key), `buff/clear {reason}`, `buff/remove {id}` (every stack of one id), `buff/step` (`#buff_step` seconds: 1 a second in real
    time via `tick_second_all`, 10 per turn in `battle/turn_end`). All go through `buff/op` → `buff/events/submit` →
    `buff/runtime/operate`, then the chat notices and the HP-bar icons.
  - The caster (whose stats a formula reads): `buff/apply` always uses the target itself, so use it for self buffs only.
    `buff/apply_list` and `buff/apply_source` read `storage test: buff_from = {caster, caster_uuid, last_refs?}` and
    fall back to the target. Whoever applies to others opens a scope with `buff/from/live` (run as the caster; or
    `buff/from/push` then `execute as <caster> run function test:buff/from/set` when the caster may be absent) and always
    closes it with `buff/from/end`, which restores the outer scope, so nested scopes don't wipe each other. Today that
    is `attack/damage`, `projectile/move` (`move_body` sets it),
    `magic/aoe/cast_body`, the beam ticks, `magic/field/member/members`, the battle `skill_cast/apply_*` and
    `attack_hit_buff`, the `curse` / `rally` gimmicks and `equip/effect/apply_buff`. A projectile can hit after its owner
    has left, so `magic/projectile/cast` stores a snapshot with `last_refs` (`buff/from/snap`) as `data.buff_from`.
    User functions run from a buff event never inherit it.
  - The ledger (oh_my_dat `.test.buff_state = {version:5, next_seq, ledger}`) keeps every stack apart: its source key,
    caster, order, values frozen at grant (`buff/prepare`, caster stats from `buff/actor/reference`) and its own time.
    Past `max_stacks` the oldest stacks are pushed out (their `expire` runs before the new `apply`). `.test.buff` is only
    a display copy. Saves from before the ledger are converted once by `buff/migrate`. It writes straight to the
    ledger (no apply events) and keeps each buff's elapsed time, next interval and pending timers. A version 2–4 ledger
    (from before the current big stats) is converted once by `buff/migrate_big/run`, called from `buff/migrate`. It turns each
    frozen big-stat add value, each heal/damage row value and `refs` (big stats and the current hp/mp) into `{hi, lo}`. Making another stat big bumps the version.
  - Stats: `status/compose` = (passive + Σadd) × (1 + Σm), passive = gear cache + job + level bonus (`status/passive`).
    `buff/runtime/commit_one` writes `test.buff.<stat>`, `test.buff.m.<stat>` and the effective `test.status.<stat>`.
  - Events are queued and drained FIFO outside operations (`buff/events/`), one call per event and row with the
    stack count and per-stack values. Buff HP damage records the source with the most damage (`.test.buff_killer`) and
    goes through `damage/kill`; a battle enemy it kills outside `turn_end` is paid by `battle/reward/flush` in `tick`.
  - `speed_up` / `jump_up` are named attribute modifiers set from the ledger total (`buff/native/reconcile`).
- **Shields** (`shield/`, players only): one pool per player, `test.status.shield.hi/.lo` (big) and `test.shield.time`
  (seconds). `shield/add` (amount in `#b`, seconds in `#shield_sec`) adds to the pool, caps it at max HP ×
  `asset.config.shield_cap` % and sets the time to the new seconds, so the whole pool ends together. Every HP loss hits
  it first (`shield/absorb`, called by `status/hp/lose` and the buff `damage` rows in `buff/resource/apply`), except
  blood_pact payments (`spend_blood` sets `#hp_pay`). The time runs like buffs: 1 a second in real time
  (`buff/tick_second_all`, not in `test:turn` / `test:arena`), 10 at the holder's turn end (`battle/turn_end`).
  `buff/clear` (battle end, downed) removes it. The magic element シールド adds to it (see 回復 / シールド under Magic).
- **Job bonuses** (`test.job_bonus.<stat>`, added at the end of `status/update`): `job/recalc_bonus` rebuilds them
  from zero every time, from each unlocked job's `growth` × level and its acquired passive skills (kind `stat_bonus`,
  `bonus:[{stat, amount}]` from the 職業スキル tab's params, plus `lore` for the tree). `job/refresh_bonus` also rebuilds
  the stats; it runs on acquiring a passive, on `/reload` (`test:load`) and on login (`tick`). Passives never enter
  `test.job.skill_order`, the list the skill bundle and the battle skill lists are built from. Those lists and the
  entry points (`job/skill/use`, `battle/action/job_skill/cast`) still skip or refuse any node whose current kind is
  `stat_bonus` (`job/skill/is_active`), so a sheet change or an old marker item can't cast one. `job/skill/use` also
  refuses a node the player no longer has.
- **Unique skills** (`passive:1b` job skills): a kind with a primitive file in `job/skill/passive/` (or a composite
  kind grouping multiple primitives in `job_passive_effects` / ユニークスキル効果, emitted as `effects:[{kind,params}]`
  and run in order by `job/recalc_bonus/trait_effect_loop`) is a rule change, not an action (`is_active` is 0). `recalc_bonus`
  zeroes the marks and calls each acquired skill's effect(s):
  - `split` 分裂弾 sets `test.job.split`. A projectile of that owner that hits an enemy or a block (not at range end) becomes
    `multi_shot + 1` children (`projectile/split/`): a `magic_fan_angle` fan around the flight (enemy) or the way back
    (block), half range, tagged `split_child` (never split again). They copy the parent's data (chain, uid, homing,
    periodic) and retain its root. The enemy that was hit goes in `test.magic.skip`: children don't hit it, and homing
    skips it (`homing_skip`). Turn-based, `skill_cast/apply_projectile` adds `multi_shot + 1` hits on random living
    enemies of the battle (`split_hits`, rng `split_target`).
  - `blood_cost` sets `test.job.blood_rate` (`1..200000` %). `status/mp/spend` then pays with HP (`spend_blood`,
    cost × rate %, refused below 1 HP), so casts, upkeep, job skills and procs all follow. `magic/pay` adds no burnout.
    `compose_big` pins mp_max and MP at 0, `consumable/can_use` refuses `heal_mp`, and `restore` refuses MP.
    `status/mp/short` prints the shortage (HP or MP).
  - `stat_scale` (`from`, `to`, `rate` in integer %, `1..200000`) appends `{from, to, rate}` to the player's
    oh_my_dat `.test.job.scales` and tags `job_stat_scale` (both cleared in `recalc_bonus`). `status/passive` /
    `status/passive/big` compute the base passive `P_base` (`status/passive/base*`, gear + job + level without scales
    or buffs), then `status/scale/` adds `floor(P_base(from) × rate / 100)` once per matching rule into `P` (refreshing
    `status/gear` for `from` first so update order does not matter; never chains/loops, and sees pre-zero `mp_max`).
    Reusable both directly from the `職業スキル` sheet and inside `job_passive_effects` composite definitions.
  - `blood_pact` 血の契約 is defined in `job_passive_effects` as `blood_cost` (`rate=100`) + `stat_scale`
    (`from=mp_regene; to=hp_regene; rate=100`).
  - `stat_zero` (`stat`) tags `job_zero.<stat>` (removed in `recalc_bonus`); `status/compose` / `compose_big` then pin that
    stat's published value at 0 (`status/compose/zero`), whatever gear, jobs or buffs add. `stat_scale` still reads the value
    before zeroing.
  - The 分裂弾 node is the composite `arcane_split` = `split` + `stat_zero` (`stat=divergence`): burnout no longer decays
    by itself (that decay only runs in real time anyway).
  - 狂戦士 `berserker` (warrior Lv5, conflicts with paladin): its 捨て身 is the composite `reckless` = `stat_zero`
    (`stat=def`) + `stat_scale` (`from=def; to=atk; rate=200`).
  - `shield_aura` (`crit_damage`, `effect_damage`: display-unit integers) tags `job_aura` and sets
    `test.aura.give.<stat>` (×100). Every second `tick` runs `shield/aura` on each player: the givers are the same battle's
    players in turn-based battle, else those not in battle within `asset.config.aura_radius`, self included, the largest
    value wins. `test.aura.<stat>` = give × min(shield ÷ max HP, `aura_cap` %), and a changed one is rebuilt
    (`status/refresh`). `status/passive` adds it to P for the stats in `asset.aura_stat` (not to P_base, so `stat_scale`
    never reads it). The 聖騎士's 守護の加護 `guardian` is this; its 守りの光 `aegis` is `kind:magic` with the recipe
    `paladin_aegis` (範囲 + シールド, `shield.ref=def`).
- **Job skill cooldowns**: any kind's params may hold `cooldown_sec`. `job/skill/cd/check` refuses with あとN秒 (real time,
  `data.<job>.cd.<id>` = game time) or あとNターン (battle: `cd_turn.<job>.<id>` against the player's own turn count
  `test.job.turns`, 10 s = 1 turn, cleared on return). A handler calls `cd/start` only when it succeeded. Kinds `restore`,
  `burnout_reset`, `party_buff` (`target` `all` = everyone within `radius`; `one` = the looked-at ally in real time, and
  in battle the target picker in ally mode, `data.turn.pick_ally`, `pending_target_action` 5 →
  `job/skill/party/battle_resolve`).
- **Level bonuses** (`test.level_bonus.<stat>`, added right after `test.job_bonus` in `status/update`): the common,
  job-independent growth `asset.level_growth.<stat>` (the プレイヤー初期値 tab's レベル成長, generated
  `init/asset/status/generated/growth`) × max(`test.status.level` − 1, 0), rebuilt from zero by `status/level_bonus`.
  It runs inside `job/refresh_bonus` (reload, login, passives, job reset) and from `status/regene/` whenever
  `test.level_bonus.level` (the level it was built for) differs from the current level, so a multi-level jump is built
  once at the final level and players from before the feature get it too. It never heals HP/MP.
- **Jobs dialog** (`job/ui/`, menu button ジョブ; see "Player dialogs"). There is no Job station any more; `station/tick`
  removes a leftover one with its barrel (`station/gone/job`).
  - `list` shows one button per job: `<名前> Lv.N` (job color; tooltip: skill points) opens `tree {job}`, a locked one is
    `<名前>(未解放)` (yellow when `job/requires_check` passes, else gray; tooltip: the required jobs) and unlocks it
    (`unlock` → `job/unlock`).
  - `tree` shows skill points and one button per skill: `<名前> [済]` green, yellow when `job/skill/eligibility_check`
    passes, else gray. The tooltip is the passive's `lore`, then for a skill not taken the level, the cost and each
    prerequisite (green met, red not). A button runs `acquire` → `job/skill/unlock`.
  - スキルをリセット opens a confirmation (`reset_ask`: the skills that go and the points after) whose リセットする runs
    `reset_do` → `job/reset/run {job}`. `run` empties that job's `skills`, sets `skill_point` to level − 1 (the total
    ever earned, never derived from current costs), drops that job's `skill_order` entries, then `refresh_bonus` and
    `bundle/rebuild`.
  - A job's 前提 may list researches as `research:<id>` next to `warrior=5` (`asset.job.jobs[].research = [{id}]`):
    `job/requires_check` also needs each `test.research.done.<id>` (`research_check_loop`), and the locked button's tooltip
    shows 研究: <名前> green or red (`job/ui/research_line`). 大魔導士 and 血魔術師 need `archmage_study` / `blood_study`.
  - Jobs with a 競合 (`conflicts`, symmetric) can't both be unlocked (`job/requires_check`; tooltip 競合: <名前>). 職業を手放す
    (`job/ui/abandon_ask` → `job/abandon/run`) removes the job's level, exp, skills and points and locks it again; refused
    while another unlocked job requires it.
  - Unlocking, acquiring and resetting are refused in battle (`test.battle.id` ≥ 1), with 戦闘中はできない on top.
- **Magic**: `init/asset/magic/{types,effects}.mcfunction` register the catalog; `asset/magic/type/<t>`
  and `asset/magic/{effect,status}/<e>` hold the per-id logic. Each element's `cost` and `params` (speed,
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
  `crafter/stage_link` and the 魔法台's hint). A 一定間隔 link also needs a 組み合わせ link row, or the stage is invalid.
  - **Crafting**: the 魔法台's ordered `build` is split at links into stages (`magic/table/calc` → `magic/recipe/compile` →
    `stage_loop` / `stage_close` / `stage_assemble`). Each stage is built and validated like a whole magic used to
    be. The item keeps stage 1 as today's status, plus `chain: [{link, link_params, stage}]` and a `uid`
    (`#magic_uid`). A magic without links is unchanged.
  - **Stage rules** (`magic.loot.invalid`):
    - a stage needs a delivery
    - a 設置 (`place`) stage is `place` alone and must be followed by a link
    - effects' `requires_type` must be inside the same stage

    Every rule breaks through `crafter/stage_bad {why, add}`, which keeps only the first reason as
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
  (`crafter/build_effect_entry` sets one per processed element), so a rule may name `fire`/`heal` too. `emitter` is
  `any` / `player` (the player cast this stage) / `source` (a device or a flying projectile started it) — that is how
  one element set becomes a view-following fan from the hand but a horizontal 360/N spread from a turret.
  `magic/combo/match` is the single matcher, shared by craft validation (`crafter/stage_combo`), the 魔法台 preview and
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
    `field/periodic_setup`) counts in `test.periodic.timer`, because its `test.device.timer` is the pulse, and fires
    before `field/tick` loads its own stage into `magic.player`. `chain/next` only
    reads the carrier's `data.chain`, so every activation starts a fresh copy of the rest of the chain. **Everything
    after a periodic link is free** — excluded from the quote (`#periodic_seen` in `crafter/stage_close`) and never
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
  puts `magic.player.arc = {count, radius, rate}` on the shot as `data.arc`. When it hits an enemy, `move_body` tags the
  enemy `arc_hit`, and `magic/arc/jump` records its serial in `data.arc.hit`, makes it `test.magic.skip`, and, while
  `count` ≥ 1, turns to the nearest living enemy within `radius` that is not in `data.arc.hit` and not in battle. It then
  lowers `count`, scales the six element damages to `rate` % (`magic/arc/scale`), resets `test.time` and moves a homing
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
- **Game data is generated from a Google Sheet** by `tools/datasheet/generate.ps1`
  (PowerShell 5.1; run `generate.cmd`, or `generate.cmd -Offline` to use `tools/datasheet/data/*.csv`).
  **Balance numbers belong in the sheet, not in function literals** — when adding a feature with tunable
  values, add them to a tab (or `params`) and read them via macro args/storage.
  - Tabs are configured across spreadsheet files (`config.json` `sheets.<file> = {sheet_id, tabs:{<key>: gid}}`; the old
    single-file `sheet_id`/`tabs` still works as a fallback):
    - common: stats, items, tools, drops, constants, player base stats, recipes
    - equip: weapons, forge recipes, armor/accessories, series, 4-piece effects, workshop recipes
    - battle: enemies, enemy gimmicks, enemy level growth, jobs, job skills, magic values, element combinations, action recipes,
      special material effects, buff values
    - industry: mines, veins, refining main / by-products, pre-processing by-products, fuels, machine casings
    - field: gathering kinds, fishing spots, magic crops, scans, researches, NPCs, dialogues, quests,
      quest stages, shops

    A tab without a gid is not downloaded; its local CSV is used. Downloaded CSVs are written to `data/` only
    when validation passes, so a stale sheet never overwrites newer local CSVs.
  - **Merged tabs** (`$Merged` in the script):
    - アイテム `items`: 種類 素材/触媒/特殊/型紙/エッセンス → materials, 原石 → ores, ルーン → runes, 消耗品 → consumables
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
    the factory, vanilla elsewhere), `data/minecraft/loot_table/blocks/<block>.json`, the four vanilla crops' blocks (see "Farming"), and **vanilla fishing,
    `data/minecraft/loot_table/gameplay/fishing.json`** (see "Fishing"). JSON can't carry the
    header, so **stale ones are not deleted: remove them by hand** when a vein or casing is removed or its block
    changes (the script lists the ones it wrote). Never touch the hand-written `red_shulker_box.json` or the
    machines' hand-written ones (dropper, dispenser, cores; see "Machines"); the script refuses a vein ore or
    casing block that is one of the machine blocks. The block tags `data/test/tags/block/mine_ores.json` (`#test:mine_ores`, every
    vein's ore block) and `machine_casings.json` (`#test:machine_casings`) are also generated, but rewritten
    whole on every run, so they never go stale.
  - Registries that keep their structure hand-written and only get numbers merged in from the sheet:
    `init/asset/magic/{types,effects}` (+ `magic/generated/values`), `init/asset/buff/buffs`
    (+ `buff/generated/values`). Constants are `asset.config.{turn_time,turn_warn,enemy_delay,accessory_limit,machine_fuel_max,factory_*,enemy_drop_per_level,equip_rare*,flee_grace,shield_cap,aura_radius,aura_cap}`.
    Player base stats are set by `init/asset/status/generated/base` (from `vanilla` on first join, and for
    everyone online on every `/reload`).
  - The script validates everything before writing anything:
    - stat types against the ステータス tab rows that have a `成長` (also rune stats)
    - effect `kind`s against the files in `equip/effect/` (4-piece), `consumable/effect/` (consumables,
      which also need `consumable/lore/<kind>`), `job/skill/handler/` (job skills, except the passive `stat_bonus`, whose params must be job-growth stats
      with values > 0), gimmick ids against
      `battle/enemy_ai/gimmick/`, and required `params` against that file's `$(…)` names (magic: the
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

    So adding a stat type, an effect kind or a skill kind needs no script change. Columns are documented in
    `tools/datasheet/README.md`; `tools/` is outside `data/`, so the game ignores it.
  - **Items that vanilla mechanics must not use (materials, ores, staged ores, ore tokens) all share one base
    item and get their look from `minecraft:item_model`.** Vanilla crafting, smelting, fuel, composting,
    brewing and dispensers look only at the item id, never at `custom_data`, so a material on `copper_ingot` or
    `bone` would craft into nuggets or bone meal. The base is the script's `$CommonBaseItem`
    (`minecraft:recovery_compass`, checked against the 26.3 and 26.4 jars: no recipe uses it, its only tag `compasses`
    is used by no data, and it isn't fuel/compostable/brewable/usable/placeable and stacks to 64). The アイテム
    tab's 見た目 column only chooses the look.
  - Materials (`asset.material.<id> = {item, model, name, role, data}`, roles material/catalyst/special/pattern/essence)
    are built by `test:item/material/build {id}` and handed out by `test:item/material/give {id,count}`
    (straight into the inventory, not through `test:loot/give`, whose `tooltip_display` would stop them
    stacking). Enemy drops and the debug menu both use it, so dropped and given materials stack.
    Special materials' effects are code (`craft/weapon/forge/craft`,
    `asset/weapon/`). Essences (`エッセンス`, from magic crops) carry `data.essence:{kind}` instead of
    `test.material.kind`, so the forge and workshop reject them; they are reserved for a future crafter.
  - Weapons are declared at `asset.<id>` and built by `test:asset/weapon/sword/apply {material:<id>}`
    (used for wands too).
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
    battle clears the queue (`equip/proc/clear_queue` in `return_member*`).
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
      slot and sets `test.equip.has_watch`; `tick` → `equip/proc/watch/check` → `watch_below` compares
      every tick (HP also drops from poison etc., so not inside `damage/`). The tag `equip_below.<id>`
      blocks repeats while below the line.
- **Mining** (pickaxes, mines, veins, ores). Players are in adventure mode, so terrain can't be broken; only
  the veins' ore blocks can, through the pickaxe's `can_break`. A mine is only a place (area, entrance, reset
  interval). A vein is a reusable kind (one ore block → one ore kind, required rank, rarity weights, and a
  shape structure) placed anywhere by **vein markers**: invisible marker armor stands tagged `mine_vein` with
  `data.vein = "<vein id>"`. A marker belongs to whichever mine's area contains it. The two maps share terrain
  and coordinates, so markers are placed once for both: `debug/spawn_vein {id}` puts one at the block corner
  under you in **both** `test:action` and `test:turn`. A vein's spawn egg (`mine/egg/give {id}`,
  `custom_data.test.egg:"vein:<id>"`, the debug menu's [エッグ]) does the same at the block in front of the face it
  is used on (`trigger/place` → `mine/egg/place`). Both go through `debug/vein_put` (coordinates passed as numbers to `debug/vein_place`;
  an existing marker at that spot is kept if it's the same vein, replaced otherwise), and `debug/remove_vein`
  removes within 2 blocks in both. The other map is usually unloaded, so these (and `debug/check_veins`) do
  nothing and offer `debug/mine_load {mode:add|remove}` (forceloads every mine area in both maps; saved with
  the world, so turn it off afterwards) when a spot isn't loaded (`debug/vein_loaded`).
  - Registries (generated from アイテム (原石 rows) / 鉱山 / 鉱脈 / 道具 (`pickaxe` rows)): `asset.ore.<id> = {item, name}`,
    `asset.mine.<id> = {name, area:{x1,y1,z1,dx,dy,dz}, entrance:{x,y,z}, interval}`,
    `asset.vein.<id> = {block, ore, rank, weights:[{rare,weight}], weight_total, structure}`,
    `asset.pickaxe.<id> = {item, name, rank, speed, blocks}` (`blocks` = the ore blocks of every vein whose
    rank ≤ the pickaxe's, computed by the script), plus `asset.{ore,mine,vein,pickaxe}_ids`.
  - Pickaxe: `item/pickaxe/build {id}` sets `custom_data.test.pickaxe {id,rank}`, `can_break {blocks}`,
    `tool {rules:[{blocks,speed,correct_for_drops:true}]}` (needed: vanilla ores drop nothing without the right
    tool tier, whatever the base item is), `unbreakable`, and hides those in `tooltip_display`. Given by
    `item/pickaxe/give {id}`.
  - **Each vein's ore block is used only for that vein, inside its mine.** The script overwrites that block's
    loot table for the whole map with one token item (`custom_data.test.ore_token:"<vein id>"`, the ore's look
    and name).
  - Ores, staged ores and tokens use the common base item (`asset.ore.<id>.item` = `minecraft:recovery_compass`,
    see Materials); the look comes from `minecraft:item_model` = the アイテム tab's 見た目 column
    (`asset.ore.<id>.model`).
  - Token → ore: `cache/update` runs `mine/token/convert` **before** copying `player_data` (so `equip/recalc`
    sees the result). Per vein id it `clear`s the tokens, rolls each one's rarity (rng key `ore_rarity`,
    1..`weight_total`, walking `weights`), and gives the ores per rarity with `item/ore/give {id,rare,count}`.
    Ores are `custom_data.test.ore = {kind, rare}` only (`item/ore/build {id,rare,stage}` with stage 0; name color = rarity, 3–5 like
    equipment), so equal ones stack. `item/ore/give` inserts directly (not `loot/give`, whose
    `tooltip_display` breaks stacking) in stacks of 64 and drops what didn't fit at the player's feet:
    `loot give` silently loses overflow, so it compares the count before/after with `clear … 0`.
  - Reset: every second `mine/tick_second` checks each mine in `test:action` and `test:turn` separately
    (`storage test: mine_state.<action|turn>.<id> = {occupied, ready_at}`; `ready_at` is game time in ticks
    from `time query gametime`). When a mine goes from empty to occupied and `ready_at` has passed,
    `mine/reset {id,dim}` makes every vein marker inside the area place its vein's structure at its own
    position (`mine/place_veins` → `place_vein` → `place template <structure> ~ ~ ~`; files live in
    `data/test/structure/vein/`, saved with structure voids around the ore so tunnels aren't filled), moves
    players whose feet or head block is a vein ore (`#test:mine_ores`; standing in a torch, rail or water
    doesn't count) to the entrance (`mine/rescue`), and sets `ready_at = now + interval × 20`.
    The arena is never checked. Debug menu: `debug/reset_mine` resets the mine you're standing in regardless
    of the interval; `debug/mine_status` lists each mine's state; per-vein placement buttons,
    `debug/remove_vein`, `debug/show_veins {visible}` (name tags within 64), `debug/mine_load`, and
    `debug/check_veins`, which compares each mine's markers between the two maps (same selection as
    `place_veins`) and lists those present on one side only or with a different vein at the same spot, with
    buttons to fix each line (`debug/vein_fix_place` / `vein_fix_remove`).
- **Machines** (3×3×3 multiblock ore processing; `machine/`). Players build them in their factory plot (see
  "Factory"; survival there), feed them with hoppers, and they turn ores into materials. They never run in
  `test:arena`, and only while their chunk is loaded (factory plots are always forceloaded; machines built
  elsewhere before the factory existed keep running but no new ones can be placed outside it).
  - Shape: the core is the center of a 3×3×3 cube; each of the 26 shell positions (`asset.machine_shell`,
    offsets `{x,y,z}` from the core, checked with `positioned ~x ~y ~z`, no facing) must be a casing, an input
    port or an output port. All casings must be the same kind; at least one input and one valid output port.
  - Blocks (tags in `data/test/tags/block/`): input ports `#test:machine_inputs` (dropper; hoppers feed
    them), output ports `#test:machine_outputs` (dispenser; its own inventory is the buffer, and it pushes
    into the container its `facing` points at, set when placed; a port facing into the machine doesn't
    count), cores `#test:machine_cores` (never a furnace-like or hopper-fed block), and casings
    `#test:machine_casings` (generated). **Machine blocks may be used anywhere on the maps** (decorations
    included): the action/turn maps are adventure, and the casing/port loot tables only drop the named part
    when broken inside the factory (`location_check` on `dimension: test:factory`; vanilla drop elsewhere).
    **Only the cores' loot tables are overridden for the whole map** (they drop nothing, even when blown up),
    because breaking a core is how a machine returns its egg.
  - Casings (sheet tab 筐体, generated `init/asset/machine/generated/casings`):
    `asset.casing.<id> = {block, name, speed, by_bonus, fuel_use}` + `asset.casing_ids`, and the item
    `asset.machine_item.casing_<id>`. `speed` = progress per second in % (100 = the machine's `time` seconds),
    `by_bonus` = % added to every by-product chance, `fuel_use` = fuel per process in % (100 = one use).
  - Items: `asset.machine_item.<id> = {item, name, kind}` (`init/asset/machine`: port_in 搬入口, port_out 搬出口,
    wrench; casings are added by the generated file; hoppers are plain vanilla), built by
    `item/machine/build {id}` and given directly by `item/machine/give {id,count}` (not `loot/give`). `place`
    items carry only custom_data and a name (no `can_place_on`: the factory is survival). Their blocks' loot
    tables (hand-written `dropper`/`dispenser`, generated for casings) drop, inside the factory, the same item
    with **exactly** the same components, or they won't stack — change both together. The wrench has `tool`
    (`#test:machine_breakable`, `correct_for_drops`: in survival, droppers and metal blocks drop nothing
    without the right tool) and is unbreakable; no `can_break`.
  - Registry (hand-written, `init/asset/machine`): `asset.machine.<id> = {name, core, kind:"pre"|"smelt",
    stage?, stage_prefix?, stage_model?, time}`; the machine kind is decided by the core block only.
    `init/asset/machine/stage_*` builds `asset.ore_stage.s<stage> = {prefix, model}` from the `pre`
    machines. The script reads the `kind:"pre"` ids from this file to validate the 前処理の副産物 tab.
  - Placing: `machine/give_egg {id}` (like `station/give_egg`) → `trigger/place` → `machine/place`: the egg's
    spot is the bottom center, so the marker (armor_stand, `tag=machine`,
    `data.machine = {id, processing?, label, casing, ghost}`, number `test.machine.id`) moves one block up to
    the core's center, and the core is placed if it is in `test:factory` and its own block is air; otherwise
    the egg is returned (機械は工場の中の空いた所に置く). Before that, `trigger/place` → `machine/place/locked` returns the egg
    (未研究) unless the placer has `test.unlock.machine.<id>` (see "Research"; `debug/spawn_machine` skips it). Outside the factory (adventure) the egg can't even be
    used on a block. A `text_display` passenger (`machine_label`) shows
    `<name> [<state>] 燃料 <n>`.
  - Every second (`tick` → `machine/tick_second`): no core (broken with the wrench) → drop the egg and the
    item being processed and `pending`, remove the ghosts, disappear. Then `machine/shape/check` walks the shell (missing
    positions, mixed casings, input ports, output targets) and `machine/ghost/update` shows ghosts:
    `block_display`s (`tag=machine_ghost`, owner in `test.machine.id`, block state written as `{id:"…"}` —
    `{Name:…}` doesn't parse in 26.3) of the found casing (else the first casing) at missing spots while a
    player is within 16 blocks. States: 未完成 / 筐体が混在 / 搬入口なし / 搬出口なし (progress kept), else
    `machine/run`:
    1. sort every input port (`port/sort*`): fuel (`asset.fuel`) is absorbed at once into `test.machine.fuel`
       (×100; up to `asset.config.machine_fuel_max` × 100, the rest stays in the port); ores the machine takes
       stay; anything else (non-ores, tokens, an ore whose stage isn't exactly `stage − 1` for `pre`) goes to
       the outputs, so hopper lines never clog.
    2. if processing, add the casing's `speed` to `test.machine.progress` (×100); at `time × 100` finish.
    3. if idle and an input port holds an ore: needs `fuel_use` stored fuel (else 燃料切れ), subtracts it and
       moves one ore into `data.machine.processing`.
    4. everything produced (and ejected) is put into the output ports' own inventories (`port/out/place_all`,
       starting port rotated by `test.machine.out_rr`, next port when full). What fits nowhere is kept in
       `data.machine.pending`; while it exists the machine doesn't progress or start (搬出口がいっぱい).
    5. each output port pushes its contents into the block its `facing` points at, if that is a container
       (`port/out/push_all`, up to 16 items per port per second); otherwise they stay in the port.
    Items are inserted one at a time with `loot insert ~ ~ ~ loot {pools:[…set_components…]}` (`port/out/insert_one`):
    an inline loot table works in any dimension, and one item at a time tells via the result whether it fit
    (`loot insert` silently discards what doesn't).
  - Stages: `pre` machines output the same ore with `stage + 1` (`item/ore/build {id,rare,stage}` → name
    `<stage_prefix><ore name>`, look `stage_model`; `custom_data.test.ore = {kind, rare, stage}`), always one,
    plus by-products from `asset.pre_by.<machine>.<ore>` (rng key `pre_by`). A pre machine accepts only stage
    `its stage − 1`, so passes can't be repeated; add a 3rd-stage machine with `stage:2`. The smelter
    (`smelt`) accepts any stage and rolls `asset.refine.<ore>`: one main product by weight
    (`weight + weight_rare × (rare − 1)`, rng `refine_main`, count `count + count_stage × stage`) and each
    by-product row independently (`chance + chance_rare × (rare − 1) + chance_stage × stage` % + the casing's
    `by_bonus`, rng `refine_by`). Results are logged with `debug/log`. Materials come from
    `item/material/build`.
  - Generated (sheet tabs 精錬の主産物 / 精錬の副産物 / 前処理の副産物 / 燃料): `init/asset/refine/generated/{refine,fuels}`.
    Fuel is matched by item id only.
  - Debug menu 機械: one button per casing, ports/hoppers/wrench, each machine's egg and
    `debug/spawn_machine {id}` (core one block above your feet), coal, and `debug/machine_status`
    (label with state and fuel, casing, progress, item being processed for machines within 16).
- **Factory** (`test:factory`, 工場; `factory/`): a void dimension (`data/test/dimension/factory.json`: flat,
  one bedrock layer at y=-64, biome `minecraft:the_void` so nothing spawns, no structures) where each player
  has their own plot to build machines in survival.
  - Plots: a player's number is `test.factory.plot` (1, 2, …; `factory/assign` takes `#factory_next` on the
    first visit and never changes it). `factory/plot_area {n}` → `factory_work.plot = {n, x0, z0, x1, z1,
    floor, wall, ceil, cx, cz}`: plot n's corner is (n × `factory_plot_spacing`, 0), size `factory_plot_size`
    (a multiple of 16, so a plot is whole chunks), floor `factory_floor_y`, buildable up to `factory_top_y`
    (all in `asset.config`, sheet tab 定数).
  - `factory/ensure_built` (macro on the plot) forceloads the plot's chunks in `test:factory` (kept forever,
    so machines and hoppers run while nobody is there), and once they are loaded (`execute if loaded`; not in
    the same tick as the forceload) fills the bedrock floor and the barrier walls (the plot's outermost ring,
    so 46×46 inside) and ceiling, recording `storage test: factory_state.built.p<n>` (never wiped by init).
    Returns 1 when built, 0 when still waiting.
  - Key 工場の鍵: a clock with `custom_data.test {right_click:true, factory_key:1b}`, `consumable` (as the
    status check item) and `item_model` trial_key (`debug/give_factory_key`). `trigger/right_click/mainhand` →
    `factory/key` (ignores repeats within 20 ticks via `test.factory.cooldown`, since holding right-click fires
    every tick) → `factory/use`: refused in battle, while downed, in `test:arena`; in the factory →
    `factory/leave` (back to the position/rotation/dimension saved in the player's oh_my_dat
    `factory_return`, or `factory_return_x/y/z` in `test:action` if none); elsewhere → `factory/enter` (save
    the position, assign, tag `factory_going`, `factory/go_try`; `tick` retries `go_try` every tick until the
    plot is built, so nobody lands in empty air).
  - Game mode: `tick` sets adventure → survival inside `test:factory` and survival → adventure everywhere
    else (creative/spectator untouched), so respawning or relogging elsewhere also switches back.
  - Debug menu 工場: key, `factory/use` (go / return), `debug/factory_info` (number, corners, built,
    `forceload query`), `debug/factory_goto {n}` (any plot, for creative).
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
- **Farming** (`crop/`, `farm/`).
  - Normal crops: the script overrides `blocks/{wheat,carrots,potatoes,beetroots}.json` (作物 rows of the ドロップ tab →
    `init/asset/crop/generated/crops`, `asset.crop.<block> = {drops:[{item,min,max}]}`): when mature
    (`match_block` with the max `age`) one token (`custom_data.test.crop_token:"<block>"`), otherwise the vanilla
    young drop (seed/carrot/potato). `cache/update` → `crop/token/convert` clears the tokens and rolls each row's
    count (rng `crop_drop`). Growth itself stays vanilla (random ticks, bone meal): an accepted exception to the
    rng rule. Other crops (melon, pumpkin, sugar cane, …) keep vanilla drops. Tokens only convert in a player's
    inventory (one picked up from a chest/hopper converts then).
  - Magic crops (sheet tab 魔法作物 → `init/asset/crop/generated/magic_crops`): `asset.magic_crop.<id> = {name,
    seed_item, seed_model, block, ages, last, step, essence, min, max, seed_chance}`; `ages[stage]` is the
    borrowed vanilla crop's `age` for the look, `step` = ticks per stage (成長時間 × 20 ÷ (段階数 − 1), so the
    whole growth takes 成長時間). They are entities, not crop blocks, so random ticks, bone meal, water and
    trampling can't grow or break them: an `interaction` (`tag=magic_crop`, `data.crop = {id, stage, next_at}`
    with `next_at` in game time) and a `block_display` (`tag=magic_crop_display`, at the block corner).
  - Seeds (`item/magic_seed/build {id}`, `custom_data.test.magic_seed`, `consumable` like the status item)
    are planted by right click (`trigger/right_click/mainhand` → `farm/plant`, ray from the eyes, 5 blocks):
    only in `test:factory`, on farmland with air above and no magic crop there, and only once researched
    (`test.unlock.crop.<id>`, else 未研究; see "Research"). `item_used_on_block` doesn't
    fire for an item without a use behavior, hence the right-click trigger.
  - Growth: `tick`'s 1-second clock → `farm/tick` for crops in `test:factory` (plots are forceloaded): if the
    block below isn't farmland any more the crop pops its seed (`farm/pop`); otherwise `farm/grow` advances
    every elapsed stage at once.
  - Right click (`gather/interact`, same `trigger/gather` advancement and UUID match as gathering points) →
    `farm/harvest`: not mature → `あと X分Y秒`; mature → essence (rng `crop_yield`, min..max) and, with
    `seed_chance` % (rng `crop_seed`), one more seed, then back to stage 0 (no replanting). Left click
    (`trigger/crop_hit`, `player_hurt_entity` on an interaction → `farm/attacked`, matched by `attack.player`)
    uproots it and drops its seed.
  - Debug menu 農耕: all magic seeds, vanilla seeds, all essences, nearby status, mature nearby.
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
  - `ui/dialog/lines` joins a list of text components with line breaks (for a tooltip or a body).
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
    - every known element as a plate button (`magic/table/elements/list` → `el_btn`), kind by kind in `asset.magic.kinds`
      order (only the chosen kind when filtered), a new row per kind. A press adds it at the end; the hover is the name,
      the element's `desc` (the 魔法の数値 tab's 説明) and its kind. What can't attach now is dark gray but still clickable:
      a link whose `after` misses the last stage's form (`magic_table.form`, from the walk in `line`), and a 2nd delivery
      in the last stage (`#mt_del`).
  - Body clicks register their command like buttons do (`ui/dialog/cmd` → `ui_work.click`, a `run_command` of
    `/trigger test.ui.dialog`, which needs no confirmation).
  - Buttons, width 110: 作成する, 外す (a screen of `× <icon> <要素>` buttons) and 全て消去, always shown and dark gray when
    they can't do anything.
  - Kinds (`asset.magic.kinds` in `init/asset/magic/types`: 形 / 修飾 / つなぎ / 効果) come from each element's `kind`, not
    its `role` (範囲 is a modifier by role but also works alone, so it is listed as 形). Each kind has its own plate shape.
  - Icons are resource-pack glyphs (`icon:""` in the registries). See "Resource pack" below.
  - Every button first checks for a table within 6 (`magic/table/near`). 作成する drops the item at the player's feet
    (`loot.context` "give") and empties the build.
  - There is no naming slot: players rename the made magic on an anvil.
  - A table from the barrel days is re-entered by `station/gone/mode` (its `main` is not `magic/table/tick`); `enter`
    drops whatever was in slot 23 (the old naming book) on top of the barrel and removes the old `data.crafter_ui`.
- **Research** (`research/`, a Dialog `research/ui/` opened from the player menu, see "Player dialogs"). Players scan things to gain
  knowledge, then research entries that unlock content. Everything is per player, in oh_my_dat:
  `test.research.knowledge.<element>` (the 6 elements physics/fire/water/wood/metal/earth; an amount that only
  grows, used as a threshold, never spent), `test.research.scanned.<scan id>`, `test.research.done.<research id>`,
  and the unlocks (below). Research costs skill points only.
  - Registries (sheet tabs 観測 / 研究 → `init/asset/research/generated/research`): `asset.scan.<id> = {id, name,
    kind, target, knowledge:[{el, label, n}], gain}` and, for matching, `asset.scan_entity = [{id, sel}]` (enemies
    by tag, gathering points by `data.gather.type`, vanilla entities by type, in that order), `asset.scan_block =
    [{id, block}]`, `asset.scan_item = [{id, pred}]` (material / ore `custom_data` first, then vanilla item ids);
    `asset.research.<id> = {id, name, icon, cost, pre, scans, knowledge, unlock:[{kind, id, path}]}`;
    `asset.knowledge_types`. The script checks references, prerequisite cycles, duplicate scan targets, and warns
    when two researches unlock the same thing or a magic crop / machine has no research.
  - Scanner 観測鏡 (`debug/give_scanner`; `custom_data.test.scanner`, `consumable`, look `spyglass`): holding right
    click → `trigger/right_click/mainhand` → `research/scan/use` every tick. It rays 5 blocks from the eyes
    (`scan/ray`: an entity whose hitbox contains the point, else a non-air block), else the off-hand item, and
    matches the lists above. The same target for 20 ticks (`test.research.scan_start`/`scan_last`; a 2-tick gap or
    a new target restarts) finishes: first time → knowledge added, `調べた: <name> 火+2`; else `調べ済み`; not
    listed → `調べられない`. The item sets `entity_interaction_range` to 0 in the main hand, so right clicks on
    armor stands / interactions (enemies, gathering points, magic crops) reach the item instead of the entity.
  - Dialog: `research/ui/list` shows your knowledge and skill points, then one button per `asset.research_ids`,
    named `<name> [済]` / bright (all conditions met) / gray, with the conditions as its tooltip (cost, prerequisites,
    scans, knowledge `火 3/10`; green if met, red if not; `research/eval`). A button opens `research/ui/detail {id}`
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
  - Debug menu 研究: scanner, knowledge +10, scanned list and knowledge, research everything, reset (clears
    `test.research`, including `migrated`, and `test.unlock`; `test.magic.known` stays, so the migration runs again
    on the next list open).
- **Stations** (barrel GUIs with an armor_stand marker) share one driver, `station/`. Each is declared in
  `init/asset/station` as `asset.station.<id> = {name, color, icon, breakable?, modes:[{id, label, icon,
  craft? | main?, enter?}]}`; the per-feature folders only hold what a mode does:
  | station | modes |
  |---|---|
  | `smithy` 工房 | 武器 `craft/weapon/forge/craft` / 防具 `craft/equip/craft` |
  | `enhance` 強化台 | 強化 `craft/weapon/upgrade/craft` / 付与 `craft/equip_magic/craft` |
  | `magic` 魔法台 (breakable) | no barrel screen: a Dialog (see "Magic table"); its one mode only keeps the interaction (`magic/table/{tick,enter}`) |
  | `crafter` カスタムクラフター (breakable) | one mode, `craft/custom/{main,enter}` (see "Custom crafter") |
  | `enchant` エンチャント台 | one mode, `enchant/{craft,enter}` (see "Enchants") |
  | `smith` 鍛冶台 | 改造 `smith/modify` / 合成 `smith/fuse` (see "Smithing") |
  - Markers are tagged `station` with `data.station = {id, mode, main|craft}`; `tick` has one line for all of
    them → `station/tick`: re-place a missing barrel (or, if `breakable`, return a spawn egg via
    `station/give_egg` and remove itself), decorate (`station/decorate`), enter the mode
    (`station/enter_mode` clears UI items, copies the mode's function, sets the title `name [label]`, puts the
    mode button in slot 20 and, for `craft` modes, the lime button in slot 26, then runs `enter`), then
    run the mode: a `craft` mode is called when the slot-26 button is taken; a `main` mode runs every tick.
    `station/run/craft` tags whoever holds the taken button (cursor, inventory or off hand) `station_user` for the
    call, and a craft pays XP from and messages that player, never `@p`.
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
    repeated pulses never add stacks and only keep the time (`enchant/hit_buff_src_*`). A field also records whoever
    its pulse gave such a buff as a member with `ench:[…]` (`magic/field/member/ench_member`). Leaving, the field's end and
    the offline cleanup then remove the `ef<fid>` units too.
  - **Turn-based battle**: only weapons and equipment-proc magic carry enchants. Battle magic is built from the
    selection UI or job recipes, not from items.
    - `attack_resolve` puts the turn weapon's `test.ench` in `storage test: battle_ench`. `attack_hit` →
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
    reads. It also rebuilds `test.buff_on_hit` from the specials, at base + `growth` ×
    (lv − 1), then re-renders the lore and the name's level.
  - 改造 (`smith/modify`, one material, no XP): what the material does comes from the アイテム tab (`asset.material.<id>.modify`):
    - `element`: one element, each damage field keeping the highest value of the old elements
    - `reroll`: keeps the total `grow`, redistributes it with rng `substatus_regrow`, value = table × (1 + grow)
    - a special material: adds its effect, or raises its level up to the sheet's 上限. A right-click one adds another
      action, built like the 工房 does on a blank item (`smith/modify/special_action`).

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
  - Right click runs every action: `trigger/right_click/mainhand` → `action/weapon/use_all`. Actions after the first
    go through `action/weapon/use` with `weapon_use.entry`, which swaps in that action after `attack/prepare`, so each
    action prepares its own damage.
- **Custom crafter** (`craft/custom/`, station `crafter`): a workbench with fixed-shape recipes from the sheet's
  レシピ tab. **Everything that has no other way to be obtained is made here; to add a way to get something,
  add a recipe.** Town crafters are placed on the map (they re-place their barrel); in the factory one is placed
  from its egg (`station_egg:crafter`, itself a recipe) and breaking it returns the egg.
  - Screen: input slots 3–5 / 12–14 / 21–23, result slot 16, everything else glass panes. Inputs stay in the
    barrel like other stations' input slots.
  - Registry (`init/asset/recipe/generated/recipes`): `asset.recipe.<id> = {id, name, shape_text, mat_text,
    out:{kind,id,count}, pred, locked?, inputs}`, `asset.recipe_ids`, and the index `asset.recipe_index."<key>" =
    {recipe, need:[9]}`. A key is the 9 grid cells joined by `,` (`m:<material id>` for materials incl.
    essences, `v:minecraft:<id>` for items without `custom_data`, empty otherwise); the script inserts every
    position the shape can take in the 3×3, so a shifted shape matches and two recipes that coincide when
    shifted (even with different counts) are an error. Mirrored shapes are different recipes.
  - Matching (`eval`): build the key from the grid (anything else with `custom_data` never matches), look it up,
    then every cell's count must be ≥ `need`. Unlocked if the recipe has no `locked` (no research's 解放 lists
    it, so it's available from the start) or the nearest player has `test.unlock.recipe.<id>`. Craftable → the
    real item (`out/<kind>`, built like the debug givers; runes, consumables and eggs get `loot/give`'s
    `tooltip_display` so they stack with debug ones) is placed in slot 16; locked → a 未研究 barrier.
  - `main` every tick: compares slot 16 with what it placed (`data.crafter.show`, read back from the block so the
    comparison uses the saved form) and re-evaluates when the grid changed (`data.crafter.grid`). When the real
    result is gone (cursor, shift-click, anything; a partial take gives the rest to the player), `taken`
    re-evaluates: same recipe and enough → each cell loses `need`; otherwise (inputs pulled in the same tick)
    `reclaim` takes the result back with `clear <pred> <count>` (26.3's `clear` also reaches the cursor) and then
    from dropped items nearby. Items a player puts into slot 16 are handed back. A broken barrel's unclaimed
    result is killed in `station/gone/no_barrel` (`drop_kill`).
  - Eggs carry `custom_data.test.egg:"machine:<id>"` / `"station:<id>"` (`machine/build_egg`,
    `station/build_egg`) so `pred` can tell them apart. The factory key and scanner are built by
    `item/factory_key/build` / `item/scanner/build`.
  - Debug menu ステーション: crafter placement, [レシピ一覧] (`debug/recipe_list`), [全レシピの材料]
    (`debug/recipe_materials`).
- **Flags, conditions and actions** (the base for story branching).
  - Flags are integers: story flags (shared by everyone) at `storage test: story.flag.<name>`, personal flags at
    oh_my_dat `test.flag.<name>`. Names are free; the script warns when a condition reads a flag no action writes.
  - Condition and action strings (in 入口, 選択肢, 処理, 報酬) are **compiled by the script into functions**; nothing
    parses them at run time, so mistakes are generation errors:
    - Conditions go to `talk/generated/cond/c<n>` and return 1 when met (`;` means and): `story:` / `flag:<name>=|>=|<=<v>`,
      `quest:<id>=none|active|done`, `stage:<id>=<n>`, `research:<id>`, `has:<kind>:<id>*<n>`, `money>=<n>` (coins + bank),
      `bank>=<n>`.
    - Actions go to `talk/generated/act/a<n>`, run in order: `start:<quest>`, `story:` / `flag:<name>=<v>` or `+=<v>`,
      `give:` / `take:<kind>:<id>*<n>`, `money:+<n>`, `money:-<n>` (pays like a purchase), `coin:+<n>`, `exp:+<n>`.
    - Item kinds are the crafter's `出るもの` kinds: `give:` builds with `craft/custom/out/<kind>`, and `has:` / `take:` /
      deliveries / selling use the script's `Recipe-Out` pred.

    Every caller points oh_my_dat at the player first. The same string compiles to one function.
- **Money** (`money/`): coins are items (`item/coin/build {value}`, common base item, `custom_data.test.coin` 1 / 10 / 100,
  copper / iron / gold nugget look, `asset.coin`); the bank is the score `test.money`. Dying drops coins only.
  - `money/coins` and `money/total` return the coins carried, and coins + bank.
  - `money/give_coins {n}` drops the largest coins first at the player (also used for change and withdrawals).
  - `money/pay {n}` returns 0 if coins + bank are short. Otherwise it clears all coins, takes the rest from the bank
    and gives change back in coins.
  - `money/add {n}` adds to the bank, and `money/show` prints `口座 1230G(+50)` on the action bar.
  - Quest rewards pay in coins; sales go to the bank. Deposits and withdrawals only happen at the bank.
- **NPCs** (`npc/`; sheet tab NPC → `init/asset/npc/generated/npcs`): `asset.npc.<id> = {id, name, kind, body, x, y, z,
  yaw, role, shop, counter?, entry?, hooks?}`.
  - Placed in both `test:action` and `test:turn` at the same coordinates, self-healing like gathering points
    (`npc/place/*` every 5 s; a changed definition re-places). Each NPC is two entities:
    - the body (`summon <kind> ~ ~ ~ <body>`: a mannequin with `profile` / `immovable`, or a villager with `NoAI`
      and empty `Offers`; `tag=npc_body, npc.<id>`)
    - an interaction slightly larger than the body that takes the right click (`tag=npc_i, npc.<id>`, plus
      `npc_counter` for shopkeepers and bankers; `data.npc.def` holds the definition)
  - Bodies turn to the nearest player within 6 (`rotate … facing entity`) and back to `yaw`.
  - Right click → `trigger/gather` → `gather/interact` → `npc/interact`: first the quest hooks for that NPC
    (`quest/generated/npc/<id>`), then the entry (`npc/generated/entry/<id>`, the first `条件 => ノード` that holds).
  - Roles:
    - `talk`: right click talks.
    - `shop:<店>` / `bank`: looking at the NPC puts that screen's minecart at the player's head, so a right click opens
      it. Sneaking hides the cart, so Shift + right click reaches the NPC and talks (only if it has an entry).
- **Dialogue** (`talk/`; sheet tab 会話): each node compiles to `talk/generated/node/<id>`, run as the player at the
  NPC (`talk/goto`).
  - The node runs, in order:
    1. A 全員 node first checks that the whole party (every online player) is within 16 (`talk/party_ready`) and shows
       its text to everyone near.
    2. `talk/begin` bumps `test.talk_seq` and clears the choices.
    3. It prints a blank line and `[speaker] text`.
    4. It runs its action.
    5. It shows the buttons: `[次へ]` or the choices whose conditions hold, via `talk/btn {i,label,node}`, only to the
       speaker.
  - A button runs `/trigger test.talk set <seq×10+i>`. `talk/press` acts only if `seq` is current, `test.talk.opts.o<i>`
    exists and the NPC is within 8, so old buttons do nothing.
  - State: oh_my_dat `test.talk = {npc, node, opts}` and `tag=talking`. It ends when there are no buttons
    (`talk/finish`) or the player is more than 8 away (`talk/range`, every second).
- **Quests** (`quest/`; sheet tabs クエスト / クエストの段階 → `init/asset/quest/generated/quests`): `asset.quest.<id> =
  {id, name, main, desc, last, reward?, stages:{s<n>:{goal, count, desc}}}`.
  - State `{state: none|active|done, stage, count}`: subs in oh_my_dat `test.quest.<id>` (per player), mains in
    `storage test: story.quest.<id>` (shared). Read and written via `quest/st_get` / `st_set`.
  - `quest/hit/hit {id,stage,need,add}` → `advance` → `complete`, which runs the reward action, for everyone on a main
    quest (`complete_main`, which then points oh_my_dat back at @s). `notify` shows `名前: 説明 1/3` with a sound.
  - Where stages advance (generated hooks):
    - `kill`: `quest/generated/kill`, from `battle/reward/grant`, so it works in and out of battle. A sub counts for
      every recipient, a main once.
    - `deliver` / `talk`: `quest/generated/npc/<npc>`, before the dialogue; a delivery `clear`s the items.
    - `reach`: `quest/generated/reach` every second, in both maps.
- **Shops and bank carts** (`npc/cart/`): one chest minecart per player (`tag=npc_cart`, owner in `test.npc.cart_owner`
  = the player's `test.pid`), like the battle's hover carts.
  - `tick` → `npc/cart/player` for players within 6 of a counter:
    - Sneaking removes the cart.
    - Otherwise a 4.5-block gaze ray (`npc/gaze/ray`, like the scanner's) finds the counter, summons or refills the
      cart (`populate {npc}` → `npc/cart/<shop|bank>/populate`, then panes on everything outside `cart_work.keep`),
      and keeps it at the head.
    - After 10 ticks off target (`test.npc.cart_lost`), or when the owner leaves, the cart is cleaned up
      (`cleanup` returns what players put in).
  - UI items carry `custom_data.test.shop_ui = {cart, npc, act, i?, n?}`. `tick` finds whoever holds one (inventory or
    cursor), runs `npc/cart/act/<act>` for that player and redraws the cart, so the clicker, not the nearest player,
    pays and receives.
  - Shop (sheet tab 店 → `asset.shop.<店> = {items:[{kind,id,count,buy,sell}]}`, `-1` = not offered):
    - 0–13 samples (14 per page, `test.npc.cart_page`); buying is `money/pay` and then the real item.
    - 14–17 sell slots; [売る] runs `shop/generated/sell/<店>`, sells whole `個数` lots to the bank and returns the rest.
    - 18 money shown, 19 [売る], 21 / 23 page arrows.
  - Bank:
    - 0–17 deposit slots: coins go straight to the owner's bank (`bank/tick`); anything else is handed back.
    - 18 money, 20 [全部預ける], 22–25 withdraw 1 / 10 / 100 / 1000, 26 withdraw all.
  - A hopper under a cart is broken.
- **Triggers** players can use: `test.talk` (dialogue buttons) and `test.quest` (quest list with bank and coins,
  enabled for everyone every second).
- Debug menu NPC・クエスト: NPC list (teleports to `test:action`), quest states with start / advance / complete / reset
  (`debug/quest_op`), flags (`debug/flags`, `debug/flag_set`), +100 G to the bank, 123 G of coins.

## Battle/combat pipeline

`attack/` and `scan/` build the list of hit targets (`scan/{circle,cone,cylinder,ray_cast}` +
`scan/hit.mcfunction`), `attack/hit_apply.mcfunction`/`hit_buff.mcfunction` apply on-hit buffs, and
`damage/.mcfunction` computes and applies the actual number per element type. The defense step there
follows two deliberate design invariants (see the comments in that file for the derivation): raising a
defender's raw `test.status.def` must always reduce the multiplier (never accidentally increase it —
this direction broke once when the `guard` buff was special-cased around an earlier, wrong formula), and
stacking attacker `def.pene` / defender `def.debuff` gives *accelerating* (not diminishing) returns per
point, with `def.coefficient` acting purely as the defender's resistance to that pene/debuff (and having
no effect at all when pene/debuff is zero).

Turn-based battle (`battle/`) uses the same formulas as real time, through shared pieces:
- Sword damage: `attack/prepare_damage` reads `storage test: attack.player` (the weapon's custom_data).
  Real time fills it from the main hand (`attack/prepare`); battle fills it from `battle.actor_weapon.item`,
  cached at turn start (`turn_start_player`), because the item UI swaps the main hand for action items.
- Magic: `magic/pay` (MP + burnout, magic_efficiency; fails when MP is short) and `magic/prepare_damage`
  (magic_damage_bonus, `damage/pre_magic`, effect_damage) are used by both `magic/` and
  `battle/action/skill_cast/apply_*`. The real-time entry `magic/` refuses a caster with `test.battle.id` ≥ 1
  (戦闘中は使えない). Without that, a wand right-clicked off turn could kill a battle enemy that no reward
  pays for; see the `kill-rewards-model` skill.
- Stats are recalculated with `status/refresh {status}`, which skips non-players and players holding a
  battle UI item in the main hand (`status/ui_in_hand`: `battle_action` / `active_skill` / `battle_item_pick`).
  `equip/recalc` uses the same check, so armor changed outside your own action applies at
  once. `battle/turn/start_player` rebuilds everything (`equip/rebuild_status`) and the wand bonus while the
  real weapon is still in hand. Use `status/refresh` instead of `status/update` in anything a battle action
  can reach.
- Wand bonus: `magic/wand_bonus` sums `magic_damage_bonus` from both hands' custom_data into
  `test.magic.wand_bonus`, added by `magic/prepare_damage`.
- Every action ends in `battle/turn_end`, which runs `battle/turn/proc_all` (equipment slots, then rewards) before
  `check_end`. Rewards are paid per kill: `damage/kill` tags a battle enemy `battle_reward_pending`
  (it's deleted at the end of that tick) and `proc_all` → `battle/reward/grant` pays everyone tagged
  `battle_reward_recipient`. `grant_reward` rolls drops once per enemy (material counts via
  `item/material/roll_drops`, rng key `material_drop`; whether each equipment drops via
  `equip/drop/roll_all`, key `equip_drop`) into `battle.temporary.{material_hits,equip_hits}` and logs them
  (`battle/reward/drop_log`); `grant_reward_to_player` only hands them out, so everyone gets the same materials and
  the same equipment ids (only each piece's rarity/substats are rolled per player in `equip/drop/give`).
  Returning from a battle (`return_member*`) clears buffs and `turn_order`. Before that, `battle/close/end` clears this
  battle's buffs and runs `reward_flush` for its pending enemies while the members still hold the battle id. An enemy
  killed by a buff's expire damage at the battle's end is paid that way, on victory, defeat or flee alike.
  A battle enemy killed outside `turn_end` (a buff ending when a field is left) is paid to that battle's members by
  `battle/reward/flush`, one `tick` line before the kill line.
  Kills outside battle (test:action, field first strikes) are paid by one `tick` line before the kill line →
  `battle/reward/field_kill` (everyone within 32 blocks; `dummy` excluded), never mid-damage.
  `grant_reward_to_player` also gives the enemy's vanilla XP points (`test.vanilla_exp`, sheet column バニラ経験値;
  `battle/reward/vanilla_exp`), which pay for enchants.
- Player actions: 攻撃 / スキル / アイテム (`action/item` chat list or `ui/item_hover_*` minecart →
  `action/item_use` → `consumable/use`) / 防御. There is no 逃げる button: a player flees by walking to the floor's
  edge on their own turn (see "Standing places" below). An action with no valid target (`action/no_target`) re-shows the menu
  without using the turn, and so does a skill the player can't pay MP for (`action/mp_short`).
- スキル is one list for chat and minecart alike (`action/skill_list/build` → `data.turn.active_skill_slot`):
  - 「魔法…」 opens the type → effect screens.
  - Every right-click action of the turn weapon follows (`weapon_skill/list`). Each is labeled 範囲攻撃 / 投射攻撃 /
    自己強化, with a number when a label repeats.
  - Battle-usable job skills come last.

  Chat shows 10 a page. The cart shows up to 26; a longer list goes 24 a page, with 前へ / 次へ in slots 24 / 25
  (`data.turn.cart_map`).
- A weapon skill (`weapon_skill/fire`) runs its action's magic through `skill_cast/apply_*` on the **weapon route**
  (`#battle_route` 1, `skill_cast/route_weapon`):
  - damage is the weapon's six channels × the action's multiplier
  - crits apply
  - the weapon's on-hit buffs apply

  Magic uses the magic route, with no crits. A weapon skill's MP is the action's flat cost. A projectile skill picks
  a target (`pending_target_action` 4). Right-click weapon actions are refused in battle (`action/weapon/use_all`).
- Battle minecarts (27 slots) list entries in slots 0–25; the confirm/cast button is slot 26.
- Joining mid-battle: hitting the field's `battle_entrance` (shown with particles from `tick`) runs
  `battle/join` at it. `enter_arena` counts members on the marker with the same battle id.
- **Standing places** (`battle/slot/`, `battle/edge/`). The arena floor is 14×14 from (x0, 100, 0), x0 = (arena − 1) × 500.
  `enter_arena` gives each member a free `test.battle.slot` on its side (`slot/pick`, the smallest one no member of the same
  side in that battle holds) and `slot/tp` puts it there:
  - players on the z 4 row, 2 apart from x0 + 2, six to a row, a second row at z 2, facing south
  - enemies on the z 10 row, 3 apart from x0 + 2, four to a row, a second row at z 12, facing north (a vex one block up)

  A rejoining player (`battle/rejoin`) goes back to its slot. Players may walk; `tick` runs `edge/check` on every
  `battle_member` in `test:arena`. Below y 100 they go back to their slot. On the outermost ring of the floor
  (`edge/reach`), the current actor flees (`battle/action/flee`: the turn is used, refused while a living boss is in the
  battle); anyone else, or a refused flee, goes back to the slot (今は逃げられない).
  A player who fled is protected from field contact (`field_ai/chase_step` skips `flee_safe`) for the constant `flee_grace`
  seconds (`tick` → `battle/action/flee/wait`). When the flee ends the battle, `flee_move` first waits until the spot is loaded,
  then moves them 10 or 8 blocks away from the nearest enemy in the first of 8 directions with ground (`flee_dir`).
- **First strike** (`battle/first_strike/`). The field hit that starts a battle (`action/finish` in `test:turn`, with
  `equip_proc_queued`) first runs the queued equipment procs with the turn-based math (`run` → `equip/proc/run` →
  `run_entry` → `first_strike/cast`): a projectile hits the struck enemy (`pick`), an aoe hits the enemies that would join
  (within 8, `fs_foe`) and the players near who are not in a battle, and MP is paid as usual. If every `fs_foe` died, no
  battle starts and the kills are paid like field kills; otherwise `battle/start` runs with their damage kept.
  `skill_cast/apply_aoe` hits `cast_foe` / `cast_ally`, which it tags itself when the caller didn't.
- **Enemy targets**: a turn-based enemy's single-target attack (`action/attack`, `skill_cast/projectile`, gimmicks through
  `enemy_ai/part/target_one`) picks a random living player of its battle (`battle/target/random_player`, rng
  `enemy_target`; a fixed value above the count picks the last one).
- Revive (`status/revive {percent}` on a fallen player; `status/revive_pick {radius}` tags one
  `revive_target` and returns 0 if there's none — call it before spending anything): consumable kind
  `revive`, magic effect `revive` (aoe only: battle `apply_aoe`, real-time `magic/aoe/revive`), job skill
  kind `revive` (both handlers). In battle a fallen player is just HP ≤ 0 (skipped by `turn_start`); in
  test:action it is `downed`, which no longer recovers through passive regen, and can't cast or use skills.
- Downed in test:action (`status/downed_*`): there is no timeout.
  - A not-downed player sneaking within `revive_radius` for `revive_seconds` revives at `revive_percent` %
    (定数 tab). The count is `test.status.downed_timer` and resets when nobody is in range. Both players see the
    seconds left on the action bar.
  - The chat button [あきらめる] (`/trigger test.give_up`) sends the player, at full HP, to the nearest `safe_area`
    (`downed_end_return`).
  - When nobody in that dimension is up, every downed player there goes back the same way. `tick` tags them all
    `downed_wipe` before anyone returns, so a player who just returned is never counted as a rescuer.

## JSON schemas in this game version (26.3 and later)

- Predicates/loot conditions use **`"type"`** as their dispatch key, not `"condition"` — for predicate
  files, enchantment `requirements`, `all_of`/`any_of` `terms`, and advancement conditions alike. The
  field that *holds* a predicate (e.g. `requirements`, a loot pool's `condition`) keeps its own name.
- Loot functions also use `"type"`, and an entry's function list is **`"modifier"`** (singular name,
  list value), not `"functions"`. An `item_modifier` file must be a single object, not an array.
- Advancement `conditions.player` / `conditions.item` are single objects, not one-element arrays.
- Inline number providers must state their `type` (e.g. `rolls: {type:"minecraft:uniform",…}`); the
  `score` provider is int-only and has no `scale` (lift with `from_int`, multiply with `mul`).
- `value_check` became `int_value_check`/`float_value_check`, with the range under `test`.

## UI conventions specific to this game version

- **Keep all player-facing text as short as possible** — item lore, chat messages, button/item names,
  GUI titles. Prefer a compact label + value over a sentence (e.g. `自動使用: 3回ごと`, `<回復のアイコン> HP回復 20%+10`,
  `命中時50%: 毒 x1`, event names like `被ダメージ時`), and don't explain in lore what the item name or
  the station already makes obvious (e.g. how/where to socket a rune). When adding new text, match the
  length of the existing lore lines rather than writing full explanations.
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
- **Vanilla damage and hunger are off**: `test:init` sets the game rules `fall_damage`, `fire_damage`, `drowning_damage` and
  `freeze_damage` to false (the void below the world still kills), and `tick` keeps `saturation` on every player, because
  the hearts and hunger bar aren't shown.
- **Player NBT can be read with `/data get` but never written with `/data modify`/`data remove`.**
  To change a player's items, build the item in the overworld shulker box at `0 -64 0` and either
  `loot spawn` it and let the player pick it up (`test:loot/give`, `test:job/bundle/deliver`) or
  `item replace entity @s <slot> from block 0 -64 0 container.0`; remove items with `clear`. Items on
  the cursor aren't in the player NBT at all — copy them to the shulker box with
  `item replace block 0 -64 0 container.0 from entity @s player.cursor` to read them.
- **Text/name fields are raw NBT compounds, not JSON strings.** `custom_name`/`CustomName` and similar
  take `{text:"...",color:"..."}` (or a list of such compounds) directly — never a quoted
  `'{"text":"..."}'` string. Wrapping a text component in a string produces literal, unparsed text
  in-game; this bit both an item name and an entity `CustomName` in this pack already.
- **Barrel-based GUIs** (the stations' `main` modes such as `craft/custom/`, and the minecart-based battle menus
  under `battle/ui/`) detect clicks with `execute unless data block ~ ~ ~ Items[{Slot:Nb}] ...` — the
  `data` keyword is mandatory; omitting it parses as an unrelated block-predicate form and fails
  silently. Shift-click vs. normal-click is told apart with
  `execute if items entity <player> player.cursor <item_predicate>` (index 499, the "item on cursor"
  slot) rather than inventory-changed advancements, since the latter never fires when the player's
  inventory is full. Every placed UI item carries a `custom_data` marker so it can be blanket-cleared
  from the player's hand/cursor at the end of each click handler.

## Scoreboard/storage conventions

- All numeric game state lives in scoreboards (integers only); NBT storage is used for structured
  data (registries, per-action work buffers) but never for anything that needs arithmetic.
- Constants used in `scoreboard players operation` (to avoid magic numbers and repeated `set`s) live
  on the `#<n> test.constant` fake players, initialized once in `init/set_constant.mcfunction`.
- Several stats are stored as fixed-point integers scaled per-stat (e.g. crit rate as parts-per-10000);
  the scale is a per-stat convention established by each stat's own code, not a single pack-wide rule —
  check how a stat is already read/written elsewhere before assuming its scale.
- **Big numbers** (`big/`): values that may pass 32 bits are two objectives, `<name>.hi` and `<name>.lo`, with value =
  hi × 10000 + lo, lo always 0..9999 and the sign only in hi (−1 is hi −1, lo 9999). The range is about ±2147億 in display
  units; results past it clamp. The library works on the registers `#a` / `#b` (`test.big.hi` / `.lo`) with arguments on
  `test.temporary`: `add`, `sub`, `mul_pct` (`#big_p` %, up to ±200000), `div_int` (`#big_p` 1..214748, remainder
  `#big_r`), `cmp` (returns −1/0/1), `from_int` (`#big_x`), `to_int` (saturating), `mul_int` (`#big_x` × `#big_y`, exact),
  `text` / `text_int` (`storage test: big.text`, commas, value ÷ 100). The per-element damage `test.<el>_damage.hi/.lo`
  uses it, and so do `atk`, `def`, `hp_max`, `mp_max`, `hp_regene` and `mp_regene`, and the current
  `test.status.hp` / `.mp` (also `.hi`/`.lo`, but not in `asset.big_stat`: they aren't composed stats). `damage/def_rate` reads def as hi/lo in one
  `compute` (def ÷ 100 = hi × 100 + lo ÷ 100); a negative def, or one with no `.hi` yet, counts as 0.
  A stat is big when `init/scoreboard` declares `test.status.base.<stat>.hi`. The generator then lists it in
  `asset.big_stat`, and its equipment `<stat>_add` in `asset.big_add`. For a big stat, these are `.hi`/`.lo` pairs:
  `test.status`, `.base`, `.gear`, `test.buff`, `.buff.flat`, `test.job_bonus`, `test.level_bonus` and
  `test.equip.<stat>_add`. `test.buff.m` and per-item values stay int. In storage it is `{hi, lo}`: the ledger's frozen
  add values and `refs`, passives, layer results, and enemy `stats`. Every generic `$(status)` function dispatches
  on `asset.big_stat.$(status)` to its `_big` twin. Only the published total clamps (`status/compose`, the layers'
  `stats`); an intermediate that overflows refuses. A failed `compute` stores 0, so every overflowing `compute` needs
  `execute store success` and a fallback.
  An objective that doesn't exist only fails that one line at run time, so after renaming one run
  `node tools/bignum/check-old-names.cjs` (its `REMOVED` table lists the old names; 0 lines expected).
- **Saves from before the big numbers** are converted once by `big/migrate/`, run from `load` and from the top of
  `tick` for every entity that still holds the old `test.status.hp`. Each old score becomes `.hi`/`.lo` unless `.hi`
  is already set, then it is reset. Players are rebuilt (`job/refresh_bonus`) and ledgers go to version 5. Only that
  folder may name the old objectives. They stay in the world for offline players, and `uninstall` removes them.
- **Alive** is `test.status.alive` (1 while HP ≥ 1, else 0), never an HP range. Every HP write is followed by
  `test:status/hp/sync` (as that entity), which also clamps HP below 0 to 0; the first line of `tick` syncs anything
  written directly (`/scoreboard`) or missing `alive`.
- **HP and MP writes** go through the primitives, with the amount in `#b` (`test.big.hi`/`.lo`): `status/hp/lose`
  (damage), `status/hp/heal` and `status/mp/heal` (add, clamp at the max when the entity has one; `#b` = 0 only
  clamps; MP never goes below 0). `status/mp/spend` pays a 32-bit cost in `#big_x` exactly (returns 1, or 0 and changes
  nothing). Ratios go through `status/hp_ratio` (`#hp_digits` 1 or 2 → `#hp_ratio`): exact while the max is below
  1億 internally, an approximation from the `hi` parts above it (HP bar and the AI's `hp_below` only; never for a
  rule a player can check exactly, like `watch_below`). Players see HP/MP as `big/text` (÷ 100, commas):
  `big/text_score {obj, to}` writes it to storage, for `tellraw` with `interpret:true`. The HP bar re-renders only
  when HP, max or visibility changed (its cache is the display's own `test.hp_display.*`; `buff/refresh_icons` clears
  `.vis`). Buff heal/damage row values and the resource totals in `buff/resource/` are `{hi, lo}` too.
- `test.<domain>.work` / `test.temporary` / `test.buff.work` objectives are scratch space reused across
  many functions for intermediate values (loop counters, per-call temporaries) — not persistent state.
