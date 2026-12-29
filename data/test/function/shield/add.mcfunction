#> test:shield/add
# シールドを足す。量は今のシールドとの足し算で、最大HP × asset.config.shield_cap % で止まる。
# 残り時間は #shield_sec 秒に揃える(全部が同時に消える)。プレイヤーにだけ掛かる
# @context 掛けられる人
# @input
#   score #b test.big.hi / lo  足す量(大きな数)
#   score #shield_sec test.temporary  秒
# @within
#   function test:enchant/fx/shield_add
#   function test:magic/effect/shield
execute unless entity @s[type=player] run return 0
execute store result score #a test.big.hi run scoreboard players get @s test.status.shield.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.shield.lo
function test:big/add
scoreboard players operation #sh_new test.big.hi = #a test.big.hi
scoreboard players operation #sh_new test.big.lo = #a test.big.lo
# 上限 = 最大HP × shield_cap %
execute store result score #a test.big.hi run scoreboard players get @s test.status.hp_max.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.hp_max.lo
execute store result score #big_p test.temporary run data get storage test: asset.config.shield_cap
function test:big/mul_pct
scoreboard players operation #b test.big.hi = #sh_new test.big.hi
scoreboard players operation #b test.big.lo = #sh_new test.big.lo
execute store result score #sh_c test.temporary run function test:big/cmp
execute if score #sh_c test.temporary matches -1 run scoreboard players operation #b test.big.hi = #a test.big.hi
execute if score #sh_c test.temporary matches -1 run scoreboard players operation #b test.big.lo = #a test.big.lo
scoreboard players operation @s test.status.shield.hi = #b test.big.hi
scoreboard players operation @s test.status.shield.lo = #b test.big.lo
scoreboard players operation @s test.shield.time = #shield_sec test.temporary
execute if score @s test.status.shield.hi matches 0 if score @s test.status.shield.lo matches 0 run function test:shield/clear
return 1
