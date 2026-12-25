---
paths:
  - "data/test/function/job/**"
  - "data/test/function/status/level_bonus/**"
  - "data/test/function/status/level_bonus.mcfunction"
  - "data/test/function/status/scale/**"
  - "data/test/function/init/asset/job/**"
---

# 職業、スキル、レベルの加算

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
    `status/compose/big` pins mp_max and MP at 0, `consumable/can_use` refuses `heal_mp`, and `restore` refuses MP.
    `status/mp/short` prints the shortage (HP or MP).
  - `stat_scale` (`from`, `to`, `rate` in integer %, `1..200000`) appends `{from, to, rate}` to the player's
    oh_my_dat `.test.job.scales` and tags `job_stat_scale` (both cleared in `recalc_bonus`). `status/passive` /
    `status/passive/big` compute the base passive `P_base` (`status/passive/base*`, gear + job + level without scales
    or buffs), then `status/scale/` adds `floor(P_base(from) × rate / 100)` once per matching rule into `P` (refreshing
    `status/gear` for `from` first so update order does not matter; never chains/loops, and sees pre-zero `mp_max`).
    Reusable both directly from the `職業スキル` sheet and inside `job_passive_effects` composite definitions.
  - `blood_pact` 血の契約 is defined in `job_passive_effects` as `blood_cost` (`rate=100`) + `stat_scale`
    (`from=mp_regene; to=hp_regene; rate=100`).
  - `stat_zero` (`stat`) tags `job_zero.<stat>` (removed in `recalc_bonus`); `status/compose` / `status/compose/big` then pin that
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
- **Jobs dialog** (`job/ui/`, menu button ジョブ; see `ui.md`). There is no Job station any more; `station/tick`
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
