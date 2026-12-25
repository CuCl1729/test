#> test:status/compose/blood_mp_zero
# 血の契約のあいだは最大MPもMPも0に固定する
# @context プレイヤー
# @within
#   function test:consumable/heal
#   function test:status/compose/big
scoreboard players set @s test.status.mp_max.hi 0
scoreboard players set @s test.status.mp_max.lo 0
scoreboard players set @s test.status.mp.hi 0
scoreboard players set @s test.status.mp.lo 0
return 1
