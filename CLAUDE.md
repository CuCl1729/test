# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Implementation ownership and live verification

Claude CLI runs with Opus as the primary implementation owner. Opus may delegate bounded implementation to Sonnet and focused read-only investigation to Haiku. Avoid redundant agents, overlapping file edits and parallel dependent work. Opus integrates and checks worker changes; Codex reviews the final diff and runs static checks and automated tests.

Live checks in the running Minecraft client are the user's. Do not capture its screen, send input, click, reload, or otherwise operate it unless the user asks for it (then use the `verify` skill). Provide concise manual steps with prerequisites, actions, expected results and cleanup. Report automated results separately from user-confirmed live results. Ask before introducing unconfirmed gameplay behavior.

## What this is

A Minecraft Java Edition data pack (namespace `test`) implementing a turn-based/real-time RPG battle
system (stats, buffs/debuffs, magic crafting, weapons, enemy AI) entirely in `.mcfunction` + JSON. There
is no compiler: every `.mcfunction` file is loaded verbatim by the game.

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

## Checking a change

Before a commit:

- `node tools/impdoc/impdoc.cjs` (headers and access lines), then `node tools/vscode-impdoc/test.cjs` (0 violations).
- `node tools/test/reach.cjs` when items, recipes, drops, shops or researches changed (a new player can reach everything).
- `node tools/test/run.cjs --pack . --out <scratch dir> [suite…]` runs the suites of `tools/test/cases` on a headless server.
  For a change that must not alter behavior, run it on the old and the new pack and compare with
  `tools/test/compare.cjs` (state and the number of commands run). See `tools/test/README.md`. New logic gets a suite.
- The `kill-rewards-model` skill when rewards, `turn_end`, `tick`, damage or hit code changed.

What only the game shows (looks, sounds, dialogs, shaders) is checked there:

- `/reload` after editing any file to reload the data pack.
- `/function test:debug/spawn_enemy` or `test:debug/spawn_goblin` (see `data/test/function/debug/`)
  to summon test enemies; `test:debug/goto_turn` / `goto_action` / `goto_arena_<n>` to jump between
  the pack's dimensions.
- `/function test:debug/menu` opens the debug menu: logs, watches, fixed rolls, state dumps, and a page per subsystem
  (how it is built: `.claude/rules/debug.md`).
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
- When a fix is non-obvious and a suite can't show it, ask for the actual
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
  `battle/tick` → `battle/turn/start_actor` / `start_enemy` → the acting side's action → `turn_end` is the
  per-battle loop.
- `test:action` — the other player-controlled real-time area (weapon/skill use outside turn-based
  battle).
- `test:factory` — 工場: per-player plots, always forceloaded, where players build machines in survival
  (see `.claude/rules/factory.md`). Everywhere else players are in adventure.

## The core idiom: declarations + a generic driver

The pack's main extensibility pattern, used consistently across very different subsystems: a leaf file
under `asset/` (or an `init/asset/*` registry) *declares data only*, and separate generic code reads
that data to decide what to do. Adding a new instance of something almost never means touching the
generic driver — it means adding a declaration plus a small per-id handler function.

| to add | do this |
|---|---|
| a buff | a line in `init/asset/buff/buffs`, rows in バフの数値 / バフ効果 |
| a magic effect that gives a buff | rows in 魔法の要素 (with バフ) and 魔法の数値 |
| any other magic element | the same two rows (without バフ) plus `asset/magic/<type\|effect\|status>/<id>`; its combinations in 組み合わせ |
| an enemy, a boss | rows in 敵 (and ドロップ, 敵のギミック, 敵のアクション技) |
| an altar (offerings that summon an enemy) | a row in 祭壇, placed with the egg from the debug menu's 敵 page |
| an enemy move that hits (and gives a buff) | a row in 敵の技; any other move is `battle/enemy_ai/gimmick/<id>` |
| a job, a job skill | rows in 職業 / 職業スキル; a new kind is `job/skill/handler/<kind>` or `job/skill/passive/<kind>` |
| a unique skill made of existing effects | rows in ユニークスキル効果 |
| a weapon modification, a special fusion | rows in 特殊素材効果 / 特殊合成; a new kind of effect is `enchant/fx/kind/<kind>` |
| a menu screen | a row in メニュー and one function (`ui/dialog/begin` → `btn` → `show`) |
| a station, a station mode | a line in `init/asset/station` and its `craft` (or `main`) function |
| a machine | a line in `init/asset/machine`, its core in `machine_cores` and an empty loot table; what it does is rows in 加工 |
| a machine recipe, a fluid | rows in 加工; a fluid is a セル row in アイテム |
| a recipe, a quest, an NPC, a shop | sheet rows only |
| an aspect, what an item breaks into | rows in 相 / 分解 |

An element (火, 水 …) is still listed by name in `damage/set/`, `damage/` and the stat tables; copy, clear or scale an
attack's values only through `damage/set/{copy,zero,scale}`. A new damage multiplier that stacks on its own goes right after
the crit line of `damage/.mcfunction`: set `#big_p` (%) and run `damage/set/scale {who:"#victim"}`; several multiply together.

## Where the details are

Each subsystem is described in `.claude/rules/<name>.md`. Claude Code loads a rule when it opens a file under the rule's
`paths`; other tools (Codex) must read the file themselves before touching that part. Add new notes there, not here.

| rule | covers |
|---|---|
| [enemies](.claude/rules/enemies.md) | 敵(レベル、ボス、AI、湧き地点、祭壇) |
| [buffs](.claude/rules/buffs.md) | バフとシールド |
| [jobs](.claude/rules/jobs.md) | 職業、スキル、レベルの加算 |
| [magic](.claude/rules/magic.md) | 魔法と魔法台 |
| [items](.claude/rules/items.md) | 武器・防具・枠・エンチャント・鍛冶 |
| [datasheet](.claude/rules/datasheet.md) | スプレッドシートからの生成 |
| [factory](.claude/rules/factory.md) | 採掘、機械、工場、農耕 |
| [field](.claude/rules/field.md) | 採取、釣り、相、研究 |
| [stations](.claude/rules/stations.md) | ステーションとカスタムクラフター |
| [story](.claude/rules/story.md) | フラグ、お金、NPC、会話、クエスト、店 |
| [ui](.claude/rules/ui.md) | Dialog、HUD、リソースパック |
| [battle](.claude/rules/battle.md) | ダメージとターン制の戦闘 |
| [debug](.claude/rules/debug.md) | デバッグメニューとログ |
| [impdoc](.claude/rules/impdoc.md) | 関数の見出しの道具(impdoc、VS Code拡張) |
| [numbers](.claude/rules/numbers.md) | 大きな数、HPとMP |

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

## Scoreboard/storage conventions

- All numeric game state lives in scoreboards (integers only); NBT storage is used for structured
  data (registries, per-action work buffers) but never for anything that needs arithmetic.
- Constants used in `scoreboard players operation` (to avoid magic numbers and repeated `set`s) live
  on the `#<n> test.constant` fake players, initialized once in `init/set_constant.mcfunction`.
- Several stats are stored as fixed-point integers scaled per-stat (e.g. crit rate as parts-per-10000);
  the scale is a per-stat convention established by each stat's own code, not a single pack-wide rule —
  check how a stat is already read/written elsewhere before assuming its scale.
