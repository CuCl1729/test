---
paths:
  - "data/test/function/buff/**"
  - "data/test/function/shield/**"
  - "data/test/function/init/asset/buff/**"
---

# バフとシールド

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
    is `attack/damage`, `projectile/move` (`projectile/move/body` sets it),
    `magic/aoe/cast_body`, the beam ticks, `magic/field/member/members`, the battle `skill_cast/apply_*` and
    `battle/action/attack/hit_buff`, the `curse` / `rally` gimmicks and `equip/effect/apply_buff`. A projectile can hit after its owner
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
