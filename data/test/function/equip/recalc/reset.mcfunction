#> test:equip/recalc/reset
# 装備の集計値(test.equip.*)をすべて0に戻す(init/scoreboardで追加したものと同じ並び)
# @context プレイヤー
# @within function test:equip/recalc

scoreboard players set @s test.equip.atk_add.hi 0
scoreboard players set @s test.equip.atk_add.lo 0
scoreboard players set @s test.equip.atk_m 0
scoreboard players set @s test.equip.def_add.hi 0
scoreboard players set @s test.equip.def_add.lo 0
scoreboard players set @s test.equip.def_m 0
scoreboard players set @s test.equip.hp_max_add.hi 0
scoreboard players set @s test.equip.hp_max_add.lo 0
scoreboard players set @s test.equip.hp_max_m 0
scoreboard players set @s test.equip.mp_max_add.hi 0
scoreboard players set @s test.equip.mp_max_add.lo 0
scoreboard players set @s test.equip.mp_max_m 0
scoreboard players set @s test.equip.crit_rate_add 0
scoreboard players set @s test.equip.crit_rate_m 0
scoreboard players set @s test.equip.crit_damage_add 0
scoreboard players set @s test.equip.crit_damage_m 0
scoreboard players set @s test.equip.effect_damage_add 0
scoreboard players set @s test.equip.effect_damage_m 0
scoreboard players set @s test.equip.magic_efficiency_add 0
scoreboard players set @s test.equip.magic_efficiency_m 0
scoreboard players set @s test.equip.divergence_add 0
scoreboard players set @s test.equip.divergence_m 0
scoreboard players set @s test.equip.hp_regene_add.hi 0
scoreboard players set @s test.equip.hp_regene_add.lo 0
scoreboard players set @s test.equip.hp_regene_m 0
scoreboard players set @s test.equip.mp_regene_add.hi 0
scoreboard players set @s test.equip.mp_regene_add.lo 0
scoreboard players set @s test.equip.mp_regene_m 0
scoreboard players set @s test.equip.fire_resist_add 0
scoreboard players set @s test.equip.water_resist_add 0
scoreboard players set @s test.equip.wood_resist_add 0
scoreboard players set @s test.equip.metal_resist_add 0
scoreboard players set @s test.equip.earth_resist_add 0
scoreboard players set @s test.equip.physics_resist_add 0
