#> test:uninstall
# @public
scoreboard objectives remove test.X0
scoreboard objectives remove test.Y0
scoreboard objectives remove test.Z0

scoreboard objectives remove test.X1
scoreboard objectives remove test.Y1
scoreboard objectives remove test.Z1

scoreboard objectives remove test.speed
scoreboard objectives remove test.constant

function test:init/set_constant

scoreboard objectives remove test.temporary
scoreboard objectives remove test.big.hi
scoreboard objectives remove test.big.lo

scoreboard objectives remove test.multi_shot

scoreboard objectives remove test.repeat

scoreboard objectives remove test.time

scoreboard objectives remove test.gravity
scoreboard objectives remove test.gravity_time

scoreboard objectives remove test.boolean

scoreboard objectives remove test.range

scoreboard objectives remove test.substatus

scoreboard objectives remove test.multiplier

scoreboard objectives remove test.fire_damage.hi
scoreboard objectives remove test.fire_damage.lo
scoreboard objectives remove test.water_damage.hi
scoreboard objectives remove test.water_damage.lo
scoreboard objectives remove test.wood_damage.hi
scoreboard objectives remove test.wood_damage.lo
scoreboard objectives remove test.metal_damage.hi
scoreboard objectives remove test.metal_damage.lo
scoreboard objectives remove test.earth_damage.hi
scoreboard objectives remove test.earth_damage.lo
scoreboard objectives remove test.physics_damage.hi
scoreboard objectives remove test.physics_damage.lo

scoreboard objectives remove test.fire_damage.bonus
scoreboard objectives remove test.water_damage.bonus
scoreboard objectives remove test.wood_damage.bonus
scoreboard objectives remove test.metal_damage.bonus
scoreboard objectives remove test.earth_damage.bonus
scoreboard objectives remove test.physics_damage.bonus

scoreboard objectives remove test.fire_resist
scoreboard objectives remove test.water_resist
scoreboard objectives remove test.wood_resist
scoreboard objectives remove test.metal_resist
scoreboard objectives remove test.earth_resist
scoreboard objectives remove test.physics_resist

scoreboard objectives remove test.fire_resist.pene
scoreboard objectives remove test.water_resist.pene
scoreboard objectives remove test.wood_resist.pene
scoreboard objectives remove test.metal_resist.pene
scoreboard objectives remove test.earth_resist.pene
scoreboard objectives remove test.physics_resist.pene

scoreboard objectives remove test.fire_resist.debuff
scoreboard objectives remove test.water_resist.debuff
scoreboard objectives remove test.wood_resist.debuff
scoreboard objectives remove test.metal_resist.debuff
scoreboard objectives remove test.earth_resist.debuff
scoreboard objectives remove test.physics_resist.debuff

scoreboard objectives remove test.fire_damage_inc.bonus
scoreboard objectives remove test.water_damage_inc.bonus
scoreboard objectives remove test.wood_damage_inc.bonus
scoreboard objectives remove test.metal_damage_inc.bonus
scoreboard objectives remove test.earth_damage_inc.bonus
scoreboard objectives remove test.physics_damage_inc.bonus

scoreboard objectives remove test.def.pene
scoreboard objectives remove test.def.debuff
scoreboard objectives remove test.def.coefficient

# ステータス用
 scoreboard objectives remove test.status.level
 scoreboard objectives remove test.status.exp
 
 scoreboard objectives remove test.status.atk.hi
 scoreboard objectives remove test.status.atk.lo
 
 scoreboard objectives remove test.status.def.hi
 scoreboard objectives remove test.status.def.lo
 
 scoreboard objectives remove test.status.hp_max.hi
 scoreboard objectives remove test.status.hp_max.lo
 scoreboard objectives remove test.status.hp.hi
 scoreboard objectives remove test.status.hp.lo
 scoreboard objectives remove test.status.alive
 scoreboard objectives remove test.status.shield.hi
 scoreboard objectives remove test.status.shield.lo
 scoreboard objectives remove test.shield.time
 scoreboard objectives remove test.aura.crit_damage
 scoreboard objectives remove test.aura.effect_damage
 scoreboard objectives remove test.aura.give.crit_damage
 scoreboard objectives remove test.aura.give.effect_damage
 scoreboard objectives remove test.hp_display.cur.hi
 scoreboard objectives remove test.hp_display.cur.lo
 scoreboard objectives remove test.hp_display.max.hi
 scoreboard objectives remove test.hp_display.max.lo
 scoreboard objectives remove test.hp_display.vis
# 大きな数にする前の古い得点(test:big/migrate/ が移した後もワールドに残っている)
scoreboard objectives remove test.status.atk
scoreboard objectives remove test.status.base.atk
scoreboard objectives remove test.status.gear.atk
scoreboard objectives remove test.buff.atk
scoreboard objectives remove test.buff.flat.atk
scoreboard objectives remove test.job.turns
scoreboard objectives remove test.job.split
scoreboard objectives remove test.magic.skip
scoreboard objectives remove test.battle.slot
scoreboard objectives remove test.battle.flee_wait
scoreboard objectives remove test.job.blood_rate
scoreboard objectives remove test.job_bonus.atk
scoreboard objectives remove test.level_bonus.atk
scoreboard objectives remove test.equip.atk_add
scoreboard objectives remove test.status.def
scoreboard objectives remove test.status.base.def
scoreboard objectives remove test.status.gear.def
scoreboard objectives remove test.buff.def
scoreboard objectives remove test.buff.flat.def
scoreboard objectives remove test.job_bonus.def
scoreboard objectives remove test.level_bonus.def
scoreboard objectives remove test.equip.def_add
scoreboard objectives remove test.status.hp_max
scoreboard objectives remove test.status.base.hp_max
scoreboard objectives remove test.status.gear.hp_max
scoreboard objectives remove test.buff.hp_max
scoreboard objectives remove test.buff.flat.hp_max
scoreboard objectives remove test.job_bonus.hp_max
scoreboard objectives remove test.level_bonus.hp_max
scoreboard objectives remove test.equip.hp_max_add
scoreboard objectives remove test.status.mp_max
scoreboard objectives remove test.status.base.mp_max
scoreboard objectives remove test.status.gear.mp_max
scoreboard objectives remove test.buff.mp_max
scoreboard objectives remove test.buff.flat.mp_max
scoreboard objectives remove test.job_bonus.mp_max
scoreboard objectives remove test.level_bonus.mp_max
scoreboard objectives remove test.equip.mp_max_add
scoreboard objectives remove test.status.hp_regene
scoreboard objectives remove test.status.base.hp_regene
scoreboard objectives remove test.status.gear.hp_regene
scoreboard objectives remove test.buff.hp_regene
scoreboard objectives remove test.buff.flat.hp_regene
scoreboard objectives remove test.job_bonus.hp_regene
scoreboard objectives remove test.level_bonus.hp_regene
scoreboard objectives remove test.equip.hp_regene_add
scoreboard objectives remove test.status.mp_regene
scoreboard objectives remove test.status.base.mp_regene
scoreboard objectives remove test.status.gear.mp_regene
scoreboard objectives remove test.buff.mp_regene
scoreboard objectives remove test.buff.flat.mp_regene
scoreboard objectives remove test.job_bonus.mp_regene
scoreboard objectives remove test.level_bonus.mp_regene
scoreboard objectives remove test.equip.mp_regene_add
scoreboard objectives remove test.status.hp
scoreboard objectives remove test.status.mp
scoreboard objectives remove test.hp_display.cur
scoreboard objectives remove test.hp_display.max
 
 scoreboard objectives remove test.status.crit_rate
 scoreboard objectives remove test.status.crit_damage
 
 scoreboard objectives remove test.status.effect_damage
 scoreboard objectives remove test.status.magic_efficiency
 
 scoreboard objectives remove test.status.mp_max.hi
 scoreboard objectives remove test.status.mp_max.lo
 scoreboard objectives remove test.status.mp.hi
 scoreboard objectives remove test.status.mp.lo
 
 scoreboard objectives remove test.status.burnout
 scoreboard objectives remove test.ui.bar_hold
 scoreboard objectives remove test.magic.wand_bonus
 scoreboard objectives remove test.status.divergence
 
 scoreboard objectives remove test.status.mp_regene.hi
 scoreboard objectives remove test.status.mp_regene.lo
 scoreboard objectives remove test.status.hp_regene.hi
 scoreboard objectives remove test.status.hp_regene.lo
 
# バフ/デバフ用
 scoreboard objectives remove test.buff.atk.hi
 scoreboard objectives remove test.buff.atk.lo
 scoreboard objectives remove test.buff.def.hi
 scoreboard objectives remove test.buff.def.lo
 scoreboard objectives remove test.buff.hp_max.hi
 scoreboard objectives remove test.buff.hp_max.lo
 scoreboard objectives remove test.buff.mp_max.hi
 scoreboard objectives remove test.buff.mp_max.lo
 scoreboard objectives remove test.buff.crit_rate
 scoreboard objectives remove test.buff.crit_damage
 scoreboard objectives remove test.buff.effect_damage
 scoreboard objectives remove test.buff.magic_efficiency
 scoreboard objectives remove test.buff.divergence
 scoreboard objectives remove test.buff.hp_regene.hi
 scoreboard objectives remove test.buff.hp_regene.lo
 scoreboard objectives remove test.buff.mp_regene.hi
 scoreboard objectives remove test.buff.mp_regene.lo

 scoreboard objectives remove test.buff.work

# 基礎ステータス用
 scoreboard objectives remove test.status.base.atk.hi
 scoreboard objectives remove test.status.base.atk.lo
 
 scoreboard objectives remove test.status.base.def.hi
 scoreboard objectives remove test.status.base.def.lo
 
 scoreboard objectives remove test.status.base.hp_max.hi
 scoreboard objectives remove test.status.base.hp_max.lo
 
 scoreboard objectives remove test.status.base.crit_rate
 scoreboard objectives remove test.status.base.crit_damage
 
 scoreboard objectives remove test.status.base.effect_damage
 scoreboard objectives remove test.status.base.magic_efficiency
 
 scoreboard objectives remove test.status.base.mp_max.hi
 scoreboard objectives remove test.status.base.mp_max.lo
 
 scoreboard objectives remove test.status.base.divergence
 
 scoreboard objectives remove test.status.base.mp_regene.hi
 scoreboard objectives remove test.status.base.mp_regene.lo
 scoreboard objectives remove test.status.base.hp_regene.hi
 scoreboard objectives remove test.status.base.hp_regene.lo
