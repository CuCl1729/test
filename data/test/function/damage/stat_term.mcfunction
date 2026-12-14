#> test:damage/stat_term
# @s の test.status.<stat> に #big_p(%)を掛けて(切り捨て)、#dmg_acc(test.big.hi / lo)に足す。#big_p が 0 なら何もしない
# @context 攻撃者
# @input
#   macro {stat}
#       atk | hp_max | def
# @within function test:damage/pre_el
execute if score #big_p test.temporary matches 0 run return 0
# 大きな数のステータス(asset.big_stat)は hi / lo をそのまま写し、32bitのものは大きな数にする
$execute store success score #st_big test.temporary if data storage test: asset.big_stat.$(stat)
$execute if score #st_big test.temporary matches 1 store result score #a test.big.hi run scoreboard players get @s test.status.$(stat).hi
$execute if score #st_big test.temporary matches 1 store result score #a test.big.lo run scoreboard players get @s test.status.$(stat).lo
$execute if score #st_big test.temporary matches 0 store result score #big_x test.temporary run scoreboard players get @s test.status.$(stat)
execute if score #st_big test.temporary matches 0 run function test:big/from_int
function test:big/mul_pct
scoreboard players operation #b test.big.hi = #dmg_acc test.big.hi
scoreboard players operation #b test.big.lo = #dmg_acc test.big.lo
function test:big/add
scoreboard players operation #dmg_acc test.big.hi = #a test.big.hi
scoreboard players operation #dmg_acc test.big.lo = #a test.big.lo
