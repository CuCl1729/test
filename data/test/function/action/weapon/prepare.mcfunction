#> test:action/weapon/prepare
# 手替え等の後に通常攻撃を再現するため、
# test:action/weapon/snapshot が凍結した武器ダメージ6チャンネルだけを test.*_damage に戻す。
# crit系やMPなどのステータス表示スコアは書き換えない(UIがずれるため)。
# magic.player.data.action が武器の記録でなければ何もせず return 0(通常の呪文詠唱経路)。
# @context 武器スキルの詠唱者(所持者と同一)
# @within function test:magic/prepare_damage

execute unless data storage test: magic.player.data.action{kind:"weapon"} run return 0

execute store result score @s test.fire_damage.hi run data get storage test: magic.player.data.action.damage.fire.hi
execute store result score @s test.fire_damage.lo run data get storage test: magic.player.data.action.damage.fire.lo
execute store result score @s test.water_damage.hi run data get storage test: magic.player.data.action.damage.water.hi
execute store result score @s test.water_damage.lo run data get storage test: magic.player.data.action.damage.water.lo
execute store result score @s test.wood_damage.hi run data get storage test: magic.player.data.action.damage.wood.hi
execute store result score @s test.wood_damage.lo run data get storage test: magic.player.data.action.damage.wood.lo
execute store result score @s test.metal_damage.hi run data get storage test: magic.player.data.action.damage.metal.hi
execute store result score @s test.metal_damage.lo run data get storage test: magic.player.data.action.damage.metal.lo
execute store result score @s test.earth_damage.hi run data get storage test: magic.player.data.action.damage.earth.hi
execute store result score @s test.earth_damage.lo run data get storage test: magic.player.data.action.damage.earth.lo
execute store result score @s test.physics_damage.hi run data get storage test: magic.player.data.action.damage.physics.hi
execute store result score @s test.physics_damage.lo run data get storage test: magic.player.data.action.damage.physics.lo

return 1
