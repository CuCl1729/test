#> test:battle/action/skill_cast/route_weapon
# 武器のルート(武器の技)。test:magic/prepare_damage が @s に戻した武器の6属性のうち物理も #damage に入れ、
# 会心と貫通は技を準備したときの控え(magic.player.data.action.combat)にする(@s の今の値ではない)
# @within function test:battle/action/skill_cast/prepare_damage
scoreboard players set #battle_route test.temporary 1
scoreboard players operation #damage test.physics_damage.hi = @s test.physics_damage.hi
scoreboard players operation #damage test.physics_damage.lo = @s test.physics_damage.lo
execute store result score #damage test.status.crit_rate run data get storage test: magic.player.data.action.combat.crit_rate
execute store result score #damage test.status.crit_damage run data get storage test: magic.player.data.action.combat.crit_damage
execute store result score #damage test.def.pene run data get storage test: magic.player.data.action.combat.def_pene
execute store result score #damage test.fire_resist.pene run data get storage test: magic.player.data.action.combat.resist_pene.fire
execute store result score #damage test.water_resist.pene run data get storage test: magic.player.data.action.combat.resist_pene.water
execute store result score #damage test.wood_resist.pene run data get storage test: magic.player.data.action.combat.resist_pene.wood
execute store result score #damage test.metal_resist.pene run data get storage test: magic.player.data.action.combat.resist_pene.metal
execute store result score #damage test.earth_resist.pene run data get storage test: magic.player.data.action.combat.resist_pene.earth
execute store result score #damage test.physics_resist.pene run data get storage test: magic.player.data.action.combat.resist_pene.physics
