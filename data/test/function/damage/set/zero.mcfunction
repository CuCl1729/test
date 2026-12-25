#> test:damage/set/zero
# #damage の6属性のダメージと耐性貫通を0にする
# @within
#   function test:battle/action/attack/damage_enemy
#   function test:battle/enemy_ai/part/strike_damage
#   function test:damage/set/physics
scoreboard players set #damage test.physics_damage.hi 0
scoreboard players set #damage test.physics_damage.lo 0
scoreboard players set #damage test.fire_damage.hi 0
scoreboard players set #damage test.fire_damage.lo 0
scoreboard players set #damage test.water_damage.hi 0
scoreboard players set #damage test.water_damage.lo 0
scoreboard players set #damage test.wood_damage.hi 0
scoreboard players set #damage test.wood_damage.lo 0
scoreboard players set #damage test.metal_damage.hi 0
scoreboard players set #damage test.metal_damage.lo 0
scoreboard players set #damage test.earth_damage.hi 0
scoreboard players set #damage test.earth_damage.lo 0
scoreboard players set #damage test.physics_resist.pene 0
scoreboard players set #damage test.fire_resist.pene 0
scoreboard players set #damage test.water_resist.pene 0
scoreboard players set #damage test.wood_resist.pene 0
scoreboard players set #damage test.metal_resist.pene 0
scoreboard players set #damage test.earth_resist.pene 0
