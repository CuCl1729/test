#> test:status/passive_base_big
# test:status/passive_base の大きな数のステータス(asset.big_stat)の版。
# 素の受け身の取り分 P_base を #passive_p test.big.hi / lo に入れる。
# 合計が大きな数の範囲に収まったら 1、収まらなかったら 0 を返す(途中の値なので止めずに断る)
# @context プレイヤー
# @input
#   macro {status}
#       ステータス名
# @within
#   function test:consumable/heal
#   function test:status/passive_base
#   function test:status/passive_big
$execute store result score #a test.big.hi run scoreboard players get @s test.status.gear.$(status).hi
$execute store result score #a test.big.lo run scoreboard players get @s test.status.gear.$(status).lo
$execute store result score #b test.big.hi run scoreboard players get @s test.job_bonus.$(status).hi
$execute store result score #b test.big.lo run scoreboard players get @s test.job_bonus.$(status).lo
function test:big/add
execute if score #big_ok test.temporary matches 0 run return 0
execute if score #big_s test.temporary matches ..-2147483648 run return 0
$execute store result score #b test.big.hi run scoreboard players get @s test.level_bonus.$(status).hi
$execute store result score #b test.big.lo run scoreboard players get @s test.level_bonus.$(status).lo
function test:big/add
execute if score #big_ok test.temporary matches 0 run return 0
execute if score #big_s test.temporary matches ..-2147483648 run return 0

scoreboard players operation #passive_p test.big.hi = #a test.big.hi
scoreboard players operation #passive_p test.big.lo = #a test.big.lo
return 1
