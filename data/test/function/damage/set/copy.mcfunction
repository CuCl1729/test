#> test:damage/set/copy
# 攻撃の値(6属性のダメージと耐性貫通、防御貫通)を from から to へ写す。無い値は0になる。会心は写さない
# 属性を足すときに直すのは damage/set/ と、属性ごとの計算(test:damage/)
# @context 任意(from / to の @s になる人)
# @input
#   macro {from, to}
#       得点の持ち主。"@s" / "#damage" / "@n[tag=…]"
# @within
#   function test:attack/**
#   function test:battle/**
#   function test:magic/**
#   function test:projectile/**
$scoreboard players operation $(to) test.physics_damage.hi = $(from) test.physics_damage.hi
$scoreboard players operation $(to) test.physics_damage.lo = $(from) test.physics_damage.lo
$scoreboard players operation $(to) test.fire_damage.hi = $(from) test.fire_damage.hi
$scoreboard players operation $(to) test.fire_damage.lo = $(from) test.fire_damage.lo
$scoreboard players operation $(to) test.water_damage.hi = $(from) test.water_damage.hi
$scoreboard players operation $(to) test.water_damage.lo = $(from) test.water_damage.lo
$scoreboard players operation $(to) test.wood_damage.hi = $(from) test.wood_damage.hi
$scoreboard players operation $(to) test.wood_damage.lo = $(from) test.wood_damage.lo
$scoreboard players operation $(to) test.metal_damage.hi = $(from) test.metal_damage.hi
$scoreboard players operation $(to) test.metal_damage.lo = $(from) test.metal_damage.lo
$scoreboard players operation $(to) test.earth_damage.hi = $(from) test.earth_damage.hi
$scoreboard players operation $(to) test.earth_damage.lo = $(from) test.earth_damage.lo
$scoreboard players operation $(to) test.physics_resist.pene = $(from) test.physics_resist.pene
$scoreboard players operation $(to) test.fire_resist.pene = $(from) test.fire_resist.pene
$scoreboard players operation $(to) test.water_resist.pene = $(from) test.water_resist.pene
$scoreboard players operation $(to) test.wood_resist.pene = $(from) test.wood_resist.pene
$scoreboard players operation $(to) test.metal_resist.pene = $(from) test.metal_resist.pene
$scoreboard players operation $(to) test.earth_resist.pene = $(from) test.earth_resist.pene
$scoreboard players operation $(to) test.def.pene = $(from) test.def.pene
