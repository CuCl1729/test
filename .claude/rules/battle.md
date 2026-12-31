---
paths:
  - "data/test/function/battle/**"
  - "data/test/function/attack/**"
  - "data/test/function/damage/**"
  - "data/test/function/scan/**"
  - "data/test/function/status/downed/**"
  - "data/test/function/status/revive/**"
  - "data/test/function/status/revive.mcfunction"
  - ".claude/skills/kill-rewards-model/**"
---

# ダメージとターン制の戦闘

`attack/` and `scan/` build the list of hit targets (`scan/{circle,aoe,ray_cast}` +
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
  cached at turn start (`battle/turn/start_player`), because the item UI swaps the main hand for action items.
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
  `battle_reward_recipient`. `battle/reward/grant` rolls drops once per enemy (material counts via
  `item/material/roll_drops`, rng key `material_drop`; whether each equipment drops via
  `equip/drop/roll_all`, key `equip_drop`) into `battle.temporary.{material_hits,equip_hits}` and logs them
  (`battle/reward/drop_log`); `battle/reward/to_player` only hands them out, so everyone gets the same materials and
  the same equipment ids (only each piece's rarity/substats are rolled per player in `equip/drop/give`).
  Returning from a battle (`battle/close/return_member*`) clears buffs and `turn_order`. Before that, `battle/close/end` clears this
  battle's buffs and runs `battle/reward/flush` for its pending enemies while the members still hold the battle id. An enemy
  killed by a buff's expire damage at the battle's end is paid that way, on victory, defeat or flee alike.
  A battle enemy killed outside `turn_end` (a buff ending when a field is left) is paid to that battle's members by
  `battle/reward/flush`, one `tick` line before the kill line.
  Kills outside battle (test:action, field first strikes) are paid by one `tick` line before the kill line →
  `battle/reward/field_kill` (everyone within 32 blocks; `dummy` excluded), never mid-damage.
  `battle/reward/to_player` also gives the enemy's vanilla XP points (`test.vanilla_exp`, sheet column バニラ経験値;
  `battle/reward/vanilla_exp`), which pay for enchants.
- Player actions: 攻撃 / スキル / アイテム (`battle/action/item` chat list or `battle/ui/item/` minecart →
  `battle/action/item/use` → `consumable/use`) / 防御. There is no 逃げる button: a player flees by walking to the floor's
  edge on their own turn (see "Standing places" below). An action with no valid target (`battle/action/no_target`) re-shows the menu
  without using the turn, and so does a skill the player can't pay MP for (`battle/action/mp_short`).
- スキル is one list for chat and minecart alike (`battle/action/skill_list/build` → `data.turn.active_skill_slot`):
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
  seconds (`tick` → `battle/action/flee/wait`). When the flee ends the battle, `battle/action/flee/move` first waits until the spot is loaded,
  then moves them 10 or 8 blocks away from the nearest enemy in the first of 8 directions with ground (`battle/action/flee/dir`).
  A defeated player goes to the `safe_area` nearest to where the battle started (`battle/close/goto_safe_area`). With no `safe_area` they
  go back to where it started, and the same wait, move and grace apply, or the enemy left there would start a new battle at once.
- **First strike** (`battle/first_strike/`). The field hit that starts a battle (`action/finish` in `test:turn`, with
  `equip_proc_queued`) first runs the queued equipment procs with the turn-based math (`run` → `equip/proc/run` →
  `run_entry` → `first_strike/cast`): a projectile hits the struck enemy (`pick`), an aoe hits the enemies that would join
  (within 8, `fs_foe`) and the players near who are not in a battle, and MP is paid as usual. If every `fs_foe` died, no
  battle starts and the kills are paid like field kills; otherwise `battle/start` runs with their damage kept.
  `skill_cast/apply_aoe` hits `cast_foe` / `cast_ally`, which it tags itself when the caller didn't.
- **Enemy targets**: a turn-based enemy's single-target attack (`battle/action/attack`, `skill_cast/projectile`, gimmicks through
  `enemy_ai/part/target_one`) picks a random living player of its battle (`battle/target/random_player`, rng
  `enemy_target`; a fixed value above the count picks the last one).
- Revive (`status/revive {percent}` on a fallen player; `status/revive_pick {radius}` tags one
  `revive_target` and returns 0 if there's none — call it before spending anything): consumable kind
  `revive`, magic effect `revive` (aoe only: battle `apply_aoe`, real-time `magic/aoe/revive`), job skill
  kind `revive` (both handlers). In battle a fallen player is just HP ≤ 0 (skipped by `battle/turn/start`); in
  test:action it is `downed`, which no longer recovers through passive regen, and can't cast or use skills.
- Downed in test:action (`status/downed/`): there is no timeout.
  - A not-downed player sneaking within `revive_radius` for `revive_seconds` revives at `revive_percent` %
    (定数 tab). The count is `test.status.downed_timer` and resets when nobody is in range. Both players see the
    seconds left on the action bar.
  - The chat button [あきらめる] (`/trigger test.give_up`) sends the player, at full HP, to the nearest `safe_area`
    (`status/downed/end_return`).
  - When nobody in that dimension is up, every downed player there goes back the same way. `tick` tags them all
    `downed_wipe` before anyone returns, so a player who just returned is never counted as a rescuer.
